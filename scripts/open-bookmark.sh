#!/usr/bin/env bash
icon_base="/usr/share/icons/Papirus-Dark/"
icon_err="$icon_base/32x32/categories/system-error.svg" 
icon_book="$icon_base/48x48/apps/keditbookmarks.svg"
expire_time=1000

file="$HOME/.local/share/bookmarks/bookmark.txt"

# Check if file exists and is not empty
if [[ ! -s "$file" ]]; then
    title="Bookmarks"
    contents="No bookmarks found."
    notify-send -i $icon_err -u low -t $expire_time "$title" "$contents"
    exit 1
fi

# Open rofi with the list of bookmarks, capture selection
selected_url=$(cat "$file" | rofi -dmenu -p "Bookmarks:")

# If a selection was made (user didn't press Esc), open it
if [[ -n "$selected_url" ]]; then
        url_to_open=$(echo "$selected_url" | sed -E 's/([[:space:]]+#).*//' | xargs)
        xdg-open "$url_to_open" > /dev/null 2>&1 &
fi
