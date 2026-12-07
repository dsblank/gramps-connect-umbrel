# Gramps Connect for Umbrel

<p>
  <a href="https://github.com/sponsors/dsblank"><img alt="Sponsor on GitHub" src="https://img.shields.io/badge/Sponsor-db61a2?style=for-the-badge&logo=githubsponsors&logoColor=white"></a>
  <a href="https://ko-fi.com/dsblank"><img alt="Support on Ko-fi" src="https://img.shields.io/badge/Ko--fi-FF5E5B?style=for-the-badge&logo=ko-fi&logoColor=white"></a>
</p>

Your Gramps family tree in the browser, shared with your family, running on
your own [Umbrel](https://umbrel.com) at home.

[Gramps Connect](https://github.com/dsblank/gramps-connect) is built on
[Gramps](https://gramps-project.org/), the free genealogy program. Import a
GEDCOM or Gramps file (or start from scratch), then invite relatives to view,
add photos and stories, and fix dates, each with their own account. Not sure
yet? [Watch the tour](https://dsblank.github.io/gramps-connect/tour/) first.

This repository is a
[community app store](https://github.com/getumbrel/umbrel-community-app-store)
with that one app in it.

## What you need

- **An Umbrel running umbrelOS**: an Umbrel Home, or umbrelOS on a
  Raspberry Pi 4 or 5 or a regular x86_64 PC.
- **About 1 GB of free memory** while importing a large tree. Day to day it
  needs much less.
- **About 1 GB of free disk space** for the app, plus room for your trees
  and photos.
- **A family tree file** if you have one: GEDCOM (`.ged`, which almost every
  genealogy program and website can export) or Gramps XML (`.gramps`).

## Install it

1. In umbrelOS, open the **App Store**.
2. Open the **⋯** menu at the top right and choose **Community App Stores**.
3. Paste this address and click **Add**:

   ```
   https://github.com/dsblank/gramps-connect-umbrel
   ```

4. Open **Gramps Connect** from the new store and click **Install**.

## First steps

1. **Open the app** from your Umbrel home screen. The first time, it asks
   you to **create the administrator account**. Pick a strong password: this
   account can do everything.
2. **Create a tree.** Your Home page has a **Create a family tree…** button.
   Click **New…**, give the tree a name, click **Create**, then **Select
   Family Tree** to open it.
3. **Bring in your data** (optional). **Family Trees → Import** takes a
   GEDCOM or Gramps file. It shows what's in the file before anything is
   added. A big tree can take a few minutes; a progress bar shows how far
   along it is.
4. **Invite your family.** Open your user menu, then **Administration →
   Users**, and add an account for each relative. Choose a role for each:
   from viewing only, up to editing.

## Letting relatives in

Relatives need two things to reach the app:

- **A way to reach your Umbrel.** At home, on the same network, they can
  open `http://umbrel.local:3610`. From elsewhere, they need a way into
  your network, such as Umbrel's Tailscale app.
- **No Umbrel password.** By default Umbrel asks for *its own* login before
  showing any app, and you don't want to hand that out. In umbrelOS,
  right-click the Gramps Connect icon, open its settings, and turn off
  **Require Umbrel login**. After that, relatives sign in with just their
  Gramps Connect account.

## Keeping your tree safe

Your trees, photos and accounts are stored in the app's own data folder on
the Umbrel. Uninstalling the app deletes them, so make a copy now and then:

- **Family Trees → Make Backup…** saves the whole tree as a `.gramps` file
  you can download, and that desktop Gramps can open too.
- Photos and documents are saved separately: the Make Backup dialog has a
  **Download media** button for them.

Edits made in the app can also be undone from the tree's history, so a
mistake by you or a relative doesn't need a backup to fix.

## Updates

When a new version of Gramps Connect comes out, Umbrel offers it as an
update, like any other app. Your trees and accounts stay as they are.

## Help

- [Gramps Connect wiki](https://github.com/dsblank/gramps-connect/wiki):
  how everything works
- [Gramps Connect forum](https://gramps.discourse.group/c/gramps-connect/35):
  questions and ideas
- [Issues](https://github.com/dsblank/gramps-connect/issues): something
  broken

## For maintainers

New Gramps Connect releases are listed here automatically. A workflow
(`.github/workflows/update-listing.yml`) checks every three hours: once a
release's image is published, it points the listing at that image and
updates its version, after checking it with Umbrel's own linter. Umbrel
then offers the new version as an update.
