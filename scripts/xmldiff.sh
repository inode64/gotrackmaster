#!/bin/bash

#Quitar cosas inutiles
#sed -i -e '/wpt /d' -e '/<ele>/d' -e '/<trkpt /d' -e '/<time>/d' -e '/<speed>/d' -e '/<\/gpx>/d' -e '/<hdop>/d' *.gpx

find -type f -iname "*\.gpx" | while read -r file; do
    name="$(basename "${file}" .gpx)"
    test="${name}.gpxtest.gpx"
    if [[ ! -e "${test}" ]]; then
	continue
    fi
    echo "$file"

    diff -ruN10 "${file}" "${test}" >"$name.diff"
done
