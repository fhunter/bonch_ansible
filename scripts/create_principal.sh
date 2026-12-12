#!/bin/bash
HOST=$(hostname|awk -F. '{print $1}')
PRINCIPAL="automator"
case "$HOST" in
    "srv-1") PRINCIPAL="automator1" ;;
    "srv-2") PRINCIPAL="automator2" ;;
esac
EXPIRE=""
case "$1" in
    "students") EXPIRE="-expire +5y" ;;
esac
kadmin -p ${PRINCIPAL}/admin -k -t /etc/krb5.keytab << EOF
addprinc -policy "$1" $EXPIRE -randkey "$2"
EOF
