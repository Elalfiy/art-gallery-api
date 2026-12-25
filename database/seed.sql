IF NOT EXISTS (SELECT 1 FROM categories)
BEGIN
INSERT INTO categories (Name) VALUES (N'Painting'), (N'Sculpture'), (N'Photography');
INSERT INTO customers (Name, Email, Phone) VALUES
(N'Youssef Elalfy', N'youssefelalfiy1@gmail.com', N'01000000000'), (N'Test Customer', N'customer@test.com', N'01000000001');
INSERT INTO artPieces (Title, Description, Price, CustomerID) VALUES
(N'Nile Sunset', N'Oil painting of the Nile at sunset', 4500, 1),
(N'Old Cairo Street', N'Black and white photo', 1200, 1),
(N'Stone Bird', N'Small sculpture from limestone', 3000, 2);
INSERT INTO ArtPieceCategory (artPiecesId, categoriesId) VALUES (1, 1), (2, 3), (3, 2);
INSERT INTO loyaltyCards (CardNumber, Blalnce, CustomerId) VALUES (N'LC-1001', 250, 1), (N'LC-1002', 100, 2);
END
