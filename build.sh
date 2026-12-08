
#!/bin/bash

if [ "$1" = "--build" ]; then
	lb config --mode ubuntu --distribution resolute --architectures amd64 --binary-images iso-hybrid --archive-areas "main restricted universe multiverse" --parent-mirror-bootstrap http://archive.ubuntu.com/ubuntu --parent-mirror-chroot http://archive.ubuntu.com/ubuntu --parent-mirror-chroot-security http://security.ubuntu.com/ubuntu --parent-mirror-binary http://archive.ubuntu.com/ubuntu --parent-mirror-binary-security http://security.ubuntu.com/ubuntu
	sudo lb build
elif [ "$1" = "--clean-build" ]; then
	sudo lb clean --purge
	lb config --mode ubuntu --distribution resolute --architectures amd64 --binary-images iso-hybrid --archive-areas "main restricted universe multiverse" --parent-mirror-bootstrap http://archive.ubuntu.com/ubuntu --parent-mirror-chroot http://archive.ubuntu.com/ubuntu --parent-mirror-chroot-security http://security.ubuntu.com/ubuntu --parent-mirror-binary http://archive.ubuntu.com/ubuntu --parent-mirror-binary-security http://security.ubuntu.com/ubuntu
	sudo lb build
elif [ "$1" = "--config" ]; then 
	lb config --mode ubuntu --distribution resolute --architectures amd64 --binary-images iso-hybrid --archive-areas "main restricted universe multiverse" --parent-mirror-bootstrap http://archive.ubuntu.com/ubuntu --parent-mirror-chroot http://archive.ubuntu.com/ubuntu --parent-mirror-chroot-security http://security.ubuntu.com/ubuntu --parent-mirror-binary http://archive.ubuntu.com/ubuntu --parent-mirror-binary-security http://security.ubuntu.com/ubuntu
elif [ "$1" = "--b-clean" ]; then 
	sudo lb clean
fi
