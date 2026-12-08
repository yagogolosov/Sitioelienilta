PRAGMA foreign_keys = ON;

CREATE TABLE reservations (
  id INTEGER PRIMARY KEY,
  starts_on TEXT NOT NULL CHECK(date(starts_on, '+0 days') IS starts_on),
  ends_on TEXT NOT NULL CHECK(date(ends_on, '+0 days') IS ends_on AND ends_on >= starts_on),
  kind TEXT NOT NULL CHECK(kind IN ('bloqueio','hospedagem','day_use','evento')),
  status TEXT NOT NULL DEFAULT 'confirmada' CHECK(status IN ('confirmada','cancelada')),
  customer_name TEXT,
  total_cents INTEGER CHECK(total_cents >= 0)
);
CREATE INDEX reservation_dates ON reservations(status, starts_on, ends_on);

CREATE TRIGGER reservation_overlap_insert BEFORE INSERT ON reservations
WHEN NEW.status = 'confirmada' AND EXISTS (
  SELECT 1 FROM reservations WHERE status='confirmada' AND starts_on<=NEW.ends_on AND ends_on>=NEW.starts_on
) BEGIN SELECT RAISE(ABORT,'Período ocupado'); END;

CREATE TRIGGER reservation_overlap_update BEFORE UPDATE ON reservations
WHEN NEW.status = 'confirmada' AND EXISTS (
  SELECT 1 FROM reservations WHERE id<>OLD.id AND status='confirmada' AND starts_on<=NEW.ends_on AND ends_on>=NEW.starts_on
) BEGIN SELECT RAISE(ABORT,'Período ocupado'); END;

CREATE TABLE payments (
  id INTEGER PRIMARY KEY,
  reservation_id INTEGER NOT NULL REFERENCES reservations(id),
  amount_cents INTEGER NOT NULL CHECK(amount_cents>0),
  operation TEXT NOT NULL CHECK(operation IN ('recebimento','estorno')),
  recorded_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  reference TEXT UNIQUE NOT NULL
);

CREATE TABLE contracts (
  id INTEGER PRIMARY KEY,
  reservation_id INTEGER NOT NULL REFERENCES reservations(id),
  version INTEGER NOT NULL CHECK(version > 0),
  template_version TEXT NOT NULL,
  document_key TEXT NOT NULL UNIQUE,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(reservation_id,version)
);

CREATE TABLE calendar_settings (
  id INTEGER PRIMARY KEY CHECK(id=1),
  coverage_end TEXT NOT NULL CHECK(date(coverage_end,'+0 days') IS coverage_end)
);
