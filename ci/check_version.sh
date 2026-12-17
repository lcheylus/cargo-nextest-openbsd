#!/usr/bin/env bash
# Shell script to check if a version (given as input) is a valid tag
# cargo-nextest-X.Y.Z for https://github.com/nextest-rs/nextest project

set -eu

if [ "$#" -lt 1 ]; then
	echo "ERROR: no version defined as input"
	exit 1
fi

VERSION="$1"

if [[ ! "${VERSION}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
	echo "::error::'${VERSION}' is not a valid format X.Y.Z (int) for version."
	exit 1
else
	# Get tags from cargo-nextest repository
	TAGS=$(git ls-remote --tags --refs https://github.com/nextest-rs/nextest/ |
		sed -n 's|.*refs/tags/cargo-nextest-||p' |
		grep -E '^[0-9]+\.[0-9]+\.[0-9]+$')

	# Check if version is a valid tag for cargo-nextest repository
	if printf '%s\n' "${TAGS}" | grep -Fxq "${VERSION}"; then
		echo "::notice::Build cargo-nextest version ${VERSION} for OpenBSD"
	else
		echo "::error::'cargo-nextest-${VERSION}' is not a valid tag in cargo-nextest repository (https://github.com/nextest-rs/nextest/tags)"
		exit 1
	fi
fi
