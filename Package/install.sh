#!/bin/sh

. /XXI/lib/root_func.sh
. /XXI/lib/common_func.sh

require_root

log "install.sh has been called to install with the input of $1"

# Check if we have 1 arg, if not, fail. 
if [ "$#" -ne 1 ]; then
    fail "install.sh needs 1 arg to know what to install. You have entered too many or too few."
fi

program=$1

# --login breaks this due to the user xxi not having a home dir. You can make /home/xxi/ if you want to still use --login.
if su xxi -c "/bin/sh /XXI/lib/sub_install_script.sh $program"; then
    log "Installation of $program completed successfully"
    . /XXI/Repo/$program.xxi
    install || fail "install function of $program failed"
    xxi
    echo "Install of $program done"
else
    status=$?
    fail "Installation failed (exit status $status)"
fi