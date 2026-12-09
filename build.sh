#!/bin/bash
# 
# Author  : Gaston Gonzalez
# Date    : 9 December 2026
# Purpose : Build script
set -e

[[ ! -d .venv ]] && python3 -m venv .venv

source .venv/bin/activate

python3 -m pip install -r requirements.txt

rm -rf build dist

npm run dist
