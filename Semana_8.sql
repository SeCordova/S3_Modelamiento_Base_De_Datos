-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2025-10-06 19:36:27 CLST
--   sitio:      Oracle Database 21c
--   tipo:      Oracle Database 21c



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

--CREAR TABLAS 

CREATE TABLE region 
    ( 
     id_region  NUMBER (4)  NOT NULL , 
     nom_region VARCHAR2 (255)  NOT NULL,
     CONSTRAINT region_pk PRIMARY KEY ( id_region )
    ) 
;

CREATE TABLE comuna 
    ( 
     id_comuna  NUMBER (4)  NOT NULL , 
     nom_comuna VARCHAR2 (100)  NOT NULL , 
     cod_region NUMBER (4)  NOT NULL,
     CONSTRAINT comuna_pk PRIMARY KEY ( id_comuna )
    ) 
;

CREATE TABLE afp 
    ( 
     id_afp  NUMBER (5) GENERATED ALWAYS AS IDENTITY 
     START WITH 210 
     MINVALUE 210 
     NOMAXVALUE 
     INCREMENT BY 6
     NOT NULL,
     nom_afp VARCHAR2 (255)  NOT NULL,
     CONSTRAINT afp_pk PRIMARY KEY ( id_afp )
    )
;

CREATE TABLE salud 
    ( 
     id_salud  NUMBER (4)  NOT NULL , 
     nom_salud VARCHAR2 (40)  NOT NULL,
     CONSTRAINT salud_pk PRIMARY KEY ( id_salud ) 
    ) 
;

CREATE TABLE medio_pago 
    ( 
     id_mpago     NUMBER (3)  NOT NULL , 
     nombre_mpago VARCHAR2 (50)  NOT NULL,
     CONSTRAINT medio_pago_pk PRIMARY KEY ( id_mpago )
    ) 
;

CREATE TABLE categoria 
    ( 
     id_categoria     NUMBER (3)  NOT NULL , 
     nombre_categoria VARCHAR2 (255)  NOT NULL,
     CONSTRAINT categoria_pk PRIMARY KEY ( id_categoria ) 
    ) 
;

CREATE TABLE marca 
    ( 
     id_marca     NUMBER (3)  NOT NULL , 
     nombre_marca VARCHAR2 (25)  NOT NULL,
     CONSTRAINT marca_pk PRIMARY KEY ( id_marca )
    ) 
;

CREATE TABLE proveedor 
    ( 
     id_proveedor     NUMBER (5)  NOT NULL , 
     nombre_proveedor VARCHAR2 (150)  NOT NULL , 
     rut_proveedor    VARCHAR2 (10)  NOT NULL , 
     telefono         VARCHAR2 (10)  NOT NULL , 
     email            VARCHAR2 (200)  NOT NULL , 
     direccion        VARCHAR2 (200)  NOT NULL , 
     cod_comuna       NUMBER (4)  NOT NULL,
     CONSTRAINT proveedor_pk PRIMARY KEY ( id_proveedor )
    ) 
;

CREATE TABLE producto 
    ( 
     id_producto     NUMBER (4)  NOT NULL , 
     nombre_producto VARCHAR2 (100)  NOT NULL , 
     precio_unitario NUMBER  NOT NULL , 
     origen_nacional CHAR (1)  NOT NULL , 
     stock_minimo    NUMBER (3)  NOT NULL , 
     activo          CHAR (1)  NOT NULL , 
     cod_marca       NUMBER (3)  NOT NULL , 
     cod_categoria   NUMBER (3)  NOT NULL , 
     cod_proveedor   NUMBER (5)  NOT NULL,
     CONSTRAINT producto_pk PRIMARY KEY ( id_producto )
    ) 
;

