-- DemirbasTakip veritabanı şeması (MSSQL)
-- LINQ to SQL modelinden (DemirbasDB.dbml) üretilmiştir.
-- Kullanım: SSMS'te yeni bir sorgu penceresinde çalıştırın.

IF DB_ID(N'DemirbasTakip') IS NULL CREATE DATABASE DemirbasTakip;
GO
USE DemirbasTakip;
GO

CREATE TABLE dbo.[tbl_Calisanlar] (
    [cid] Int NOT NULL IDENTITY(1,1),
    [cAdSoyad] NVarChar(25) NOT NULL,
    [cGirTah] DateTime NOT NULL,
    [cTur] NVarChar(15) NOT NULL,
    [cSilindi] Bit NOT NULL,
    CONSTRAINT [PK_tbl_Calisanlar] PRIMARY KEY ([cid])
);
GO

CREATE TABLE dbo.[tbl_Kullanicilar] (
    [kid] Int NOT NULL IDENTITY(1,1),
    [kTc] Char(11) NOT NULL,
    [kSifre] NVarChar(10) NOT NULL,
    [kSilindi] Bit NOT NULL,
    CONSTRAINT [PK_tbl_Kullanicilar] PRIMARY KEY ([kid])
);
GO

CREATE TABLE dbo.[tbl_UrunKategori] (
    [id] Int NOT NULL IDENTITY(1,1),
    [Ad] VarChar(15) NOT NULL,
    [Silindi] Bit NOT NULL,
    CONSTRAINT [PK_tbl_UrunKategori] PRIMARY KEY ([id])
);
GO

CREATE TABLE dbo.[tbl_AltUrunKategori] (
    [id] Int NOT NULL IDENTITY(1,1),
    [Ad] NVarChar(20) NOT NULL,
    [UrunKategoriid] Int NOT NULL,
    [Silindi] Bit NOT NULL,
    CONSTRAINT [PK_tbl_AltUrunKategori] PRIMARY KEY ([id])
);
GO

CREATE TABLE dbo.[tbl_Urunler] (
    [barkod] Int NOT NULL,
    [Ad] NVarChar(15) NOT NULL,
    [Kategoriid] Int NOT NULL,
    [GirisTah] DateTime NOT NULL,
    [GarantiBas] DateTime NOT NULL,
    [GarantiSon] DateTime NOT NULL,
    [AltKategoriid] Int NOT NULL,
    [Silindi] Bit NOT NULL,
    CONSTRAINT [PK_tbl_Urunler] PRIMARY KEY ([barkod])
);
GO

CREATE TABLE dbo.[tbl_Zimmetliler] (
    [id] Int NOT NULL IDENTITY(1,1),
    [Barkod] Int NOT NULL,
    [Calisanid] Int NOT NULL,
    [Baslangic] DateTime NOT NULL,
    [Bitis] DateTime,
    [Silindi] Bit NOT NULL,
    CONSTRAINT [PK_tbl_Zimmetliler] PRIMARY KEY ([id])
);
GO

CREATE TABLE dbo.[tbl_Servisler] (
    [id] Int NOT NULL IDENTITY(1,1),
    [Barkod] Int NOT NULL,
    [kategoriid] Int NOT NULL,
    [calisanid] Int,
    [serviseGelisTarihi] DateTime NOT NULL,
    [servisSuresi] DateTime NOT NULL,
    [servisTutari] Int NOT NULL,
    [garantiliMi] Bit NOT NULL,
    [silindi] Bit NOT NULL,
    CONSTRAINT [PK_tbl_Servisler] PRIMARY KEY ([id])
);
GO

ALTER TABLE dbo.[tbl_Urunler] ADD CONSTRAINT [FK_tbl_UrunKategori_tbl_Urunler] FOREIGN KEY ([Kategoriid]) REFERENCES dbo.[tbl_UrunKategori] ([id]);
ALTER TABLE dbo.[tbl_Urunler] ADD CONSTRAINT [FK_tbl_AltUrunKategori_tbl_Urunler] FOREIGN KEY ([AltKategoriid]) REFERENCES dbo.[tbl_AltUrunKategori] ([id]);
ALTER TABLE dbo.[tbl_Zimmetliler] ADD CONSTRAINT [FK_tbl_Calisanlar_tbl_Zimmetliler] FOREIGN KEY ([Calisanid]) REFERENCES dbo.[tbl_Calisanlar] ([cid]);
ALTER TABLE dbo.[tbl_Zimmetliler] ADD CONSTRAINT [FK_tbl_Urunler_tbl_Zimmetliler] FOREIGN KEY ([Barkod]) REFERENCES dbo.[tbl_Urunler] ([barkod]);
ALTER TABLE dbo.[tbl_Servisler] ADD CONSTRAINT [FK_tbl_Calisanlar_tbl_Servisler] FOREIGN KEY ([calisanid]) REFERENCES dbo.[tbl_Calisanlar] ([cid]);
ALTER TABLE dbo.[tbl_Servisler] ADD CONSTRAINT [FK_tbl_Urunler_tbl_Servisler] FOREIGN KEY ([Barkod]) REFERENCES dbo.[tbl_Urunler] ([barkod]);
ALTER TABLE dbo.[tbl_Servisler] ADD CONSTRAINT [FK_tbl_AltUrunKategori_tbl_Servisler] FOREIGN KEY ([kategoriid]) REFERENCES dbo.[tbl_AltUrunKategori] ([id]);
GO

-- Örnek giriş kullanıcısı (giriş ekranındaki varsayılan değerlerle aynı, test amaçlı)
INSERT INTO dbo.tbl_Kullanicilar (kTc, kSifre, kSilindi) VALUES ('44444444444', '1234', 0);
GO
