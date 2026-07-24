#!/bin/sh

for file in 202?/*.md
do
    hfile=`echo $file | sed 's/\.md$/.html/'`
    echo "Converting '$file' --> '$hfile'"
    markdown $file > tmp.html
    # even with yaml disabled, pandoc doesn't render properly. 
    # pandoc $file -f markdown-yaml_metadata_block -o tmp.html
    cat notes-css.html tmp.html > $hfile
    rm tmp.html
done