CREATE TABLE empleado 
    ( 
     id_empleado        NUMBER (4)  NOT NULL , 
     rut_empleado       VARCHAR2 (10)  NOT NULL , 
     nombre_empleado    VARCHAR2 (25)  NOT NULL , 
     apellido_paterno   VARCHAR2 (25)  NOT NULL , 
     apellido_materno   VARCHAR2 (25)  NOT NULL , 
     fecha_contratacion DATE  NOT NULL , 
     sueldo_base        NUMBER (10)  NOT NULL , 
     bono_jefatura      NUMBER (10) , 
     activo             CHAR (1)  NOT NULL , 
     tipo_empleado      VARCHAR2 (25)  NOT NULL , 
     cod_empleado       NUMBER (4) , 
     cod_salud          NUMBER (4)  NOT NULL , 
     cod_afp            NUMBER (5)  NOT NULL,
     CONSTRAINT empleado_pk PRIMARY KEY ( id_empleado )
    ) 
;

CREATE TABLE administrativo 
    ( 
     id_empleado NUMBER (4)  NOT NULL,
     CONSTRAINT administrativo_pk PRIMARY KEY ( id_empleado )
    ) 
;

CREATE TABLE vendedor 
    ( 
     id_empleado    NUMBER (4)  NOT NULL , 
     comision_venta NUMBER (5,2)  NOT NULL,
     CONSTRAINT vendedor_pk PRIMARY KEY ( id_empleado )
    ) 
;

CREATE TABLE venta 
    ( 
     id_venta     NUMBER (4) GENERATED ALWAYS AS IDENTITY 
     START WITH 5050 
     MINVALUE 5050 
     NOMAXVALUE 
     INCREMENT BY 3
     NOT NULL,
     fecha_venta  DATE  NOT NULL , 
     total_venta  NUMBER (10)  NOT NULL , 
     cod_mpago    NUMBER (3)  NOT NULL , 
     cod_empleado NUMBER (4)  NOT NULL,
     CONSTRAINT venta_pk PRIMARY KEY ( id_venta )
    ) 
;

CREATE TABLE detalle_venta 
    ( 
     cod_venta    NUMBER (4)  NOT NULL , 
     cod_producto NUMBER (4)  NOT NULL , 
     cantidad     NUMBER (6)  NOT NULL,
     CONSTRAINT detalle_venta_pk PRIMARY KEY ( cod_venta, cod_producto )
    ) 
;

--AGREGAR FOREANEAS

ALTER TABLE comuna 
    ADD CONSTRAINT comuna_fk_region FOREIGN KEY 
    ( 
     cod_region
    ) 
    REFERENCES region 
    ( 
     id_region
    ) 
;

ALTER TABLE proveedor 
    ADD CONSTRAINT proveedor_fk_comuna FOREIGN KEY 
    ( 
     cod_comuna
    ) 
    REFERENCES comuna 
    ( 
     id_comuna
    ) 
;

ALTER TABLE producto 
    ADD CONSTRAINT producto_fk_categoria FOREIGN KEY 
    ( 
     cod_categoria
    ) 
    REFERENCES categoria 
    ( 
     id_categoria
    ) 
;

ALTER TABLE producto 
    ADD CONSTRAINT producto_fk_marca FOREIGN KEY 
    ( 
     cod_marca
    ) 
    REFERENCES marca 
    ( 
     id_marca
    ) 
;

ALTER TABLE producto 
    ADD CONSTRAINT producto_fk_proveedor FOREIGN KEY 
    ( 
     cod_proveedor
    ) 
    REFERENCES proveedor 
    ( 
     id_proveedor
    ) 
;

ALTER TABLE empleado 
    ADD CONSTRAINT empleado_fk_afp FOREIGN KEY 
    ( 
     cod_afp
    ) 
    REFERENCES afp 
    ( 
     id_afp
    ) 
;

ALTER TABLE empleado 
    ADD CONSTRAINT empleado_fk_empleado FOREIGN KEY 
    ( 
     cod_empleado
    ) 
    REFERENCES empleado 
    ( 
     id_empleado
    ) 
;

