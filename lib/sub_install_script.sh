#!/bin/sh

. /xxi/lib/root_func.sh
. /xxi/lib/common_func.sh

program=$1

echo "Installing $program"
cd /xxi/Repo/ || fail "Failed to go to Repo dir."
ls | grep "$program.xxi" > /dev/null;
if [ "$?" -eq "1" ]; then
    fail "Program $program not found in /xxi/Repo"
fi
. /xxi/Repo/$program.xxi
echo "Checking for required programs:"
check_depends
echo "Done checking. Continue? (y/n)"
read -r user_input
case $user_input in
    yes) xxi ;;
    y) xxi ;;
    no) exit 1 ;;
    n) exit 1 ;;
    *) fail "Not a vaild input" ;;
esac
echo "Fetching code for $program"
fetch_code || fail "$program .xxi fetch_code function failed"
echo "building $program"
build || fail "$program .xxi build function failed"
xxi
echo "program installed"