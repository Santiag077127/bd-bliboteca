# Shopping Cart DB - Control de Versionamiento

Repositorio para el control de versiones de la base de datos del sistema Shopping Cart utilizando Liquibase.

## 📋 Descripción

Este repositorio contiene todos los scripts de base de datos organizados de manera estructurada para facilitar el versionamiento, despliegue y mantenimiento de los cambios en la base de datos mediante Liquibase.

## 📁 Estructura del Repositorio

```
shopping-cart-db/
├── 01_tables/              # Definiciones de tablas
├── 02_views/               # Vistas de base de datos
├── 03_functions/           # Funciones almacenadas
├── 04_procedures/          # Procedimientos almacenados
├── 05_triggers/            # Triggers
├── 06_indexes/             # Índices
├── 07_materialized_views/  # Vistas materializadas
├── 08_types/               # Tipos de datos personalizados
├── 09_inserts/             # Scripts de inserción de datos
├── 10_updates/             # Scripts de actualización de datos
├── 11_rollbacks/           # Scripts de rollback
└── README.md               # Este archivo
```

### Descripción de Carpetas

| Carpeta | Propósito |
|---------|-----------|
| `01_tables` | Contiene todos los scripts de creación y modificación de tablas |
| `02_views` | Vistas SQL para consultas complejas |
| `03_functions` | Funciones almacenadas reutilizables |
| `04_procedures` | Procedimientos almacenados para lógica de negocio |
| `05_triggers` | Triggers para automatización de eventos |
| `06_indexes` | Definiciones de índices para optimización |
| `07_materialized_views` | Vistas materializadas para mejorar rendimiento |
| `08_types` | Tipos de datos personalizados |
| `09_inserts` | Scripts de inserción de datos (maestros, catálogos) |
| `10_updates` | Scripts de actualización de datos existentes |
| `11_rollbacks` | Scripts para revertir cambios cuando sea necesario |

## 🚀 Uso de Liquibase

### Prerequisitos

- Liquibase instalado (versión 4.x o superior)
- Acceso a la base de datos
- Archivo de configuración `liquibase.properties`

### Convenciones de Nombrado

Los archivos deben seguir el siguiente formato:

```
YYYYMMDD_HHMM_descripcion_descriptiva.sql
```

**Ejemplo:** `20260325_1430_crear_tabla_productos.sql`

### Changelog Principal

Crear un archivo `changelog-master.xml` que incluya todos los changesets:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<databaseChangeLog
    xmlns="http://www.liquibase.org/xml/ns/dbchangelog"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:schemaLocation="http://www.liquibase.org/xml/ns/dbchangelog
    http://www.liquibase.org/xml/ns/dbchangelog/dbchangelog-4.0.xsd">

    <includeAll path="01_tables/"/>
    <includeAll path="02_views/"/>
    <includeAll path="03_functions/"/>
    <!-- ... resto de carpetas ... -->
</databaseChangeLog>
```

### Comandos Principales

```bash
# Verificar cambios pendientes
liquibase status

# Aplicar cambios
liquibase update

# Hacer rollback del último cambio
liquibase rollback-count 1

# Generar SQL sin ejecutar
liquibase update-sql

# Validar changelog
liquibase validate
```

## 📝 Formato de Changesets

Cada archivo SQL debe incluir el formato de changeset de Liquibase:

```sql
--liquibase formatted sql

--changeset autor:id_unico
CREATE TABLE productos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
--rollback DROP TABLE productos;
```

## 🔄 Flujo de Trabajo

1. **Crear nuevo script** en la carpeta correspondiente
2. **Seguir convenciones** de nombrado
3. **Incluir rollback** cuando sea posible
4. **Probar en ambiente de desarrollo**
5. **Validar** con `liquibase validate`
6. **Aplicar cambios** con `liquibase update`
7. **Commit** al repositorio

## ⚙️ Configuración

Crear un archivo `liquibase.properties`:

```properties
changeLogFile=changelog-master.xml
url=jdbc:postgresql://localhost:5432/shopping_cart
username=db_user
password=db_password
driver=org.postgresql.Driver
```

## 📌 Mejores Prácticas

- ✅ Nunca modificar changesets ya aplicados
- ✅ Incluir siempre scripts de rollback
- ✅ Usar nombres descriptivos para los archivos
- ✅ Probar en desarrollo antes de producción
- ✅ Mantener un changeset por archivo
- ✅ Documentar cambios complejos
- ❌ No eliminar archivos históricos
- ❌ No modificar el orden de ejecución

## 📚 Recursos Adicionales

- [Documentación oficial de Liquibase](https://docs.liquibase.com/)
- [Best Practices](https://docs.liquibase.com/concepts/bestpractices.html)
- [Changelog Formats](https://docs.liquibase.com/concepts/changelogs/home.html)

## 👥 Contribución

Para contribuir a este repositorio:

1. Crear un branch para tus cambios
2. Seguir las convenciones establecidas
3. Probar los cambios localmente
4. Crear un Pull Request con descripción detallada

## 📄 Licencia

Este proyecto es parte del sistema Shopping Cart de CORHUILA.
