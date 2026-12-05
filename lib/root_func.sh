#!/bin/sh
. /XXI/lib/common_func.sh

log() {
  require_root
  echo "$(date): $1" >> /XXI/log/system_log 
}