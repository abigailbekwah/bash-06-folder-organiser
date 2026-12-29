#!/bin/bash
# check if the directory path is provided, if not we stay in the current directory.
if [ -z "$1" ]; then
    TARGET_DIR="."
else
    TARGET_DIR="$1"
fi

# check if the directory exist
if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: directory '$TARGET_DIR' does not exist">&2
    exit 1
fi 
# Get the full directory path
TARGET_DIR="$(cd "$TARGET_DIR" && pwd)" || exit 1

echo "Organising $TARGET_DIR..."

COUNT=0

# Check if the file is an actual regular file
for file in "$TARGET_DIR"/*; do
    if [ ! -f "$file" ]; then 
        continue
    fi 

    filename=$(basename "$file")

# Skip this script itself if it's in the same folder
if [[ "$filename" = "organise.sh" ]]; then
  continue
fi 

#Get files with extension and convert from uppercase to lowercase (making it case-insensitive like .JPG)
ext="${filename##*.}"
ext=$(echo "$ext" | tr '[:upper:]' '[:lower:]')

# Handle files with no extension (so they can be sent to the file "Other")
if [ -z "$ext" ] || [ "$ext" = "$filename" ]; then
    category="Other"
else
    # Categorize based on file extension
    case "$ext" in
        jpg|jpeg|png|gif|webp)
            category="Images"
            ;;
        pdf|doc|docx|txt|xlsx|pptx)
            category="Documents"
            ;;
        mp3|wav|m4a)
            category="Audio"
            ;;
        mp4|mkv|mov)
            category="Video"
            ;;
        zip|rar|tar|gz)
            category="Archives"
            ;;
        *)
            category="Other"
            ;;
    esac
fi
mkdir -p "$TARGET_DIR/$category"

# Never overwrites: appends (1), (2), etc. if name exists
destination="$TARGET_DIR/$category/$filename"
if [ -e "$destination" ]; then
    base_name="${filename%.*}"
    file_ext="${filename##*.}"
            
    if [ -z "$file_ext" ] || [ "$file_ext" = "$filename" ]; then
        file_ext=""
        base_name="$filename"
    fi
            
      i=1
    while [ -e "$TARGET_DIR/$category/$base_name($i)${file_ext:+.$file_ext}" ]; do
           ((i++))
    done
            
    if [ -n "$file_ext" ]; then
        destination="$TARGET_DIR/$category/$base_name($i).$file_ext"
    else
        destination="$TARGET_DIR/$category/$base_name($i)"
    fi
fi
# safe even if the file has space
mv "$file" "$destination"

#Print output showing the clean move
final_name=$(basename "$destination")
printf " %-20s → %s/%s\n" "$filename" "$category" "$final_name"
((COUNT++))

done

echo "Done: $COUNT files moved"



 

