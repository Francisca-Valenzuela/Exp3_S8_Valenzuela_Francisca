-- =============================================
-- USUARIO: ADMIN / SYSTEM
-- CASO 1: ESTRATEGIA DE SEGURIDAD
-- =============================================

-- Conectado como ADMIN/SYSTEM
--DROP USER PRY2205_USER1 CASCADE;
--DROP USER PRY2205_USER2 CASCADE;
--DROP ROLE PRY2205_ROL_D;
--DROP ROLE PRY2205_ROL_P;


-- SENTENCIAS EJECUTADAS POR USUARIO ADMIN/SYS/SYSTEM

ALTER SESSION SET "_ORACLE_SCRIPT" = true;

-- 1. CREACION DE USUARIOS 

-- Usuario Dueño (Owner)
CREATE USER PRY2205_USER1
IDENTIFIED BY "Pry2205#User1"
DEFAULT TABLESPACE USERS
TEMPORARY TABLESPACE TEMP
QUOTA UNLIMITED ON USERS;

-- Usuario Consulta
CREATE USER PRY2205_USER2
IDENTIFIED BY "Pry2205#User2"
DEFAULT TABLESPACE USERS
TEMPORARY TABLESPACE TEMP
QUOTA 10M ON USERS;

-- 2. ESTRATEGIA 1: PRIVILEGIOS DIRECTOS A USUARIOS

-- Privilegios directos para PRY2205_USER1
GRANT CREATE SESSION TO PRY2205_USER1;
GRANT CREATE TABLE TO PRY2205_USER1;
GRANT CREATE VIEW TO PRY2205_USER1;
GRANT CREATE SYNONYM TO PRY2205_USER1;
GRANT CREATE ANY INDEX TO PRY2205_USER1;  

-- Privilegios directos para PRY2205_USER2
GRANT CREATE SESSION TO PRY2205_USER2;
GRANT CREATE SEQUENCE TO PRY2205_USER2;
GRANT CREATE TRIGGER TO PRY2205_USER2;
GRANT CREATE TABLE TO PRY2205_USER2;

-- 3. ESTRATEGIA 2: CREACIÓN DE ROLES

-- Rol para el usuario desarrollador (PRY2205_USER1)
CREATE ROLE PRY2205_ROL_D;

-- Rol para el usuario de consultas (PRY2205_USER2)
CREATE ROLE PRY2205_ROL_P;

-- 4. Asignación de Privilegios a los Roles
-- Privilegios para el Desarrollador (User 1)
GRANT CREATE SESSION TO PRY2205_ROL_D;      
GRANT CREATE TABLE TO PRY2205_ROL_D;        
GRANT CREATE VIEW TO PRY2205_ROL_D;        
GRANT CREATE SYNONYM TO PRY2205_ROL_D;      
GRANT CREATE PUBLIC SYNONYM TO PRY2205_ROL_D;
GRANT DROP PUBLIC SYNONYM TO PRY2205_ROL_D; 

-- Privilegios para el Consultor (User 2)
GRANT CREATE SESSION TO PRY2205_ROL_P;   
GRANT CREATE SEQUENCE TO PRY2205_ROL_P;  
GRANT CREATE TRIGGER TO PRY2205_ROL_P;   
GRANT CREATE TABLE TO PRY2205_ROL_P; 

-- 5. Asignación de Roles a los Usuarios

-- Asignar rol al usuario PRY2205_USER1
GRANT PRY2205_ROL_D TO PRY2205_USER1;

-- Asignar rol al usuario PRY2205_USER2
GRANT PRY2205_ROL_P TO PRY2205_USER2;

ALTER USER PRY2205_USER1 DEFAULT ROLE PRY2205_ROL_D;
ALTER USER PRY2205_USER2 DEFAULT ROLE PRY2205_ROL_P;

