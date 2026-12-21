IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
CREATE TABLE [categories] (
    [Id] int NOT NULL IDENTITY,
    [Name] nvarchar(450) NOT NULL,
    CONSTRAINT [PK_categories] PRIMARY KEY ([Id])
);

CREATE TABLE [customers] (
    [Id] int NOT NULL IDENTITY,
    [Name] nvarchar(100) NOT NULL,
    [Email] nvarchar(max) NOT NULL,
    [Phone] nvarchar(max) NOT NULL,
    CONSTRAINT [PK_customers] PRIMARY KEY ([Id])
);

CREATE TABLE [artPieces] (
    [Id] int NOT NULL IDENTITY,
    [Title] nvarchar(150) NOT NULL,
    [Description] nvarchar(500) NULL,
    [Price] decimal(18,2) NOT NULL,
    [CustomerID] int NOT NULL,
    CONSTRAINT [PK_artPieces] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_artPieces_customers_CustomerID] FOREIGN KEY ([CustomerID]) REFERENCES [customers] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [loyaltyCards] (
    [Id] int NOT NULL IDENTITY,
    [CardNumber] nvarchar(450) NOT NULL,
    [Blalnce] decimal(18,2) NOT NULL,
    [CustomerId] int NOT NULL,
    CONSTRAINT [PK_loyaltyCards] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_loyaltyCards_customers_CustomerId] FOREIGN KEY ([CustomerId]) REFERENCES [customers] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [ArtPieceCategory] (
    [artPiecesId] int NOT NULL,
    [categoriesId] int NOT NULL,
    CONSTRAINT [PK_ArtPieceCategory] PRIMARY KEY ([artPiecesId], [categoriesId]),
    CONSTRAINT [FK_ArtPieceCategory_artPieces_artPiecesId] FOREIGN KEY ([artPiecesId]) REFERENCES [artPieces] ([Id]) ON DELETE CASCADE,
    CONSTRAINT [FK_ArtPieceCategory_categories_categoriesId] FOREIGN KEY ([categoriesId]) REFERENCES [categories] ([Id]) ON DELETE CASCADE
);

CREATE INDEX [IX_ArtPieceCategory_categoriesId] ON [ArtPieceCategory] ([categoriesId]);

CREATE INDEX [IX_artPieces_CustomerID] ON [artPieces] ([CustomerID]);

CREATE UNIQUE INDEX [IX_categories_Name] ON [categories] ([Name]);

CREATE UNIQUE INDEX [IX_loyaltyCards_CardNumber] ON [loyaltyCards] ([CardNumber]);

CREATE UNIQUE INDEX [IX_loyaltyCards_CustomerId] ON [loyaltyCards] ([CustomerId]);

INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20251016145412_init', N'9.0.10');

INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20251016162600_initi', N'9.0.10');

COMMIT;
GO

