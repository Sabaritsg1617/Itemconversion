/*  Form Property values for every form except Quotation (which keeps its own table and SPs).
    One row per form (ModuleID), record (RefID) and property. Used by App_Code/FormPropertyStore.vb.
    Run once per database, before publishing the code: every form asks USP_S_FormPropertyEnabled.
    Safe to run again: existing data is kept.  */

-- An earlier version of this script named the table tFormPropertyValues: rename it, with its data.
IF OBJECT_ID('dbo.tFormPropertyValues', 'U') IS NOT NULL AND OBJECT_ID('dbo.txFormPropertyValues', 'U') IS NULL
BEGIN
    EXEC sp_rename 'dbo.tFormPropertyValues', 'txFormPropertyValues';
    EXEC sp_rename 'dbo.PK_tFormPropertyValues', 'PK_txFormPropertyValues';
    EXEC sp_rename 'dbo.UQ_tFormPropertyValues', 'UQ_txFormPropertyValues';
    IF OBJECT_ID('dbo.FK_tFormPropertyValues_Property', 'F') IS NOT NULL
        EXEC sp_rename 'dbo.FK_tFormPropertyValues_Property', 'FK_txFormPropertyValues_Property';
END
GO

IF OBJECT_ID('dbo.txFormPropertyValues', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.txFormPropertyValues
    (
        ValueID     INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_txFormPropertyValues PRIMARY KEY,
        ModuleID    INT           NOT NULL,   -- ModuleRights.ModuleEnumtype
        RefID       BIGINT        NOT NULL,   -- id of the record in that form's header table
        PropertyID  INT           NOT NULL,   -- aFormProperties.PropertyID
        Value       VARCHAR(100)  NOT NULL,
        CONSTRAINT UQ_txFormPropertyValues UNIQUE (ModuleID, RefID, PropertyID)
    );
END
GO

-- Stops a property that is in use from being deleted in Form Property.
IF OBJECT_ID('dbo.FK_txFormPropertyValues_Property', 'F') IS NULL
BEGIN TRY
    EXEC ('ALTER TABLE dbo.txFormPropertyValues ADD CONSTRAINT FK_txFormPropertyValues_Property
           FOREIGN KEY (PropertyID) REFERENCES dbo.aFormProperties (PropertyID)');
END TRY
BEGIN CATCH
    PRINT 'WARNING: foreign key to aFormProperties not created, properties in use can be deleted: ' + ERROR_MESSAGE();
END CATCH
GO

IF OBJECT_ID('dbo.USP_S_FormPropertyValues', 'P') IS NULL EXEC ('CREATE PROCEDURE dbo.USP_S_FormPropertyValues AS RETURN');
GO
ALTER PROCEDURE dbo.USP_S_FormPropertyValues
    @ModuleID INT,
    @RefID    BIGINT
AS
BEGIN
    SET NOCOUNT ON
    SELECT ValueID, PropertyID, Value
      FROM dbo.txFormPropertyValues
     WHERE ModuleID = @ModuleID AND RefID = @RefID
END
GO

-- An empty value removes the row.
IF OBJECT_ID('dbo.USP_IU_FormPropertyValues', 'P') IS NULL EXEC ('CREATE PROCEDURE dbo.USP_IU_FormPropertyValues AS RETURN');
GO
ALTER PROCEDURE dbo.USP_IU_FormPropertyValues
    @ModuleID   INT,
    @RefID      BIGINT,
    @PropertyID INT,
    @Value      VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON
    IF ISNULL(@Value, '') = ''
        DELETE dbo.txFormPropertyValues
         WHERE ModuleID = @ModuleID AND RefID = @RefID AND PropertyID = @PropertyID
    ELSE
    BEGIN
        UPDATE dbo.txFormPropertyValues SET Value = @Value
         WHERE ModuleID = @ModuleID AND RefID = @RefID AND PropertyID = @PropertyID
        IF @@ROWCOUNT = 0
            INSERT dbo.txFormPropertyValues (ModuleID, RefID, PropertyID, Value)
            VALUES (@ModuleID, @RefID, @PropertyID, @Value)
    END
END
GO

IF OBJECT_ID('dbo.USP_D_FormPropertyValues', 'P') IS NULL EXEC ('CREATE PROCEDURE dbo.USP_D_FormPropertyValues AS RETURN');
GO
ALTER PROCEDURE dbo.USP_D_FormPropertyValues
    @ModuleID INT,
    @RefID    BIGINT
AS
BEGIN
    SET NOCOUNT ON
    DELETE dbo.txFormPropertyValues WHERE ModuleID = @ModuleID AND RefID = @RefID
END
GO

-- The switch: a row when Form Property is on for the form (zModules.FormProperty = 1)
-- and the form has a group (table mFormProperty, filled by Module Form Property). Used by every form.
IF OBJECT_ID('dbo.USP_S_FormPropertyEnabled', 'P') IS NULL EXEC ('CREATE PROCEDURE dbo.USP_S_FormPropertyEnabled AS RETURN');
GO
ALTER PROCEDURE dbo.USP_S_FormPropertyEnabled
    @ModuleID INT
AS
BEGIN
    SET NOCOUNT ON
    SELECT M.ModuleID
      FROM dbo.zModules M
     WHERE M.ModuleID = @ModuleID AND M.FormProperty = 1
       AND EXISTS (SELECT 1 FROM dbo.mFormProperty P
                    WHERE P.FormModuleID = M.ModuleID AND ISNULL(P.PropertyGroup, '') <> '')
END
GO
