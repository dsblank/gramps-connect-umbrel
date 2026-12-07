# Gramps Connect for Umbrel

<p>
  <a href="https://github.com/sponsors/dsblank"><img alt="Sponsor on GitHub" src="https://img.shields.io/badge/Sponsor-db61a2?style=for-the-badge&logo=githubsponsors&logoColor=white"></a>
  <a href="https://ko-fi.com/dsblank"><img alt="Support on Ko-fi" src="https://img.shields.io/badge/Ko--fi-FF5E5B?style=for-the-badge&logo=ko-fi&logoColor=white"></a>
</p>

A [community app store](https://github.com/getumbrel/umbrel-community-app-store)
for [umbrelOS](https://umbrel.com) with one app:
[Gramps Connect](https://github.com/dsblank/gramps-connect), your Gramps family
tree in the browser, shared with your family.

## Adding it to your Umbrel

1. In umbrelOS, open the **App Store**.
2. Open the **⋯** menu and choose **Community App Stores**.
3. Paste `https://github.com/dsblank/gramps-connect-umbrel` and click **Add**.
4. Open **Gramps Connect** from the new store and click **Install**.

The first time you open it, create the administrator account. It runs on
x86_64 and 64-bit ARM (such as a Raspberry Pi 4 or 5), and needs about 1 GB of
memory while importing a large tree.

Questions and problems: the
[Gramps Connect forum](https://gramps.discourse.group/c/gramps-connect/35) or
[issues](https://github.com/dsblank/gramps-connect/issues).

## Updates

New Gramps Connect releases are listed here automatically. A workflow
(`.github/workflows/update-listing.yml`) checks every three hours: once a
release's image is published, it points the listing at that image and
updates its version, after checking it with Umbrel's own linter. Umbrel
then offers the new version as an update.
