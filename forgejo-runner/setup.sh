#!/usr/bin/env bash

set -e

mkdir -p data/.cache

chown -R 1000:1000 data
chmod 775 data/.cache
chmod g+s data/.cache
