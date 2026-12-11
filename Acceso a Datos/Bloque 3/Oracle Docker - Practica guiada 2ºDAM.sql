CREATE TYPE d10_punto_t AS OBJECT (
    x NUMBER,
    y NUMBER,
    MEMBER FUNCTION distancia RETURN NUMBER
);

CREATE TYPE BODY d10_punto_t AS
    MEMBER FUNCTION distancia RETURN NUMBER IS
    BEGIN
        RETURN ABS(SELF.x) + ABS(SELF.y);
    END distancia;
END;

CREATE TABLE d10_puntos OF d10_punto_t;
CREATE TABLE d10_registros (id NUMBER PRIMARY KEY, coordenada d10_punto_t);

INSERT INTO d10_puntos VALUES (d10_punto_t(3, 5));
INSERT INTO d10_registros VALUES (1, d10_punto_t(4, 6));

SELECT p.x, p.y FROM d10_puntos p;
SELECT r.id, r.coordenada.x, r.coordenada.y,
       r.coordenada.distancia() AS distancia_manhattan
FROM d10_registros r;

CREATE TYPE g10_accesorios_t AS VARRAY(3) OF VARCHAR2(30);

CREATE TYPE g10_equipo_t AS OBJECT (
    id_equipo NUMBER,
    nombre VARCHAR2(60),
    accesorios g10_accesorios_t
) NOT FINAL;

CREATE TYPE g10_impresora_t UNDER g10_equipo_t (
    ancho_mm NUMBER
);

CREATE TABLE g10_equipos_1 OF g10_equipo_t (
    PRIMARY KEY (id_equipo)
);

INSERT INTO g10_equipos_1 VALUES (
    g10_equipo_t(1, 'Estacion de soldadura', g10_accesorios_t('Pinzas', 'Soporte'))
);

INSERT INTO g10_equipos_1 VALUES (
    g10_impresora_t(2, 'Impresora 3D', g10_accesorios_t('Espatula', 'Bobina PLA'), 220)
);

SELECT e.id_equipo, e.nombre
FROM g10_equipos_1 e
ORDER BY e.id_equipo;

CREATE TYPE g10_accion_t AS OBJECT (
    descripcion VARCHAR2(60),
    minutos NUMBER
);

CREATE TYPE g10_acciones_t AS TABLE OF g10_accion_t;

CREATE TABLE g10_intervenciones (
    id_intervencion NUMBER PRIMARY KEY,
    equipo REF g10_equipo_t SCOPE IS g10_equipos_1,
    fecha DATE NOT NULL,
    acciones g10_acciones_t
) NESTED TABLE acciones STORE AS g10_acciones_nt;

INSERT INTO g10_intervenciones (id_intervencion, equipo, fecha, acciones)
SELECT 101, REF(e), DATE '2026-12-10',
       g10_acciones_t(g10_accion_t('Calibrar cama', 15),
                      g10_accion_t('Revisar boquilla', 10))
FROM g10_equipos_1 e
WHERE e.id_equipo = 2;

SELECT i.id_intervencion, i.equipo.nombre AS equipo
FROM g10_intervenciones i;

SELECT e.nombre AS equipo, a.COLUMN_VALUE AS accesorio
FROM g10_equipos_1 e, TABLE(e.accesorios) a
WHERE e.id_equipo = 2
ORDER BY accesorio;

SELECT i.id_intervencion, a.descripcion, a.minutos
FROM g10_intervenciones i, TABLE(i.acciones) a
WHERE i.id_intervencion = 101
ORDER BY a.descripcion;

INSERT INTO TABLE (
    SELECT i.acciones
    FROM g10_intervenciones i
    WHERE i.id_intervencion = 101
) VALUES (g10_accion_t('Limpiar guias', 5));

COMMIT;

-- Comprobaciones tras anadir la tercera accion
SELECT i.id_intervencion, a.descripcion, a.minutos
FROM g10_intervenciones i, TABLE(i.acciones) a
WHERE i.id_intervencion = 101
ORDER BY a.descripcion;

SELECT SUM(a.minutos) AS minutos_totales
FROM g10_intervenciones i, TABLE(i.acciones) a
WHERE i.id_intervencion = 101;

