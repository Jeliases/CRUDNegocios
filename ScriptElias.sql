use Negocios2022
go


Create table RRHH.Administrativo(
	idAdm char(5) primary key,
	nomAdm varchar(40) not null,
	apeAdm varchar(40) not null,
	fechaNac date not null,
	idCargo int references RRHH.Cargos,
	numDNI char(8)
)

CREATE TABLE RRHH.Consumidor(
	idAdm CHAR(5) PRIMARY KEY,
	nomAdm VARCHAR(40) NOT NULL,
	apeAdm VARCHAR(40) NOT NULL,
	fechaNac DATE NOT NULL,
	idCargo INT REFERENCES RRHH.Cargos,
	numDNI CHAR(8)
);
GO


--------------

CREATE PROCEDURE usp_agrega_administrativo
	@idAdm CHAR(5),
	@nomAdm VARCHAR(40),
	@apeAdm VARCHAR(40),
	@fechaNac DATE,
	@idCargo INT,
	@numDNI CHAR(8)

AS
BEGIN
	INSERT INTO RRHH.Administrativo (idAdm, nomAdm, apeAdm, fechaNac, idCargo, numDNI)
	VALUES (@idAdm, @nomAdm, @apeAdm, @fechaNac, @idCargo, @numDNI)
END
GO

-- 
CREATE PROCEDURE usp_actualizar_administrativo
	@idAdm CHAR(5),
	@nomAdm VARCHAR(40),
	@apeAdm VARCHAR(40),
	@fechaNac DATE,
	@idCargo INT,
	@numDNI CHAR(8)
AS
BEGIN
	UPDATE RRHH.Administrativo
	SET nomAdm = @nomAdm,
		apeAdm = @apeAdm,
		fechaNac = @fechaNac,
		idCargo = @idCargo,
	
		numDNI = @numDNI
	WHERE idAdm = @idAdm
END
GO


CREATE PROCEDURE usp_listar_administrativo
AS
BEGIN
	SELECT * FROM RRHH.Administrativo
END
GO


CREATE PROCEDURE usp_listar_cargos
AS
BEGIN
	SELECT idCargo, desCargo FROM RRHH.Cargos
END
GO


SELECT * FROM RRHH.Cargos
go


CREATE PROCEDURE usp_eliminar_administrativo
    @idAdm CHAR(5)
AS
BEGIN
    DELETE FROM RRHH.Administrativo
    WHERE idAdm = @idAdm
END
GO


----------------------------------------------------------

CREATE PROCEDURE usp_monto_por_cliente_ano
    @anio INT
AS
BEGIN
    SELECT 
        c.NomCliente,
        c.DirCliente,
        SUM(d.PrecioUnidad * d.Cantidad * (1 - d.Descuento)) AS MontoTotal
    FROM Ventas.PedidosCabe pc
    INNER JOIN Ventas.PedidosDeta d ON pc.IdPedido = d.IdPedido
    INNER JOIN Ventas.Clientes c ON pc.IdCliente = c.IdCliente
    WHERE YEAR(pc.FechaPedido) = @anio
    GROUP BY c.NomCliente, c.DirCliente
END
GO


USE Negocios2022;
GO

DROP PROCEDURE usp_monto_por_cliente_ano;




