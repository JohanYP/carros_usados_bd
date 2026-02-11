CREATE TABLE marca(
id SERIAL PRIMARY KEY,
nombre VARCHAR(20) NOT NULL UNIQUE,
pais VARCHAR(20) NOT NULL
);

CREATE TABLE carros (
 placa VARCHAR(6) PRIMARY KEY NOT NULL UNIQUE CHECK (placa ~ '^[A-Z]{3}[0-9]{3}$'),
 nombre_marca VARCHAR(20) REFERENCES  marca(nombre),
 linea VARCHAR(20),
 ano INT NOT NULL,
 color VARCHAR(20) NOT NULL,
 cilindraje VARCHAR(10) NOT NULL,
 motor VARCHAR(7) NOT NULL,
 chasis_vin VARCHAR(17)NOT NULL UNIQUE,
 combustible VARCHAR(10) NOT NULL
);

CREATE TABLE vendedores(
 cedula VARCHAR(10) PRIMARY KEY NOT NULL UNIQUE,
 nombre VARCHAR(20) NOT NULL,
 primer_apellido VARCHAR(10) NOT NULL,
 segundo_apellido VARCHAR(10),
 telefono VARCHAR(10) NOT NULL,
 email VARCHAR(50) NOT NULL UNIQUE,
 direccion VARCHAR(100) NOT NULL
);

CREATE TABLE clientes(
cedula VARCHAR(10) PRIMARY KEY NOT NULL UNIQUE,
nombre VARCHAR(20) NOT NULL,
primer_apellido VARCHAR(15) NOT NULL,
segundo_apellido VARCHAR(15),
telefono VARCHAR(10) NOT NULL,
email VARCHAR(50) NOT NULL UNIQUE,
ciudad VARCHAR (20)NOT NULL
);

CREATE TABLE factura(
numero_factura VARCHAR(15) PRIMARY KEY NOT NULL UNIQUE,
factura_placa VARCHAR(6) REFERENCES  carros(placa),
factua_cliente VARCHAR(10) REFERENCES  clientes(cedula),
factura_venderdor VARCHAR(10) REFERENCES vendedores(cedula),
fecha_venta DATE NOT NULL,
iva DECIMAL(10,2) NOT NULL,
total DECIMAL (12,2) NOT NULL
);

CREATE TABLE soat (
placa VARCHAR(6) REFERENCES  carros(placa),
vigencia DATE NOT NULL,
aseguradora VARCHAR(20) NOT NULL
);

CREATE TABLE tecnomecanica (
tecnomecanica_placa VARCHAR(6) REFERENCES carros(placa),
vigencia DATE NOT NULL,
centro_diagnostico VARCHAR(50) NOT NULL
);

CREATE TABLE licencia_transito (
placa VARCHAR(6) REFERENCES  carros(placa),
vigencia DATE NOT NULL,
organismo_transito VARCHAR(20) NOT NULL
);

CREATE TABLE multas (
placa VARCHAR(6) REFERENCES carros(placa),
fecha DATE NOT NULL,
monto DECIMAL(12,2) NOT NULL,
descripcion VARCHAR(100),
pagada BOOLEAN NOT NULL
);

CREATE TABLE inventario (
placa VARCHAR(6) REFERENCES carros(placa),
disponible BOOLEAN NOT NULL,
fecha_ingreso DATE NOT NULL,
precio_de_compra DECIMAL(12,2) NOT NULL,
costo_mantenimiento DECIMAL(12,2) NOT NULL
);

CREATE TABLE propietarios (
placa VARCHAR(6) REFERENCES  carros(placa),
cedula VARCHAR(10) PRIMARY KEY NOT NULL UNIQUE,
fecha_inicio DATE NOT NULL,
fecha_fin DATE NOT NULL
);

CREATE TABLE estado_mecanico (
placa VARCHAR(6) REFERENCES carros(placa),
fecha_peritaje DATE NOT NULL,
descripcion VARCHAR(100),
costo DECIMAL(12,2) NOT NULL
);