-- 6. CREACIÓN DE SINÓNIMOS PÚBLICOS (ejecutados por ADMIN/SYSTEM)
CREATE PUBLIC SYNONYM PUB_ALUMNO FOR PRY2205_USER1.ALUMNO;
CREATE PUBLIC SYNONYM PUB_CARRERA FOR PRY2205_USER1.CARRERA;
CREATE PUBLIC SYNONYM PUB_LIBRO FOR PRY2205_USER1.LIBRO;
CREATE PUBLIC SYNONYM PUB_EDITORIAL FOR PRY2205_USER1.EDITORIAL;
CREATE PUBLIC SYNONYM PUB_EJEMPLAR FOR PRY2205_USER1.EJEMPLAR;
CREATE PUBLIC SYNONYM PUB_PRESTAMO FOR PRY2205_USER1.PRESTAMO;
CREATE PUBLIC SYNONYM PUB_EMPLEADO FOR PRY2205_USER1.EMPLEADO;
CREATE PUBLIC SYNONYM PUB_ESCUELA FOR PRY2205_USER1.ESCUELA;
CREATE PUBLIC SYNONYM PUB_AUTOR FOR PRY2205_USER1.AUTOR;
CREATE PUBLIC SYNONYM PUB_REBAJA_MULTA FOR PRY2205_USER1.REBAJA_MULTA;


-- =============================================
-- USUARIO: PRY2205_USER1
-- CREACIÓN DE SINÓNIMOS Y ASIGNACIÓN DE PERMISOS
-- =============================================

--Conectado como PRY2205_USER1

-- Ejecución de Script de población.

-- 7. PRIVILEGIOS DE ACCESO A OBJETOS PARA PRY2205_USER2
GRANT SELECT ON PRY2205_USER1.ALUMNO TO PRY2205_USER2;
GRANT SELECT ON PRY2205_USER1.CARRERA TO PRY2205_USER2;
GRANT SELECT ON PRY2205_USER1.LIBRO TO PRY2205_USER2;
GRANT SELECT ON PRY2205_USER1.EDITORIAL TO PRY2205_USER2;
GRANT SELECT ON PRY2205_USER1.EJEMPLAR TO PRY2205_USER2;
GRANT SELECT ON PRY2205_USER1.PRESTAMO TO PRY2205_USER2;
GRANT SELECT ON PRY2205_USER1.EMPLEADO TO PRY2205_USER2;
GRANT SELECT ON PRY2205_USER1.ESCUELA TO PRY2205_USER2;
GRANT SELECT ON PRY2205_USER1.AUTOR TO PRY2205_USER2;
GRANT SELECT ON PRY2205_USER1.REBAJA_MULTA TO PRY2205_USER2;


-- Sinónimos privados para uso propio
CREATE SYNONYM SYN_ALUMNO FOR ALUMNO;
CREATE SYNONYM SYN_CARRERA FOR CARRERA;
CREATE SYNONYM SYN_LIBRO FOR LIBRO;
CREATE SYNONYM SYN_EDITORIAL FOR EDITORIAL;
CREATE SYNONYM SYN_EJEMPLAR FOR EJEMPLAR;
CREATE SYNONYM SYN_PRESTAMO FOR PRESTAMO;
CREATE SYNONYM SYN_EMPLEADO FOR EMPLEADO;
CREATE SYNONYM SYN_ESCUELA FOR ESCUELA;
CREATE SYNONYM SYN_AUTOR FOR AUTOR;
CREATE SYNONYM SYN_REBAJA_MULTA FOR REBAJA_MULTA;

-- Privilegios SELECT sobre las tablas al rol PRY2205_ROL_P
GRANT SELECT ON ALUMNO TO PRY2205_ROL_P;
GRANT SELECT ON CARRERA TO PRY2205_ROL_P;
GRANT SELECT ON LIBRO TO PRY2205_ROL_P;
GRANT SELECT ON EDITORIAL TO PRY2205_ROL_P;
GRANT SELECT ON EJEMPLAR TO PRY2205_ROL_P;
GRANT SELECT ON PRESTAMO TO PRY2205_ROL_P;
GRANT SELECT ON EMPLEADO TO PRY2205_ROL_P;
GRANT SELECT ON ESCUELA TO PRY2205_ROL_P;
GRANT SELECT ON AUTOR TO PRY2205_ROL_P;
GRANT SELECT ON REBAJA_MULTA TO PRY2205_ROL_P;

