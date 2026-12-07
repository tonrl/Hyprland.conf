#!/usr/bin/env bash
icon_base="/usr/share/icons/Papirus-Dark/"
icon_err="$icon_base/32x32/categories/system-error.svg" 
icon_book="$icon_base/48x48/apps/keditbookmarks.svg"
expire_time=1000


bookmark="$(wl-paste)"
file="$HOME/.local/share/bookmarks/bookmark.txt"

if [[ ! "$bookmark" =~ ^https?:// ]]; then
        icon=$icon_err
        title="Invalid URL"
        contents="The clipboard does not contain a valid http/https link."

elif grep -q "^$bookmark$" "$file"; then
        icon=$icon_err
        title="Oops"
        contents="Already bookmarked"
else
        icon=$icon_book
        title="Bookmark added!"
        contents="$bookmark is now saved to the file."
        echo "$bookmark" >> "$file"
fi

notify-send -i $icon -u low -t $expire_time "$title" "$contents"