SELECT e.nombre,
       TREAT(VALUE(e) AS g10_impresora_t).ancho_mm AS ancho_mm
FROM g10_equipos_1 e
WHERE VALUE(e) IS OF (g10_impresora_t);

-- PRACTICA GUIADA
CREATE TYPE g10_accesorios_1 AS VARRAY(3) OF VARCHAR2(30);

CREATE TYPE g10_equipo_1 AS OBJECT (
    id_equipo NUMBER,
    nombre VARCHAR2(60),
    accesorios g10_accesorios_t
) NOT FINAL;

CREATE TYPE g10_impresora_1 UNDER g10_equipo_t (
    ancho_mm NUMBER
);

CREATE TABLE g10_equipos OF g10_equipo_t (
    PRIMARY KEY (id_equipo)
);

INSERT INTO g10_equipos VALUES (
    g10_equipo_t(1, 'Estacion de soldadura', g10_accesorios_t('Pinzas', 'Soporte'))
);

INSERT INTO g10_equipos VALUES (
    g10_impresora_t(2, 'Impresora 3D', g10_accesorios_t('Espatula', 'Bobina PLA'), 220)
);

SELECT e.id_equipo, e.nombre
FROM g10_equipos e
ORDER BY e.id_equipo;

SELECT type_name, final FROM user_types WHERE type_name = 'G10_EQUIPO_T';

CREATE TYPE g10_accion_1 AS OBJECT (
    descripcion VARCHAR2(60),
    minutos NUMBER
);

CREATE TYPE g10_acciones_1 AS TABLE OF g10_accion_t;

CREATE TABLE g10_intervenciones_1 (
    id_intervencion NUMBER PRIMARY KEY,
    equipo REF g10_equipo_t SCOPE IS g10_equipos,
    fecha DATE NOT NULL,
    acciones g10_acciones_t
) NESTED TABLE acciones STORE AS g10_acciones_nt_1;

INSERT INTO g10_intervenciones_1 (id_intervencion, equipo, fecha, acciones)
SELECT 101, REF(e), DATE '2026-12-10',
       g10_acciones_t(g10_accion_t('Calibrar cama', 15),
                      g10_accion_t('Revisar boquilla', 10))
FROM g10_equipos e
WHERE e.id_equipo = 2;

SELECT i.id_intervencion, i.equipo.nombre AS equipo
FROM g10_intervenciones i;

SELECT e.nombre AS equipo, a.COLUMN_VALUE AS accesorio
FROM g10_equipos e, TABLE(e.accesorios) a
WHERE e.id_equipo = 2
ORDER BY accesorio;

SELECT i.id_intervencion, a.descripcion, a.minutos
FROM g10_intervenciones i, TABLE(i.acciones) a
WHERE i.id_intervencion = 101
ORDER BY a.descripcion;

INSERT INTO TABLE (
    SELECT i.acciones
    FROM g10_intervenciones i
    WHERE i.id_intervencion = 101
) VALUES (g10_accion_t('Limpiar guias', 5));

SELECT i.id_intervencion, i.equipo.nombre AS equipo
FROM g10_intervenciones i
WHERE i.id_intervencion IN (101, 102)
ORDER BY i.id_intervencion;

INSERT INTO g10_intervenciones_1 (id_intervencion, equipo, fecha, acciones)
SELECT 102, REF(e), DATE '2026-12-11',
       g10_acciones_t(g10_accion_t('Revisar conexiones', 20))
FROM g10_equipos e
WHERE e.id_equipo = 1;

COMMIT;

SELECT i.id_intervencion, i.equipo.nombre AS equipo
FROM g10_intervenciones_1 i
WHERE i.id_intervencion IN (101, 102)
ORDER BY i.id_intervencion;

UPDATE g10_equipos
SET accesorios = g10_accesorios_t('Pinzas', 'Soporte', 'Esponja')
WHERE id_equipo = 1;

SELECT e.nombre AS equipo, a.COLUMN_VALUE AS accesorio
FROM g10_equipos e, TABLE(e.accesorios) a
WHERE e.id_equipo = 1
ORDER BY accesorio;

SELECT i.id_intervencion,
       COUNT(*) AS numero_acciones,
       SUM(a.minutos) AS minutos_totales
