#!/bin/sh
set -eu
echo "Starting ILBA Postfix SMTP Relay"
postfix check
exec postfix start-fg
