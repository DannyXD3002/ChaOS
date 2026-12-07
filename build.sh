#!/bin/bash

if [ "$1" = "--build" ]; then
	lb config --mode ubuntu --distribution resolute --architectures amd64 --binary-images iso-hybrid --archive-areas "main restricted universe multiverse"
	sudo lb build
elif [ "$1" = "--clean-build" ]; then
	sudo lb clean --purge
	lb config --mode ubuntu --distribution resolute --architectures amd64 --binary-images iso-hybrid --archive-areas "main restricted universe multiverse"
	sudo lb build
elif [ "$1" = "--config" ]; then 
	sudo lb config --mode ubuntu --distribution resolute --architectures amd64 --binary-images iso-hybrid --archive-areas "main restricted universe multiverse"
elif [ "$1" = "--b-clean" ]; then 
	sudo lb clean
fi
