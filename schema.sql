-- Tables for CV Review System. server.js runs this file when it starts.
CREATE TABLE IF NOT EXISTS draft (
  id         INTEGER PRIMARY KEY CHECK (id = 1),
  cv         TEXT NOT NULL,
  job_advert TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS versions (
  id    TEXT PRIMARY KEY,
  day   TEXT NOT NULL,
  time  TEXT NOT NULL,
  score INTEGER NOT NULL CHECK (score BETWEEN 0 AND 100),
  cv    TEXT NOT NULL
);
