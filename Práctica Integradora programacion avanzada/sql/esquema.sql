-- Esquema relacional para Analítica de Recursos Humanos (GAB-2402)
DROP TABLE IF EXISTS empleados;

CREATE TABLE empleados (
    id_empleado          TEXT PRIMARY KEY,
    nombre               TEXT NOT NULL,
    edad                 INTEGER NOT NULL CHECK (edad BETWEEN 18 AND 75),
    genero               TEXT NOT NULL CHECK (genero IN ('Femenino', 'Masculino')),
    ciudad               TEXT NOT NULL,
    departamento         TEXT NOT NULL,
    nivel_educativo      TEXT NOT NULL,
    fecha_ingreso        TEXT NOT NULL, -- Formato ISO YYYY-MM-DD
    antiguedad_anios     INTEGER NOT NULL CHECK (antiguedad_anios >= 0),
    experiencia_anios    INTEGER NOT NULL CHECK (experiencia_anios >= antiguedad_anios),
    salario_mensual      REAL NOT NULL CHECK (salario_mensual > 0),
    satisfaccion_laboral REAL NOT NULL CHECK (satisfaccion_laboral BETWEEN 1.0 AND 5.0),
    desempeno            REAL NOT NULL CHECK (desempeno BETWEEN 1.0 AND 5.0),
    rotacion             TEXT NOT NULL CHECK (rotacion IN ('Si', 'No'))
);

CREATE INDEX idx_empleados_depto ON empleados(departamento);
CREATE INDEX idx_empleados_ciudad ON empleados(ciudad);
CREATE INDEX idx_empleados_rotacion ON empleados(rotacion);