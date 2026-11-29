#!/bin/sh
set -e

 echo "Setting logs permissions..."
 chown -R nginx: /app/storage/logs/

 USER_EXISTS=$(php artisan tinker --no-ansi --execute='echo \Pterodactyl\Models\User::where("email", "'"$ADMIN_EMAIL"'")->exists() ? "1" : "0";')

 if [ "$USER_EXISTS" = "0" ]; then
   echo "Admin User does not exist, creating user now."
   php artisan p:user:make --no-interaction \
     --admin=1 \
     --email="$ADMIN_EMAIL" \
     --username="$ADMIN_USERNAME" \
     --name-first="$ADMIN_FIRSTNAME" \
     --name-last="$ADMIN_LASTNAME" \
     --password="$ADMIN_PASSWORD"
   echo "Admin user created successfully!"
 else
   echo "Admin User already exists, skipping creation."
 fi

 exec supervisord --nodaemon
