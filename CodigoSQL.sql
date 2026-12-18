IF DB_ID(N'ReclamosDB') IS NULL
BEGIN
    CREATE DATABASE ReclamosDB;
END
GO

USE ReclamosDB;
GO

CREATE TABLE CategoriasReclamos (
    CategoriaID INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_CategoriasReclamos PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Descripcion NVARCHAR(100) NOT NULL,
    Estado BIT NOT NULL CONSTRAINT DF_CategoriasReclamos_Estado DEFAULT (1)
);
GO

CREATE TABLE EstadosReclamos (
    EstadoID INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_EstadosReclamos PRIMARY KEY,
    Descripcion NVARCHAR(100) NOT NULL CONSTRAINT UQ_EstadosReclamos_Descripcion UNIQUE
);
GO

CREATE TABLE Reclamos (
    ReclamoID INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Reclamos PRIMARY KEY,
    NumeroReclamo NVARCHAR(30) NOT NULL CONSTRAINT UQ_Reclamos_NumeroReclamo UNIQUE,
    NombreSolicitante NVARCHAR(150) NOT NULL,
    Documento NVARCHAR(30) NOT NULL,
    Asunto NVARCHAR(150) NOT NULL,
    CategoriaID INT NOT NULL,
    Descripcion NVARCHAR(MAX) NOT NULL,
    EstadoID INT NOT NULL,
    FechaRegistro DATETIME NOT NULL CONSTRAINT DF_Reclamos_FechaRegistro DEFAULT (GETDATE()),
    CONSTRAINT FK_Reclamos_CategoriasReclamos FOREIGN KEY (CategoriaID)
        REFERENCES CategoriasReclamos(CategoriaID),
    CONSTRAINT FK_Reclamos_EstadosReclamos FOREIGN KEY (EstadoID)
        REFERENCES EstadosReclamos(EstadoID)
);
GO

IF NOT EXISTS (SELECT 1 FROM EstadosReclamos)
BEGIN
    INSERT INTO EstadosReclamos (Descripcion) VALUES
        (N'Pendiente'),
        (N'En proceso'),
        (N'Resuelto'),
        (N'Cerrado');
END
GO

IF NOT EXISTS (SELECT 1 FROM CategoriasReclamos)
BEGIN
    INSERT INTO CategoriasReclamos (Nombre, Descripcion, Estado) VALUES
        (N'Soporte Técnico', N'Fallas de acceso, red o plataformas', 1),
        (N'Facturación', N'Cobros, comprobantes y cuotas', 1),
        (N'Atención al Cliente', N'Consultas y seguimiento general', 1),
        (N'Infraestructura Inactiva', N'Categoría deshabilitada para pruebas', 0);
END
GO