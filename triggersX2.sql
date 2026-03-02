#TRIGGERS 1
DELIMITER //

CREATE TRIGGER trg_descuento_stock
AFTER INSERT ON Detalle_Venta
FOR EACH ROW
BEGIN
    UPDATE Producto
    SET stock = stock - NEW.cantidad
    WHERE id_producto = NEW.id_producto;
END //

DELIMITER ;

INSERT INTO Detalle_Venta (id_venta, id_producto, cantidad, precio_unitario)
VALUES (1, 3, 2, 1500);

#Entonces:

#NEW.id_producto = 3

#NEW.cantidad = 2

#Y el stock se reduce automáticamente.

#TRIGGERS 2

DELIMITER //

CREATE TRIGGER trg_calcular_subtotal
BEFORE INSERT ON Detalle_Venta
FOR EACH ROW
BEGIN
    SET NEW.subtotal = NEW.cantidad * NEW.precio_unitario;
END //

DELIMITER ;

INSERT INTO Detalle_Venta (id_venta, id_producto, cantidad, precio_unitario)
VALUES (1, 3, 2, 1500);

#El sistema guarda:

#subtotal = 3000

#Sin que tengas que calcularlo manualmente.


