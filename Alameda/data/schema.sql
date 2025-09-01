PRAGMA foreign_keys = ON;

-- =========================
-- Esquema base (SQLite)
-- =========================

-- Noticias: fecha en formato DD-MM-YYYY
CREATE TABLE IF NOT EXISTS Noticias (
  Fecha   TEXT NOT NULL,
  Noticia TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_Noticias_Fecha
  ON Noticias(Fecha);

-- Calendario de actividades
CREATE TABLE IF NOT EXISTS Calendario (
  Fecha       TEXT NOT NULL, -- DD-MM-YYYY
  Titulo      TEXT NOT NULL,
  Descripcion TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_Calendario_Fecha
  ON Calendario(Fecha);

-- Inquilino
CREATE TABLE IF NOT EXISTS Inquilino (
  DPI            TEXT PRIMARY KEY CHECK (length(DPI)=13 AND DPI GLOB '[0-9]*'),
  PrimerNombre   TEXT NOT NULL,
  PrimerApellido TEXT NOT NULL,
  FechaNacimiento TEXT NOT NULL, -- DD-MM-YYYY
  NumeroCasa     INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_Inquilino_NumeroCasa
  ON Inquilino(NumeroCasa);

-- Pago de Cuotas
CREATE TABLE IF NOT EXISTS PagoDeCuotas (
  NumeroCasa INTEGER NOT NULL,
  Anio       INTEGER NOT NULL,
  Mes        INTEGER NOT NULL CHECK (Mes BETWEEN 1 AND 12),
  FechaPago  TEXT    NOT NULL,  -- DD-MM-YYYY
  PRIMARY KEY (NumeroCasa, Anio, Mes)
);
CREATE INDEX IF NOT EXISTS idx_Pagos_NumCasa_Anio
  ON PagoDeCuotas(NumeroCasa, Anio);
