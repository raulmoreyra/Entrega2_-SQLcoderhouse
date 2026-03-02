DELIMITER $$

CREATE FUNCTION fn_total_venta(p_id_venta INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_total DECIMAL(10,2);

    SELECT IFNULL(SUM(cantidad * precio_unitario),0)
    INTO v_total
    FROM Detalle_Venta
    WHERE id_venta = p_id_venta;

    RETURN v_total;
END $$

DELIMITER ;
SELECT fn_total_venta(1);


DELIMITER $$

CREATE FUNCTION fn_cantidad_ventas_cliente(p_id_cliente INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_cantidad INT;

    SELECT COUNT(*)fn_cantidad_ventas_clientefn_total_venta
    INTO v_cantidad
    FROM Venta
    WHERE id_cliente = p_id_cliente;

    RETURN v_cantidad;
END $$

DELIMITER ;


SELECT fn_total_venta(3)

SELECT fn_cantidad_ventas_cliente(1)