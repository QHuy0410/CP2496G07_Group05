CREATE DATABASE BakeryShop;
GO

USE BakeryShop;
GO

-- =============================================
-- 1. TẠO CÁC BẢNG (TABLES)
-- =============================================

-- 1. USERS
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username VARCHAR(100) NOT NULL UNIQUE,
    Password VARCHAR(255) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Role VARCHAR(20) NOT NULL
        CHECK (Role IN ('ADMIN','STAFF','CUSTOMER')),
    FullName NVARCHAR(100),
    Phone VARCHAR(15),
    Address NVARCHAR(255),
    DateOfBirth DATE,
    HireDate DATE,
    Position NVARCHAR(100),
    IsActive BIT NOT NULL DEFAULT 1,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

-- 2. CUSTOMERS (Chuẩn hóa theo Hướng B: bỏ cột thông tin cá nhân trùng với Users)
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL UNIQUE,
    Points INT NOT NULL DEFAULT 0,
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    CHECK (Points >= 0)
);
GO

-- 3. CATEGORIES
CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(100) NOT NULL,
    Description NVARCHAR(500),
    IsActive BIT NOT NULL DEFAULT 1
);
GO

-- 4. PRODUCTS
CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryID INT NOT NULL,
    ProductName NVARCHAR(150) NOT NULL,
    Description NVARCHAR(MAX),
    Price DECIMAL(18,2) NOT NULL CHECK (Price >= 0),
    [Size] NVARCHAR(50),
    CakeColor NVARCHAR(100),
    CakeTheme NVARCHAR(200),
    ImageURL NVARCHAR(500),
    ReleaseDate DATE,
    StockQuantity INT NOT NULL DEFAULT 0,
    IsActive BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    CHECK (StockQuantity >= 0)
);
GO

-- 4B. REWARD ITEMS (Danh mục quà đổi điểm)
CREATE TABLE RewardItems (
    RewardItemID INT IDENTITY(1,1) PRIMARY KEY,
    RewardName NVARCHAR(150) NOT NULL,
    Description NVARCHAR(500) NULL,
    RewardType VARCHAR(20) NOT NULL
        CHECK (RewardType IN ('PRODUCT', 'DISCOUNT')),
    PointsRequired INT NOT NULL
        CHECK (PointsRequired > 0),
    DiscountAmount DECIMAL(18,2) NOT NULL DEFAULT 0,
    [Size] NVARCHAR(50) NULL,
    ImageURL NVARCHAR(500) NULL,
    StockQuantity INT NOT NULL DEFAULT 0
        CHECK (StockQuantity >= 0),
    IsActive BIT NOT NULL DEFAULT 1,
    CHECK (
        (RewardType = 'PRODUCT' AND DiscountAmount = 0)
        OR
        (RewardType = 'DISCOUNT' AND DiscountAmount > 0)
    )
);
GO

-- 5. EVENTS
CREATE TABLE Events (
    EventID INT IDENTITY(1,1) PRIMARY KEY,
    EventName NVARCHAR(100) NOT NULL,
    Description NVARCHAR(500),
    IsActive BIT NOT NULL DEFAULT 1
);
GO