--Verificación

-- Ver roles asignados
SELECT * FROM USER_ROLE_PRIVS;

-- Ver privilegios de sistema
SELECT * FROM USER_SYS_PRIVS;

-- Ver privilegios otorgados a otros
SELECT * FROM USER_TAB_PRIVS_MADE;

-- Ver sinónimos creados
SELECT * FROM USER_SYNONYMS;

-- =============================================
-- USUARIO: PRY2205_USER2
-- =============================================

--Conectado como PRY2205_USER2

-- Ver roles asignados
SELECT * FROM USER_ROLE_PRIVS;

-- Ver privilegios de sistema recibidos
SELECT * FROM USER_SYS_PRIVS;

-- Ver privilegios de objeto recibidos
SELECT * FROM USER_TAB_PRIVS_RECD;

-- Probar acceso a través de sinónimos públicos
SELECT COUNT(*) AS TOTAL_ALUMNOS FROM PUB_ALUMNO;
SELECT COUNT(*) AS TOTAL_LIBROS FROM PUB_LIBRO;
SELECT COUNT(*) AS TOTAL_PRESTAMOS FROM PUB_PRESTAMO;

--==================================
--Caso 2: Creación de Informe
--==================================

-- Conectarse con el usuario PRY2205_USER2


--DROP TABLE CONTROL_STOCK_LIBROS;
--DROP SEQUENCE SEQ_CONTROL_STOCK;

--CREACION DE SECUENCIA SEQ_CONTROL_STOCK
CREATE SEQUENCE SEQ_CONTROL_STOCK
START WITH 1
INCREMENT BY 1
NOMAXVALUE
NOCACHE
NOCYCLE;

--Consulta BASE
SELECT 
    SEQ_CONTROL_STOCK.NEXTVAL AS ID_CONTROL,
    id_libro,
    nombre_libro,
    total_ejemplares,
    ejemplares_prestamo,
    ejemplares_disponibles,
    porcentaje_prestamo,
    stock_critico
FROM (
    SELECT 
        l.libroid AS id_libro,
        l.nombre_libro AS nombre_libro,
        COUNT(DISTINCT e.ejemplarid) AS total_ejemplares,
        COUNT(DISTINCT CASE 
            WHEN p.fecha_entrega IS NULL THEN e.ejemplarid 
        END) AS ejemplares_prestamo,
        COUNT(DISTINCT e.ejemplarid) - COUNT(DISTINCT CASE 
            WHEN p.fecha_entrega IS NULL THEN e.ejemplarid 
        END) AS ejemplares_disponibles,
        ROUND((COUNT(DISTINCT CASE 
            WHEN p.fecha_entrega IS NULL THEN e.ejemplarid 
        END) * 100.0) / NULLIF(COUNT(DISTINCT e.ejemplarid), 0), 2) AS porcentaje_prestamo,
        CASE 
            WHEN (COUNT(DISTINCT e.ejemplarid) - COUNT(DISTINCT CASE 
                WHEN p.fecha_entrega IS NULL THEN e.ejemplarid 
            END)) > 2 THEN 'S'
            ELSE 'N'
        END AS stock_critico
    FROM 
        PUB_LIBRO l
    INNER JOIN 
        PUB_EJEMPLAR e ON l.libroid = e.libroid
    LEFT JOIN 
        PUB_PRESTAMO p ON e.ejemplarid = p.ejemplarid 
        AND e.libroid = p.libroid
        AND p.empleadoid IN (190, 180, 150)
        AND EXTRACT(YEAR FROM p.fecha_inicio) = EXTRACT(YEAR FROM SYSDATE) - 2
    GROUP BY 
        l.libroid, l.nombre_libro
    ORDER BY 
        l.libroid
);

