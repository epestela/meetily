-- Migration: model name + API key for the remote (OpenAI-compatible) Whisper provider
-- The server base URL keeps living in transcript_settings.model for this provider.

ALTER TABLE transcript_settings ADD COLUMN remoteWhisperModel TEXT;
ALTER TABLE transcript_settings ADD COLUMN remoteWhisperApiKey TEXT;
