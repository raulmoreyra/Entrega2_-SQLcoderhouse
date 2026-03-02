SELECT * FROM categoria;

INSERT INTO Categoria (id_categoria, nombre_categoria) VALUES
(1, 'Herramientas'),
(2, 'Pinturas'),
(3, 'Electricidad'),
(4, 'Plomeria'),
(5, 'Construccion');


SELECT * FROM Proveedor;

INSERT INTO Proveedor (id_proveedor, nombre, telefono) VALUES
(1, 'Distribuidora Centro', '3511000001'),
(2, 'Industrial Tools SA', '3511000002'),
(3, 'Pinturerias del Norte', '3511000003'),
(4, 'Electro Supply', '3511000004'),
(5, 'Materiales Cordoba', '3511000005');

SELECT * FROM Cliente;
INSERT INTO Cliente (id_cliente, nombre, apellido, telefono, email) VALUES
(1, 'Juan', 'Perez', '3512000001', 'juan@email.com'),
(2, 'Maria', 'Lopez', '3512000002', 'maria@email.com'),
(3, 'Carlos', 'Gomez', '3512000003', 'carlos@email.com'),
(4, 'Lucia', 'Martinez', '3512000004', 'lucia@email.com'),
(5, 'Pedro', 'Sanchez', '3512000005', 'pedro@email.com'),
(6, 'Ana', 'Torres', '3512000006', 'ana@email.com'),
(7, 'Diego', 'Ruiz', '3512000007', 'diego@email.com'),
(8, 'Laura', 'Fernandez', '3512000008', 'laura@email.com'),
(9, 'Miguel', 'Castro', '3512000009', 'miguel@email.com'),
(10, 'Sofia', 'Ramirez', '3512000010', 'sofia@email.com'),
(11, 'Constructora Sur', 'SRL', '3512000011', 'contacto@constructora.com'),
(12, 'Obras del Centro', 'SA', '3512000012', 'ventas@obrascentro.com');

SELECT * FROM Medio_Pago;
INSERT INTO Medio_Pago (id_medio_pago, descripcion) VALUES
(1, 'Efectivo'),
(2, 'Tarjeta de Credito'),
(3, 'Transferencia'),
(4, 'Debito');


SELECT * FROM Producto;
INSERT INTO Producto (id_producto, nombre_producto, precio, stock, id_categoria, id_proveedor) VALUES
(1, 'Martillo', 5000, 80, 1, 1),
(2, 'Taladro', 25000, 30, 1, 2),
(3, 'Llave Inglesa', 7000, 40, 1, 2),
(4, 'Destornillador', 3000, 100, 1, 1),
(5, 'Pintura Blanca 20L', 18000, 50, 2, 3),
(6, 'Pintura Latex 10L', 12000, 60, 2, 3),
(7, 'Rodillo', 3000, 70, 2, 3),
(8, 'Cable 2mm', 1500, 200, 3, 4),
(9, 'Enchufe Doble', 1200, 150, 3, 4),
(10, 'Llave Termica', 9000, 40, 3, 4),
(11, 'Caño PVC 1m', 2000, 120, 4, 1),
(12, 'Codo PVC', 800, 200, 4, 1),
(13, 'Cemento 50kg', 9500, 100, 5, 5),
(14, 'Arena 1m3', 15000, 30, 5, 5),
(15, 'Cal Hidratada', 4000, 60, 5, 5),
(16, 'Amoladora', 22000, 25, 1, 2),
(17, 'Extensor 5m', 2500, 90, 3, 4),
(18, 'Silicona', 1800, 110, 4, 1),
(19, 'Brocha', 1500, 80, 2, 3),
(20, 'Nivel', 6000, 35, 1, 2);


SELECT * FROM Venta;
INSERT INTO Venta (id_venta, id_cliente, fecha_venta, id_medio_pago, total) VALUES
(1, 1, '2025-10-01', 1, 0.00),
(2, 2, '2025-10-02', 2, 0.00),
(3, 3, '2025-10-03', 3, 0.00),
(4, 4, '2025-10-04', 4, 0.00),
(5, 5, '2025-10-05', 1, 0.00),
(6, 6, '2025-10-06', 2, 0.00),
(7, 7, '2025-10-07', 3, 0.00),
(8, 8, '2025-10-08', 4, 0.00),
(9, 9, '2025-10-09', 1, 0.00),
(10, 10, '2025-10-10', 2, 0.00),
(11, 11, '2025-10-11', 3, 0.00),
(12, 12, '2025-10-12', 4, 0.00),
(13, 1, '2025-10-13', 2, 0.00),
(14, 2, '2025-10-14', 1, 0.00),
(15, 3, '2025-10-15', 3, 0.00),
(16, 4, '2025-10-16', 4, 0.00),
(17, 5, '2025-10-17', 1, 0.00),
(18, 6, '2025-10-18', 2, 0.00),
(19, 7, '2025-10-19', 3, 0.00),
(20, 8, '2025-10-20', 4, 0.00);



SELECT * FROM Detalle_Venta;
INSERT INTO Detalle_Venta (id_detalle, id_venta, id_producto, cantidad, precio_unitario) VALUES

(1, 1, 1, 2, 5000),
(2, 1, 4, 3, 3000),

(3, 2, 2, 1, 25000),
(4, 2, 7, 2, 3000),

(5, 3, 5, 2, 18000),
(6, 3, 19, 4, 1500),

(7, 4, 8, 10, 1500),
(8, 4, 9, 6, 1200),

(9, 5, 3, 1, 7000),
(10, 5, 18, 5, 1800),

(11, 6, 6, 2, 12000),
(12, 6, 7, 3, 3000),

(13, 7, 11, 8, 2000),
(14, 7, 12, 10, 800),

(15, 8, 10, 1, 9000),
(16, 8, 17, 4, 2500),

(17, 9, 13, 3, 9500),
(18, 9, 15, 2, 4000),

(19, 10, 1, 1, 5000),
(20, 10, 20, 2, 6000),

(21, 11, 13, 10, 9500),
(22, 11, 14, 2, 15000),

(23, 12, 5, 3, 18000),
(24, 12, 7, 4, 3000),

(25, 13, 2, 1, 25000),
(26, 13, 16, 1, 22000),

(27, 14, 4, 5, 3000),
(28, 14, 19, 6, 1500),

(29, 15, 8, 15, 1500),
(30, 15, 9, 10, 1200),

(31, 16, 6, 1, 12000),
(32, 16, 3, 2, 7000),

(33, 17, 11, 5, 2000),
(34, 17, 18, 6, 1800),

(35, 18, 1, 3, 5000),
(36, 18, 20, 2, 6000),

(37, 19, 10, 2, 9000),
(38, 19, 17, 3, 2500),

(39, 20, 5, 1, 18000),
(40, 20, 13, 4, 9500);