ALTER TABLE empleado 
    ADD CONSTRAINT empleado_fk_salud FOREIGN KEY 
    ( 
     cod_salud
    ) 
    REFERENCES salud 
    ( 
     id_salud
    ) 
;

ALTER TABLE administrativo 
    ADD CONSTRAINT admin_fk_empleado FOREIGN KEY 
    ( 
     id_empleado
    ) 
    REFERENCES empleado 
    ( 
     id_empleado
    ) 
;

ALTER TABLE vendedor 
    ADD CONSTRAINT vendedor_fk_empleado FOREIGN KEY 
    ( 
     id_empleado
    ) 
    REFERENCES empleado 
    ( 
     id_empleado
    ) 
;

ALTER TABLE venta 
    ADD CONSTRAINT venta_fk_empleado FOREIGN KEY 
    ( 
     cod_empleado
    ) 
    REFERENCES empleado 
    ( 
     id_empleado
    ) 
;

ALTER TABLE venta 
    ADD CONSTRAINT venta_fk_medio_pago FOREIGN KEY 
    ( 
     cod_mpago
    ) 
    REFERENCES medio_pago 
    ( 
     id_mpago
    ) 
;

ALTER TABLE detalle_venta 
    ADD CONSTRAINT det_venta_fk_producto FOREIGN KEY 
    ( 
     cod_producto
    ) 
    REFERENCES producto 
    ( 
     id_producto
    ) 
;

ALTER TABLE detalle_venta 
    ADD CONSTRAINT det_venta_fk_venta FOREIGN KEY 
    ( 
     cod_venta
    ) 
    REFERENCES venta 
    ( 
     id_venta
    ) 
;

--CASO 2
-- UTILIZACION DE CHECK 

ALTER TABLE empleado 
    ADD CONSTRAINT empleado_ck_sueldo_minimo 
    CHECK (sueldo_base >= 400000);
    
ALTER TABLE vendedor 
    ADD CONSTRAINT vendedor_ck_comision 
    CHECK (comision_venta BETWEEN 0 AND 0.25);
    
ALTER TABLE producto 
    ADD CONSTRAINT producto_ck_stock_minimo 
    CHECK (stock_minimo >= 3);
    
ALTER TABLE proveedor 
    ADD CONSTRAINT proveedor_un_email 
    UNIQUE (email);
    
ALTER TABLE marca 
    ADD CONSTRAINT marca_un_nombre 
    UNIQUE (nombre_marca);

ALTER TABLE detalle_venta 
    ADD CONSTRAINT detalle_venta_ck_cantidad 
    CHECK (cantidad >= 1);

--CASO 3 

CREATE SEQUENCE salud_seq
    START WITH 2050
    INCREMENT BY 10
    NOCACHE;
    
CREATE SEQUENCE empleado_seq
    START WITH 750
    INCREMENT BY 3
    NOCACHE;
    
--POBLAR TABLAS
INSERT INTO region (id_region, nom_region) VALUES (1, 'Region Metropolitana');
INSERT INTO region (id_region, nom_region) VALUES (2, 'Region de Valparaíso');
INSERT INTO region (id_region, nom_region) VALUES (3, 'Region del Biobío');
INSERT INTO region (id_region, nom_region) VALUES (4, 'Region del Los Lagos');

INSERT INTO afp (nom_afp) VALUES ('Habitat');
INSERT INTO afp (nom_afp) VALUES ('Coprum');
INSERT INTO afp (nom_afp) VALUES ('Provida');
INSERT INTO afp (nom_afp) VALUES ('PlanVital');

INSERT INTO salud (id_salud, nom_salud) VALUES (salud_seq.NEXTVAL, 'Fonasa');
INSERT INTO salud (id_salud, nom_salud) VALUES (salud_seq.NEXTVAL, 'Isapre Colmena');
INSERT INTO salud (id_salud, nom_salud) VALUES (salud_seq.NEXTVAL, 'Isapre Banmedica');
INSERT INTO salud (id_salud, nom_salud) VALUES (salud_seq.NEXTVAL, 'Isapre Cruz Blanca');