--DROP TABLE CONTROL_STOCK_LIBROS;

--Crear la Tabla con la Consulta
CREATE TABLE CONTROL_STOCK_LIBROS AS
SELECT 
    SEQ_CONTROL_STOCK.NEXTVAL AS ID_CONTROL,
    id_libro,
    nombre_libro,
    total_ejemplares,
    ejemplares_prestamo,
    ejemplares_disponibles,
    porcentaje_prestamo,
    stock_critico
FROM (
    SELECT 
        l.libroid AS ID_LIBRO,
        l.nombre_libro AS NOMBRE_LIBRO,
        COUNT(DISTINCT e.ejemplarid) AS TOTAL_EJEMPLARES,
        COUNT(DISTINCT CASE 
            WHEN p.fecha_entrega IS NULL THEN e.ejemplarid 
        END) AS EJEMPLARES_PRESTAMO,
        COUNT(DISTINCT e.ejemplarid) - COUNT(DISTINCT CASE 
            WHEN p.fecha_entrega IS NULL THEN e.ejemplarid 
        END) AS EJEMPLARES_DISPONIBLES,
        ROUND((COUNT(DISTINCT CASE 
            WHEN p.fecha_entrega IS NULL THEN e.ejemplarid 
        END) * 100.0) / NULLIF(COUNT(DISTINCT e.ejemplarid), 0), 2) AS PORCENTAJE_PRESTAMO,
        CASE 
            WHEN (COUNT(DISTINCT e.ejemplarid) - 
                  COUNT(DISTINCT CASE WHEN p.fecha_entrega IS NULL THEN e.ejemplarid END)) > 2 
            THEN 'S'   
            ELSE 'N'   
        END AS STOCK_CRITICO
    FROM 
        PUB_LIBRO l              
    INNER JOIN 
        PUB_EJEMPLAR e ON l.libroid = e.libroid    
    LEFT JOIN 
        PUB_PRESTAMO p ON e.ejemplarid = p.ejemplarid    
        AND e.libroid = p.libroid
        AND p.empleadoid IN (190, 180, 150)    
        AND EXTRACT(YEAR FROM p.fecha_inicio) = EXTRACT(YEAR FROM SYSDATE) - 2 
    GROUP BY 
        l.libroid, l.nombre_libro
    ORDER BY 
        l.libroid
);


--SELECT 
--    STOCK_CRITICO,
--    COUNT(*) AS CANTIDAD_LIBROS
--FROM CONTROL_STOCK_LIBROS
--GROUP BY STOCK_CRITICO;

--Verificar la Tabla Creada

-- Ver datos
SELECT * FROM CONTROL_STOCK_LIBROS;

--==================================
----Caso 3: Optimización de sentencias SQL
--==================================

--Conectado como PRY2205_USER1

-- Eliminar vista si existe
--DROP VIEW VW_DETALLE_MULTAS;

