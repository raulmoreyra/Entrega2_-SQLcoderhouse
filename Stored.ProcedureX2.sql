#STORED PROCEDURES 
#Stored Procedure: Registrar una nueva venta
DELIMITER //

CREATE PROCEDURE sp_registrar_venta (
    IN p_id_venta INT,
    IN p_id_cliente INT,
    IN p_fecha DATE,
    IN p_id_medio_pago INT,
    IN p_total DECIMAL(10,2)
)
BEGIN
    INSERT INTO Venta (id_venta, id_cliente, fecha_venta, id_medio_pago, total)
    VALUES (p_id_venta, p_id_cliente, p_fecha, p_id_medio_pago, p_total);
END //

DELIMITER ;
CALL sp_registrar_venta(25, 2, '2025-11-10', 1, 8500.00);
SELECT * FROM venta
___________________________

#Stored Procedure: Consultar ventas de un cliente

DELIMITER //

CREATE PROCEDURE sp_ventas_por_cliente (
    IN p_id_cliente INT
)
BEGIN
    SELECT id_venta, fecha_venta, total
    FROM Venta
    WHERE id_cliente = p_id_cliente;
END //

DELIMITER ;

CALL sp_ventas_por_cliente(2);


