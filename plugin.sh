#!/bin/bash
set -x 

git config --global --add safe.directory .

export 



commitlint -g /etc/commitlint.config.mjs -V -l