ls -la "$1" || exit

filetype=$(file -b "$1")
printf "Type:\t%s\n" "$filetype"
