# Build of cargo-nextest on OpenBSD-stable version

[cargo-nextest](https://github.com/nextest-rs/nextest) is a next-generation test runner for Rust.

Build of this tool on OpenBSD-stable (**current version = 8.0**) and publication
of a release synced with official release of cargo-nextest.

## Why

For some Rust projects, regression tests are runned with `cargo-nextest` instead
of `cargo test`. For example, the [uutils/coreutils](https://github.com/uutils/coreutils) project uses
cargo-nextest to run their tests in GitHub workflows.

cargo-nextest releases are not available on OpenBSD (see
https://nexte.st/book/pre-built-binaries.html) and this tool is neither
available in OpenBSD-stable ports tree.

As a temporary solution, this repository allows to build cargo-nextest on
OpenBSD-stable version and publish "official" releases synced with cargo-nextest
releases.

## How

Install requirements to run build script:

  * Bash shell
  * Curl to download sources
  * Rust compiler (with cargo) : version 1.99.1 on OpenBSD 8.0
  * [zstd](https://facebook.github.io/zstd/) library

```shell
$ pkg_add -v bash curl rust zstd
```

Build `cargo-nextest` for an official release (`NEXTEST_VERSION`) on
OpenBSD-stable (current version = 8.0) with `build.sh` script:

```shell
$ ./build.sh <NEXTEST_VERSION>
```

By default, build is done in `/tmp/cargo-nextest-build-<NEXTEST_VERSION>`
directory (variable `WRKDIR` defined in `build.sh`).

## How to publish a new release

When a new release of cargo-nextest is published:

1. For a new release, check version for `openssl-sys` and `zstd-sys` crate in
   `Cargo.lock` file. If needed, updated them in `build.sh` script.
2. (Optional) Run `build.sh` on a local OpenBSD-stable host to check if the
   build is OK for this new version.
3. Run **Manual Build** workflow (`.github/workflows/build.yml`) with the new
   version as input, to check if everything is OK.
4. Create a Git tag corresponding to the new version (tag = `major.minor.patch`
   without a preceding `v`) and push it to GitHub repository (`git push --tags`)
=> the workflow **Build and publish** will run for the new release.
