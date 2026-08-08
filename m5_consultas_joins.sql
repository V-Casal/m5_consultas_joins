-- Pre-entrega: Consultas con JOINs para el proyecto
-- Título: Cruzando tablas para enriquecer el análisis

-- Nombre: Valentín Casal
-- Fecha: 08/08/2026

/*  CONSULTA 1 - Vista base del proyecto (INNER JOIN)  */

SELECT	-- voy a elegir que columnas mostrar, en base a las que me pide la consigna
		v.fecha_venta, -- muestro la columna de la fecha de la venta, que sale de la tabla de ventas
		c.nombre_cliente, -- muestro la columna del nombre del cliente, que sale de la tabla clientes
		c.segmento, -- muestro el segmento, tambien de la tabla clientes
		t.region, -- muestro la region, que sale de la tabla territorios
		p.nombre_producto, -- muestro el nombre del producto, de la tabla productos
		p.categoria, -- muestro la categoria del producto
		v.cantidad, -- muestro la cantidad vendida que sale de la tabla ventas
		v.precio_unitario, -- el precio unitario
		v.total_venta, -- el total de la venta
		v.canal -- muestro el canal utilizado
FROM ventas v -- la tabla ventas será mi tabla principal (de la izquierda)
	INNER JOIN clientes c ON v.id_cliente = c.id_cliente -- con el inner join muestro todos los clientes a los que se les realizó una venta
	INNER JOIN territorios t ON c.id_territorio = t.id_territorio -- uso inner join para conectar la tabla de clientes con la de territorios a artir del id_territorio
	INNER JOIN productos p ON v.id_producto = p.id_producto; -- con inner join junto la tabla de ventas con la de productos para ver cual fue el producto vendido


/*  CONSULTA 2 - Clientes sin ventas (LEFT JOIN)  */

SELECT -- elijo las columnas que quiero mostrar, en este caso van a ser el nombre del cliente, el email y le fecha de registro, que son de la tabla clientes, a la cual llamé "c"
		c.nombre_cliente,
		c.email,
		c.fecha_registro
FROM clientes c -- la tabla clientes es la de la izquierda
LEFT JOIN ventas v ON c.id_cliente = v.id_cliente -- defino que la tabla de la derecha es la tabla ventas
-- mediante el LEFT JOIN, me va a arrojar todos los clientes tengan o no ventas asociadas
WHERE v.id_cliente IS NULL; -- con el WHERE, le indico que me filtre los clientes que NO tienen ninguna venta asociada


/*  CONSULTA 3 - Productos sin ventas (LEFT JOIN)  */

SELECT -- elijo las columnas que se muestran, para este caso va a ser el nombre del producto, la categoria y el precio. Todas salen de la tabla productos
		p.nombre_producto,
		p.categoria,
		p.precio
FROM productos p -- la tabla productos es la principal (de la izquierda), me va a arrojar TODOS los productos, tengan o no ventas
LEFT JOIN ventas v ON p.id_producto = v.id_producto -- la tabla de la derecha es la tabla ventas y se relacionan mediante id_producto
WHERE v.id_producto IS NULL; -- de esta manera filtro unicamente el producto que NO tiene ventas


/*  CONSULTA 4 - Consolidado por canal (UNION ALL)  */

SELECT canal, SUM(total_venta) AS "Total Facturado", COUNT(*) AS "Cantidad de Ventas" 
-- muestro tres columnas que son el canal, la suma de las ventas de ese canal la cual llamo Total Facturado y la Cantidad de Ventas
FROM (
    SELECT 'Online' AS canal, total_venta
    FROM ventas
    WHERE canal = 'Online' -- me quedo solo con las ventas online
    UNION ALL -- con el UNION ALL se suman todos los valores asi sean repetidos
    SELECT 'Presencial' AS canal, total_venta
    FROM ventas
    WHERE canal = 'Presencial' -- me quedo solo con las ventas presencial
) AS ventas_por_canal -- defino las ventas por canal
GROUP BY canal; -- finalmente agrupo por canal calculando el total de cada uno

