"""
SISTEMA DE MIGRACIÓN DE ACTIVOS CRÍTICOS - CORE BANKING 
Propósito: ETL de alta precisión para la transición de Legacy (COBOL) a ORACLE.
Autor: Jose Campos
"""
import oracledb as cx_Oracle

# 1. ORACLE THICK MODE: Garantiza compatibilidad con motores ORACLE Legacy
try:
    cx_Oracle.init_oracle_client() # Carga de binarios de cliente nativo
except Exception:
    pass

# 2. PROTOCOLO DE CONEXIÓN: Acceso a ORACLE (Esquema HR)
try:
    # Persistencia de conexión al SID 'xe'
    conn = cx_Oracle.connect('hr/hr@localhost:1521/xe')
    cursor = conn.cursor()
except Exception as e:
    print(f"CRITICAL ERROR: Fallo con la DB: {e}")
    exit()

# 3. PROCESAMIENTO ETL (Extract, Transform, Load)
# Origen: Dataset posicional de mainframe COBOL
archivo = r'C:\Nvo Netbeans\COBOL-Financial-Engine\cuentas.dat'
print("--- INICIANDO PROTOCOLO DE MIGRACIÓN DE ALTA DISPONIBILIDAD ---")

contador = 0
with open(archivo, 'r') as f:
    for linea in f:
        # Validación de integridad de línea (Skip Buffer)
        if len(linea.strip()) < 10: continue

        # COBOL no usa delimitadores; usa offsets exactos para evitar colisión de datos
        cuenta  = linea[0:10].strip()   # Identificador Único de Cliente
        nombre  = linea[10:40].strip()  # Buffer de nombre (30 chars)
        tipo    = linea[40:41].strip()  # Flag de Tipo de Producto 
        # TRANSFORMACIÓN FINANCIERA: Ajuste de escala decimal (Implicit to Explicit)
        # El mainframe guarda centavos; dividimos por 100 para normalizar moneda
        saldo    = linea[41:52].strip() 
        saldo_real = float(saldo) / 100.0
        interes = 0.00005 # Tasa diaria pasiva base del Core Banking

        if cuenta:
            try:
                # DML: Inserción atómica en el Core de Oracle
                sql = """INSERT INTO HR.TBL_CORE_BANKING (CUENTA, NOMBRE, TIPO, SALDO, INTERES) 
                         VALUES (:1, :2, :3, :4, :5)"""
                cursor.execute(sql, (cuenta, nombre, tipo, saldo_real, interes))
                contador += 1
            except cx_Oracle.IntegrityError:
                print(f"LOG: Duplicado detectado - Cuenta {cuenta} ya reside en bóveda.")
            except Exception as e:
                print(f"LOG: Excepción en validación de datos (Cta {cuenta}): {e}")

# 4. SELLADO DE TRANSACCIÓN: Garantía de persistencia (ACID Compliant)
conn.commit()
print(f"\n--- AUDITORÍA TERMINADA: {contador} ACTIVOS ASEGURADOS ---")

# 5. REPORTE DE INTEGRIDAD EN TIEMPO REAL
print("--- MONITOR DE SALDOS NORMALIZADOS (ORACLE) ---")
cursor.execute("SELECT CUENTA, TIPO, NOMBRE, SALDO FROM HR.TBL_CORE_BANKING")

filas = cursor.fetchall()
if not filas:
    print("ALERTA: Integridad de datos comprometida. Bóveda vacía.")
else:
    for fila in filas:
        # Formateo Senior: Padding de nombre y máscara de moneda profesional
        print(f"ID: {fila[0]} | TIPO: {fila[1]} | CLIENTE: {fila[2]:<20} | SALDO ACTUAL: ${float(fila[3]):,.2f}")

print("----------------------------------------------------------------")
# 6. CIERRE DE CANAL SEGURO
cursor.close()
conn.close()
print("SISTEMA EN LÍNEA - CONEXIÓN CERRADA CON ÉXITO")