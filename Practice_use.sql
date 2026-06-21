 CREATE TABLE Product (
    ProductID VARCHAR(20),
    ProductName VARCHAR(200),
    Category VARCHAR(100),
    SubCategory VARCHAR(100),
    Brand VARCHAR(100),
    UnitCost VARCHAR(100),
    ListPrice VARCHAR(100),
    WeightKG  VARCHAR(100),
    IsActive VARCHAR(20),
    EffectiveDate VARCHAR(100),
    ExpiryDate VARCHAR(100),
    IsCurrent VARCHAR(20)
);

CREATE TABLE Stores (
    StoreID      NVARCHAR(20)   NOT NULL,
    StoreName    NVARCHAR(100)  NOT NULL,
    StoreType    NVARCHAR(30)   NULL,
    Region       NVARCHAR(50)   NULL,
    Country      NVARCHAR(50)   NULL,
    ManagerName  NVARCHAR(100)  NULL,
    OpenDate     DATE           NULL,
    CloseDate    DATE           NULL,
    IsActive     BIT            NOT NULL DEFAULT 1
);

CREATE TABLE Sales (
   OrderID VARCHAR(20),
    OrderLineNumber VARCHAR(200) ,
    OrderDate VARCHAR(200),
    CustomerID VARCHAR(20),
    ProductID VARCHAR(20),
    StoreID VARCHAR(20),
    Quantity VARCHAR(200),
    UnitPrice VARCHAR(200),
    Discount VARCHAR(200),
    ExtendedAmount VARCHAR(200),
    DiscountAmount VARCHAR(200),
    TaxAmount VARCHAR(200),
    FreightAmount VARCHAR(200),
    IngestionTimestamp VARCHAR(200)
);

CREATE TABLE Customer (
    CustomerID VARCHAR(20) ,
    FirstName VARCHAR(100),
    LastName VARCHAR(100),
    Email VARCHAR(255),
    Phone VARCHAR(30),
    AddressLine1 VARCHAR(255),
    City VARCHAR(100),
    State VARCHAR(100),
    Country VARCHAR(100),
    PostalCode VARCHAR(20),
    CustomerSegment VARCHAR(50),
    EffectiveDate VARCHAR(100),
    ExpiryDate VARCHAR(100),
    IsCurrent VARCHAR(100),
    RowHash VARCHAR(64)
);


CREATE TABLE Date (
    DateKey VARCHAR(100),
    FullDate VARCHAR(100),
    DayOfWeek VARCHAR(100),
    DayName VARCHAR(100),
    DayOfMonth VARCHAR(100),
    DayOfYear VARCHAR(100),
    WeekOfYear VARCHAR(100),
    MonthNumber VARCHAR(100),
    MonthName VARCHAR(100),
    QuarterNumber VARCHAR(100),
    QuarterName VARCHAR(100),
    CalendarYear VARCHAR(100),
    FiscalYear VARCHAR(100),
    FiscalQuarter VARCHAR(100),
    IsWeekend VARCHAR(100),
    IsHoliday VARCHAR(100),
    HolidayName VARCHAR(100)
);

COPY INTO Product
FROM 'https://synapsestrgg.blob.core.windows.net/azuredemo/product/products.csv'
WITH (
    FILE_TYPE = 'CSV',
     CREDENTIAL = (
        IDENTITY = 'Shared Access Signature',
        SECRET = 'sv=2026-02-06&ss=bfqt&srt=sco&sp=rwdlacupyx&se=2026-07-17T19:50:52Z&st=2026-06-17T11:35:52Z&spr=https&sig=dhh4YHUBUQUVozRxXpqb66%2Fxx4OpYlJcWPUH7o7u69U%3D')
    , FIELDTERMINATOR = ',' , 
    ROWTERMINATOR = '\n'
    );
select * from Product;

COPY INTO Sales
FROM 'https://synapsestrgg.blob.core.windows.net/azuredemo/sale/'
WITH (
    FILE_TYPE = 'CSV',
     CREDENTIAL = (
        IDENTITY = 'Shared Access Signature',
        SECRET = 'sv=2026-02-06&ss=bfqt&srt=sco&sp=rwdlacupyx&se=2026-07-17T19:50:52Z&st=2026-06-17T11:35:52Z&spr=https&sig=dhh4YHUBUQUVozRxXpqb66%2Fxx4OpYlJcWPUH7o7u69U%3D')
    , FIELDTERMINATOR = ',' , 
    ROWTERMINATOR = '\n'
    );

select * from sales;

COPY INTO Customer
FROM 'https://synapsestrgg.blob.core.windows.net/azuredemo'
WITH (
    FILE_TYPE = 'CSV',
     CREDENTIAL = (
        IDENTITY = 'Shared Access Signature',
        SECRET = 'sv=2026-02-06&ss=bfqt&srt=sco&sp=rwdlacupyx&se=2026-07-17T19:50:52Z&st=2026-06-17T11:35:52Z&spr=https&sig=dhh4YHUBUQUVozRxXpqb66%2Fxx4OpYlJcWPUH7o7u69U%3D')
    , FIELDTERMINATOR = ',' , 
    ROWTERMINATOR = '\n'
    );
select * from customer;

COPY INTO date
FROM 'https://synapsestrgg.blob.core.windows.net/azuredemo/date/'
WITH (
    FILE_TYPE = 'CSV',
     CREDENTIAL = (
        IDENTITY = 'Shared Access Signature',
        SECRET = 'sv=2026-02-06&ss=bfqt&srt=sco&sp=rwdlacupyx&se=2026-07-17T19:50:52Z&st=2026-06-17T11:35:52Z&spr=https&sig=dhh4YHUBUQUVozRxXpqb66%2Fxx4OpYlJcWPUH7o7u69U%3D')
    , FIELDTERMINATOR = ',' , 
    ROWTERMINATOR = '\n'
    );
select * from date;    

----------------------------------------------------------------- fact dimension table 

CREATE EXTERNAL DATA SOURCE dSource3
WITH (
    LOCATION = 'wasbs://azuredemo@synapsestrgg.blob.core.windows.net',
    CREDENTIAL = StorageCredential

);
CREATE EXTERNAL FILE FORMAT SynapseCsvFormat3
WITH (  
    FORMAT_TYPE = DELIMITEDTEXT,  
    FORMAT_OPTIONS (  
        FIELD_TERMINATOR = ',' 
    )  
);
drop external table redbus;
create external table redbus (
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    age VARCHAR(100),
    city_from VARCHAR(100),
    city_to VARCHAR(100),
    bus_type VARCHAR(100),
    seat_type varchar(100),
    booking_type varchar(100),
    payment_type varchar(100),
    ticket_fare VARCHAR(100)
)
WITH (
    LOCATION = '/red_bus/REDBUS_FINAL1.csv',
    DATA_SOURCE = dSource3,           
    FILE_FORMAT = SynapseCsvFormat3      
);
select * from redbus;
-- SELECT *
-- FROM sys.external_data_sources;
-- SELECT *
-- FROM sys.database_scoped_credentials;


create MASTER KEY ENCRYPTION BY PASSWORD = 'coder@coder@29';

CREATE DATABASE SCOPED CREDENTIAL StorageCredential
WITH IDENTITY = 'SHARED ACCESS SIGNATURE',
SECRET = 'sp=r&st=2026-06-20T06:20:47Z&se=2026-06-22T14:35:47Z&spr=https&sv=2026-02-06&sr=c&sig=zMXjUrzrrgzKiNJZgoq%2FuNyGGgu8KKbFyMSNssK%2Blr4%3D';




