#!/bin/bash

echo -e "\n>>>>> This program optimizes images for the web by resizing, compressing, and stripping metadata. <<<<<\n"

# List all images with basic info (filename, format, dimensions)
echo -e "\nDetected images:\n"
i=1
for img in ./*
do
    echo -e -n "$i:  "
    magick identify -format "%f %m %wx%h\n" "$img"
    ((i++))
done

echo -e "\n\n"

# Default values
width=1600
height=1600
quality=80
ext=webp

# SIZE
read -r -p $'1) SIZE: Default is 1600x1600px (WxH).\n>> Press Enter to accept or any key to change.\n' ans

    if [[ -n "${ans// }" ]]
        then
            read -r -p $'Enter width (px):\t' width
            if (( ! width ))
                then 
                    until ((width))
                        do
                            read -r -p $'Width must be numeric:\t' width
                        done
            fi

            read -r -p $'Enter height (px):\t' height
            if (( ! height ))
                then 
                    until ((height))
                        do
                            read -r -p $'Height must be numeric:\t' height
                        done
            fi
    fi

# QUALITY
read -r -p $'\n2) QUALITY: Default is 80%.\n>> Press Enter to accept or any key to change.\n' ans

    if [[ -n "${ans// }" ]]
        then
            read -r -p $'Enter quality %:\t' quality
            if (( ! quality ))
                then
                    until ((quality))
                        do
                            read -r -p $'Quality must be numeric:\t' quality
                        done
            fi
    fi     

# FORMAT
read -r -p $'\n3) FORMAT: Default is .webp\n>> Press Enter to accept or any key to change.\n' ans

    if [[ -n "${ans// }" ]]
        then
            read -r -p $'Enter the extension (jpg, png, webp, etc.):\t' ext

    fi

# APPLY TO
read -r -p $'\n4) APPLY TO: Enter the file format(s) to process or press Enter to apply to all:\t' apply
if [[ -z "${apply// }" ]]
    then
        apply=*
fi

# Processing
echo -e "\nProcessing images..."
for img in ./*.${apply}
    do
        magick "$img" -resize "${width}x${height}" -quality "${quality}" -strip "${img%.*}.$ext"
    done

echo -e "\nDone"