-- 6. PRODUCT EVENTS
CREATE TABLE ProductEvents (
    ProductID INT NOT NULL,
    EventID INT NOT NULL,
    PRIMARY KEY (ProductID, EventID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (EventID) REFERENCES Events(EventID)
);
GO

-- 7. CARTS
CREATE TABLE Carts (
    CartID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL UNIQUE,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
GO

-- 8. CART DETAILS
CREATE TABLE CartDetails (
    CartDetailID INT IDENTITY(1,1) PRIMARY KEY,
    CartID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    FOREIGN KEY (CartID) REFERENCES Carts(CartID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    CONSTRAINT UQ_Cart_Product UNIQUE (CartID, ProductID)
);
GO

-- 9. PROMOTIONS
CREATE TABLE Promotions (
    PromotionID INT IDENTITY(1,1) PRIMARY KEY,
    PromotionName NVARCHAR(150) NOT NULL,
    PromotionType VARCHAR(20) NOT NULL
        CHECK (PromotionType IN ('PERCENT','FIXED')),
    DiscountValue DECIMAL(18,2) NOT NULL CHECK (DiscountValue > 0),
    StartDate DATETIME2 NOT NULL,
    EndDate DATETIME2 NOT NULL,
    MinOrderAmount DECIMAL(18,2) NOT NULL DEFAULT 0,
    IsActive BIT NOT NULL DEFAULT 1,
    CHECK (EndDate >= StartDate),
    CHECK (MinOrderAmount >= 0),
    CHECK (
        (PromotionType = 'PERCENT' AND DiscountValue <= 100)
        OR PromotionType = 'FIXED'
    )
);
GO

-- 10. PROMOTION PRODUCTS
CREATE TABLE PromotionProducts (
    PromotionID INT NOT NULL,
    ProductID INT NOT NULL,
    PRIMARY KEY (PromotionID, ProductID),
    FOREIGN KEY (PromotionID) REFERENCES Promotions(PromotionID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
GO

-- 11. ORDERS
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    StaffID INT NULL,
    PromotionID INT NULL,
    OrderDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    SubTotal DECIMAL(18,2) NOT NULL DEFAULT 0,
    DiscountAmount DECIMAL(18,2) NOT NULL DEFAULT 0,
    DeliveryMethod VARCHAR(20) NOT NULL DEFAULT 'PICKUP'
        CHECK (DeliveryMethod IN ('PICKUP','DELIVERY')),
    ShippingFee DECIMAL(18,2) NOT NULL DEFAULT 0,
    PointsUsed INT NOT NULL DEFAULT 0,
    PointsDiscount DECIMAL(18,2) NOT NULL DEFAULT 0,
    PointsEarned INT NOT NULL DEFAULT 0,
    TotalAmount DECIMAL(18,2) NOT NULL DEFAULT 0,
    OrderStatus NVARCHAR(30) NOT NULL
        DEFAULT N'Chờ xác nhận'
        CHECK (OrderStatus IN (
            N'Chờ xác nhận',
            N'Đã xác nhận',
            N'Đang giao',
            N'Đã nhận hàng',
            N'Đã hủy'
        )),
    ShippingAddress NVARCHAR(255),
    Note NVARCHAR(500),
    CancelReason NVARCHAR(255) NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (StaffID) REFERENCES Users(UserID),
    FOREIGN KEY (PromotionID) REFERENCES Promotions(PromotionID),
    CHECK (SubTotal >= 0),
    CHECK (DiscountAmount >= 0),
    CHECK (ShippingFee >= 0),
    CHECK (PointsUsed >= 0),
    CHECK (PointsDiscount >= 0),
    CHECK (PointsEarned >= 0),
    CHECK (TotalAmount >= 0),
    CHECK (PointsDiscount = PointsUsed * 1000),
    CHECK (
        (DeliveryMethod = 'PICKUP' AND ShippingFee = 0)
        OR (DeliveryMethod = 'DELIVERY' AND ShippingFee = 20000)
    ),
    CHECK (
        (DeliveryMethod = 'PICKUP')
        OR (
            DeliveryMethod = 'DELIVERY'
            AND ShippingAddress IS NOT NULL
            AND LEN(LTRIM(RTRIM(ShippingAddress))) > 0
        )
    )
);
GO

-- 12. ORDER DETAILS
CREATE TABLE OrderDetails (
    OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NULL,
    RewardItemID INT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(18,2) NOT NULL DEFAULT 0,
    UnitCost DECIMAL(18,2) NOT NULL DEFAULT 0,
    PointsRedeemed INT NOT NULL DEFAULT 0,
    SubTotal AS (Quantity * UnitPrice) PERSISTED,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (RewardItemID) REFERENCES RewardItems(RewardItemID),
    CHECK (UnitPrice >= 0),
    CHECK (UnitCost >= 0),
    CHECK (PointsRedeemed >= 0),
    CHECK (
        (ProductID IS NOT NULL AND RewardItemID IS NULL AND PointsRedeemed = 0)
        OR
        (ProductID IS NULL AND RewardItemID IS NOT NULL
         AND UnitPrice = 0 AND PointsRedeemed > 0)
    )
);
GO

-- 13. PAYMENTS
CREATE TABLE Payments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    PaymentMethod NVARCHAR(50),
    Amount DECIMAL(18,2) NOT NULL,
    PaymentDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    PaymentStatus NVARCHAR(30) NOT NULL
        DEFAULT N'Chưa thanh toán'
        CHECK (PaymentStatus IN (N'Chưa thanh toán', N'Đã thanh toán')),
    TransactionCode VARCHAR(100),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    CHECK (Amount >= 0)
);
GO

-- 14. REVIEWS
CREATE TABLE Reviews (
    ReviewID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    CustomerID INT NOT NULL,
    ProductID INT NOT NULL,
    Rating INT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    Comment NVARCHAR(1000),
    ReviewStatus NVARCHAR(30) NOT NULL DEFAULT N'Hiển thị'
        CHECK (ReviewStatus IN (N'Hiển thị', N'Đã ẩn')),
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    CONSTRAINT UQ_Order_Customer_Product_Review UNIQUE (OrderID, CustomerID, ProductID)
);
GO

-- 16. LOYALTY TRANSACTIONS
CREATE TABLE LoyaltyTransactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderID INT NULL,
    RewardItemID INT NULL,
    Points INT NOT NULL,
    TransactionType VARCHAR(20) NOT NULL
        CHECK (TransactionType IN ('EARN', 'USE')),
    Description NVARCHAR(255),
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (RewardItemID) REFERENCES RewardItems(RewardItemID),
    CHECK (
        (TransactionType = 'EARN' AND Points > 0)
        OR (TransactionType = 'USE' AND Points < 0)
    )
);
GO

-- 17. CUSTOM CAKE REQUESTS
CREATE TABLE CustomCakeRequests (
    RequestID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    StaffID INT NULL,
    CakeSize NVARCHAR(50),
    CakeColor NVARCHAR(100),
    Theme NVARCHAR(200),
    MessageText NVARCHAR(500),
    SampleImageURL NVARCHAR(500),
    Budget DECIMAL(18,2),
    RequestedDate DATETIME2,
    Note NVARCHAR(1000),
    StaffNote NVARCHAR(500) NULL,
    Status NVARCHAR(30) NOT NULL DEFAULT N'Chờ báo giá'
        CHECK (Status IN (
            N'Chờ báo giá',
            N'Chờ thanh toán',
            N'Đã xác nhận',
            N'Đang thực hiện',
            N'Hoàn thành',
            N'Đã hủy'
        )),
    QuotedPrice DECIMAL(18,2) NULL,
    PaymentStatus NVARCHAR(30) NOT NULL DEFAULT N'Chưa thanh toán'
        CHECK (PaymentStatus IN (N'Chưa thanh toán', N'Đã thanh toán')),
    TransactionCode VARCHAR(100) NULL,
    PaidAt DATETIME2 NULL,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    CancelReason NVARCHAR(255) NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (StaffID) REFERENCES Users(UserID),
    CHECK (Budget IS NULL OR Budget >= 0),
    CHECK (QuotedPrice IS NULL OR QuotedPrice >= 0),
    CHECK (
        Status IN (N'Chờ báo giá', N'Đã hủy')
        OR (QuotedPrice IS NOT NULL AND QuotedPrice > 0 AND StaffID IS NOT NULL)
    ),
    CHECK (
        Status NOT IN (N'Đã xác nhận', N'Đang thực hiện', N'Hoàn thành')
        OR (PaymentStatus = N'Đã thanh toán' AND PaidAt IS NOT NULL)
    )
);
GO

-- 18. INGREDIENTS
CREATE TABLE Ingredients (
    IngredientID INT IDENTITY(1,1) PRIMARY KEY,
    IngredientName NVARCHAR(150) NOT NULL,
    Unit NVARCHAR(30) NOT NULL,
    StockQuantity DECIMAL(18,3) NOT NULL DEFAULT 0,
    PurchasePrice DECIMAL(18,2) NOT NULL DEFAULT 0,
    AverageCost DECIMAL(18,2) NOT NULL DEFAULT 0,
    IsActive BIT NOT NULL DEFAULT 1,
    CHECK (StockQuantity >= 0),
    CHECK (PurchasePrice >= 0),
    CHECK (AverageCost >= 0)
);
GO

-- 19. STOCK IMPORTS
CREATE TABLE StockImports (
    ImportID INT IDENTITY(1,1) PRIMARY KEY,
    IngredientID INT NOT NULL,
    StaffID INT NULL,
    ImportQuantity DECIMAL(18,3) NOT NULL,
    UnitPrice DECIMAL(18,2) NOT NULL,
    TotalPrice AS (ImportQuantity * UnitPrice) PERSISTED,
    ImportDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    Note NVARCHAR(500),
    FOREIGN KEY (IngredientID) REFERENCES Ingredients(IngredientID),
    FOREIGN KEY (StaffID) REFERENCES Users(UserID),
    CHECK (ImportQuantity > 0),
    CHECK (UnitPrice >= 0)
);
GO

-- 20. RECIPES
CREATE TABLE Recipes (
    RecipeID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NULL,
    RequestID INT NULL,
    IngredientID INT NOT NULL,
    QuantityNeeded DECIMAL(18,3) NOT NULL,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (RequestID) REFERENCES CustomCakeRequests(RequestID),
    FOREIGN KEY (IngredientID) REFERENCES Ingredients(IngredientID),
    CHECK (QuantityNeeded > 0),
    CHECK (
        (ProductID IS NOT NULL AND RequestID IS NULL)
        OR
        (ProductID IS NULL AND RequestID IS NOT NULL)
    )
);
GO

CREATE UNIQUE INDEX UQ_Recipe_Product_Ingredient
ON Recipes(ProductID, IngredientID)
WHERE ProductID IS NOT NULL;
GO

CREATE UNIQUE INDEX UQ_Recipe_Request_Ingredient
ON Recipes(RequestID, IngredientID)
WHERE RequestID IS NOT NULL;
GO

-- 20B. PRODUCTION (Lịch sử sản xuất bánh)
CREATE TABLE Production (
    ProductionID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NULL,
    RequestID INT NULL,
    StaffID INT NULL,
    Quantity INT NOT NULL,
    ProductionDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (RequestID) REFERENCES CustomCakeRequests(RequestID),
    FOREIGN KEY (StaffID) REFERENCES Users(UserID),
    CHECK (Quantity > 0),
    CHECK (
        (ProductID IS NOT NULL AND RequestID IS NULL)
        OR
        (ProductID IS NULL AND RequestID IS NOT NULL)
    )
);
GO

-- 21. WORK SCHEDULES
CREATE TABLE WorkSchedules (
    ScheduleID INT IDENTITY(1,1) PRIMARY KEY,
    StaffID INT NOT NULL,
    WorkDate DATE NOT NULL,
    StartTime TIME NOT NULL DEFAULT '08:00',
    EndTime TIME NOT NULL DEFAULT '17:00',
    FOREIGN KEY (StaffID) REFERENCES Users(UserID),
    CONSTRAINT UQ_Staff_WorkDate UNIQUE (StaffID, WorkDate),
    CHECK (EndTime > StartTime)
);
GO

-- 22. LEAVE REQUESTS
CREATE TABLE LeaveRequests (
    LeaveID INT IDENTITY(1,1) PRIMARY KEY,
    StaffID INT NOT NULL,
    ApprovedBy INT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    Reason NVARCHAR(500),
    Status NVARCHAR(30) NOT NULL DEFAULT N'Chờ duyệt'
        CHECK (Status IN (N'Chờ duyệt', N'Đã duyệt', N'Từ chối')),
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    FOREIGN KEY (StaffID) REFERENCES Users(UserID),
    FOREIGN KEY (ApprovedBy) REFERENCES Users(UserID),
    CHECK (EndDate >= StartDate)
);
GO

-- 23. WORKSHOPS
CREATE TABLE Workshops (
    WorkshopID INT IDENTITY(1,1) PRIMARY KEY,
    StaffID INT NULL,
    WorkshopName NVARCHAR(150) NOT NULL,
    Description NVARCHAR(MAX),
    Location NVARCHAR(255),
    StartDate DATETIME2 NOT NULL,
    EndDate DATETIME2,
    Fee DECIMAL(18,2) NOT NULL DEFAULT 0,
    MaxParticipants INT,
    Status NVARCHAR(30) NOT NULL DEFAULT N'Đang mở đăng ký'
        CHECK (Status IN (N'Đang mở đăng ký', N'Đã đầy', N'Đang diễn ra', N'Đã kết thúc', N'Đã hủy')),
    FOREIGN KEY (StaffID) REFERENCES Users(UserID),
    CHECK (Fee >= 0),
    CHECK (MaxParticipants IS NULL OR MaxParticipants > 0),
    CHECK (EndDate IS NULL OR EndDate >= StartDate)
);
GO

-- 24. WORKSHOP REGISTRATIONS
CREATE TABLE WorkshopRegistrations (
    RegistrationID INT IDENTITY(1,1) PRIMARY KEY,
    WorkshopID INT NOT NULL,
    CustomerID INT NOT NULL,
    RegistrationDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    NumberOfPeople INT NOT NULL DEFAULT 1,
    TotalAmount DECIMAL(18,2) NOT NULL DEFAULT 0,
    TransactionCode VARCHAR(100) NOT NULL,
    Status NVARCHAR(30) NOT NULL DEFAULT N'Đã thanh toán'
        CHECK (Status IN (
            N'Đã thanh toán',
            N'Đã xác nhận',
            N'Đã hủy'
        )),
    CancelReason NVARCHAR(500) NULL,
    FOREIGN KEY (WorkshopID) REFERENCES Workshops(WorkshopID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    CHECK (NumberOfPeople > 0),
    CHECK (TotalAmount >= 0)
);
GO

-- 25. CHAT MESSAGES
CREATE TABLE ChatMessages (
    MessageID INT IDENTITY(1,1) PRIMARY KEY,
    ConversationID INT NOT NULL,
    CustomerID INT NOT NULL,
    StaffID INT NULL,
    ChatType VARCHAR(20) NOT NULL
        CHECK (ChatType IN ('AI','STAFF')),
    SenderType VARCHAR(20) NOT NULL
        CHECK (SenderType IN ('CUSTOMER','STAFF','AI')),
    SenderUserID INT NULL,
    MessageContent NVARCHAR(MAX) NOT NULL,
    SentAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (StaffID) REFERENCES Users(UserID),
    FOREIGN KEY (SenderUserID) REFERENCES Users(UserID),
    CONSTRAINT CK_ChatMessages_Sender CHECK (
        (ChatType = 'AI' AND StaffID IS NULL AND SenderType IN ('CUSTOMER','AI'))
        OR (ChatType = 'STAFF' AND SenderType IN ('CUSTOMER','STAFF'))
    )
);
GO

-- =============================================
-- 2. TẠO VIEW VÀ STORED PROCEDURES
-- =============================================

CREATE OR ALTER PROCEDURE ProduceCake
    @ProductID INT = NULL,
    @RequestID INT = NULL,
    @Quantity INT,
    @StaffID INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        IF @Quantity <= 0
            THROW 50001, N'Số lượng sản xuất không hợp lệ.', 1;

        IF (
            (@ProductID IS NULL AND @RequestID IS NULL)
            OR
            (@ProductID IS NOT NULL AND @RequestID IS NOT NULL)
        )
            THROW 50002, N'Phải chọn một loại sản phẩm sản xuất.', 1;

        IF @ProductID IS NOT NULL
        BEGIN
            IF NOT EXISTS (
                SELECT 1
                FROM Products
                WHERE ProductID = @ProductID
                  AND IsActive = 1
            )
                THROW 50003, N'Sản phẩm không tồn tại.', 1;
        END;

        IF @RequestID IS NOT NULL
        BEGIN
            IF NOT EXISTS (
                SELECT 1
                FROM CustomCakeRequests
                WHERE RequestID = @RequestID
                  AND Status = N'Đang thực hiện'
                  AND PaymentStatus = N'Đã thanh toán'
            )
                THROW 50004, N'Đơn bánh chưa đủ điều kiện sản xuất.', 1;
        END;

        IF NOT EXISTS (
            SELECT 1
            FROM Recipes
            WHERE
                (ProductID = @ProductID AND @ProductID IS NOT NULL)
                OR
                (RequestID = @RequestID AND @RequestID IS NOT NULL)
        )
            THROW 50005, N'Chưa khai báo công thức nguyên liệu.', 1;

        IF EXISTS (
            SELECT 1
            FROM Recipes r
            JOIN Ingredients i WITH (UPDLOCK, HOLDLOCK)
                ON r.IngredientID = i.IngredientID
            WHERE
                (r.ProductID = @ProductID AND @ProductID IS NOT NULL)
                OR
                (r.RequestID = @RequestID AND @RequestID IS NOT NULL)
            GROUP BY i.IngredientID, i.StockQuantity
            HAVING i.StockQuantity < SUM(r.QuantityNeeded * @Quantity)
        )
            THROW 50006, N'Nguyên liệu trong kho không đủ sản xuất.', 1;

        UPDATE i
        SET i.StockQuantity = i.StockQuantity - r.TotalNeeded
        FROM Ingredients i
        JOIN (
            SELECT
                IngredientID,
                SUM(QuantityNeeded * @Quantity) AS TotalNeeded
            FROM Recipes
            WHERE
                (ProductID = @ProductID AND @ProductID IS NOT NULL)
                OR
                (RequestID = @RequestID AND @RequestID IS NOT NULL)
            GROUP BY IngredientID
        ) r ON i.IngredientID = r.IngredientID;

        IF @ProductID IS NOT NULL
        BEGIN
            UPDATE Products
            SET StockQuantity = StockQuantity + @Quantity
            WHERE ProductID = @ProductID;
        END;

        IF @RequestID IS NOT NULL
        BEGIN
            UPDATE CustomCakeRequests
            SET Status = N'Hoàn thành'
            WHERE RequestID = @RequestID;
        END;

        INSERT INTO Production (ProductID, RequestID, StaffID, Quantity)
        VALUES (@ProductID, @RequestID, @StaffID, @Quantity);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO
--

CREATE OR ALTER PROCEDURE ProduceCustomCakeWithUsage
    @RequestID INT,
    @StaffID INT = NULL,
    @Quantity INT = 1,
    @IngredientsJson NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        IF @Quantity <= 0
            THROW 50101, N'Số lượng bánh không hợp lệ.', 1;

        IF NOT EXISTS (
            SELECT 1
            FROM CustomCakeRequests
            WHERE RequestID = @RequestID
              AND Status = N'Đang thực hiện'
              AND PaymentStatus = N'Đã thanh toán'
        )
            THROW 50102, N'Đơn bánh chưa đủ điều kiện sản xuất (phải Đang thực hiện và Đã thanh toán).', 1;

        DECLARE @UsedItems TABLE (
            IngredientID INT NOT NULL,
            TotalUsed DECIMAL(18,3) NOT NULL
        );

        INSERT INTO @UsedItems (IngredientID, TotalUsed)
        SELECT
            TRY_CAST(JSON_VALUE(value, '$.IngredientID') AS INT),
            TRY_CAST(JSON_VALUE(value, '$.UsedQty') AS DECIMAL(18,3))
        FROM OPENJSON(@IngredientsJson);

        IF NOT EXISTS (SELECT 1 FROM @UsedItems)
            THROW 50103, N'Danh sách nguyên liệu sử dụng không được rỗng.', 1;

        IF EXISTS (
            SELECT 1 FROM @UsedItems
            WHERE IngredientID IS NULL OR TotalUsed IS NULL OR TotalUsed <= 0
        )
            THROW 50104, N'Dữ liệu nguyên liệu hoặc số lượng sử dụng không hợp lệ.', 1;

        IF EXISTS (
            SELECT IngredientID
            FROM @UsedItems
            GROUP BY IngredientID
            HAVING COUNT(*) > 1
        )
            THROW 50105, N'Danh sách nguyên liệu bị trùng lặp.', 1;

        IF EXISTS (
            SELECT 1
            FROM @UsedItems u
            JOIN Ingredients i WITH (UPDLOCK, HOLDLOCK)
                ON i.IngredientID = u.IngredientID
            WHERE i.IsActive = 0 OR i.StockQuantity < u.TotalUsed
        )
            THROW 50106, N'Nguyên liệu trong kho không đủ hoặc đã ngừng sử dụng.', 1;

        IF EXISTS (
            SELECT 1
            FROM @UsedItems u
            LEFT JOIN Ingredients i ON i.IngredientID = u.IngredientID
            WHERE i.IngredientID IS NULL
        )
            THROW 50107, N'Có nguyên liệu không tồn tại trong hệ thống.', 1;

        DELETE FROM Recipes WHERE RequestID = @RequestID;

        INSERT INTO Recipes (ProductID, RequestID, IngredientID, QuantityNeeded)
        SELECT NULL, @RequestID, IngredientID, CAST(TotalUsed / @Quantity AS DECIMAL(18,3))
        FROM @UsedItems;

        UPDATE i
        SET i.StockQuantity = i.StockQuantity - u.TotalUsed
        FROM Ingredients i
        JOIN @UsedItems u ON u.IngredientID = i.IngredientID;

        UPDATE CustomCakeRequests
        SET Status = N'Hoàn thành'
        WHERE RequestID = @RequestID;

        INSERT INTO Production (ProductID, RequestID, StaffID, Quantity)
        VALUES (NULL, @RequestID, @StaffID, @Quantity);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO
--

CREATE OR ALTER VIEW vw_ProductCost
AS
SELECT
    p.ProductID,
    p.ProductName,
    p.[Size],
    p.Price AS SellingPrice,
    CAST(
        SUM(r.QuantityNeeded * i.AverageCost)
        AS DECIMAL(18,2)
    ) AS UnitCost
FROM Products p
JOIN Recipes r
    ON p.ProductID = r.ProductID
JOIN Ingredients i
    ON r.IngredientID = i.IngredientID
GROUP BY
    p.ProductID,
    p.ProductName,
    p.[Size],
    p.Price;
GO
--

CREATE OR ALTER PROCEDURE ImportIngredient
    @IngredientID INT,
    @StaffID INT = NULL,
    @ImportQuantity DECIMAL(18,3),
    @UnitPrice DECIMAL(18,2),
    @Note NVARCHAR(500) = NULL,
    @ImportDate DATETIME2 = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @OldQuantity DECIMAL(18,3);
        DECLARE @OldAverageCost DECIMAL(18,2);

        SELECT
            @OldQuantity = StockQuantity,
            @OldAverageCost = AverageCost
        FROM Ingredients WITH (UPDLOCK, HOLDLOCK)
        WHERE IngredientID = @IngredientID;

        IF @OldQuantity IS NULL
            THROW 50001, N'Không tìm thấy nguyên liệu.', 1;

        IF @ImportQuantity <= 0 OR @UnitPrice < 0
            THROW 50002, N'Số lượng nhập hoặc đơn giá không hợp lệ.', 1;

        INSERT INTO StockImports
        (IngredientID, StaffID, ImportQuantity, UnitPrice, ImportDate, Note)
        VALUES
        (
            @IngredientID,
            @StaffID,
            @ImportQuantity,
            @UnitPrice,
            ISNULL(@ImportDate, SYSDATETIME()),
            @Note
        );

        UPDATE Ingredients
        SET
            AverageCost =
                (
                    @OldQuantity * @OldAverageCost
                    + @ImportQuantity * @UnitPrice
                ) / (@OldQuantity + @ImportQuantity),
            StockQuantity = StockQuantity + @ImportQuantity,
            PurchasePrice = @UnitPrice
        WHERE IngredientID = @IngredientID;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO
--

CREATE OR ALTER PROCEDURE CreateOrder
    @CustomerID INT,
    @DeliveryMethod VARCHAR(20) = 'PICKUP',
    @ShippingAddress NVARCHAR(255) = NULL,
    @PromotionID INT = NULL,
    @PointsUsed INT = 0,
    @PointsEarned INT = 0,
    @PaymentMethod NVARCHAR(50) = N'Tiền mặt',
    @Note NVARCHAR(500) = NULL,
    @ItemsJson NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        IF NOT EXISTS (SELECT 1 FROM Customers WHERE CustomerID = @CustomerID)
            THROW 50050, N'Không tìm thấy khách hàng.', 1;

        IF @DeliveryMethod NOT IN ('PICKUP', 'DELIVERY')
            THROW 50051, N'Hình thức nhận hàng không hợp lệ.', 1;

        IF @PointsUsed < 0 OR @PointsEarned < 0
            THROW 50052, N'Số điểm không hợp lệ.', 1;

        DECLARE @ShippingFee DECIMAL(18,2) =
            CASE WHEN @DeliveryMethod = 'DELIVERY' THEN 20000 ELSE 0 END;

        IF @DeliveryMethod = 'DELIVERY'
           AND (@ShippingAddress IS NULL OR LEN(LTRIM(RTRIM(@ShippingAddress))) = 0)
            THROW 50053, N'Đơn giao hàng bắt buộc phải có địa chỉ giao.', 1;

        DECLARE @Items TABLE (
            ProductID INT NULL,
            RewardItemID INT NULL,
            Quantity INT NOT NULL
        );

        INSERT INTO @Items (ProductID, RewardItemID, Quantity)
        SELECT
            TRY_CAST(JSON_VALUE(value, '$.ProductID') AS INT),
            TRY_CAST(JSON_VALUE(value, '$.RewardItemID') AS INT),
            TRY_CAST(JSON_VALUE(value, '$.Quantity') AS INT)
        FROM OPENJSON(@ItemsJson);

        IF NOT EXISTS (SELECT 1 FROM @Items)
            THROW 50054, N'Đơn hàng phải có ít nhất 1 sản phẩm hoặc quà đổi điểm.', 1;

        IF EXISTS (
            SELECT 1 FROM @Items
            WHERE Quantity IS NULL OR Quantity <= 0
               OR (ProductID IS NULL AND RewardItemID IS NULL)
               OR (ProductID IS NOT NULL AND RewardItemID IS NOT NULL)
        )
            THROW 50055, N'Dữ liệu chi tiết món trong đơn không hợp lệ.', 1;

        IF EXISTS (
            SELECT 1
            FROM (
                SELECT ProductID, SUM(Quantity) AS ReqQty
                FROM @Items
                WHERE ProductID IS NOT NULL
                GROUP BY ProductID
            ) req
            JOIN Products p WITH (UPDLOCK, HOLDLOCK) ON p.ProductID = req.ProductID
            WHERE p.StockQuantity < req.ReqQty OR p.IsActive = 0
        )
            THROW 50056, N'Một hoặc nhiều sản phẩm không đủ tồn kho hoặc ngừng bán.', 1;

        IF EXISTS (
            SELECT 1
            FROM (
                SELECT RewardItemID, SUM(Quantity) AS ReqQty
                FROM @Items
                WHERE RewardItemID IS NOT NULL
                GROUP BY RewardItemID
            ) req
            JOIN RewardItems r WITH (UPDLOCK, HOLDLOCK) ON r.RewardItemID = req.RewardItemID
            WHERE r.IsActive = 0
               OR r.RewardType <> 'PRODUCT'
               OR r.StockQuantity < req.ReqQty
        )
            THROW 50057, N'Quà đổi điểm không hợp lệ hoặc không đủ số lượng.', 1;

        DECLARE @GiftPointsNeeded INT = ISNULL((
            SELECT SUM(req.Quantity * r.PointsRequired)
            FROM @Items req
            JOIN RewardItems r ON r.RewardItemID = req.RewardItemID
            WHERE req.RewardItemID IS NOT NULL
        ), 0);

        DECLARE @TotalPointsToSpend INT = ISNULL(@PointsUsed, 0) + @GiftPointsNeeded;

        DECLARE @AvailablePoints INT = ISNULL((
            SELECT SUM(Points)
            FROM LoyaltyTransactions
            WHERE CustomerID = @CustomerID
        ), 0);

        IF @TotalPointsToSpend > @AvailablePoints
            THROW 50058, N'Số dư điểm tích lũy không đủ để sử dụng/đổi quà.', 1;

        INSERT INTO Orders (
            CustomerID, StaffID, PromotionID, OrderDate,
            SubTotal, DiscountAmount, DeliveryMethod, ShippingFee,
            PointsUsed, PointsDiscount, PointsEarned, TotalAmount,
            OrderStatus, ShippingAddress, Note
        )
        VALUES (
            @CustomerID, NULL, @PromotionID, SYSDATETIME(),
            0, 0, @DeliveryMethod, @ShippingFee,
            @PointsUsed, @PointsUsed * 1000, @PointsEarned, 0,
            N'Chờ xác nhận', @ShippingAddress, @Note
        );

        DECLARE @OrderID INT = SCOPE_IDENTITY();

        INSERT INTO OrderDetails (
            OrderID, ProductID, RewardItemID, Quantity,
            UnitPrice, UnitCost, PointsRedeemed
        )
        SELECT
            @OrderID,
            p.ProductID,
            NULL,
            req.Quantity,
            p.Price,
            ISNULL(pc.UnitCost, 0),
            0
        FROM @Items req
        JOIN Products p ON p.ProductID = req.ProductID
        LEFT JOIN vw_ProductCost pc ON pc.ProductID = p.ProductID
        WHERE req.ProductID IS NOT NULL;

        INSERT INTO OrderDetails (
            OrderID, ProductID, RewardItemID, Quantity,
            UnitPrice, UnitCost, PointsRedeemed
        )
        SELECT
            @OrderID,
            NULL,
            r.RewardItemID,
            req.Quantity,
            0,
            0,
            req.Quantity * r.PointsRequired
        FROM @Items req
        JOIN RewardItems r ON r.RewardItemID = req.RewardItemID
        WHERE req.RewardItemID IS NOT NULL;

        UPDATE p
        SET p.StockQuantity = p.StockQuantity - agg.Qty
        FROM Products p
        JOIN (
            SELECT ProductID, SUM(Quantity) AS Qty
            FROM @Items
            WHERE ProductID IS NOT NULL
            GROUP BY ProductID
        ) agg ON agg.ProductID = p.ProductID;

        UPDATE r
        SET r.StockQuantity = r.StockQuantity - agg.Qty
        FROM RewardItems r
        JOIN (
            SELECT RewardItemID, SUM(Quantity) AS Qty
            FROM @Items
            WHERE RewardItemID IS NOT NULL
            GROUP BY RewardItemID
        ) agg ON agg.RewardItemID = r.RewardItemID;

        DECLARE @SubTotal DECIMAL(18,2) = ISNULL((
            SELECT SUM(SubTotal)
            FROM OrderDetails
            WHERE OrderID = @OrderID AND ProductID IS NOT NULL
        ), 0);

        DECLARE @EligibleSubtotal DECIMAL(18,2) = ISNULL((
            SELECT SUM(od.SubTotal)
            FROM OrderDetails od
            JOIN PromotionProducts pp
                ON pp.PromotionID = @PromotionID
               AND pp.ProductID = od.ProductID
            WHERE od.OrderID = @OrderID AND od.ProductID IS NOT NULL
        ), 0);

        DECLARE @DiscountAmount DECIMAL(18,2) = 0;

        IF @PromotionID IS NOT NULL
        BEGIN
            SELECT @DiscountAmount =
                CASE
                    WHEN IsActive = 0
                         OR SYSDATETIME() NOT BETWEEN StartDate AND EndDate
                         OR @EligibleSubtotal < MinOrderAmount
                        THEN 0
                    WHEN PromotionType = 'PERCENT'
                        THEN @EligibleSubtotal * DiscountValue / 100.0
                    WHEN PromotionType = 'FIXED'
                        THEN CASE
                                WHEN DiscountValue > @EligibleSubtotal THEN @EligibleSubtotal
                                ELSE DiscountValue
                             END
                    ELSE 0
                END
            FROM Promotions
            WHERE PromotionID = @PromotionID;
        END;

        DECLARE @PointsDiscount DECIMAL(18,2) = @PointsUsed * 1000.0;
        DECLARE @TotalAmount DECIMAL(18,2) = @SubTotal - @DiscountAmount - @PointsDiscount + @ShippingFee;

        IF @TotalAmount < 0
            THROW 50059, N'Tổng tiền đơn hàng không thể âm.', 1;

        UPDATE Orders
        SET SubTotal = @SubTotal,
            DiscountAmount = @DiscountAmount,
            PointsDiscount = @PointsDiscount,
            TotalAmount = @TotalAmount
        WHERE OrderID = @OrderID;

        IF @TotalPointsToSpend > 0
        BEGIN
            INSERT INTO LoyaltyTransactions (
                CustomerID, OrderID, RewardItemID, Points, TransactionType, Description
            )
            VALUES (
                @CustomerID,
                @OrderID,
                NULL,
                -@TotalPointsToSpend,
                'USE',
                N'Sử dụng ' + CAST(@TotalPointsToSpend AS NVARCHAR(20)) + N' điểm cho đơn #' + CAST(@OrderID AS NVARCHAR(20))
            );

            UPDATE Customers
            SET Points = (
                SELECT ISNULL(SUM(Points), 0)
                FROM LoyaltyTransactions
                WHERE CustomerID = @CustomerID
            )
            WHERE CustomerID = @CustomerID;
        END;

        INSERT INTO Payments (
            OrderID, PaymentMethod, Amount, PaymentDate, PaymentStatus, TransactionCode
        )
        VALUES (
            @OrderID, @PaymentMethod, @TotalAmount, SYSDATETIME(), N'Chưa thanh toán', NULL
        );

        COMMIT TRANSACTION;

        SELECT @OrderID AS OrderID, @TotalAmount AS TotalAmount, N'Chờ xác nhận' AS OrderStatus;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO
--

CREATE OR ALTER PROCEDURE CompleteOrder
    @OrderID INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @CustomerID INT, @OrderStatus NVARCHAR(30), @PointsEarned INT;

        SELECT
            @CustomerID = CustomerID,
            @OrderStatus = OrderStatus,
            @PointsEarned = PointsEarned
        FROM Orders WITH (UPDLOCK, HOLDLOCK)
        WHERE OrderID = @OrderID;

        IF @CustomerID IS NULL
            THROW 50010, N'Không tìm thấy đơn hàng.', 1;

        IF @OrderStatus = N'Đã hủy'
            THROW 50011, N'Đơn hàng đã hủy, không thể hoàn tất.', 1;

        IF @OrderStatus = N'Đã nhận hàng'
            THROW 50012, N'Đơn hàng đã ở trạng thái Đã nhận hàng.', 1;

        UPDATE Orders
        SET OrderStatus = N'Đã nhận hàng'
        WHERE OrderID = @OrderID;

        IF @PointsEarned > 0
           AND NOT EXISTS (
               SELECT 1
               FROM LoyaltyTransactions
               WHERE OrderID = @OrderID AND TransactionType = 'EARN'
           )
        BEGIN
            INSERT INTO LoyaltyTransactions
                (CustomerID, OrderID, RewardItemID, Points, TransactionType, Description)
            VALUES
                (@CustomerID, @OrderID, NULL, @PointsEarned, 'EARN',
                 N'Tích +' + CAST(@PointsEarned AS NVARCHAR(20)) + N' điểm khi hoàn tất đơn #' + CAST(@OrderID AS NVARCHAR(20)));

            UPDATE Customers
            SET Points = (
                SELECT ISNULL(SUM(Points), 0)
                FROM LoyaltyTransactions
                WHERE CustomerID = @CustomerID
            )
            WHERE CustomerID = @CustomerID;
        END;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO
--

CREATE OR ALTER PROCEDURE CancelOrder
    @OrderID INT,
    @CancelReason NVARCHAR(300) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @CustomerID INT, @OrderStatus NVARCHAR(30), @PointsUsed INT;

        SELECT
            @CustomerID = CustomerID,
            @OrderStatus = OrderStatus,
            @PointsUsed = PointsUsed
        FROM Orders WITH (UPDLOCK, HOLDLOCK)
        WHERE OrderID = @OrderID;

        IF @CustomerID IS NULL
            THROW 50020, N'Không tìm thấy đơn hàng.', 1;

        IF @OrderStatus <> N'Chờ xác nhận'
            THROW 50021, N'Chỉ được hủy đơn khi đang Chờ xác nhận.', 1;

        UPDATE p
        SET p.StockQuantity = p.StockQuantity + d.Qty
        FROM Products p
        JOIN (
            SELECT ProductID, SUM(Quantity) AS Qty
            FROM OrderDetails
            WHERE OrderID = @OrderID AND ProductID IS NOT NULL
            GROUP BY ProductID
        ) d ON d.ProductID = p.ProductID;

        UPDATE r
        SET r.StockQuantity = r.StockQuantity + d.Qty
        FROM RewardItems r
        JOIN (
            SELECT RewardItemID, SUM(Quantity) AS Qty
            FROM OrderDetails
            WHERE OrderID = @OrderID AND RewardItemID IS NOT NULL
            GROUP BY RewardItemID
        ) d ON d.RewardItemID = r.RewardItemID;

        DECLARE @GiftPoints INT = ISNULL((
            SELECT SUM(PointsRedeemed)
            FROM OrderDetails
            WHERE OrderID = @OrderID AND RewardItemID IS NOT NULL
        ), 0);

        DECLARE @RefundPoints INT = ISNULL(@PointsUsed, 0) + @GiftPoints;

        IF @RefundPoints > 0
        BEGIN
            INSERT INTO LoyaltyTransactions
                (CustomerID, OrderID, RewardItemID, Points, TransactionType, Description)
            VALUES
                (@CustomerID, @OrderID, NULL, @RefundPoints, 'EARN',
                 N'Hoàn +' + CAST(@RefundPoints AS NVARCHAR(20)) + N' điểm do hủy đơn #' + CAST(@OrderID AS NVARCHAR(20)));

            UPDATE Customers
            SET Points = (
                SELECT ISNULL(SUM(Points), 0)
                FROM LoyaltyTransactions
                WHERE CustomerID = @CustomerID
            )
            WHERE CustomerID = @CustomerID;
        END;

        UPDATE Orders
        SET OrderStatus = N'Đã hủy',
            CancelReason = @CancelReason,
            Note = CASE
                WHEN @CancelReason IS NOT NULL AND LEN(LTRIM(RTRIM(@CancelReason))) > 0
                    THEN ISNULL(Note, N'') + N' | Lý do hủy: ' + @CancelReason
                ELSE Note
            END
        WHERE OrderID = @OrderID;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO
--

CREATE OR ALTER PROCEDURE CancelWorkshopRegistration
    @RegistrationID INT,
    @CancelReason NVARCHAR(500) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @WorkshopID INT, @Status NVARCHAR(30);

        SELECT
            @WorkshopID = WorkshopID,
            @Status = Status
        FROM WorkshopRegistrations WITH (UPDLOCK, HOLDLOCK)
        WHERE RegistrationID = @RegistrationID;

        IF @WorkshopID IS NULL
            THROW 50030, N'Không tìm thấy lượt đăng ký workshop.', 1;

        IF @Status = N'Đã hủy'
            THROW 50031, N'Đăng ký này đã được hủy trước đó.', 1;

        UPDATE WorkshopRegistrations
        SET Status = N'Đã hủy',
            CancelReason = @CancelReason
        WHERE RegistrationID = @RegistrationID;

        UPDATE w
        SET w.Status = N'Đang mở đăng ký'
        FROM Workshops w
        WHERE w.WorkshopID = @WorkshopID
          AND w.Status = N'Đã đầy'
          AND (
              w.MaxParticipants IS NULL
              OR ISNULL((
                  SELECT SUM(NumberOfPeople)
                  FROM WorkshopRegistrations
                  WHERE WorkshopID = @WorkshopID
                    AND Status IN (N'Đã thanh toán', N'Đã xác nhận')
              ), 0) < w.MaxParticipants
          );

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO
--

CREATE OR ALTER PROCEDURE CancelCustomCakeRequest
    @RequestID INT,
    @CancelNote NVARCHAR(500) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @Status NVARCHAR(30);

        SELECT @Status = Status
        FROM CustomCakeRequests WITH (UPDLOCK, HOLDLOCK)
        WHERE RequestID = @RequestID;

        IF @Status IS NULL
            THROW 50040, N'Không tìm thấy yêu cầu đặt bánh.', 1;

        IF @Status NOT IN (N'Chờ báo giá', N'Chờ thanh toán')
            THROW 50041, N'Đơn đặt bánh đã được xác nhận thanh toán, không thể hủy.', 1;

        UPDATE CustomCakeRequests
        SET Status = N'Đã hủy',
            CancelReason = @CancelNote,
            Note = CASE
                WHEN @CancelNote IS NOT NULL AND LEN(LTRIM(RTRIM(@CancelNote))) > 0
                    THEN ISNULL(Note + N' | ', N'') + N'Lý do hủy: ' + @CancelNote
                ELSE Note
            END
        WHERE RequestID = @RequestID;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

-- =============================================
-- 3. INSERT
-- =============================================

-- 1. USERS
INSERT INTO Users
(Username, Password, Email, Role, FullName, Phone, Address, DateOfBirth, HireDate, Position)
VALUES
('admin@gmail.com','admin123','admin@gmail.com','ADMIN', N'Quản trị viên','0968396481',N'Ninh Kiều, Cần Thơ','1990-01-01','2026-01-01',N'Quản trị hệ thống'),
('tkx01','123456','trankimxuyen@bakeryshop.vn','STAFF', N'Trần Kim Xuyến','0920247698',N'Ninh Kiều, Cần Thơ','2006-01-23','2026-04-01',N'Nhân viên bán hàng'),
('ttp02','123456','truongtrucphuong@bakeryshop.vn','STAFF', N'Trương Trúc Phương','0868028645',N'Ninh Kiều, Cần Thơ','2006-01-26','2026-03-01',N'Nhân viên bán hàng'),
('ttb03','123456','tranthibinh@bakeryshop.vn','STAFF', N'Trần Thị Bình','0939257490',N'Cái Răng, Cần Thơ','2004-08-20','2026-03-01',N'Nhân viên bán hàng'),
('nva04','123456','nguyenvanan@bakeryshop.vn','STAFF', N'Nguyễn Văn An','0375225499',N'Bình Thủy, Cần Thơ','2002-04-12','2026-02-01',N'Nhân viên bán hàng'),
('hqh05','123456','huynhquochuy@bakeryshop.vn','STAFF', N'Huỳnh Quốc Huy','0901000002',N'Cái Răng, Cần Thơ','2000-10-20','2024-04-01',N'Nhân viên bán hàng'),
('nnb06','123456','nguyennhatbang@bakeryshop.vn','STAFF', N'Nguyễn Nhật Bằng','0901000003',N'Ninh Kiều, Cần Thơ','2006-05-25','2024-05-01',N'Nhân viên bán hàng'),
('ntl@gmail.com','lan123','ntl@gmail.com','CUSTOMER', N'Nguyễn Thị Lan','0912000001',N'Ninh Kiều, Cần Thơ','2001-03-15',NULL,NULL),
('tnm@gmail.com','mai123','tnm@gmail.com','CUSTOMER', N'Trần Ngọc Mai','0912000002',N'Cái Răng, Cần Thơ','2002-06-21',NULL,NULL),
('phn@gmail.com','nam123','phn@gmail.com','CUSTOMER', N'Phạm Hoài Nam','0912000003',N'Bình Thủy, Cần Thơ','1999-09-09',NULL,NULL),
('lmh@gmail.com','hoa123','lmh@gmail.com','CUSTOMER', N'Lê Mỹ Hoa','0912000004',N'Ô Môn, Cần Thơ','2003-12-01',NULL,NULL);
GO

-- 2. CUSTOMERS
INSERT INTO Customers (UserID, Points)
SELECT UserID, 0
FROM Users
WHERE Role = 'CUSTOMER';
GO

-- 3. CATEGORIES
INSERT INTO Categories(CategoryName, Description)
VALUES
(N'Bánh kem', N'Bánh kem sinh nhật và sự kiện'),
(N'Bánh lạnh', N'Mousse, tiramisu, cheesecake'),
(N'Bánh ngọt', N'Bánh ngọt dùng hằng ngày'),
(N'Bánh quy', N'Bánh quy giòn tan, hộp quà tặng và ăn vặt'),
(N'Bánh mì', N'Bánh mì tươi, bánh mì ngọt và bánh mì dinh dưỡng');
GO

-- 4. PRODUCTS
INSERT INTO Products
(CategoryID, ProductName, Description, Price, [Size], CakeColor, CakeTheme, ImageURL, ReleaseDate, StockQuantity)
SELECT c.CategoryID, v.ProductName, v.Description, v.Price, v.[Size],
       v.CakeColor, v.CakeTheme, v.ImageURL, v.ReleaseDate, v.StockQuantity
FROM (VALUES
(N'Bánh kem',N'Bánh kem dâu tây',N'Bánh kem tươi vị dâu',280000,N'16cm',N'Hồng',N'Sinh nhật',N'images/banh-kem-dau.jpg',CONVERT(date,'2026-12-07'),6),
(N'Bánh kem',N'Bánh kem dâu tây',N'Bánh kem tươi vị dâu',350000,N'20cm',N'Hồng',N'Sinh nhật',N'images/banh-kem-dau.jpg',CONVERT(date,'2026-12-07'),5),
(N'Bánh kem',N'Bánh kem chocolate',N'Bánh kem socola',310000,N'16cm',N'Nâu',N'Tối giản',N'images/banh-kem-choco.jpg',CONVERT(date,'2026-12-07'),6),
(N'Bánh kem',N'Bánh kem chocolate',N'Bánh kem socola',380000,N'20cm',N'Nâu',N'Tối giản',N'images/banh-kem-choco.jpg',CONVERT(date,'2026-12-07'),5),
(N'Bánh kem',N'Bánh kem sữa tươi',N'Bánh kem sữa tươi truyền thống',260000,N'16cm',N'Trắng',N'Sinh nhật',N'images/banh-kem-suatuoi.jpg',CONVERT(date,'2026-12-07'),5),
(N'Bánh kem',N'Bánh kem sữa tươi',N'Bánh kem sữa tươi truyền thống',320000,N'18cm',N'Trắng',N'Sinh nhật',N'images/banh-kem-suatuoi.jpg',CONVERT(date,'2026-12-07'),5),
(N'Bánh kem',N'Bánh kem bắp phô mai',N'Bánh kem nhân bắp ngọt phủ sốt phô mai béo ngậy',320000,N'16cm',N'Vàng nhạt',N'Sinh nhật',N'images/banh-kem-bap.jpg',CONVERT(date,'2026-12-07'),6),
(N'Bánh kem',N'Bánh kem bắp phô mai',N'Bánh kem nhân bắp ngọt phủ sốt phô mai béo ngậy',390000,N'20cm',N'Vàng nhạt',N'Sinh nhật',N'images/banh-kem-bap.jpg',CONVERT(date,'2026-12-07'),5),
(N'Bánh kem',N'Bánh kem Red Velvet',N'Bánh nhung đỏ phủ kem phô mai mịn màng',450000,N'20cm',N'Đỏ',N'Kỷ niệm',N'images/banh-kem-redvelvet.jpg',CONVERT(date,'2026-12-07'),5),
(N'Bánh kem',N'Bánh kem trái cây nhiệt đới',N'Bánh kem trang trí trái cây tươi',410000,N'22cm',N'Trắng',N'Sinh nhật',N'images/banh-kem-traicay.jpg',CONVERT(date,'2026-12-07'),5),

(N'Bánh kem',N'Bánh khúc cây Giáng sinh',N'Bánh cuộn socola tạo hình khúc cây phủ kem ganache và nấm đường trang trí',360000,N'22cm',N'Nâu',N'Giáng sinh',N'images/banh-khuc-cay-noel.jpg',CONVERT(date,'2026-12-07'),8),
(N'Bánh kem',N'Bánh kem cây thông Noel',N'Bánh kem vị matcha tạo hình cây thông tuyết trắng và chuông vàng rực rỡ',390000,N'18cm',N'Xanh lá',N'Giáng sinh',N'images/banh-kem-cay-thong.jpg',CONVERT(date,'2026-12-07'),6),
(N'Bánh kem',N'Bánh kem Ông già Noel',N'Bánh kem dâu tây tươi trang trí hình ông già Noel và tuần lộc đáng yêu',340000,N'16cm',N'Đỏ',N'Giáng sinh',N'images/banh-kem-ong-gia-noel.jpg',CONVERT(date,'2026-12-07'),7),

(N'Bánh lạnh',N'Tiramisu',N'Hộp 4 phần Tiramisu vị cà phê cacao truyền thống',65000,N'Set 4 cái',NULL,NULL,N'images/tiramisu.jpg',CONVERT(date,'2026-12-07'),18),
(N'Bánh lạnh',N'Cheesecake',N'Hộp 4 phần Cheesecake phô mai béo mịn',95000,N'Set 4 cái',NULL,NULL,N'images/cheesecake.jpg',CONVERT(date,'2026-12-07'),20),
(N'Bánh lạnh',N'Mousse chanh dây',N'Hộp 4 phần bánh mousse chua ngọt thanh mát vị chanh dây',85000,N'Set 4 cái',N'Vàng',NULL,N'images/mousse-chanhday.jpg',CONVERT(date,'2026-12-07'),15),
(N'Bánh lạnh',N'Mousse xoài',N'Hộp 4 phần bánh mousse mềm mịn hương xoài chín tự nhiên',85000,N'Set 4 cái',N'Vàng',NULL,N'images/mousse-xoai.jpg',CONVERT(date,'2026-12-07'),16),
(N'Bánh lạnh',N'Panna Cotta dâu tây',N'Hộp 4 phần tráng miệng kem sữa Ý kèm sốt dâu tây',48000,N'Set 4 cái',N'Trắng',NULL,N'images/pannacotta-dau.jpg',CONVERT(date,'2026-12-07'),19),
(N'Bánh lạnh',N'Panna Cotta kiwi',N'Hộp 4 phần tráng miệng kem sữa Ý kèm sốt kiwi',48000,N'Set 4 cái',N'Xanh lá',NULL,N'images/pannacotta-kiwi.jpg',CONVERT(date,'2026-12-07'),14),

(N'Bánh ngọt',N'Croissant bơ',N'Bánh sừng bò bơ',35000,N'Hộp 4 cái',NULL,NULL,N'images/croissant.jpg',CONVERT(date,'2026-12-07'),25),
(N'Bánh ngọt',N'Su kem vỏ giòn',N'Bánh su kem nhân vani mát lạnh vỏ giòn rụm',30000,N'Hộp 10 cái',NULL,NULL,N'images/sukem-vogion.jpg',CONVERT(date,'2026-12-07'),30),
(N'Bánh ngọt',N'Bánh bông lan trứng muối',N'Bông lan mềm mịn phủ chà bông, sốt dầu trứng và trứng muối',85000,N'16cm',N'Vàng',NULL,N'images/bonglan-trungmuoi.jpg',CONVERT(date,'2026-12-07'),15),
(N'Bánh ngọt',N'Tart trứng Bồ Đào Nha',N'Bánh tart vỏ ngàn lớp giòn rụm nhân kem trứng béo ngậy',32000,N'Hộp 4 cái',N'Vàng',NULL,N'images/tart-trung.jpg',CONVERT(date,'2026-12-07'),28),
(N'Bánh ngọt',N'Macaron Pháp',N'Bánh quy hạnh nhân nhiều hương vị trái cây và socola',120000,N'Hộp 6 cái',N'Nhiều màu',N'Quà tặng',N'images/macaron.jpg',CONVERT(date,'2026-12-07'),12),
(N'Bánh ngọt',N'Donut phủ socola',N'Bánh vòng chiên mềm phủ socola và cốm màu',28000,N'Hộp 4 cái',N'Nâu',NULL,N'images/donut-choco.jpg',CONVERT(date,'2026-12-07'),12),

(N'Bánh quy',N'Bánh quy socola chip',N'Bánh quy giòn rụm trộn hạt socola đen',70000,N'Hộp 200g',N'Nâu',NULL,N'images/cookie-chocochip.jpg',CONVERT(date,'2026-12-07'),15),
(N'Bánh quy',N'Bánh quy hạnh nhân lát',N'Bánh quy giòn phủ hạnh nhân nướng thơm bùi',95000,N'Hộp 200g',N'Vàng',N'Quà tặng',N'images/cookie-hanhnhan.jpg',CONVERT(date,'2026-12-07'),12),
(N'Bánh mì',N'Bánh mì hoa cúc',N'Bánh mì ngọt Pháp mềm dai thơm mùi bơ và hoa cam',65000,N'Ổ vừa',N'Vàng',NULL,N'images/banhmi-hoacuc.jpg',CONVERT(date,'2026-12-07'),20),
(N'Bánh mì',N'Bánh mì bơ tỏi phô mai',N'Bánh mì giòn thơm mùi bơ tỏi kết hợp nhân kem phô mai',55000,N'Ổ vừa',N'Vàng',NULL,N'images/banhmi-botoi.jpg',CONVERT(date,'2026-12-07'),20)
) v(CategoryName,ProductName,Description,Price,[Size],CakeColor,CakeTheme,ImageURL,ReleaseDate,StockQuantity)
JOIN Categories c ON c.CategoryName = v.CategoryName;
GO

-- 4B. REWARD ITEMS
INSERT INTO RewardItems
(RewardName, Description, RewardType, PointsRequired,
 DiscountAmount, [Size], ImageURL, StockQuantity)
VALUES
(N'Panna Cotta', N'Bánh đổi điểm riêng', 'PRODUCT',
 15, 0, N'1 cái', N'images/reward-pannacotta.jpg', 20),

(N'Tiramisu', N'Bánh đổi điểm riêng', 'PRODUCT',
 20, 0, N'1 cái', N'images/reward-tiramisu.jpg', 20),

(N'Mousse trái cây', N'Bánh đổi điểm riêng', 'PRODUCT',
 30, 0, N'1 cái', N'images/reward-mousse.jpg', 15),

(N'Bông lan trứng muối mini', N'Bánh đổi điểm riêng', 'PRODUCT',
 60, 0, N'Mini', N'images/reward-bonglan.jpg', 10),

(N'Bánh Red Velvet mini', N'Bánh đổi điểm riêng', 'PRODUCT',
 100, 0, N'Mini', N'images/reward-redvelvet.jpg', 10),

(N'Đổi điểm giảm tiền (1 điểm = 1.000đ)',
 N'Dùng điểm tích lũy để giảm tiền đơn hàng',
 'DISCOUNT', 1, 1000, NULL, NULL, 0);
GO

-- 5. EVENTS
INSERT INTO Events(EventName, Description)
VALUES
(N'Bánh sinh nhật', N'Bánh dịp sinh nhật'),
(N'Kỷ niệm', N'Bánh thiết kế riêng cho lễ kỷ niệm, ngày cưới'),
(N'Valentine', N'Ưu đãi bánh dịp lễ tình nhân'),
(N'Bánh giáng sinh', N'Bánh dịp giáng sinh'),
(N'Quà tặng doanh nghiệp', N'Combo bánh ngọt và teabreak cho sự kiện, hội nghị');
GO

-- 6. PRODUCT EVENTS
INSERT INTO ProductEvents(ProductID, EventID)
SELECT p.ProductID, e.EventID
FROM Products p CROSS JOIN Events e
WHERE
    (e.EventName = N'Bánh sinh nhật' AND p.ProductName IN (
        N'Bánh kem dâu tây', N'Bánh kem chocolate', N'Bánh kem sữa tươi',
        N'Bánh kem bắp phô mai', N'Bánh kem Red Velvet',
        N'Bánh kem trái cây nhiệt đới',
        N'Bánh bông lan trứng muối'
    ))
    OR (e.EventName = N'Kỷ niệm' AND p.ProductName IN (
        N'Bánh kem Red Velvet',
        N'Bánh kem dâu tây', N'Bánh kem chocolate', N'Bánh kem trái cây nhiệt đới'
    ))
    OR (e.EventName = N'Valentine' AND p.ProductName IN (
        N'Bánh kem dâu tây', N'Bánh kem chocolate', N'Bánh kem Red Velvet',
        N'Tiramisu', N'Panna Cotta dâu tây', N'Macaron Pháp'
    ))
    OR (e.EventName = N'Quà tặng doanh nghiệp' AND p.ProductName IN (
        N'Bánh quy hạnh nhân lát',
        N'Bánh quy socola chip', N'Macaron Pháp', N'Su kem vỏ giòn',
        N'Tart trứng Bồ Đào Nha', N'Croissant bơ'
    ))
    OR (e.EventName = N'Bánh giáng sinh' AND p.ProductName IN (
        N'Bánh khúc cây Giáng sinh',
        N'Bánh kem cây thông Noel',
        N'Bánh kem Ông già Noel'
    ));
GO

-- 7. CARTS
INSERT INTO Carts(CustomerID)
SELECT CustomerID FROM Customers;
GO

-- 8. CART DETAILS
INSERT INTO CartDetails(CartID, ProductID, Quantity)
SELECT c.CartID, p.ProductID, v.Quantity
FROM (VALUES
('ntl@gmail.com',N'Croissant bơ',N'Hộp 4 cái',2),
('ntl@gmail.com',N'Bánh kem dâu tây',N'16cm',1),
('tnm@gmail.com', N'Su kem vỏ giòn', N'Hộp 10 cái', 1),
('phn@gmail.com',N'Tiramisu',N'Set 4 cái',1)
) v(Email, ProductName, [Size], Quantity)
JOIN Users u ON u.Email = v.Email
JOIN Customers cu ON cu.UserID = u.UserID
JOIN Carts c ON c.CustomerID = cu.CustomerID
JOIN Products p ON p.ProductName = v.ProductName
               AND ISNULL(p.[Size], N'') = ISNULL(v.[Size], N'');
GO

-- 9. PROMOTIONS
INSERT INTO Promotions
(PromotionName, PromotionType, DiscountValue,
 StartDate, EndDate, MinOrderAmount)
VALUES
(N'Ưu đãi Bánh kem 7/12 - 9/12',
 'PERCENT', 20,
 '2026-12-07T00:00:00',
 '2026-12-09T23:59:59.9999999', 0),

(N'Siêu sale 12/12 toàn bộ sản phẩm',
 'PERCENT', 12,
 '2026-12-12T00:00:00',
 '2026-12-12T23:59:59.9999999', 0);
GO

-- 10. PROMOTION PRODUCTS
INSERT INTO PromotionProducts(PromotionID, ProductID)
SELECT pr.PromotionID, p.ProductID
FROM Promotions pr
CROSS JOIN Products p
JOIN Categories c ON p.CategoryID = c.CategoryID
WHERE
    (pr.PromotionName = N'Ưu đãi Bánh kem 7/12 - 9/12' AND c.CategoryName = N'Bánh kem')
    OR (pr.PromotionName = N'Siêu sale 12/12 toàn bộ sản phẩm');
GO

-- 18. INGREDIENTS
INSERT INTO Ingredients
(IngredientName, Unit, StockQuantity, PurchasePrice, AverageCost, IsActive)
VALUES
(N'Bột mì đa dụng', N'kg', 15.000, 22000, 22000, 1),
(N'Whipping cream', N'lít', 9.000, 95000, 95000, 1),
(N'Đường cát trắng', N'kg', 20.000, 24000, 24000, 1),
(N'Bơ lạt Pháp', N'kg', 10.000, 180000, 180000, 1),
(N'Socola đen couverture', N'kg', 8.000, 210000, 210000, 1),
(N'Muối ăn', N'kg', 3.000, 12000, 12000, 1),
(N'Trứng gà', N'quả', 300.000, 3200, 3200, 1),
(N'Sữa tươi không đường', N'lít', 20.000, 34000, 34000, 1),
(N'Phô mai cream cheese', N'kg', 8.000, 190000, 190000, 1),
(N'Mascarpone', N'kg', 3.000, 260000, 260000, 1),
(N'Bột cacao', N'kg', 3.000, 180000, 180000, 1),
(N'Gelatin', N'kg', 2.000, 320000, 320000, 1),
(N'Bắp ngọt', N'kg', 5.000, 35000, 35000, 1),
(N'Xoài chín', N'kg', 5.000, 45000, 45000, 1),
(N'Kiwi tươi', N'kg', 3.000, 120000, 120000, 1),
(N'Việt quất', N'kg', 2.000, 220000, 220000, 1),
(N'Dâu tây tươi', N'kg', 6.000, 140000, 140000, 1),
(N'Chanh dây tươi', N'kg', 6.000, 100000, 100000, 1),
(N'Cà phê nguyên chất', N'kg', 2.000, 280000, 280000, 1),
(N'Bột hạnh nhân', N'kg', 2.000, 240000, 240000, 1),
(N'Socola chip', N'kg', 3.000, 160000, 160000, 1),
(N'Bột custard', N'kg', 3.000, 95000, 95000, 1),
(N'Bột nở', N'kg', 2.000, 65000, 65000, 1),
(N'Đường bột', N'kg', 3.000, 38000, 38000, 1),
(N'Trứng muối', N'quả', 80.000, 6500, 6500, 1),
(N'Chà bông heo', N'kg', 2.000, 220000, 220000, 1),
(N'Tỏi', N'kg', 5.000, 35000, 35000, 1),
(N'Hộp bánh kem', N'cái', 100.000, 12000, 12000, 1),
(N'Đế bánh kem', N'cái', 100.000, 5000, 5000, 1),
(N'Hộp bánh lạnh', N'cái', 100.000, 6000, 6000, 1),
(N'Hộp giấy bánh ngọt', N'cái', 100.000, 3000, 3000, 1),
(N'Hộp bánh quy', N'cái', 80.000, 8000, 8000, 1),
(N'Túi giấy đựng bánh', N'cái', 150.000, 2500, 2500, 1),
(N'Muỗng nhựa', N'cái', 200.000, 500, 500, 1),
(N'Nĩa nhựa', N'cái', 200.000, 500, 500, 1),
(N'Bột trà xanh matcha', N'kg', 2.000, 420000, 420000, 1),
(N'Dừa sấy trắng', N'kg', 3.000, 68000, 68000, 1),
(N'Phụ kiện trang trí Giáng sinh', N'bộ', 50.000, 15000, 15000, 1),
(N'Tinh chất vani', N'chai', 10.000, 45000, 45000, 1);
GO

-- NHẬP KHO NGUYÊN LIỆU MẪU
EXEC ImportIngredient
    @IngredientID = 1,
    @StaffID = 2,
    @ImportQuantity = 10,
    @UnitPrice = 22000,
    @Note = N'Nhập bổ sung bột mì đầu tuần',
    @ImportDate = '2026-12-07T08:15:00';

EXEC ImportIngredient
    @IngredientID = 2,
    @StaffID = 2,
    @ImportQuantity = 6,
    @UnitPrice = 95000,
    @Note = N'Nhập whipping cream làm bánh kem',
    @ImportDate = '2026-12-07T08:30:00';
GO

-- RECIPES
INSERT INTO Recipes (ProductID, RequestID, IngredientID, QuantityNeeded)
VALUES
(1, NULL, 1, 0.180),
(1, NULL, 2, 0.300),
(1, NULL, 3, 0.120),
(1, NULL, 7, 3.000),
(1, NULL, 17, 0.180),
(1, NULL, 28, 1.000),
(1, NULL, 29, 1.000),

(2, NULL, 1, 0.250),
(2, NULL, 2, 0.450),
(2, NULL, 3, 0.160),
(2, NULL, 7, 4.000),
(2, NULL, 17, 0.250),
(2, NULL, 28, 1.000),
(2, NULL, 29, 1.000),

(3, NULL, 1, 0.180),
(3, NULL, 2, 0.300),
(3, NULL, 3, 0.120),
(3, NULL, 7, 3.000),
(3, NULL, 5, 0.120),
(3, NULL, 11, 0.025),
(3, NULL, 28, 1.000),
(3, NULL, 29, 1.000),

(4, NULL, 1, 0.250),
(4, NULL, 2, 0.450),
(4, NULL, 3, 0.160),
(4, NULL, 7, 4.000),
(4, NULL, 5, 0.180),
(4, NULL, 11, 0.035),
(4, NULL, 28, 1.000),
(4, NULL, 29, 1.000),

(5, NULL, 1, 0.180),
(5, NULL, 2, 0.320),
(5, NULL, 3, 0.120),
(5, NULL, 7, 3.000),
(5, NULL, 8, 0.100),
(5, NULL, 28, 1.000),
(5, NULL, 29, 1.000),

(6, NULL, 1, 0.220),
(6, NULL, 2, 0.380),
(6, NULL, 3, 0.140),
(6, NULL, 7, 4.000),
(6, NULL, 8, 0.120),
(6, NULL, 28, 1.000),
(6, NULL, 29, 1.000),

(7, NULL, 1, 0.180),
(7, NULL, 2, 0.280),
(7, NULL, 3, 0.120),
(7, NULL, 7, 3.000),
(7, NULL, 13, 0.180),
(7, NULL, 9, 0.100),
(7, NULL, 28, 1.000),
(7, NULL, 29, 1.000),

(8, NULL, 1, 0.250),
(8, NULL, 2, 0.400),
(8, NULL, 3, 0.160),
(8, NULL, 7, 4.000),
(8, NULL, 13, 0.250),
(8, NULL, 9, 0.150),
(8, NULL, 28, 1.000),
(8, NULL, 29, 1.000),

(9, NULL, 1, 0.250),
(9, NULL, 2, 0.280),
(9, NULL, 3, 0.160),
(9, NULL, 7, 4.000),
(9, NULL, 9, 0.280),
(9, NULL, 11, 0.030),
(9, NULL, 28, 1.000),
(9, NULL, 29, 1.000),

(10, NULL, 1, 0.300),
(10, NULL, 2, 0.480),
(10, NULL, 3, 0.180),
(10, NULL, 7, 5.000),
(10, NULL, 17, 0.120),
(10, NULL, 14, 0.180),
(10, NULL, 15, 0.120),
(10, NULL, 16, 0.080),
(10, NULL, 28, 1.000),
(10, NULL, 29, 1.000),

(11, NULL, 10, 0.120),
(11, NULL, 2, 0.100),
(11, NULL, 3, 0.030),
(11, NULL, 7, 1.000),
(11, NULL, 19, 0.015),
(11, NULL, 11, 0.010),
(11, NULL, 30, 1.000),
(11, NULL, 34, 4.000),
(11, NULL, 35, 4.000),

(12, NULL, 9, 0.180),
(12, NULL, 2, 0.080),
(12, NULL, 3, 0.040),
(12, NULL, 7, 1.000),
(12, NULL, 4, 0.030),
(12, NULL, 1, 0.030),
(12, NULL, 30, 1.000),
(12, NULL, 34, 4.000),
(12, NULL, 35, 4.000),

(13, NULL, 2, 0.180),
(13, NULL, 8, 0.100),
(13, NULL, 3, 0.060),
(13, NULL, 12, 0.008),
(13, NULL, 18, 0.150),
(13, NULL, 30, 1.000),
(13, NULL, 34, 4.000),
(13, NULL, 35, 4.000),

(14, NULL, 2, 0.180),
(14, NULL, 8, 0.100),
(14, NULL, 3, 0.060),
(14, NULL, 12, 0.008),
(14, NULL, 14, 0.180),
(14, NULL, 30, 1.000),
(14, NULL, 34, 4.000),
(14, NULL, 35, 4.000),

(15, NULL, 2, 0.120),
(15, NULL, 8, 0.200),
(15, NULL, 3, 0.050),
(15, NULL, 12, 0.006),
(15, NULL, 17, 0.080),
(15, NULL, 30, 1.000),
(15, NULL, 34, 4.000),
(15, NULL, 35, 4.000),

(16, NULL, 2, 0.120),
(16, NULL, 8, 0.200),
(16, NULL, 3, 0.050),
(16, NULL, 12, 0.006),
(16, NULL, 15, 0.080),
(16, NULL, 30, 1.000),
(16, NULL, 34, 4.000),
(16, NULL, 35, 4.000),

(17, NULL, 1, 0.080),
(17, NULL, 4, 0.040),
(17, NULL, 3, 0.010),
(17, NULL, 7, 0.250),
(17, NULL, 6, 0.002),
(17, NULL, 31, 1.000),

(18, NULL, 1, 0.080),
(18, NULL, 4, 0.030),
(18, NULL, 7, 2.000),
(18, NULL, 8, 0.150),
(18, NULL, 3, 0.030),
(18, NULL, 22, 0.020),
(18, NULL, 31, 1.000),

(19, NULL, 1, 0.150),
(19, NULL, 7, 4.000),
(19, NULL, 3, 0.100),
(19, NULL, 4, 0.040),
(19, NULL, 25, 2.000),
(19, NULL, 26, 0.040),
(19, NULL, 31, 1.000),

(20, NULL, 1, 0.100),
(20, NULL, 4, 0.060),
(20, NULL, 7, 2.000),
(20, NULL, 2, 0.080),
(20, NULL, 3, 0.040),
(20, NULL, 31, 1.000),

(21, NULL, 20, 0.080),
(21, NULL, 24, 0.100),
(21, NULL, 7, 2.000),
(21, NULL, 2, 0.040),
(21, NULL, 5, 0.040),
(21, NULL, 32, 1.000),

(22, NULL, 1, 0.070),
(22, NULL, 7, 0.250),
(22, NULL, 3, 0.015),
(22, NULL, 4, 0.010),
(22, NULL, 5, 0.025),
(22, NULL, 23, 0.002),
(22, NULL, 31, 1.000),

(23, NULL, 1, 0.100),
(23, NULL, 4, 0.070),
(23, NULL, 3, 0.040),
(23, NULL, 7, 1.000),
(23, NULL, 21, 0.050),
(23, NULL, 32, 1.000),

(24, NULL, 1, 0.060),
(24, NULL, 20, 0.060),
(24, NULL, 4, 0.060),
(24, NULL, 24, 0.040),
(24, NULL, 7, 1.000),
(24, NULL, 32, 1.000),

(25, NULL, 1, 0.180),
(25, NULL, 4, 0.050),
(25, NULL, 7, 1.000),
(25, NULL, 3, 0.040),
(25, NULL, 8, 0.040),
(25, NULL, 6, 0.002),
(25, NULL, 33, 1.000),

(26, NULL, 1, 0.160),
(26, NULL, 4, 0.040),
(26, NULL, 7, 0.500),
(26, NULL, 3, 0.020),
(26, NULL, 9, 0.060),
(26, NULL, 6, 0.002),
(26, NULL, 33, 1.000),

(27, NULL, 1, 0.200),
(27, NULL, 2, 0.350),
(27, NULL, 3, 0.140),
(27, NULL, 7, 4.000),
(27, NULL, 5, 0.220),
(27, NULL, 11, 0.040),
(27, NULL, 39, 0.005),
(27, NULL, 38, 1.000),
(27, NULL, 28, 1.000),
(27, NULL, 29, 1.000),

(28, NULL, 1, 0.220),
(28, NULL, 2, 0.380),
(28, NULL, 3, 0.140),
(28, NULL, 7, 4.000),
(28, NULL, 36, 0.035),
(28, NULL, 39, 0.005),
(28, NULL, 38, 1.000),
(28, NULL, 28, 1.000),
(28, NULL, 29, 1.000),

(29, NULL, 1, 0.180),
(29, NULL, 2, 0.300),
(29, NULL, 3, 0.120),
(29, NULL, 7, 3.000),
(29, NULL, 17, 0.200),
(29, NULL, 39, 0.005),
(29, NULL, 38, 1.000),
(29, NULL, 28, 1.000),
(29, NULL, 29, 1.000);
GO

-- 11. ORDERS (4 đơn cũ đã nhận hàng & thanh toán vào ngày đặt)
INSERT INTO Orders
(CustomerID, StaffID, PromotionID, OrderDate, SubTotal,
 DiscountAmount, DeliveryMethod, ShippingFee, PointsUsed,
 PointsDiscount, PointsEarned, TotalAmount, OrderStatus,
 ShippingAddress, Note, CancelReason)
SELECT cu.CustomerID, st.UserID, pr.PromotionID, '2026-12-07T09:30:00',
       350000, 70000, 'PICKUP', 0, 0, 0, 15, 280000,
       N'Đã nhận hàng', NULL,
       N'Lan đơn 1 (7/12): Nhận tại cửa hàng, KM 20% bánh kem, tiền hàng 280k -> +15 điểm',
       NULL
FROM Users u
JOIN Customers cu ON cu.UserID = u.UserID
JOIN Users st ON st.Username = 'ttb03'
LEFT JOIN Promotions pr ON pr.PromotionName = N'Ưu đãi Bánh kem 7/12 - 9/12'
WHERE u.Email = 'ntl@gmail.com'

UNION ALL

SELECT cu.CustomerID, st.UserID, NULL, '2026-12-10T15:00:00',
       100000, 0, 'PICKUP', 0, 15, 15000, 5, 85000,
       N'Đã nhận hàng', NULL,
       N'Lan đơn 2 (10/12): Nhận tại cửa hàng, đổi 15 điểm giảm 15k, thanh toán 85k -> +5 điểm',
       NULL
FROM Users u
JOIN Customers cu ON cu.UserID = u.UserID
JOIN Users st ON st.Username = 'ttb03'
WHERE u.Email = 'ntl@gmail.com'

UNION ALL

SELECT cu.CustomerID, st.UserID, pr.PromotionID, '2026-12-08T10:15:00',
       770000, 154000, 'DELIVERY', 20000, 0, 0, 30, 636000,
       N'Đã nhận hàng', N'Số 1, Lý Tự Trọng, Cần Thơ',
       N'Mai đơn 1 (8/12): Giao Lý Tự Trọng, KM 20% bánh kem, tiền hàng sau giảm 616k + 20k ship -> +30 điểm',
       NULL
FROM Users u
JOIN Customers cu ON cu.UserID = u.UserID
JOIN Users st ON st.Username = 'nva04'
LEFT JOIN Promotions pr ON pr.PromotionName = N'Ưu đãi Bánh kem 7/12 - 9/12'
WHERE u.Email = 'tnm@gmail.com'

UNION ALL

SELECT cu.CustomerID, st.UserID, NULL, '2026-12-11T16:40:00',
       85000, 0, 'PICKUP', 0, 0, 0, 5, 85000,
       N'Đã nhận hàng', NULL,
       N'Mai đơn 2 (11/12): Mua bánh bông lan trứng muối 85k, đổi điểm nhận Tiramisu miễn phí -> +5 điểm',
       NULL
FROM Users u
JOIN Customers cu ON cu.UserID = u.UserID
JOIN Users st ON st.Username = 'nva04'
WHERE u.Email = 'tnm@gmail.com';
GO

-- 12.1. Chi tiết sản phẩm khách mua
INSERT INTO OrderDetails
(OrderID, ProductID, RewardItemID, Quantity, UnitPrice, UnitCost, PointsRedeemed)
SELECT
    o.OrderID,
    p.ProductID,
    NULL,
    v.Quantity,
    p.Price,
    pc.UnitCost,
    0
FROM
(
    VALUES
    ('ntl@gmail.com', CONVERT(DATETIME2, '2026-12-07T09:30:00'), N'Bánh kem dâu tây', N'20cm', 1),
    ('ntl@gmail.com', CONVERT(DATETIME2, '2026-12-10T15:00:00'), N'Croissant bơ', N'Hộp 4 cái', 2),
    ('ntl@gmail.com', CONVERT(DATETIME2, '2026-12-10T15:00:00'), N'Su kem vỏ giòn', N'Hộp 10 cái', 1),
    ('tnm@gmail.com', CONVERT(DATETIME2, '2026-12-08T10:15:00'), N'Bánh kem Red Velvet', N'20cm', 1),
    ('tnm@gmail.com', CONVERT(DATETIME2, '2026-12-08T10:15:00'), N'Bánh kem bắp phô mai', N'16cm', 1),
    ('tnm@gmail.com', CONVERT(DATETIME2, '2026-12-11T16:40:00'), N'Bánh bông lan trứng muối', N'16cm', 1)
) v(Email, OrderDate, ProductName, [Size], Quantity)
JOIN Users u ON u.Email = v.Email
JOIN Customers cu ON cu.UserID = u.UserID
JOIN Orders o ON o.CustomerID = cu.CustomerID AND o.OrderDate = v.OrderDate
JOIN Products p ON p.ProductName = v.ProductName AND ISNULL(p.[Size], N'') = ISNULL(v.[Size], N'')
JOIN vw_ProductCost pc ON pc.ProductID = p.ProductID;
GO

-- 12.2. Quà tặng đổi điểm
INSERT INTO OrderDetails
(OrderID, ProductID, RewardItemID, Quantity, UnitPrice, UnitCost, PointsRedeemed)
SELECT
    o.OrderID,
    NULL,
    r.RewardItemID,
    1,
    0,
    0,
    r.PointsRequired
FROM Orders o
JOIN Customers cu ON cu.CustomerID = o.CustomerID
JOIN Users u ON u.UserID = cu.UserID
JOIN RewardItems r ON r.RewardName = N'Tiramisu'
WHERE u.Email = 'tnm@gmail.com'
  AND o.OrderDate = '2026-12-11T16:40:00';
GO

-- 12.3. Tự động cập nhật tổng tiền đơn hàng
;WITH DetailTotals AS
(
    SELECT
        od.OrderID,
        SUM(CASE WHEN od.ProductID IS NOT NULL THEN od.SubTotal ELSE 0 END) AS SubTotal,
        SUM(
            CASE
                WHEN od.ProductID IS NOT NULL AND pp.ProductID IS NOT NULL
                THEN od.SubTotal
                ELSE 0
            END
        ) AS EligibleSubtotal
    FROM OrderDetails od
    JOIN Orders ox
        ON ox.OrderID = od.OrderID
    LEFT JOIN PromotionProducts pp
        ON pp.PromotionID = ox.PromotionID
       AND pp.ProductID = od.ProductID
    GROUP BY od.OrderID
)
UPDATE o
SET
    o.SubTotal = dt.SubTotal,
    o.DiscountAmount = d.DiscountAmount,
    o.PointsDiscount = o.PointsUsed * 1000,
    o.TotalAmount = dt.SubTotal - d.DiscountAmount - (o.PointsUsed * 1000) + o.ShippingFee
FROM Orders o
JOIN DetailTotals dt ON dt.OrderID = o.OrderID
LEFT JOIN Promotions pr ON pr.PromotionID = o.PromotionID
CROSS APPLY
(
    SELECT
        CASE
            WHEN pr.PromotionID IS NULL OR dt.EligibleSubtotal < pr.MinOrderAmount THEN 0
            WHEN pr.PromotionType = 'PERCENT' THEN dt.EligibleSubtotal * pr.DiscountValue / 100
            WHEN pr.PromotionType = 'FIXED' THEN
                CASE WHEN pr.DiscountValue > dt.EligibleSubtotal THEN dt.EligibleSubtotal ELSE pr.DiscountValue END
            ELSE 0
        END AS DiscountAmount
) d;
GO

-- 12.5. Cập nhật tồn kho thành phẩm sau khi bán
UPDATE p
SET p.StockQuantity = p.StockQuantity - d.TotalSold
FROM Products p
JOIN (
    SELECT ProductID, SUM(Quantity) AS TotalSold
    FROM OrderDetails
    WHERE ProductID IS NOT NULL
    GROUP BY ProductID
) d ON d.ProductID = p.ProductID;
GO

-- 12.6. Cập nhật tồn kho quà tặng sau khi đổi điểm
UPDATE r
SET r.StockQuantity = r.StockQuantity - d.TotalRedeemed
FROM RewardItems r
JOIN (
    SELECT RewardItemID, SUM(Quantity) AS TotalRedeemed
    FROM OrderDetails
    WHERE RewardItemID IS NOT NULL
    GROUP BY RewardItemID
) d ON d.RewardItemID = r.RewardItemID;
GO

-- 13. PAYMENTS
INSERT INTO Payments
(OrderID, PaymentMethod, Amount, PaymentDate, PaymentStatus, TransactionCode)
SELECT o.OrderID, v.PaymentMethod, o.TotalAmount, o.OrderDate,
       N'Đã thanh toán', v.TransactionCode
FROM Orders o
JOIN Customers cu ON o.CustomerID = cu.CustomerID
JOIN Users u ON cu.UserID = u.UserID
JOIN (VALUES
    ('ntl@gmail.com', CONVERT(DATETIME2, '2026-12-07T09:30:00'), N'Chuyển khoản', 'CK20261207001'),
    ('ntl@gmail.com', CONVERT(DATETIME2, '2026-12-10T15:00:00'), N'Tiền mặt', NULL),
    ('tnm@gmail.com', CONVERT(DATETIME2, '2026-12-08T10:15:00'), N'Chuyển khoản', 'CK20261208001'),
    ('tnm@gmail.com', CONVERT(DATETIME2, '2026-12-11T16:40:00'), N'Tiền mặt', NULL)
) v(Email, OrderDate, PaymentMethod, TransactionCode)
    ON u.Email = v.Email
   AND o.OrderDate = v.OrderDate;
GO

-- 12.4. Đồng bộ số tiền thanh toán theo tổng tiền đơn hàng
UPDATE pay
SET pay.Amount = o.TotalAmount
FROM Payments pay
JOIN Orders o ON o.OrderID = pay.OrderID;
GO

-- 16. LOYALTY TRANSACTIONS
INSERT INTO LoyaltyTransactions
(CustomerID, OrderID, RewardItemID, Points, TransactionType, Description, CreatedAt)
SELECT o.CustomerID, o.OrderID, NULL, 15,
       'EARN', N'Tích +15 điểm đơn 07/12/2026 (280.000đ)', o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Users u ON c.UserID = u.UserID
WHERE u.Email = 'ntl@gmail.com'
  AND o.OrderDate = '2026-12-07T09:30:00'

UNION ALL

SELECT o.CustomerID, o.OrderID, r.RewardItemID, -15,
       'USE', N'Đổi 15 điểm giảm 15.000đ đơn 10/12/2026', o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Users u ON c.UserID = u.UserID
CROSS JOIN RewardItems r
WHERE u.Email = 'ntl@gmail.com'
  AND o.OrderDate = '2026-12-10T15:00:00'
  AND r.RewardName = N'Đổi điểm giảm tiền (1 điểm = 1.000đ)'

UNION ALL

SELECT o.CustomerID, o.OrderID, NULL, 5,
       'EARN', N'Tích +5 điểm đơn 10/12/2026 (85.000đ)', o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Users u ON c.UserID = u.UserID
WHERE u.Email = 'ntl@gmail.com'
  AND o.OrderDate = '2026-12-10T15:00:00'

UNION ALL

SELECT o.CustomerID, o.OrderID, NULL, 30,
       'EARN', N'Tích +30 điểm đơn 08/12/2026 (616.000đ, bỏ 20k ship)', o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Users u ON c.UserID = u.UserID
WHERE u.Email = 'tnm@gmail.com'
  AND o.OrderDate = '2026-12-08T10:15:00'

UNION ALL

SELECT o.CustomerID, o.OrderID, r.RewardItemID, -20,
       'USE', N'Đổi 20 điểm lấy bánh Tiramisu đơn 11/12/2026', o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Users u ON c.UserID = u.UserID
CROSS JOIN RewardItems r
WHERE u.Email = 'tnm@gmail.com'
  AND o.OrderDate = '2026-12-11T16:40:00'
  AND r.RewardName = N'Tiramisu'

UNION ALL

SELECT o.CustomerID, o.OrderID, NULL, 5,
       'EARN', N'Tích +5 điểm đơn 11/12/2026 (85.000đ)', o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Users u ON c.UserID = u.UserID
WHERE u.Email = 'tnm@gmail.com'
  AND o.OrderDate = '2026-12-11T16:40:00';
GO

-- Cập nhật điểm hiện tại của khách hàng từ lịch sử LoyaltyTransactions
UPDATE c
SET c.Points = ISNULL(t.NetPoints, 0)
FROM Customers c
LEFT JOIN (
    SELECT CustomerID, SUM(Points) AS NetPoints
    FROM LoyaltyTransactions
    GROUP BY CustomerID
) t ON c.CustomerID = t.CustomerID;
GO

-- 14. REVIEWS
INSERT INTO Reviews (OrderID, CustomerID, ProductID, Rating, Comment, ReviewStatus, CreatedAt)
SELECT o.OrderID, cu.CustomerID, p.ProductID, v.Rating, v.Comment, N'Hiển thị', v.CreatedAt
FROM (VALUES
    ('ntl@gmail.com', CONVERT(DATETIME2, '2026-12-10T15:00:00'), N'Croissant bơ', N'Hộp 4 cái',    5, N'Bánh thơm, giòn và ngon', CONVERT(DATETIME2, '2026-12-10T17:20:00')),
    ('tnm@gmail.com', CONVERT(DATETIME2, '2026-12-08T10:15:00'), N'Bánh kem bắp phô mai', N'16cm', 5, N'Vị vừa ăn, béo, ngon',     CONVERT(DATETIME2, '2026-12-09T18:10:00'))
) v(Email, OrderDate, ProductName, [Size], Rating, Comment, CreatedAt)
JOIN Users u
    ON u.Email = v.Email
JOIN Customers cu
    ON cu.UserID = u.UserID
JOIN Orders o
    ON o.CustomerID = cu.CustomerID
   AND o.OrderDate = v.OrderDate
   AND o.OrderStatus = N'Đã nhận hàng'
JOIN Products p
    ON p.ProductName = v.ProductName
   AND ISNULL(p.[Size], N'') = ISNULL(v.[Size], N'')
JOIN OrderDetails od
    ON od.OrderID = o.OrderID
   AND od.ProductID = p.ProductID;
GO

-- 17. CUSTOM CAKE REQUESTS
INSERT INTO CustomCakeRequests
(
    CustomerID, StaffID, CakeSize, CakeColor, Theme,
    MessageText, SampleImageURL, Budget, RequestedDate,
    Note, StaffNote, Status, QuotedPrice, PaymentStatus,
    TransactionCode, PaidAt
)
SELECT
    cu.CustomerID,
    st.UserID,
    N'20cm', N'Hồng pastel',
    N'Sinh nhật', N'Happy Birthday Bé Dâu',
    N'images/custom-pink-cake.jpg',
    550000, '2026-12-15T14:00:00',
    N'Ít ngọt, thêm dâu tươi',
    N'Đã chốt mẫu 2 tầng kem tươi dâu tây, nhận tiền cọc/CK đủ',
    N'Đang thực hiện',
    520000, N'Đã thanh toán',
    'CKCUSTOM2026120901','2026-12-09T10:20:00'
FROM Users u
JOIN Customers cu ON cu.UserID = u.UserID
JOIN Users st ON st.Username = 'ttp02'
WHERE u.Email = 'lmh@gmail.com';
GO

-- 21. WORK SCHEDULES
INSERT INTO WorkSchedules (StaffID, WorkDate, StartTime, EndTime)
SELECT u.UserID, d.WorkDate, '08:00', '17:00'
FROM (VALUES
    ('2026-12-07', 'tkx01'), ('2026-12-07', 'ttp02'), ('2026-12-07', 'ttb03'),
    ('2026-12-08', 'tkx01'), ('2026-12-08', 'ttp02'), ('2026-12-08', 'ttb03'),
    ('2026-12-09', 'tkx01'), ('2026-12-09', 'ttp02'), ('2026-12-09', 'ttb03'),
    ('2026-12-10', 'nva04'), ('2026-12-10', 'hqh05'), ('2026-12-10', 'nnb06'),
    ('2026-12-11', 'nva04'), ('2026-12-11', 'hqh05'), ('2026-12-11', 'nnb06'),
    ('2026-12-12', 'nva04'), ('2026-12-12', 'hqh05'), ('2026-12-12', 'nnb06')
) d(WorkDate, Username)
JOIN Users u ON u.Username = d.Username;
GO

-- 22. LEAVE REQUESTS
INSERT INTO LeaveRequests (StaffID, ApprovedBy, StartDate, EndDate, Reason, Status)
SELECT st.UserID, adm.UserID, '2026-12-14', '2026-12-14', N'Xin nghỉ khám sức khỏe', N'Đã duyệt'
FROM Users st CROSS JOIN Users adm
WHERE st.Username = 'ttb03' AND adm.Username = 'admin@gmail.com'

UNION ALL

SELECT st.UserID, NULL, '2026-12-16', '2026-12-17', N'Lí do cá nhân', N'Chờ duyệt'
FROM Users st
WHERE st.Username = 'nva04';
GO

-- 23. WORKSHOPS
INSERT INTO Workshops
(StaffID, WorkshopName, Description, Location, StartDate, EndDate, Fee, MaxParticipants, Status)
SELECT st.UserID, N'Trang trí bánh kem sinh nhật cơ bản',
       N'Hướng dẫn chà láng cốt bánh, bắt bông kem và trang trí trái cây tươi',
       N'Fakenut Bakery', '2026-12-13T09:00:00', '2026-12-13T11:30:00',
       250000, 12, N'Đang mở đăng ký'
FROM Users st WHERE st.Username = 'ttp02'

UNION ALL

SELECT st.UserID, N'Làm Croissant & Tart trứng kiểu Pháp',
       N'Thực hành cán lớp bơ và nướng tart trứng chuẩn vị',
       N'Fakenut Bakery', '2026-12-20T14:00:00', '2026-12-20T17:00:00',
       320000, 10, N'Đang mở đăng ký'
FROM Users st WHERE st.Username = 'tkx01';
GO

-- 24. WORKSHOP REGISTRATIONS
INSERT INTO WorkshopRegistrations
(WorkshopID, CustomerID, RegistrationDate, NumberOfPeople, TotalAmount, TransactionCode, Status, CancelReason)
SELECT w.WorkshopID, cu.CustomerID, '2026-12-07T11:00:00', 1, w.Fee, 'WS20261207001', N'Đã thanh toán', NULL
FROM Workshops w
CROSS JOIN Users u
JOIN Customers cu ON cu.UserID = u.UserID
WHERE w.WorkshopName = N'Trang trí bánh kem sinh nhật cơ bản'
  AND u.Email = 'ntl@gmail.com'

UNION ALL

SELECT w.WorkshopID, cu.CustomerID, '2026-12-08T15:30:00', 2, w.Fee * 2, 'WS20261208001', N'Đã xác nhận', NULL
FROM Workshops w
CROSS JOIN Users u
JOIN Customers cu ON cu.UserID = u.UserID
WHERE w.WorkshopName = N'Trang trí bánh kem sinh nhật cơ bản'
  AND u.Email = 'tnm@gmail.com';
GO

-- 25. CHAT MESSAGES
INSERT INTO ChatMessages
(ConversationID, CustomerID, StaffID, ChatType, SenderType, SenderUserID, MessageContent, SentAt)
SELECT 1, cu.CustomerID, NULL, 'AI', 'CUSTOMER', u.UserID,
       N'Cho mình hỏi bánh kem dâu tây 20cm giá bao nhiêu và có giao ở Cần Thơ không?',
       '2026-12-07T08:50:00'
FROM Customers cu JOIN Users u ON cu.UserID = u.UserID
WHERE u.Email = 'ntl@gmail.com'

UNION ALL

SELECT 1, cu.CustomerID, NULL, 'AI', 'AI', NULL,
       N'Bánh kem dâu tây size 20cm giá 350.000đ. Tiệm có giao hàng tại Cần Thơ với phí 20.000đ hoặc bạn có thể nhận tại cửa hàng (miễn phí).',
       '2026-12-07T08:50:15'
FROM Customers cu JOIN Users u ON cu.UserID = u.UserID
WHERE u.Email = 'ntl@gmail.com'

UNION ALL

SELECT 2, cu.CustomerID, st.UserID, 'STAFF', 'CUSTOMER', u.UserID,
       N'Mình đặt giao đơn bánh kem tới Số 1, Lý Tự Trọng, Cần Thơ khoảng 10h15 giúp mình nhé.',
       '2026-12-08T09:40:00'
FROM Customers cu JOIN Users u ON cu.UserID = u.UserID CROSS JOIN Users st
WHERE u.Email = 'tnm@gmail.com' AND st.Username = 'nva04'

UNION ALL

SELECT 2, cu.CustomerID, st.UserID, 'STAFF', 'STAFF', st.UserID,
       N'Dạ đã xác nhận đơn của chị Mai giao tới Số 1, Lý Tự Trọng, Cần Thơ. Đơn đã áp dụng ưu đãi bánh kem 20% và tích +30 điểm ạ.',
       '2026-12-08T09:45:00'
FROM Customers cu JOIN Users u ON cu.UserID = u.UserID CROSS JOIN Users st
WHERE u.Email = 'tnm@gmail.com' AND st.Username = 'nva04';
GO





-- =============================================
-- chua chay
-- =============================================
EXEC ProduceCustomCakeWithUsage
    @RequestID = 1,
    @StaffID = 2,
    @Quantity = 1,
    @IngredientsJson = N'[
        {"IngredientID": 1, "UsedQty": 0.5},
        {"IngredientID": 8, "UsedQty": 0.3},
        {"IngredientID": 3, "UsedQty": 0.2},
        {"IngredientID": 2, "UsedQty": 0.4},
        {"IngredientID": 17, "UsedQty": 0.3}
    ]';
GO

EXEC ImportIngredient @IngredientID = 1, @StaffID = 2, @ImportQuantity = 20, @UnitPrice = 22000, @Note = N'Nhập bột mì';
GO

EXEC ProduceCake @ProductID = 1, @Quantity = 2, @StaffID = 2;
GO