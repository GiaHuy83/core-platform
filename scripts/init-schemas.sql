-- ============================================================================
-- Core Platform — Idempotent Supabase Multi-Schema Bootstrap
-- ============================================================================
-- All microservices share a single Supabase PostgreSQL database (`postgres`)
-- while keeping complete logical & security isolation via dedicated schemas
-- and Row Level Security (RLS).
-- Run once via Supabase SQL Editor or `psql "$DIRECT_URL" -f scripts/init-schemas.sql`.
-- ============================================================================

-- Required extensions for RAG (pgvector) and Unified Search (unaccent + pg_trgm)
CREATE EXTENSION IF NOT EXISTS vector   WITH SCHEMA extensions;
CREATE EXTENSION IF NOT EXISTS unaccent WITH SCHEMA extensions;
CREATE EXTENSION IF NOT EXISTS pg_trgm  WITH SCHEMA extensions;

-- Isolated per-service schemas
CREATE SCHEMA IF NOT EXISTS svc_auth;
CREATE SCHEMA IF NOT EXISTS svc_payment;
CREATE SCHEMA IF NOT EXISTS svc_notification;
CREATE SCHEMA IF NOT EXISTS svc_file;
CREATE SCHEMA IF NOT EXISTS svc_chatbot;
CREATE SCHEMA IF NOT EXISTS svc_control_plane;

-- Block accidental exposure via Supabase PostgREST Data API (`anon` / `authenticated`)
REVOKE ALL ON SCHEMA svc_auth          FROM PUBLIC;
REVOKE ALL ON SCHEMA svc_payment       FROM PUBLIC;
REVOKE ALL ON SCHEMA svc_notification  FROM PUBLIC;
REVOKE ALL ON SCHEMA svc_file          FROM PUBLIC;
REVOKE ALL ON SCHEMA svc_chatbot       FROM PUBLIC;
REVOKE ALL ON SCHEMA svc_control_plane FROM PUBLIC;
