#!/bin/sh
#
# Generate the PDF and the PNG preview of every newspaper in this folder.
#
# Requirements:
#   plutoprint   pip install plutoprint
#   pdftoppm     poppler-utils
#   magick       ImageMagick 7, or convert from ImageMagick 6

set -eu

cd "$(dirname "$0")"

for tool in plutoprint pdftoppm; do
    if ! command -v "$tool" > /dev/null; then
        echo "error: $tool is not installed" >&2
        exit 1
    fi
done

if command -v magick > /dev/null; then
    magick=magick
elif command -v convert > /dev/null; then
    magick=convert
else
    echo "error: ImageMagick is not installed" >&2
    exit 1
fi

for html in newspaper-*.html; do
    name=${html%.html}

    # The page size and margins come from the @page rule in each newspaper.
    plutoprint "$html" "$name.pdf"

    # Render the front page 340 pixels wide, keeping its shape, and add a
    # soft shadow.
    pdftoppm -png -singlefile -scale-to-x 340 -scale-to-y -1 "$name.pdf" "$name-page"
    "$magick" "$name-page.png" \
        \( +clone -background black -shadow 80x4+0+0 \) \
        +swap -background transparent -layers merge +repage \
        "$name.png"
    rm -f "$name-page.png"

    echo "$html -> $name.pdf, $name.png"
done
