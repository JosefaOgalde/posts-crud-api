-- =============================================
-- Script: Crear Stored Procedures para CRUD de Posts
-- Descripción: Crea los stored procedures para operaciones CRUD
-- =============================================

USE QaFullstackDemo;
GO

-- =============================================
-- SP: Obtener todos los Posts
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_GetAllPosts]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_GetAllPosts];
GO

CREATE PROCEDURE [dbo].[sp_GetAllPosts]
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        [Id],
        [Title],
        [Content],
        [Author],
        [CreatedAt],
        [UpdatedAt]
    FROM [dbo].[Posts]
    ORDER BY [CreatedAt] DESC;
END
GO

PRINT 'Stored Procedure sp_GetAllPosts creado exitosamente.';
GO

-- =============================================
-- SP: Obtener un Post por ID
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_GetPostById]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_GetPostById];
GO

CREATE PROCEDURE [dbo].[sp_GetPostById]
    @Id INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        [Id],
        [Title],
        [Content],
        [Author],
        [CreatedAt],
        [UpdatedAt]
    FROM [dbo].[Posts]
    WHERE [Id] = @Id;
END
GO

PRINT 'Stored Procedure sp_GetPostById creado exitosamente.';
GO

-- =============================================
-- SP: Crear un nuevo Post
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_CreatePost]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_CreatePost];
GO

CREATE PROCEDURE [dbo].[sp_CreatePost]
    @Title NVARCHAR(200),
    @Content NVARCHAR(MAX),
    @Author NVARCHAR(100) = NULL,
    @NewId INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    
    INSERT INTO [dbo].[Posts] ([Title], [Content], [Author], [CreatedAt])
    VALUES (@Title, @Content, @Author, GETDATE());
    
    SET @NewId = SCOPE_IDENTITY();
    
    SELECT 
        [Id],
        [Title],
        [Content],
        [Author],
        [CreatedAt],
        [UpdatedAt]
    FROM [dbo].[Posts]
    WHERE [Id] = @NewId;
END
GO

PRINT 'Stored Procedure sp_CreatePost creado exitosamente.';
GO

-- =============================================
-- SP: Actualizar un Post existente
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_UpdatePost]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_UpdatePost];
GO

CREATE PROCEDURE [dbo].[sp_UpdatePost]
    @Id INT,
    @Title NVARCHAR(200),
    @Content NVARCHAR(MAX),
    @Author NVARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    IF NOT EXISTS (SELECT 1 FROM [dbo].[Posts] WHERE [Id] = @Id)
    BEGIN
        RAISERROR('El Post con ID %d no existe.', 16, 1, @Id);
        RETURN;
    END
    
    UPDATE [dbo].[Posts]
    SET 
        [Title] = @Title,
        [Content] = @Content,
        [Author] = @Author,
        [UpdatedAt] = GETDATE()
    WHERE [Id] = @Id;
    
    SELECT 
        [Id],
        [Title],
        [Content],
        [Author],
        [CreatedAt],
        [UpdatedAt]
    FROM [dbo].[Posts]
    WHERE [Id] = @Id;
END
GO

PRINT 'Stored Procedure sp_UpdatePost creado exitosamente.';
GO

-- =============================================
-- SP: Eliminar un Post
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_DeletePost]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_DeletePost];
GO

CREATE PROCEDURE [dbo].[sp_DeletePost]
    @Id INT
AS
BEGIN
    SET NOCOUNT ON;
    
    IF NOT EXISTS (SELECT 1 FROM [dbo].[Posts] WHERE [Id] = @Id)
    BEGIN
        RAISERROR('El Post con ID %d no existe.', 16, 1, @Id);
        RETURN;
    END
    
    DELETE FROM [dbo].[Posts]
    WHERE [Id] = @Id;
    
    SELECT @Id AS DeletedId;
END
GO

PRINT 'Stored Procedure sp_DeletePost creado exitosamente.';
GO

PRINT 'Todos los Stored Procedures creados exitosamente.';
GO
