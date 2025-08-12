#!/bin/bash

git config --global --add safe.directory .

if [ -z "${PLUGIN_ACTION}" ]; then
  PLUGIN_ACTION="last-commit"
fi


PARAM=""

if [ "${PLUGIN_ACTION}" == "last-commit" ]; then
    PARAM="$PARAM -l" 
elif [ "${PLUGIN_ACTION}" == "all-commits" ]; then
    PARAM="$PARAM -t HEAD"
elif [ "${PLUGIN_ACTION}" == "branch-commits" ]; then
    PARAM="$PARAM -f origin/HEAD"
else
  echo "Unknown PLUGIN_ACTION: ${PLUGIN_ACTION}"
fi

commitlint -g /etc/commitlint.config.mjs ${PARAM}