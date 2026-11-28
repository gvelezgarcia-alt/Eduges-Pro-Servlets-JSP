#!/bin/sh
cd "$(dirname "$0")" || exit 1
exec java -Dfile.encoding=UTF-8 -cp 'build:lib/*' co.eduges.web.Servidor
