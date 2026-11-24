-- Migration: remember the remote Whisper server URL separately.
-- transcript_settings.model still holds the active URL while remoteWhisper is the provider
-- (engine contract), but picking another provider overwrites it. This column keeps the URL
-- so it can be restored when the user switches back to remote.

ALTER TABLE transcript_settings ADD COLUMN remoteWhisperUrl TEXT;

-- Backfill for users who already configured a remote server.
UPDATE transcript_settings SET remoteWhisperUrl = model WHERE provider = 'remoteWhisper' AND model <> '';
