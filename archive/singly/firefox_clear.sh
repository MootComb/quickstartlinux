# Top-level profile DBs (cookies, logins)
rm -f cookies.sqlite cookies.sqlite-wal cookies.sqlite-shm logins.db logins.db-wal logins.db-shm

cd firefox

# Caches and crash dumps
rm -rf "Crash Reports" "Pending Pings" minidumps

# Sync and session logs
rm -rf jywwahqb.default-release/weave
rm -rf jywwahqb.default-release/sessionstore-logs

# Telemetry
rm -rf jywwahqb.default-release/datareporting

# Bookmark backups
rm -rf jywwahqb.default-release/bookmarkbackups

# Security reports (regenerated)
rm -rf jywwahqb.default-release/security_state

# Geolocation cache, bounce tracking, breach alerts
rm -f jywwahqb.default-release/networkGeolocationCache.json
rm -f jywwahqb.default-release/bounce-tracking-protection.sqlite
rm -f jywwahqb.default-release/breach-alerts.db
rm -f jywwahqb.default-release/protections.sqlite

# Temporary files
rm -f jywwahqb.default-release/enumerate_devices.txt
rm -f jywwahqb.default-release/serviceworker.txt
rm -f jywwahqb.default-release/broadcast-listeners.json
rm -f jywwahqb.default-release/notificationstore.json
rm -f jywwahqb.default-release/sessionCheckpoints.json

# WAL/SHM/journal files (recreated on launch)
find jywwahqb.default-release -name "*-wal" -delete
find jywwahqb.default-release -name "*-shm" -delete
find jywwahqb.default-release -name "*.sqlite-journal" -delete

# Profile lock
rm -f jywwahqb.default-release/lock

# New tab data, chat-store, and other built-in data
rm -f jywwahqb.default-release/chat-store.sqlite*
rm -f jywwahqb.default-release/autofill.db
rm -f jywwahqb.default-release/domain_to_categories.sqlite*
rm -f jywwahqb.default-release/webappsstore.sqlite*

# Logs/data not needed for migration
rm -f jywwahqb.default-release/compatibility.ini
rm -f jywwahqb.default-release/ExperimentStoreData.json
rm -rf "Profile Groups"

# Login cache (optional, if not migrating passwords)
rm -f jywwahqb.default-release/logins.db
rm -f jywwahqb.default-release/key4.db
rm -f jywwahqb.default-release/cert9.db

# TLS/security state (regenerated)
rm -f jywwahqb.default-release/SiteSecurityServiceState.bin
rm -f jywwahqb.default-release/AlternateServices.bin
