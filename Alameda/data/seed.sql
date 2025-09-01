-- Seed de ejemplo (estático) para 2025
-- Nota: NO usamos transacciones para evitar "cannot start a transaction within a transaction"
-- Limpieza
DELETE FROM Noticias;
DELETE FROM Calendario;
DELETE FROM Inquilino;
DELETE FROM PagoDeCuotas;

-- =========================
-- Noticias (agosto 2025)
-- =========================
INSERT INTO Noticias(Fecha, Noticia) VALUES
('25-08-2025','Se instaló iluminación LED en el parque central del residencial.'),
('21-08-2025','Mantenimiento de áreas verdes completado en la zona C.'),
('17-08-2025','Nueva normativa de clasificación de residuos: orgánico / inorgánico.'),
('11-08-2025','Actualización del reglamento interno disponible en la administración.'),
('06-08-2025','Se inaugura la cancha multiusos el próximo mes.');

-- =========================
-- Calendario (agosto 2025)
-- =========================
INSERT INTO Calendario(Fecha, Titulo, Descripcion) VALUES
('03-08-2025','Taller de Reciclaje','Capacitación para separación de residuos en casa club.'),
('10-08-2025','Asamblea General','Revisión de presupuesto y mejoras. 19:00 en salón comunal.'),
('15-08-2025','Liga de Fútbol','Semifinal en cancha multiusos, 16:00.'),
('22-08-2025','Jornada de Vacunación','Vacunas para mascotas 09:00-12:00 en parque central.'),
('28-08-2025','Feria de Emprendedores','Artesanías y comida típica, 10:00-17:00.');

-- =========================
-- Inquilinos
-- =========================
INSERT INTO Inquilino(DPI, PrimerNombre, PrimerApellido, FechaNacimiento, NumeroCasa) VALUES
('1234567890123','Ana','López','12-05-1990',101),
('9876543210987','Carlos','García','20-09-1988',202),
('3030303030303','Marta','Pérez','03-03-1995',303);

-- =========================
-- Pagos 2025
-- 101: AL DÍA (pagado de enero a agosto 2025)
-- 202: PENDIENTE (pagado de enero a julio 2025, agosto pendiente)
-- 303: Intermitente (algunos meses pagados)
-- =========================

-- Casa 101: enero..agosto 2025 (día 05 de cada mes)
INSERT OR REPLACE INTO PagoDeCuotas VALUES (101, 2025, 1, '05-01-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (101, 2025, 2, '05-02-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (101, 2025, 3, '05-03-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (101, 2025, 4, '05-04-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (101, 2025, 5, '05-05-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (101, 2025, 6, '05-06-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (101, 2025, 7, '05-07-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (101, 2025, 8, '05-08-2025');

-- Casa 202: enero..julio 2025 (agosto pendiente) — día 06
INSERT OR REPLACE INTO PagoDeCuotas VALUES (202, 2025, 1, '06-01-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (202, 2025, 2, '06-02-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (202, 2025, 3, '06-03-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (202, 2025, 4, '06-04-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (202, 2025, 5, '06-05-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (202, 2025, 6, '06-06-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (202, 2025, 7, '06-07-2025');
-- (no insert de agosto para que quede PENDIENTE en el mes actual del seed)

-- Casa 303: meses pares hasta agosto (intermitente) — día 07
INSERT OR REPLACE INTO PagoDeCuotas VALUES (303, 2025, 2, '07-02-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (303, 2025, 4, '07-04-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (303, 2025, 6, '07-06-2025');
INSERT OR REPLACE INTO PagoDeCuotas VALUES (303, 2025, 8, '07-08-2025');
