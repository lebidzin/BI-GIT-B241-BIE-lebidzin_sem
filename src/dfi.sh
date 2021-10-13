ls -la "$1" || exit

filetype=$(file -b "$1")
printf "Type:\t%s\n" "$filetype"

if command -v exiftool &>/dev/null; then
  out=$(exiftool "$1")
  if [[ $? -eq 0 ]]; then
    echo "$out"
  fi
fi
