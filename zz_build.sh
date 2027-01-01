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
# make V=$MAKE_V -j$(nproc) || {
#     echo "make failed";
#     if [ "$MAKE_V" -eq 0 ]; then
#         echo "Retrying with make V=s -j1";
#         make V=s -j1 || { echo "Retry failed"; exit 1; }
#     else
#         exit 1;
#     fi
# }

make V=s -j1 || { echo "Retry failed"; exit 1; }

# ===== 编译成功后，移动产物 =====
cd ..

SRC="immortalwrt/bin/targets/mediatek/filogic"
DST="filogic-hiveton_h5000m"

if [ ! -d "$SRC" ] || [ -z "$(ls -A "$SRC" 2>/dev/null)" ]; then
    echo "⚠️ 源目录为空或不存在，跳过移动: $SRC"
    exit 1
fi

mkdir -p "$DST"
rm -rf "$DST/packages"
mv "$SRC"/* "$DST"/
echo "✅ 产物已移动到 $DST"