FROM g10_intervenciones_1 i, TABLE(i.acciones) a
WHERE i.id_intervencion IN (101, 102)
GROUP BY i.id_intervencion
ORDER BY minutos_totales DESC, i.id_intervencion ASC;

COMMIT;

SAVEPOINT antes_de_corregir;

UPDATE TABLE (
    SELECT i.acciones
    FROM g10_intervenciones_1 i
    WHERE i.id_intervencion = 101
) a
SET VALUE(a) = g10_accion_t('Revisar boquilla', 18)
WHERE a.descripcion = 'Revisar boquilla';

SELECT SUM(a.minutos) AS minutos_totales
FROM g10_intervenciones_1 i, TABLE(i.acciones) a
WHERE i.id_intervencion = 101;

ROLLBACK TO antes_de_corregir;

SELECT SUM(a.minutos) AS minutos_totales
FROM g10_intervenciones_1 i, TABLE(i.acciones) a
WHERE i.id_intervencion = 101;

INSERT INTO g10_intervenciones_1 (id_intervencion, equipo, fecha, acciones)
SELECT 103, REF(e), DATE '2026-12-11', g10_acciones_t()
FROM g10_equipos e
WHERE e.id_equipo = 2;

SELECT i.id_intervencion, i.equipo.nombre AS equipo
FROM g10_intervenciones_1 i
ORDER BY i.id_intervencion;

SELECT i.id_intervencion,
       COUNT(*) AS numero_acciones,
       SUM(a.minutos) AS minutos_totales
FROM g10_intervenciones_1 i, TABLE(i.acciones) a
WHERE i.id_intervencion IN (101, 102, 103)
GROUP BY i.id_intervencion
ORDER BY minutos_totales DESC, i.id_intervencion ASC;

SELECT i.id_intervencion,
       COUNT(a.descripcion) AS numero_acciones,
       NVL(SUM(a.minutos), 0) AS minutos_totales
FROM g10_intervenciones_1 i, TABLE(i.acciones) (+) a
WHERE i.id_intervencion IN (101, 102, 103)
GROUP BY i.id_intervencion
ORDER BY minutos_totales DESC, i.id_intervencion;

SELECT i.id_intervencion,
       COUNT(*) AS numero_acciones,
       NVL(SUM(a.minutos), 0) AS minutos_totales
FROM g10_intervenciones_1 i, TABLE(i.acciones) (+) a
WHERE i.id_intervencion IN (101, 102, 103)
GROUP BY i.id_intervencion
ORDER BY minutos_totales DESC, i.id_intervencion;

-- Por qué con COUNT(*) sale 1 para la 103: El outer join TABLE(i.acciones) (+) a conserva la fila de la intervención 103 rellenando con NULL las columnas
-- de a. COUNT(a.descripcion) ignora los NULL y devuelve 0, mientras que COUNT(*) cuenta filas del resultado intermedio 
-- (incluyendo esa fila conservada con NULL en a), por lo que devuelve 1. 

COMMIT;

-- 1. Dos consultas del paso 3 (duración total de 101 y solo impresoras con IS OF / TREAT)
SELECT SUM(a.minutos) AS duracion_total
FROM g10_intervenciones_1 i, TABLE(i.acciones) a
WHERE i.id_intervencion = 101;

SELECT e.nombre,
       TREAT(VALUE(e) AS g10_impresora_t).ancho_mm AS ancho_mm
FROM g10_equipos e
WHERE VALUE(e) IS OF (g10_impresora_t);

-- 2. INSERT de la intervención 102
INSERT INTO g10_intervenciones_1 (id_intervencion, equipo, fecha, acciones)
SELECT 102, REF(e), DATE '2026-12-11',
       g10_acciones_t(g10_accion_t('Revisar conexiones', 20))
FROM g10_equipos e
WHERE e.id_equipo = 1;

-- 3. Informe final
SELECT i.id_intervencion,
       COUNT(a.descripcion) AS numero_acciones,
       NVL(SUM(a.minutos), 0) AS minutos_totales
FROM g10_intervenciones_1 i, TABLE(i.acciones) (+) a
WHERE i.id_intervencion IN (101, 102, 103)
GROUP BY i.id_intervencion
ORDER BY minutos_totales DESC, i.id_intervencion;