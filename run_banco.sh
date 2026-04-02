#!/bin/bash
# ========================================================================
# JCL BANCARIO - PROCESAMIENTO BATCH DE INTERESES
# ESTE SCRIPT ASUME QUE 'cuentas.dat' YA EXISTE EN EL DIRECTORIO
# ========================================================================
# STEP 10: LIMPIEZA DE BINARIOS PREVIOS
echo "STEP 10: LIMPIANDO EJECUTABLES ANTIGUOS..."
rm -f intereses

# STEP 20: VERIFICACIÓN DE ARCHIVO MAESTRO
if [ ! -f cuentas.dat ]; then
    echo "ERROR CRITICO: ARCHIVO cuentas.dat NO ENCONTRADO."
    exit 1
fi

# STEP 30: COMPILACION DEL MOTOR COBOL
echo "STEP 30: COMPILANDO MOTOR COBOL (MODO FREE)..."
docker exec -it gnucobol cobc -x -free -o intereses intereses.cob

if [ $? -ne 0 ]; then
    echo "ERROR: LA COMPILACION TRONO. REVISAR CODIGO."
    exit 1
fi

# STEP 40: EJECUCION DEL PROCESO BATCH
echo "STEP 40: DISPARANDO PROCESO DIARIO..."
echo "------------------------------------------------------------"
docker exec -it gnucobol ./intereses
echo "------------------------------------------------------------"

# STEP 50: FINALIZACION
echo "STEP 50: JOB FINALIZADO CON EXITO."