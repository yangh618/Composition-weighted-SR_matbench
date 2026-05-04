#!/bin/bash

usage (){
    echo "Usage:"
    echo "$1 [pull | push]";
    exit;
}

# no "/" at the end
dest="hy-t@172.18.100.11:/home/hy-t/Git/Composition-weighted-SR_matbench"

#echo $#
if [ $# == 0 ]
then
    usage $0
fi

key=$1

if [  $key == "pull" ]
then
    # dry run
    rsync -nrv "ssh"  $dest/ .
    
    read -p "Continue (y/N)? " confirm
    if [ "$confirm" == "y" ]; then
	echo "Updating..."
	rsync -av -e "ssh" $dest/ .
    fi
fi


if [  $key == "push" ]
then
    # dry run
    rsync -nrv "ssh"  ./ $dest

    read -p "Continue (y/N)? " confirm
    if [ "$confirm" == "y" ]; then
	echo "Updating..."
	rsync -av -e "ssh" ./ $dest
    fi
fi
