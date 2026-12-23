# Base de Datos: `inventario`

Diseñado en **MySQL** para el control de inventario de una empresa generica, donde contiene:
- Trabajadores
- Clientes
- Bodegas
- Pedidos
- Movimientos internos
Con sus respectivos detalles para los casos especiales

---

## Requisitos

- **MySQL 8.0+**
- Cliente SQL o herramientas como **MySQL Workbench** o **AppServ**.

---

## Estructura de la Base de Datos

La base de datos está normalizada en 9 tablas principales:

| Tabla | Descripción | Clave Primaria (PK) | Claves Foráneas (FK) |
| :--- | :--- | :--- | :--- |
| `Clientes` | Registro de clientes que realizan pedidos. | `rut` | — |
| `Trabajadores` | Personal encargado de bodegas, pedidos y movimientos. | `id_trabajador` | — |
| `Productos` | Catálogo general de productos. | `sku` | — |
| `Detalle_Productos` | Stock consolidado por producto (relación 1:1 con `Productos`). | — | `Productos(sku)` |
| `Bodega` | Secciones físicas de almacenamiento y su trabajador responsable. | `seccion` | `Trabajadores(id_trabajador)` |
| `Detalle_Bodega` | Stock específico de cada producto por sección de bodega. | — | `Bodega(seccion)` , `Productos(sku)` |
| `Pedidos` | Pedidos realizados por clientes. | `id_pedido` | `Clientes(rut)` , `Trabajadores(id_trabajador)` |
| `Detalle_Pedidos` | Lista de productos solicitados en cada pedido. | — | `Pedidos(id_pedido)` , `Productos(sku)` |
| `Movimientos` | Historial de movimientos internos o ventas. | `id_movimiento` | `Trabajadores(id_trabajador)`, `Productos(sku)`, `Bodega(seccion)`, `Pedidos(id_pedido)`(opcional) |

---

## Diagrama Entidad-Relación (Mermaid)

Diagrama de la base de datos:
<p align="center">
  <img src="./Images/BD.png" alt="Diagrama ER de la base de datos inventario" />
</p>
