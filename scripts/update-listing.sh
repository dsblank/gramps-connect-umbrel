#!/bin/bash
# Points the Gramps Connect listing at the tiny-host image of the latest
# Gramps Connect release, so Umbrel offers it as an update.
#
# Each release of dsblank/gramps-connect starts a tiny-host image build on
# the release's commit, tagged tiny-host-<commit>. This script:
#
#   1. finds the latest release (vX.Y.Z) and the commit it was made from;
#   2. stops if the listing already has that version (unless FORCE=1);
#   3. stops if that commit's image isn't published yet (the build takes
#      about 20 minutes; the next scheduled run picks it up);
#   4. pins docker-compose.yml to the image's multi-architecture digest and
#      sets umbrel-app.yml's version, which is what makes Umbrel show an
#      Update button.
#
# It only edits files; the workflow lints and commits them. Everything it
# reads is public, so it works without a token. When GH_TOKEN is set (the
# workflow passes the run's own token), the GitHub API calls use it, because
# unauthenticated calls from shared runners can hit GitHub's rate limit and
# fail with a 403.
#
# Environment (all optional):
#   VERSION    release version to use, e.g. 1.18.0 (default: the latest)
#   IMAGE_TAG  image tag to pin instead of tiny-host-<release commit>,
#              e.g. a rebuild of the same version
#   FORCE=1    update even if the listing already has this version
#   GH_TOKEN   token for api.github.com, to avoid its anonymous rate limit
set -euo pipefail

REPO=dsblank/gramps-connect
IMAGE=dsblank/gramps-connect
APP_DIR="$(dirname "$0")/../gramps-connect"
COMPOSE="$APP_DIR/docker-compose.yml"
MANIFEST="$APP_DIR/umbrel-app.yml"

# The token goes only to api.github.com, never to ghcr.io.
api() {
    local auth=()
    [ -n "${GH_TOKEN:-}" ] && auth=(-H "Authorization: Bearer $GH_TOKEN")
    curl -fsSL -H "Accept: application/vnd.github+json" "${auth[@]}" \
        "https://api.github.com/repos/$REPO/$1"
}
json() { python3 -c "import json,sys; print(json.load(sys.stdin)$1)"; }

if [ -z "${VERSION:-}" ]; then
    tag=$(api releases/latest | json "['tag_name']")
    VERSION="${tag#v}"
fi
current=$(sed -n 's/^version: *"\{0,1\}\([^"]*\)"\{0,1\}$/\1/p' "$MANIFEST")
echo "Release: $VERSION; listing has: $current"

if [ "$VERSION" = "$current" ] && [ "${FORCE:-}" != 1 ]; then
    echo "Listing is up to date."
    exit 0
fi

if [ -z "${IMAGE_TAG:-}" ]; then
    sha=$(api "commits/v$VERSION" 2>/dev/null | json "['sha']" 2>/dev/null) ||
        { echo "$REPO has no tag v$VERSION." >&2; exit 1; }
    IMAGE_TAG="tiny-host-$sha"
fi
echo "Looking for $IMAGE:$IMAGE_TAG"

token=$(curl -fsSL "https://ghcr.io/token?scope=repository:$IMAGE:pull" | json "['token']")
digest=$(curl -sSI -H "Authorization: Bearer $token" \
    -H "Accept: application/vnd.oci.image.index.v1+json" \
    "https://ghcr.io/v2/$IMAGE/manifests/$IMAGE_TAG" |
    tr -d '\r' | awk 'tolower($1) == "docker-content-digest:" {print $2}')
if [ -z "$digest" ]; then
    echo "The image isn't published yet; trying again on the next run."
    exit 0
fi

# Both architectures Umbrel runs on must be in it.
arches=$(curl -fsSL -H "Authorization: Bearer $token" \
    -H "Accept: application/vnd.oci.image.index.v1+json" \
    "https://ghcr.io/v2/$IMAGE/manifests/$digest" |
    python3 -c "import json,sys; print(' '.join(sorted(m['platform']['architecture'] for m in json.load(sys.stdin)['manifests'] if m['platform']['os'] == 'linux')))")
if [ "$arches" != "amd64 arm64" ]; then
    echo "The image has architectures '$arches', not 'amd64 arm64'; not using it." >&2
    exit 1
fi

image="ghcr.io/$IMAGE:tiny-host-$VERSION@$digest"
sed -i "s|^\( *image: \)ghcr.io/$IMAGE:tiny-host-[^ ]*$|\1$image|" "$COMPOSE"
grep -q "image: $image$" "$COMPOSE" || { echo "Couldn't update the image in $COMPOSE" >&2; exit 1; }

sed -i "s|^version: .*|version: \"$VERSION\"|" "$MANIFEST"
notes="See what's new in this version: https://github.com/$REPO/releases/tag/v$VERSION"
sed -i "s|^releaseNotes: .*|releaseNotes: \"$notes\"|" "$MANIFEST"

echo "Listing now: version $VERSION, $image"
if [ -n "${GITHUB_OUTPUT:-}" ]; then
    echo "version=$VERSION" >> "$GITHUB_OUTPUT"
fi
