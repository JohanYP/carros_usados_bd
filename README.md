# Base de Datos Compra-Venta Carros Usados 

Proyecto para Sistemas de Gestión de Bases de Datos
Esquema relacional normalizado (3FN) para gestionar inventario, ventas y trámites RUNT.

## Estructura
- **Tablas Principales**: `carros` (eje central), `vendedores`, `clientes`.
- **Trámites**: `soat`, `tecnomecanica`, `multas` (conectados por placa).
- **Negocio**: `factura`, `inventario`, `propietarios` (historial)
.
## Cómo Ejecutar (Orden Estricto) 

```bash
# 1. Crear Base de Datos (usuario por defecto 'postgres')
psql -U postgres -f create_bd.sql

# 2. Crear Tablas (conecta a bd 'carros_usados')
psql -U postgres -d carros_usados -f schema.sql

# 3. Insertar Datos Masivos
psql -U postgres -d carros_usados -f seed.sql

### Usando pgAdmin (Gráfico)

1. **Crear BD**: 
   - Abre Query Tool en `postgres`.
   - Carga `create_bd.sql` -> Presiona F5.
   
2. **Crear Tablas**: 
   - Conéctate a la nueva base de datos `carros_usados`.
   - Abre Query Tool nuevo.
   - Carga `schema.sql` -> Presiona F5.

3. **Cargar Datos**: 
   - En el mismo Query Tool.
   - Carga `seed.sql` -> Presiona F5.
   - *¡Listo! Base de datos llena.*

## Autor
Johan Danilo Yandun Perez - Ingeniería Informatica


