#!/bin/bash

find -type f -iname "*\.gpx" | while read -r file; do
    echo "$file"
    if xmllint --format --noblanks "$file" > tmp.xml ; then
	cp tmp.xml "$file"
    else
	echo "Fichero con error"
    fi
done

rm tmp.xml 2>/dev/null

exit
