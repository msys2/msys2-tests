#!/bin/bash

set -e

if [[ "$MSYSTEM" == "MINGW32" ]]; then
    echo "skipped on $MSYSTEM"
    exit 0;
fi

./setup.py build_rust --inplace
python -m setuptools_rust_test
