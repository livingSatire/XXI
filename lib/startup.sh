#!/bin/sh

. /XXI/lib/common_func.sh
. /XXI/lib/root_func.sh

require_root
if_bash_set_posix # Set bash to posix mode if using bash
XXI_EDITION="Null" # No XXI edition yet
chown -R xxi /XXI/