#!/bin/bash
set -ex

# FPP install hooks already run as root, so no sudo here.
apt-get update && apt-get install -y python3-requests python3-crontab python3-mutagen;