INSERT INTO medio_pago (id_mpago, nombre_mpago) VALUES (1, 'Efectivo');
INSERT INTO medio_pago (id_mpago, nombre_mpago) VALUES (2, 'Tarjeta de Debito');
INSERT INTO medio_pago (id_mpago, nombre_mpago) VALUES (3, 'Tarjeta de Crédito');
INSERT INTO medio_pago (id_mpago, nombre_mpago) VALUES (5, 'Cheque');

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (empleado_seq.NEXTVAL, '11111111-1', 'Marcela', 'González', 'Perez', DATE '2022-03-15', 950000, 80000, 'S', 'Administrativo', NULL, 2050, 210);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (empleado_seq.NEXTVAL, '22222222-2', 'Jose', 'Muñoz', 'Ramirez', DATE '2011-07-10', 900000, 75000, 'S', 'Administrativo', NULL, 2060, 216);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (empleado_seq.NEXTVAL, '33333333-3', 'Veronica', 'Soto', 'Alarcon', DATE '2020-01-05', 880000, 70000, 'S', 'Vendedor', 750, 2060, 228);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (empleado_seq.NEXTVAL, '44444444-4', 'Luis', 'Reyes', 'Fuentes', DATE '2023-04-01', 560000, NULL, 'S', 'Vendedor', 750, 2070, 228);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (empleado_seq.NEXTVAL, '55555555-5', 'Claudia', 'Fernandez', 'Lagos', DATE '2023-04-15', 600000, NULL, 'S', 'Vendedor', 753, 2070, 216);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (empleado_seq.NEXTVAL, '66666666-6', 'Carlos', 'Navarro', 'Vega', DATE '2023-05-01', 610000, NULL, 'S', 'Administrativo', 753, 2060, 210);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (empleado_seq.NEXTVAL, '77777777-7', 'Javiera', 'Pino', 'Rojas', DATE '2023-05-10', 650000, NULL, 'S', 'Administrativo', 750, 2050, 210);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (empleado_seq.NEXTVAL, '88888888-8', 'Diego', 'Mella', 'Contreras', DATE '2023-05-12', 620000, NULL, 'S', 'Vendedor', 750, 2060, 216);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (empleado_seq.NEXTVAL, '99999999-9', 'Fernanda', 'Salas', 'Herrera', DATE '2023-05-18', 570000, NULL, 'S', 'Vendedor', 753, 2070, 228);

INSERT INTO empleado (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno, fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp) 
VALUES (empleado_seq.NEXTVAL, '10101010-0', 'Tomas', 'Vidal', 'Espinoza', DATE '2023-06-01', 530000, NULL, 'S', 'Vendedor', NULL, 2050, 222);



--CASO 4 
 --INFORME 1 
 
SELECT 
    id_empleado AS IDENTIFICADOR,
    nombre_empleado || ' ' || apellido_paterno || ' ' || apellido_materno AS "Nombre completo",
    sueldo_base AS SALARIO,
    bono_jefatura AS BONIFICACION,
    (sueldo_base + bono_jefatura) AS "SALARIO SIMULADO"
FROM empleado 
WHERE activo = 'S'
  AND bono_jefatura IS NOT NULL
ORDER BY "SALARIO SIMULADO" DESC, apellido_paterno DESC;

 --INFORME 2 
SELECT 
    nombre_empleado || ' ' || apellido_paterno || ' ' || apellido_materno AS EMPLEADO,
    sueldo_base AS SUELDO,
    sueldo_base * 0.08 AS "POSIBLE AUMENTO",
    sueldo_base * 1.08 AS "SALARIO SIMULADO"
FROM empleado
WHERE sueldo_base BETWEEN 550000 AND 800000
ORDER BY SUELDO ASC;



