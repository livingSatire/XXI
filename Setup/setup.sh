#!/bin/sh

. /XXI/lib/common_func.sh
. /XXI/lib/root_func.sh

log "setup script started"
xxi
greet
echo
echo "SYSTEM INFO"
print_system_info

echo "Setting up XXI system folders."
mkdir /XXI/ && echo "/xxi/ created"
mkdir /XXI/build && echo "/xxi/build created"
mkdir /XXI/log/ && echo "/xxi/log created"
mkdir /var/xxi/ && echo "/var/xxi created"

echo "Setting up XXI user."
userdel xxi > /dev/null # When running on a mashine with a preexisting xxi user, you must first remove it.
if command -v useradd >/dev/null 2>&1; then
    useradd -M -s /bin/sh xxi
else
    adduser -D -H -s /bin/sh xxi
fi
echo "Moving ownership of xxi files to xxi user."
chown -R xxi:xxi /XXI/
chown -R xxi:xxi /var/xxi/

echo "Switching to xxi user"
su xxi

echo "Going back to root user"
exit

echo "Script done, system setup"
