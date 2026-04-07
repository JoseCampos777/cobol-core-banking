# Financial Engine & Legacy Integration

Este repositorio contiene la arquitectura de procesamiento core, integrando sistemas Legacy con orquestación moderna mediante Docker.

![Flujo de Integración](flujo_arquitectura.jpg)

## Estructura del Proyecto / Project Structure

A continuación se detallan los activos críticos alojados en la carpeta `cobol_data`, los cuales forman parte del flujo de procesamiento bancario:

| Archivo / File | Descripción (Español) | Description (English) |
| :--- | :--- | :--- |
| **intereses.cob** | Código fuente en COBOL del motor de cálculo de intereses. | COBOL source code for the interest calculation engine. |
| **cuentas.dat** | Archivo maestro de datos con saldos y cuentas posicionales. | Master data file containing balances and positional accounts. |
| **run_banco.sh** | Orquestador (JCL) que compila y ejecuta procesos vía Docker. | Orchestrator (JCL) for compiling and running processes via Docker. |
| **legacy_to_oracle_migration.py** | Script Python para migración de datos planos a Oracle 11g. | Python script for flat-file to Oracle 11g database migration. |
| **script_TBL_CORE_BANKING.sql** | Esquemas y tablas para Oracle 11g XE. | Schema and table definitions for Oracle 11g XE. |

### Despliegue de Infraestructura (Docker Compose)

Para garantizar la integridad del sistema y la portabilidad del motor GnuCOBOL, toda la solución se ejecuta en contenedores aislados:

1. **Compilación y Ejecución Manual:**
   ```bash
   # Compilar dentro del contenedor
   docker exec -it gnucobol cobc -x -free -o intereses intereses.cob
   
   # Ejecutar proceso batch
   docker exec -it gnucobol ./intereses
   
---

## Contact / Contacto

**If you are interested in consulting regarding Legacy Systems modernization, Docker architecture, or Oracle database integrations:**
*Si estás interesado en consultoría sobre modernización de sistemas Legacy, arquitectura Docker o integraciones Oracle:*

* **Email:** [josep77sv@gmail.com](mailto:josep77sv@gmail.com)
* **Location:** **El Salvador 🇸🇻** (Available for remote projects)

---

> *"Transforming the code of the past with the infrastructure of the future."*
> *"Transformando el código del pasado con la infraestructura del futuro."*