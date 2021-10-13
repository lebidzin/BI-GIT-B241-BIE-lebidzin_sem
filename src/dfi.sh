ls -la $1

if [ $? -ne 0 ]
then
  exit
fi

filetype=`file -b $1`
printf "Type:\t%s\n" "$filetype"
