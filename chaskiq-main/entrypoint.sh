#!/bin/sh
set -e
rm -f /usr/src/app/tmp/pids/server.pid
echo "Running database migrations..."
bundle exec rails db:prepare
echo "Finished running database migrations."
echo "Running packages update..."
bundle exec rails packages:update
echo "Finished packages update."
if [ ! -f /data/storage/admin_generated ]; then
    echo "/data/storage/admin_generated not found, executing admin generation.."
    bundle exec rake admin_generator
    touch /data/storage/admin_generated
    echo "Admin generation finished !"
fi
exec bundle exec rails s -b 0.0.0.0 -p 3000
