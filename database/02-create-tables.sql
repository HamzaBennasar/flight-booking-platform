CREATE TABLE Country(
	Id int IDENTITY(1,1),
	Name NVARCHAR(100) not null,
	IsoCode CHAR(2) not null,
	CONSTRAINT PK_Country PRIMARY KEY(Id),
	CONSTRAINT UQ_Country_Name UNIQUE(Name),
	CONSTRAINT UQ_Country_IsoCode UNIQUE(IsoCode),
	CONSTRAINT CK_Country_IsoCode CHECK(IsoCode LIKE'[A-Z][A-Z]')
);

CREATE TABLE Airport(
	Id int IDENTITY(1,1),
	IataCode CHAR(3) not null,
	Name NVARCHAR(100) not null,
	City NVARCHAR(100) not null,
	CountryId int not null,
	TimeZone NVARCHAR(50) not null,
	CONSTRAINT FK_Airport_Country FOREIGN KEY(CountryId) REFERENCES Country(Id),
	CONSTRAINT PK_Airport PRIMARY KEY(Id),
	CONSTRAINT UQ_Airport_IataCode UNIQUE(IataCode),
	CONSTRAINT CK_Airport_IataCode CHECK(IataCode LIKE'[A-Z][A-Z][A-Z]')

);