-- Crear vista
CREATE OR REPLACE VIEW VW_DETALLE_MULTAS AS
SELECT 
    p.prestamoid AS ID_PRESTAMO,
    INITCAP(a.nombre || ' ' || a.apaterno || ' ' || a.amaterno) AS NOMBRE_ALUMNO,
    INITCAP(c.descripcion) AS NOMBRE_CARRERA,
    l.libroid AS ID_LIBRO,
    TO_CHAR(l.precio, '$999,999') AS VALOR_LIBRO,
    TO_CHAR(p.fecha_termino, 'DD/MM/YYYY') AS FECHA_TERMINO,
    TO_CHAR(p.fecha_entrega, 'DD/MM/YYYY') AS FECHA_ENTREGA,
    (p.fecha_entrega - p.fecha_termino) AS DIAS_ATRASO,
    TO_CHAR(
        ROUND(l.precio * 0.03 * (p.fecha_entrega - p.fecha_termino), 0), 
        '$999,999'
    ) AS VALOR_MULTA,
    NVL(
        CASE c.carreraid
            WHEN 180 THEN 0.06  -- 6% = 0.06
            WHEN 320 THEN 0.07  -- 7% = 0.07
            WHEN 160 THEN 0.04  -- 4% = 0.04
            WHEN 220 THEN 0.02  -- 2% = 0.02
            ELSE 0
        END, 
        0
    ) AS PORCENTAJE_REBAJA_MULTA,
    TO_CHAR(
        ROUND(
            (l.precio * 0.03 * (p.fecha_entrega - p.fecha_termino)) - 
            (
                (l.precio * 0.03 * (p.fecha_entrega - p.fecha_termino)) * 
                (NVL(
                    CASE c.carreraid
                        WHEN 180 THEN 0.06
                        WHEN 320 THEN 0.07
                        WHEN 160 THEN 0.04
                        WHEN 220 THEN 0.02
                        ELSE 0
                    END, 
                    0
                ))
            ), 
            0
        ), 
        '$999,999'
    ) AS VALOR_REBAJADO
FROM 
    PUB_PRESTAMO p
INNER JOIN 
    PUB_ALUMNO a ON p.alumnoid = a.alumnoid
INNER JOIN 
    PUB_CARRERA c ON a.carreraid = c.carreraid
INNER JOIN 
    PUB_EJEMPLAR e ON p.ejemplarid = e.ejemplarid
INNER JOIN 
    PUB_LIBRO l ON e.libroid = l.libroid
WHERE 
    EXTRACT(YEAR FROM p.fecha_termino) = EXTRACT(YEAR FROM SYSDATE) - 2
    AND p.fecha_entrega > p.fecha_termino
    AND p.fecha_entrega IS NOT NULL
ORDER BY 
    p.fecha_entrega DESC;


-- Mensaje de confirmación
SELECT 'Vista VW_DETALLE_MULTAS creada exitosamente' AS MENSAJE FROM DUAL;

-- PASO 3: Verificar vista
SELECT * FROM VW_DETALLE_MULTAS;

-- PASO 4: Ver plan de ejecución ANTES de índices
EXPLAIN PLAN FOR SELECT * FROM VW_DETALLE_MULTAS;
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);

--==================================
--Caso 3.2: Creación de Índices
--==================================

--Conectado como PRY2205_USER1

-- ÍNDICE 1: BÚSQUEDAS POR NOMBRE DE ALUMNO
CREATE INDEX IDX_ALUMNO_NOMBRE 
ON ALUMNO(nombre, apaterno, amaterno);

-- ÍNDICE 2: BÚSQUEDAS POR FECHA DE TÉRMINO
CREATE INDEX IDX_PRESTAMO_FECHA_TERMINO 
ON PRESTAMO(fecha_termino);

-- ÍNDICE 3: BÚSQUEDAS POR CARRERA DEL ALUMNO
CREATE INDEX IDX_ALUMNO_CARRERA 
ON ALUMNO(carreraid);

-- ÍNDICE 4: BÚSQUEDAS POR LIBRO EN EJEMPLAR
CREATE INDEX IDX_EJEMPLAR_LIBRO 
ON EJEMPLAR(libroid);

-- VERIFICACIÓN

SELECT 
    index_name,
    table_name,
    status
FROM user_indexes
WHERE index_name IN (
    'IDX_PRESTAMO_FECHA_TERMINO',
    'IDX_ALUMNO_CARRERA',
    'IDX_EJEMPLAR_LIBRO',
    'IDX_ALUMNO_NOMBRE'
)
ORDER BY index_name;

SELECT 
    index_name,
    column_name,
    column_position
FROM user_ind_columns
WHERE index_name IN (
    'IDX_PRESTAMO_FECHA_TERMINO',
    'IDX_ALUMNO_CARRERA',
    'IDX_EJEMPLAR_LIBRO',
    'IDX_ALUMNO_NOMBRE'
)
ORDER BY index_name, column_position;

























