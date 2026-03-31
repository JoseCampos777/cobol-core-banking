-- =============================================
-- DESCRIPCIÓN: Definición de Tabla para Core Banking
-- ORIGEN: Migración Legacy COBOL 
-- BASE DE DATOS: Oracle (Esquema HR)
-- TABLA: HR.TBL_CORE_BANKING
-- =============================================
CREATE TABLE HR.TBL_CORE_BANKING (
    CUENTA  VARCHAR2(10) PRIMARY KEY,
    NOMBRE  VARCHAR2(50),
    TIPO    VARCHAR2(1),
    SALDO   NUMBER(15,2),
    INTERES NUMBER(7,5) 
);

COMMENT ON COLUMN HR.TBL_CORE_BANKING.INTERES IS 'Tasa diaria con precisión de 5 decimales del Mainframe';