#!/bin/sh
# start.sh always creates admin@example.com with the password "changeme".
# Replace that password with ADMIN_PASSWORD once, while it is still the default.
(
  for i in $(seq 1 60); do
    sleep 5
    result=$(php /var/www/html/artisan tinker --no-ansi --execute='$u = Inovector\MixpostAuth\MixpostAuth::getUserClass()::where("email", "admin@example.com")->first(); if (! $u) { echo "wait"; } elseif (Illuminate\Support\Facades\Hash::check("changeme", $u->password)) { $u->password = bcrypt(getenv("ADMIN_PASSWORD")); $u->save(); echo "done"; } else { echo "done"; }' 2>/dev/null)
    [ "$result" = "done" ] && break
  done
) &
exec /usr/local/bin/start.sh
