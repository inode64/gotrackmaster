#!/bin/bash

tmp=$(mktemp /tmp/$name.XXXXXX)

find -type f -iname "*\.gpx" | while read -r file; do
    xmllint --noout "$file" &>${tmp}

    if [[ -s "${tmp}" ]] ; then
	echo "*** ${file}: Fichero con error"
    fi
done

rm ${tmp}
