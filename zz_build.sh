#!/bin/bash
cd immortalwrt

year=$(date +%y)
month=$(date +%-m)
day=$(date +%-d)
hour=$(date +%-H)
zz_build_date=$(date "+%Y-%m-%d %H:%M:%S %z")
zz_build_uuid=$(date +%Y%m%d%H%M)

echo "zz_build_date=${zz_build_date}"
echo "zz_build_uuid=${zz_build_uuid}"

make download -j8

MAKE_V=${1:-0}
echo "make immortalwrt"
make V=$MAKE_V -j$(nproc) || {
    echo "make failed";
    if [ "$MAKE_V" -eq 0 ]; then
        echo "Retrying with make V=s -j1";
        make V=s -j1 || { echo "Retry failed"; exit 1; }
    else
        exit 1;
    fi
}
