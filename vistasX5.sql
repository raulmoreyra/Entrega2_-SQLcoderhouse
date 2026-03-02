#VISTAS BÁSICAS

CREATE VIEW vw_lista_clientes AS
SELECT id_cliente, nombre, apellido
FROM Cliente;

SELECT * FROM vw_lista_clientes

________________________
# vw_lista_productos

CREATE VIEW vw_lista_productos AS
SELECT id_producto, nombre_producto, precio, stock
FROM Producto;
SELECT * FROM vw_lista_productos

-____________________________
#vw_ventas_basicas

CREATE VIEW vw_ventas_basicas AS
SELECT v.id_venta,
       v.fecha_venta,
       c.nombre,
       v.total
FROM Venta v
JOIN Cliente c ON v.id_cliente = c.id_cliente;
SELECT * FROM vw_ventas_basicas

_--_____________________
#vw_detalle_simple
CREATE VIEW vw_detalle_simple AS
SELECT dv.id_venta,
       p.nombre_producto AS producto,
       dv.cantidad
FROM Detalle_Venta dv
JOIN Producto p ON dv.id_producto = p.id_producto;
SELECT * FROM vw_detalle_simple

____________________
#vw_total_por_medio_pago
CREATE VIEW vw_total_por_medio_pago AS
SELECT mp.descripcion,
       SUM(v.total) AS total_facturado
FROM Venta v
JOIN Medio_Pago mp ON v.id_medio_pago = mp.id_medio_pago
GROUP BY mp.descripcion;
SELECT * FROM vw_total_por_medio_pago