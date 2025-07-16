#!/bin/bash

# FUNCTIONS

# Check if /etc/hosts file is empty 
etc_hosts_empty(){
  echo "Check #1: /etc/hosts file empty"
  if [[ ! -s $BUNDLE/systeminfo/etchosts ]]; then
    echo "The /etc/hosts file is either empty or has not been provided"
  fi
}


# Check if the number of arguments is one
if [ "$#" -ne 1 ]; then
    echo "You must provide the log bundle directory (decompressed bundle) as the only argument for the script. E.g.: bash log-collector-checker.sh ./sample-log-bundle"
    exit 1
fi

# Check if the first argument is a directory
if [ ! -d "$1" ]; then	
    echo "The argument provided is not a directory"
fi

#VARIABLES

INPUT_BUNDLE="$1"

# Remove the trailing slash to standardize routes to directories
if [[ "$INPUT_BUNDLE" == */ ]]; then
  BUNDLE="${INPUT_BUNDLE%/}"
else
  BUNDLE=$INPUT_BUNDLE
fi

#Function calls
etc_hosts_empty
