#!/bin/bash

# Build containers
cd .. || exit 1

# Only the images the dev_utils compose files use. build-all would also build
# sftp-inbox, whose Maven downloads are often rate limited on CI runners.
make build-postgresql build-sda build-sda-download
