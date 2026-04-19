#!/bin/bash -ux

PASS_MAX_DAYS=90
PASS_MIN_LEN=12

sed -i \
  -e "s/^\(# *\)\?\(minlen\s*=\s*\).*/minlen = ${PASS_MIN_LEN}/" \
  -e 's/^\(# *\)\?\(lcredit\s*=\s*\).*$/lcredit = -1/' \
  -e 's/^\(# *\)\?\(ucredit\s*=\s*\).*$/ucredit = -1/' \
  -e 's/^\(# *\)\?\(dcredit\s*=\s*\).*$/dcredit = -1/' \
  /etc/security/pwquality.conf

sed -i "s/^\(PASS_MAX_DAYS\s*\).*/\1${PASS_MAX_DAYS}/" /etc/login.defs

awk -F: '$2 != "*" && $2 != "!!" {print $1}' /etc/shadow | \
  xargs -I{} chage -M "${PASS_MAX_DAYS}" {}
