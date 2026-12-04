# Ublue Images &nbsp; [![bluebuild build badge](https://github.com/glycerine102/ublue-images/actions/workflows/build.yml/badge.svg)](https://github.com/glycerine102/ublue-images/actions/workflows/build.yml)

See the [BlueBuild docs](https://blue-build.org/how-to/setup/) for quick setup instructions for setting up your own repository based on this template.

## Installation

To rebase an existing atomic Fedora installation to the latest build:

- First rebase to the unsigned image, to get the proper signing keys and policies installed:
  ```
  rpm-ostree rebase ostree-unverified-registry:ghcr.io/glycerine102/custom-image-name:latest
  ```
- Reboot to complete the rebase:
  ```
  systemctl reboot
  ```
- Then rebase to the signed image, like so:
  ```
  sudo bootc switch --enforce-container-sigpolicy ghcr.io/glycerine102/plasma-desktop:<git-hash>-<fedora-version>
  ```
- Reboot again to complete the installation
  ```
  systemctl reboot
  ```
- View Status of the Images
  ```
  sudo bootc status
  ```

## Image Upgrades

### Minor Versions

For minor version Fedora upgrades,
it is only necessary to bump the `image-version` key in the main recipe files.

### Major Versions

When changing major versions, perfor the following steps:

- Everything from the Minor Versions list
- Also edit `alt-tags` list in recipes
- Edit `build.yml` bluebuild job so tags can be generated

## Tags

Crane is set up during CI builds to include additional tags in the resulting image.
The following tags are created:

- latest
- git_hash (dbb8adc)
- major Fedora version (45)
- date of build (20261204)

The `latest` tag will automatically point to the latest build.
That build will still always use the Fedora version specified in the recipe file,
so you won't get accidentally get updated to the next major version.

## ISO

If built on Fedora Atomic, you can generate an offline ISO with the instructions available
[here](https://blue-build.org/learn/universal-blue/#fresh-install-from-an-iso).
These ISOs cannot unfortunately be distributed on GitHub for free due to large sizes, so for public projects something else has to be used for hosting.

## Verification

These images are signed with [Sigstore](https://www.sigstore.dev/)'s [cosign](https://github.com/sigstore/cosign).
You can verify the signature by downloading the `cosign.pub` file from this repo and running the following command:

```bash
cosign verify --key cosign.pub ghcr.io/glycerine102/custom-image-name
```
