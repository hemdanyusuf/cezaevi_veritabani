/*
  Cezaevi veritabani - Microsoft SQL Server / SSMS uyumlu kurulum scripti
  Oracle SQL kaynaklarindan T-SQL'e donusturuldu.
*/

SET NOCOUNT ON;
SET XACT_ABORT ON;
GO

IF DB_ID(N'CezaeviDB') IS NULL
BEGIN
    CREATE DATABASE CezaeviDB;
END
GO

USE CezaeviDB;
GO

-- Var olan tablolari FK sirasina gore temizle
DROP TABLE IF EXISTS dbo.ZIYARET;
DROP TABLE IF EXISTS dbo.ZIYARETCI_TEL;
DROP TABLE IF EXISTS dbo.MEMUR_BLOK;
DROP TABLE IF EXISTS dbo.MEMUR_VARDIYA;
DROP TABLE IF EXISTS dbo.SUC_KAYDI;
DROP TABLE IF EXISTS dbo.MAHKUM;
DROP TABLE IF EXISTS dbo.KOGUS;
DROP TABLE IF EXISTS dbo.ZIYARETCI;
DROP TABLE IF EXISTS dbo.MEMUR;
DROP TABLE IF EXISTS dbo.BLOK;
DROP TABLE IF EXISTS dbo.KULLANICI;
GO

CREATE TABLE dbo.KULLANICI (
    kullanici_id INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_kullanici PRIMARY KEY,
    kullanici_adi VARCHAR(50) NOT NULL,
    sifre VARCHAR(500) NOT NULL,
    kayit_tarihi DATETIME2 NOT NULL CONSTRAINT df_kullanici_kayit_tarihi DEFAULT (SYSDATETIME()),
    CONSTRAINT uq_kullanici_adi UNIQUE (kullanici_adi)
);

CREATE TABLE dbo.BLOK (
    blok_no VARCHAR(10) NOT NULL CONSTRAINT pk_blok PRIMARY KEY,
    blok_kapasite INT NOT NULL
);

CREATE TABLE dbo.MEMUR (
    sicil_no INT NOT NULL CONSTRAINT pk_memur PRIMARY KEY,
    memur_ad VARCHAR(50) NOT NULL,
    memur_soyad VARCHAR(50) NOT NULL,
    unvan VARCHAR(50) NULL
);

CREATE TABLE dbo.ZIYARETCI (
    ziyaretci_tc CHAR(11) NOT NULL CONSTRAINT pk_ziyaretci PRIMARY KEY,
    z_ad VARCHAR(50) NOT NULL,
    z_soyad VARCHAR(50) NOT NULL
);

CREATE TABLE dbo.KOGUS (
    kogus_no VARCHAR(10) NOT NULL CONSTRAINT pk_kogus PRIMARY KEY,
    kogus_kapasite INT NOT NULL,
    gorus_gunu VARCHAR(20) NULL,
    blok_no VARCHAR(10) NULL,
    CONSTRAINT fk_kogus_blok FOREIGN KEY (blok_no)
        REFERENCES dbo.BLOK(blok_no) ON DELETE CASCADE
);

CREATE TABLE dbo.MAHKUM (
    mahkum_tc CHAR(11) NOT NULL CONSTRAINT pk_mahkum PRIMARY KEY,
    mahkum_ad VARCHAR(50) NOT NULL,
    mahkum_soyad VARCHAR(50) NOT NULL,
    dg_tarihi DATE NULL,
    kogus_no VARCHAR(10) NULL,
    giris_tarihi DATE NOT NULL CONSTRAINT df_mahkum_giris_tarihi DEFAULT (CAST(GETDATE() AS date)),
    cikis_tarihi DATE NULL,
    CONSTRAINT fk_mahkum_kogus FOREIGN KEY (kogus_no)
        REFERENCES dbo.KOGUS(kogus_no) ON DELETE SET NULL
);

CREATE TABLE dbo.SUC_KAYDI (
    dosya_no INT NOT NULL CONSTRAINT pk_suc_kaydi PRIMARY KEY,
    suc_turu VARCHAR(200) NOT NULL,
    ceza_suresi INT NULL,
    mahkum_tc CHAR(11) NULL,
    CONSTRAINT fk_suc_mahkum FOREIGN KEY (mahkum_tc)
        REFERENCES dbo.MAHKUM(mahkum_tc) ON DELETE CASCADE
);

CREATE TABLE dbo.MEMUR_VARDIYA (
    sicil_no INT NOT NULL,
    vardiya_gunu VARCHAR(15) NOT NULL,
    vardiya_tipi VARCHAR(20) NOT NULL,
    CONSTRAINT pk_memur_vardiya PRIMARY KEY (sicil_no, vardiya_gunu),
    CONSTRAINT fk_vardiya_memur FOREIGN KEY (sicil_no)
        REFERENCES dbo.MEMUR(sicil_no) ON DELETE CASCADE,
    CONSTRAINT chk_vardiya_gunu CHECK (vardiya_gunu IN ('Pazartesi', 'Sali', 'Carsamba', 'Persembe', 'Cuma', 'Cumartesi', 'Pazar')),
    CONSTRAINT chk_vardiya CHECK (vardiya_tipi IN ('Gunduz', 'Gece'))
);

CREATE TABLE dbo.MEMUR_BLOK (
    sicil_no INT NOT NULL,
    blok_no VARCHAR(10) NOT NULL,
    CONSTRAINT pk_memur_blok PRIMARY KEY (sicil_no, blok_no),
    CONSTRAINT fk_mb_memur FOREIGN KEY (sicil_no)
        REFERENCES dbo.MEMUR(sicil_no) ON DELETE CASCADE,
    CONSTRAINT fk_mb_blok FOREIGN KEY (blok_no)
        REFERENCES dbo.BLOK(blok_no) ON DELETE CASCADE
);

CREATE TABLE dbo.ZIYARETCI_TEL (
    ziyaretci_tc CHAR(11) NOT NULL,
    tel_no VARCHAR(15) NOT NULL,
    CONSTRAINT pk_ziyaretci_tel PRIMARY KEY (ziyaretci_tc, tel_no),
    CONSTRAINT fk_tel_ziyaretci FOREIGN KEY (ziyaretci_tc)
        REFERENCES dbo.ZIYARETCI(ziyaretci_tc) ON DELETE CASCADE
);

CREATE TABLE dbo.ZIYARET (
    mahkum_tc CHAR(11) NOT NULL,
    ziyaretci_tc CHAR(11) NOT NULL,
    sicil_no INT NULL,
    gorus_tarihi DATE NOT NULL CONSTRAINT df_ziyaret_gorus_tarihi DEFAULT (CAST(GETDATE() AS date)),
    yakinlik_derecesi VARCHAR(30) NULL,
    durum VARCHAR(20) NOT NULL CONSTRAINT df_ziyaret_durum DEFAULT ('Onaylandi'),
    CONSTRAINT ck_ziyaret_durum CHECK (durum IN ('Beklemede', 'Onaylandi', 'Reddedildi')),
    CONSTRAINT pk_ziyaret PRIMARY KEY (mahkum_tc, ziyaretci_tc, gorus_tarihi),
    CONSTRAINT fk_z_mahkum FOREIGN KEY (mahkum_tc)
        REFERENCES dbo.MAHKUM(mahkum_tc) ON DELETE CASCADE,
    CONSTRAINT fk_z_ziyaretci FOREIGN KEY (ziyaretci_tc)
        REFERENCES dbo.ZIYARETCI(ziyaretci_tc) ON DELETE CASCADE,
    CONSTRAINT fk_z_memur FOREIGN KEY (sicil_no)
        REFERENCES dbo.MEMUR(sicil_no) ON DELETE SET NULL
);
GO
BEGIN TRANSACTION;

-- ============================================================
-- Veri yukleme: Blok ve kogus
-- ============================================================
INSERT INTO BLOK VALUES ('A', 50);
INSERT INTO BLOK VALUES ('B', 50);
INSERT INTO BLOK VALUES ('C', 50);
INSERT INTO BLOK VALUES ('D', 50);




INSERT INTO KOGUS VALUES ('K01', 10, 'Pazartesi', 'A');
INSERT INTO KOGUS VALUES ('K02', 10, 'Pazartesi', 'A');
INSERT INTO KOGUS VALUES ('K03', 10, 'Pazartesi', 'A');
INSERT INTO KOGUS VALUES ('K04', 10, 'Pazartesi', 'A');
INSERT INTO KOGUS VALUES ('K05', 10, 'Pazartesi', 'A');


INSERT INTO KOGUS VALUES ('K06', 10, 'Sali', 'B');
INSERT INTO KOGUS VALUES ('K07', 10, 'Sali', 'B');
INSERT INTO KOGUS VALUES ('K08', 10, 'Sali', 'B');
INSERT INTO KOGUS VALUES ('K09', 10, 'Sali', 'B');
INSERT INTO KOGUS VALUES ('K10', 10, 'Sali', 'B');


INSERT INTO KOGUS VALUES ('K11', 10, 'Carsamba', 'C');
INSERT INTO KOGUS VALUES ('K12', 10, 'Carsamba', 'C');
INSERT INTO KOGUS VALUES ('K13', 10, 'Carsamba', 'C');
INSERT INTO KOGUS VALUES ('K14', 10, 'Carsamba', 'C');
INSERT INTO KOGUS VALUES ('K15', 10, 'Carsamba', 'C');


INSERT INTO KOGUS VALUES ('K16', 10, 'Persembe', 'D');
INSERT INTO KOGUS VALUES ('K17', 10, 'Persembe', 'D');
INSERT INTO KOGUS VALUES ('K18', 10, 'Persembe', 'D');
INSERT INTO KOGUS VALUES ('K19', 10, 'Persembe', 'D');
INSERT INTO KOGUS VALUES ('K20', 10, 'Persembe', 'D');

-- ============================================================
-- Veri yukleme: Memur
-- ============================================================
-- ========================
-- MEMUR INSERT (37 kayit)
-- ========================

-- Mudur (1)
INSERT INTO MEMUR VALUES (1001, 'Kemal',    'Aydin',      'Mudur');

-- Basgardiyan (2)
INSERT INTO MEMUR VALUES (1002, 'Serkan',   'Demir',      'Basgardiyan');
INSERT INTO MEMUR VALUES (1003, 'Huseyin',  'Celik',      'Basgardiyan');

-- Katip (2)
INSERT INTO MEMUR VALUES (1004, 'Elif',     'Sahin',      'Katip');
INSERT INTO MEMUR VALUES (1005, 'Ayse',     'Kaya',       'Katip');

-- Asci (8)
INSERT INTO MEMUR VALUES (1006, 'Mustafa',  'Yildiz',     'Asci');
INSERT INTO MEMUR VALUES (1007, 'Fatma',    'Arslan',     'Asci');
INSERT INTO MEMUR VALUES (1008, 'Mehmet',   'Dogan',      'Asci');
INSERT INTO MEMUR VALUES (1009, 'Emine',    'Koc',        'Asci');
INSERT INTO MEMUR VALUES (1010, 'Ali',      'Kurt',       'Asci');
INSERT INTO MEMUR VALUES (1011, 'Hatice',   'Ozdemir',    'Asci');
INSERT INTO MEMUR VALUES (1012, 'Ibrahim',  'Simsek',     'Asci');
INSERT INTO MEMUR VALUES (1013, 'Zeynep',   'Yilmaz',     'Asci');

-- Temizlikci (8)
INSERT INTO MEMUR VALUES (1014, 'Ahmet',    'Cetin',      'Temizlikci');
INSERT INTO MEMUR VALUES (1015, 'Havva',    'Acar',       'Temizlikci');
INSERT INTO MEMUR VALUES (1016, 'Omer',     'Erdogan',    'Temizlikci');
INSERT INTO MEMUR VALUES (1017, 'Gulsum',   'Polat',      'Temizlikci');
INSERT INTO MEMUR VALUES (1018, 'Ramazan',  'Kilic',      'Temizlikci');
INSERT INTO MEMUR VALUES (1019, 'Meryem',   'Gunes',      'Temizlikci');
INSERT INTO MEMUR VALUES (1020, 'Yusuf',    'Aktas',      'Temizlikci');
INSERT INTO MEMUR VALUES (1021, 'Nuriye',   'Bozkurt',    'Temizlikci');

-- Gardiyan (16)
INSERT INTO MEMUR VALUES (1022, 'Cengiz',   'Aslan',      'Gardiyan');
INSERT INTO MEMUR VALUES (1023, 'Tuba',     'Guler',      'Gardiyan');
INSERT INTO MEMUR VALUES (1024, 'Burak',    'Ozkan',      'Gardiyan');
INSERT INTO MEMUR VALUES (1025, 'Seda',     'Yildirim',   'Gardiyan');
INSERT INTO MEMUR VALUES (1026, 'Erkan',    'Demirci',    'Gardiyan');
INSERT INTO MEMUR VALUES (1027, 'Nazan',    'Bulut',      'Gardiyan');
INSERT INTO MEMUR VALUES (1028, 'Ufuk',     'Cakir',      'Gardiyan');
INSERT INTO MEMUR VALUES (1029, 'Sukran',   'Ozturk',     'Gardiyan');
INSERT INTO MEMUR VALUES (1030, 'Volkan',   'Karahan',    'Gardiyan');
INSERT INTO MEMUR VALUES (1031, 'Berna',    'Sari',       'Gardiyan');
INSERT INTO MEMUR VALUES (1032, 'Tolga',    'Eren',       'Gardiyan');
INSERT INTO MEMUR VALUES (1033, 'Pinar',    'Guven',      'Gardiyan');
INSERT INTO MEMUR VALUES (1034, 'Murat',    'Kaplan',     'Gardiyan');
INSERT INTO MEMUR VALUES (1035, 'Derya',    'Tekin',      'Gardiyan');
INSERT INTO MEMUR VALUES (1036, 'Oguz',     'Yavas',      'Gardiyan');
INSERT INTO MEMUR VALUES (1037, 'Selma',    'Keskin',     'Gardiyan');

-- ============================================================
-- Veri yukleme: Ziyaretci
-- ============================================================
-- ============================================================
-- ZIYARETCI INSERT (60 kayit)
-- ============================================================
INSERT INTO ZIYARETCI VALUES ('20000000001', 'Ayse', 'Yilmaz');
INSERT INTO ZIYARETCI VALUES ('20000000002', 'Fatma', 'Demir');
INSERT INTO ZIYARETCI VALUES ('20000000003', 'Ali', 'Kaya');
INSERT INTO ZIYARETCI VALUES ('20000000004', 'Ahmet', 'Celik');
INSERT INTO ZIYARETCI VALUES ('20000000005', 'Zeynep', 'Sahin');
INSERT INTO ZIYARETCI VALUES ('20000000006', 'Mustafa', 'Yildiz');
INSERT INTO ZIYARETCI VALUES ('20000000007', 'Emine', 'Ozdemir');
INSERT INTO ZIYARETCI VALUES ('20000000008', 'Huseyin', 'Arslan');
INSERT INTO ZIYARETCI VALUES ('20000000009', 'Hasan', 'Dogan');
INSERT INTO ZIYARETCI VALUES ('20000000010', 'Hatice', 'Kilic');
INSERT INTO ZIYARETCI VALUES ('20000000011', 'Ibrahim', 'Cetin');
INSERT INTO ZIYARETCI VALUES ('20000000012', 'Merve', 'Gunes');
INSERT INTO ZIYARETCI VALUES ('20000000013', 'Elif', 'Koc');
INSERT INTO ZIYARETCI VALUES ('20000000014', 'Osman', 'Polat');
INSERT INTO ZIYARETCI VALUES ('20000000015', 'Ismail', 'Aktas');
INSERT INTO ZIYARETCI VALUES ('20000000016', 'Suleyman', 'Kurt');
INSERT INTO ZIYARETCI VALUES ('20000000017', 'Kadir', 'Ozkan');
INSERT INTO ZIYARETCI VALUES ('20000000018', 'Gokhan', 'Bulut');
INSERT INTO ZIYARETCI VALUES ('20000000019', 'Yasemin', 'Simsek');
INSERT INTO ZIYARETCI VALUES ('20000000020', 'Murat', 'Karahan');
INSERT INTO ZIYARETCI VALUES ('20000000021', 'Meryem', 'Tekin');
INSERT INTO ZIYARETCI VALUES ('20000000022', 'Ramazan', 'Yildirim');
INSERT INTO ZIYARETCI VALUES ('20000000023', 'Selma', 'Demirci');
INSERT INTO ZIYARETCI VALUES ('20000000024', 'Fatih', 'Ozturk');
INSERT INTO ZIYARETCI VALUES ('20000000025', 'Omer', 'Eren');
INSERT INTO ZIYARETCI VALUES ('20000000026', 'Yusuf', 'Guven');
INSERT INTO ZIYARETCI VALUES ('20000000027', 'Kemal', 'Cakir');
INSERT INTO ZIYARETCI VALUES ('20000000028', 'Tugba', 'Sari');
INSERT INTO ZIYARETCI VALUES ('20000000029', 'Oguz', 'Kaplan');
INSERT INTO ZIYARETCI VALUES ('20000000030', 'Burak', 'Keskin');
INSERT INTO ZIYARETCI VALUES ('20000000031', 'Cengiz', 'Akgul');
INSERT INTO ZIYARETCI VALUES ('20000000032', 'Nazan', 'Firat');
INSERT INTO ZIYARETCI VALUES ('20000000033', 'Derya', 'Guler');
INSERT INTO ZIYARETCI VALUES ('20000000034', 'Erkan', 'Hacioglu');
INSERT INTO ZIYARETCI VALUES ('20000000035', 'Pinar', 'Inan');
INSERT INTO ZIYARETCI VALUES ('20000000036', 'Volkan', 'Karadag');
INSERT INTO ZIYARETCI VALUES ('20000000037', 'Berna', 'Lale');
INSERT INTO ZIYARETCI VALUES ('20000000038', 'Tolga', 'Meral');
INSERT INTO ZIYARETCI VALUES ('20000000039', 'Sukran', 'Nalbantoglu');
INSERT INTO ZIYARETCI VALUES ('20000000040', 'Ufuk', 'Onal');
INSERT INTO ZIYARETCI VALUES ('20000000041', 'Adnan', 'Peker');
INSERT INTO ZIYARETCI VALUES ('20000000042', 'Baris', 'Ruzgar');
INSERT INTO ZIYARETCI VALUES ('20000000043', 'Cihan', 'Saglam');
INSERT INTO ZIYARETCI VALUES ('20000000044', 'Davut', 'Tunc');
INSERT INTO ZIYARETCI VALUES ('20000000045', 'Engin', 'Ural');
INSERT INTO ZIYARETCI VALUES ('20000000046', 'Fikret', 'Vural');
INSERT INTO ZIYARETCI VALUES ('20000000047', 'Halil', 'Yalcin');
INSERT INTO ZIYARETCI VALUES ('20000000048', 'Ismet', 'Zorlu');
INSERT INTO ZIYARETCI VALUES ('20000000049', 'Janset', 'Altin');
INSERT INTO ZIYARETCI VALUES ('20000000050', 'Kerem', 'Bas');
INSERT INTO ZIYARETCI VALUES ('20000000051', 'Levent', 'Candan');
INSERT INTO ZIYARETCI VALUES ('20000000052', 'Nihat', 'Demirtas');
INSERT INTO ZIYARETCI VALUES ('20000000053', 'Okan', 'Ekici');
INSERT INTO ZIYARETCI VALUES ('20000000054', 'Polat', 'Fidan');
INSERT INTO ZIYARETCI VALUES ('20000000055', 'Riza', 'Gunduz');
INSERT INTO ZIYARETCI VALUES ('20000000056', 'Serhat', 'Haci');
INSERT INTO ZIYARETCI VALUES ('20000000057', 'Tahsin', 'Ipek');
INSERT INTO ZIYARETCI VALUES ('20000000058', 'Ugur', 'Kara');
INSERT INTO ZIYARETCI VALUES ('20000000059', 'Yavuz', 'Liman');
INSERT INTO ZIYARETCI VALUES ('20000000060', 'Zafer', 'Mumcu');

-- ============================================================
-- Veri yukleme: Mahkum
-- ============================================================
-- K01 (Blok A)
INSERT INTO MAHKUM VALUES ('10000000001','Adnan',   'Akgul',    CAST('1978-03-12' AS date), 'K01', CAST('2020-01-15' AS date), CAST('2024-06-10' AS date));
INSERT INTO MAHKUM VALUES ('10000000002','Baris',   'Celik',    CAST('1990-07-22' AS date), 'K01', CAST('2021-05-03' AS date), CAST('2025-11-03' AS date));
INSERT INTO MAHKUM VALUES ('10000000003','Cihan',   'Dogan',    CAST('1985-11-30' AS date), 'K01', CAST('2022-02-20' AS date), CAST('2027-02-20' AS date));
INSERT INTO MAHKUM VALUES ('10000000004','Davut',   'Erdogan',  CAST('1972-04-05' AS date), 'K01', CAST('2019-08-11' AS date), CAST('2025-02-11' AS date));
INSERT INTO MAHKUM VALUES ('10000000005','Engin',   'Firat',    CAST('1995-09-17' AS date), 'K01', CAST('2023-03-01' AS date), CAST('2028-03-01' AS date));
INSERT INTO MAHKUM VALUES ('10000000006','Fikret',  'Guler',    CAST('1980-01-28' AS date), 'K01', CAST('2018-06-14' AS date), CAST('2024-12-14' AS date));

-- K02 (Blok A)
INSERT INTO MAHKUM VALUES ('10000000007','Gokhan',  'Hacioglu', CAST('1988-05-09' AS date), 'K02', CAST('2022-09-07' AS date), CAST('2027-09-07' AS date));
INSERT INTO MAHKUM VALUES ('10000000008','Halil',   'Inan',     CAST('1975-12-03' AS date), 'K02', CAST('2020-11-22' AS date), CAST('2025-05-22' AS date));
INSERT INTO MAHKUM VALUES ('10000000009','Ismet',   'Karadag',  CAST('1993-08-16' AS date), 'K02', CAST('2021-04-18' AS date), CAST('2026-04-18' AS date));
INSERT INTO MAHKUM VALUES ('10000000010','Janset',  'Kilic',    CAST('1997-02-25' AS date), 'K02', CAST('2023-07-05' AS date), CAST('2028-07-05' AS date));
INSERT INTO MAHKUM VALUES ('10000000011','Kerem',   'Lale',     CAST('1982-10-14' AS date), 'K02', CAST('2019-12-30' AS date), CAST('2025-12-30' AS date));
INSERT INTO MAHKUM VALUES ('10000000012','Levent',  'Meral',    CAST('1969-06-07' AS date), 'K02', CAST('2017-03-10' AS date), CAST('2025-03-10' AS date));

-- K03 (Blok A)
INSERT INTO MAHKUM VALUES ('10000000013','Murat',   'Nalbantoglu',CAST('1991-03-22' AS date),'K03',CAST('2022-01-09' AS date), CAST('2027-01-09' AS date));
INSERT INTO MAHKUM VALUES ('10000000014','Nihat',   'Onal',     CAST('1977-07-31' AS date), 'K03', CAST('2020-04-25' AS date), CAST('2026-01-25' AS date));
INSERT INTO MAHKUM VALUES ('10000000015','Okan',    'Peker',    CAST('1986-09-04' AS date), 'K03', CAST('2021-10-12' AS date), CAST('2024-10-12' AS date));
INSERT INTO MAHKUM VALUES ('10000000016','Polat',   'Ruzgar',   CAST('1994-01-18' AS date), 'K03', CAST('2023-05-20' AS date), CAST('2028-05-20' AS date));
INSERT INTO MAHKUM VALUES ('10000000017','Riza',    'Saglam',   CAST('1979-04-11' AS date), 'K03', CAST('2018-09-03' AS date), CAST('2025-09-03' AS date));
INSERT INTO MAHKUM VALUES ('10000000018','Serhat',  'Tunc',     CAST('1989-11-27' AS date), 'K03', CAST('2022-06-15' AS date), CAST('2025-06-15' AS date));

-- K04 (Blok A)
INSERT INTO MAHKUM VALUES ('10000000019','Tahsin',  'Ural',     CAST('1973-08-20' AS date), 'K04', CAST('2019-02-28' AS date), CAST('2026-02-28' AS date));
INSERT INTO MAHKUM VALUES ('10000000020','Ugur',    'Vural',    CAST('1996-05-06' AS date), 'K04', CAST('2023-11-11' AS date), CAST('2029-11-11' AS date));
INSERT INTO MAHKUM VALUES ('10000000021','Volkan',  'Yalcin',   CAST('1983-02-14' AS date), 'K04', CAST('2021-08-08' AS date), CAST('2024-08-08' AS date));
INSERT INTO MAHKUM VALUES ('10000000022','Yavuz',   'Zorlu',    CAST('1970-12-01' AS date), 'K04', CAST('2016-05-17' AS date), CAST('2024-05-17' AS date));
INSERT INTO MAHKUM VALUES ('10000000023','Zafer',   'Altin',    CAST('1992-06-30' AS date), 'K04', CAST('2022-12-01' AS date), CAST('2027-12-01' AS date));
INSERT INTO MAHKUM VALUES ('10000000024','Alper',   'Bas',      CAST('1987-03-09' AS date), 'K04', CAST('2020-07-19' AS date), CAST('2026-07-19' AS date));

-- K05 (Blok A)
INSERT INTO MAHKUM VALUES ('10000000025','Bulent',  'Candan',   CAST('1976-10-22' AS date), 'K05', CAST('2018-04-04' AS date), CAST('2025-04-04' AS date));
INSERT INTO MAHKUM VALUES ('10000000026','Cemal',   'Demirtas', CAST('1998-01-15' AS date), 'K05', CAST('2024-01-10' AS date), CAST('2029-01-10' AS date));
INSERT INTO MAHKUM VALUES ('10000000027','Dursun',  'Ekici',    CAST('1981-07-08' AS date), 'K05', CAST('2021-03-22' AS date), CAST('2025-03-22' AS date));
INSERT INTO MAHKUM VALUES ('10000000028','Erdem',   'Fidan',    CAST('1990-04-17' AS date), 'K05', CAST('2022-08-30' AS date), CAST('2027-08-30' AS date));
INSERT INTO MAHKUM VALUES ('10000000029','Faruk',   'Gunduz',   CAST('1974-09-25' AS date), 'K05', CAST('2019-06-06' AS date), CAST('2026-06-06' AS date));
INSERT INTO MAHKUM VALUES ('10000000030','Gursel',  'Haci',     CAST('1985-12-13' AS date), 'K05', CAST('2020-10-14' AS date), CAST('2025-10-14' AS date));

-- K06 (Blok B)
INSERT INTO MAHKUM VALUES ('10000000031','Hakan',   'Ipek',     CAST('1993-05-02' AS date), 'K06', CAST('2022-04-17' AS date), CAST('2027-04-17' AS date));
INSERT INTO MAHKUM VALUES ('10000000032','Ilhan',   'Kara',     CAST('1978-11-19' AS date), 'K06', CAST('2020-09-09' AS date), CAST('2024-09-09' AS date));
INSERT INTO MAHKUM VALUES ('10000000033','Kahraman','Liman',    CAST('1968-08-27' AS date), 'K06', CAST('2015-12-20' AS date), CAST('2025-12-20' AS date));
INSERT INTO MAHKUM VALUES ('10000000034','Lutfi',   'Mumcu',    CAST('1984-02-06' AS date), 'K06', CAST('2021-06-28' AS date), CAST('2026-06-28' AS date));
INSERT INTO MAHKUM VALUES ('10000000035','Metin',   'Narin',    CAST('1991-09-14' AS date), 'K06', CAST('2023-02-14' AS date), CAST('2028-02-14' AS date));
INSERT INTO MAHKUM VALUES ('10000000036','Necdet',  'Oruc',     CAST('1972-06-23' AS date), 'K06', CAST('2018-01-31' AS date), CAST('2025-01-31' AS date));

-- K07 (Blok B)
INSERT INTO MAHKUM VALUES ('10000000037','Onur',    'Pala',     CAST('1995-04-11' AS date), 'K07', CAST('2023-09-22' AS date), CAST('2028-09-22' AS date));
INSERT INTO MAHKUM VALUES ('10000000038','Ozcan',   'Reis',     CAST('1980-01-05' AS date), 'K07', CAST('2019-05-16' AS date), CAST('2026-05-16' AS date));
INSERT INTO MAHKUM VALUES ('10000000039','Recep',   'Sezer',    CAST('1988-07-29' AS date), 'K07', CAST('2022-11-03' AS date), CAST('2027-11-03' AS date));
INSERT INTO MAHKUM VALUES ('10000000040','Suat',    'Tekeli',   CAST('1976-03-18' AS date), 'K07', CAST('2017-08-08' AS date), CAST('2024-08-08' AS date));
INSERT INTO MAHKUM VALUES ('10000000041','Tayfun',  'Uzun',     CAST('1983-10-07' AS date), 'K07', CAST('2021-01-25' AS date), CAST('2025-07-25' AS date));
INSERT INTO MAHKUM VALUES ('10000000042','Ufuk',    'Vardar',   CAST('1997-08-20' AS date), 'K07', CAST('2024-03-01' AS date), CAST('2029-03-01' AS date));

-- K08 (Blok B)
INSERT INTO MAHKUM VALUES ('10000000043','Veli',    'Yaman',    CAST('1971-05-30' AS date), 'K08', CAST('2016-10-10' AS date), CAST('2024-10-10' AS date));
INSERT INTO MAHKUM VALUES ('10000000044','Yildiray','Zorba',    CAST('1986-02-22' AS date), 'K08', CAST('2021-07-14' AS date), CAST('2025-01-14' AS date));
INSERT INTO MAHKUM VALUES ('10000000045','Zeki',    'Altiparmak',CAST('1992-11-08' AS date),'K08',CAST('2022-05-05' AS date), CAST('2026-05-05' AS date));
INSERT INTO MAHKUM VALUES ('10000000046','Agah',    'Boran',    CAST('1979-09-16' AS date), 'K08', CAST('2020-02-18' AS date), CAST('2025-02-18' AS date));
INSERT INTO MAHKUM VALUES ('10000000047','Bahri',   'Coskun',   CAST('1989-04-04' AS date), 'K08', CAST('2023-01-07' AS date), CAST('2028-01-07' AS date));
INSERT INTO MAHKUM VALUES ('10000000048','Cahit',   'Demircan', CAST('1975-12-25' AS date), 'K08', CAST('2018-07-22' AS date), CAST('2025-07-22' AS date));

-- K09 (Blok B)
INSERT INTO MAHKUM VALUES ('10000000049','Durmus',  'Eren',     CAST('1981-06-13' AS date), 'K09', CAST('2021-09-30' AS date), CAST('2024-09-30' AS date));
INSERT INTO MAHKUM VALUES ('10000000050','Erdal',   'Firtina',  CAST('1994-03-27' AS date), 'K09', CAST('2022-10-16' AS date), CAST('2027-10-16' AS date));
INSERT INTO MAHKUM VALUES ('10000000051','Fuat',    'Gokce',    CAST('1969-08-09' AS date), 'K09', CAST('2014-04-04' AS date), CAST('2024-04-04' AS date));
INSERT INTO MAHKUM VALUES ('10000000052','Guven',   'Hamurcu',  CAST('1990-01-21' AS date), 'K09', CAST('2022-03-13' AS date), CAST('2026-03-13' AS date));
INSERT INTO MAHKUM VALUES ('10000000053','Hayri',   'Ilter',    CAST('1977-10-05' AS date), 'K09', CAST('2020-06-21' AS date), CAST('2026-12-21' AS date));
INSERT INTO MAHKUM VALUES ('10000000054','Izzet',   'Koksal',   CAST('1985-07-17' AS date), 'K09', CAST('2021-12-08' AS date), CAST('2025-12-08' AS date));

-- K10 (Blok B)
INSERT INTO MAHKUM VALUES ('10000000055','Kamil',   'Levent',   CAST('1973-02-28' AS date), 'K10', CAST('2019-10-03' AS date), CAST('2026-10-03' AS date));
INSERT INTO MAHKUM VALUES ('10000000056','Latif',   'Meric',    CAST('1987-05-15' AS date), 'K10', CAST('2021-11-19' AS date), CAST('2025-05-19' AS date));
INSERT INTO MAHKUM VALUES ('10000000057','Mesut',   'Nalbant',  CAST('1996-09-22' AS date), 'K10', CAST('2023-06-10' AS date), CAST('2028-06-10' AS date));
INSERT INTO MAHKUM VALUES ('10000000058','Nafiz',   'Oguz',     CAST('1978-04-01' AS date), 'K10', CAST('2020-01-28' AS date), CAST('2025-01-28' AS date));
INSERT INTO MAHKUM VALUES ('10000000059','Osman',   'Pek',      CAST('1982-11-12' AS date), 'K10', CAST('2019-07-07' AS date), CAST('2026-07-07' AS date));
INSERT INTO MAHKUM VALUES ('10000000060','Omer',    'Rifat',    CAST('1971-08-06' AS date), 'K10', CAST('2017-02-14' AS date), CAST('2024-02-14' AS date));

-- K11 (Blok C)
INSERT INTO MAHKUM VALUES ('10000000061','Pakize',  'Sari',     CAST('1983-03-19' AS date), 'K11', CAST('2022-07-25' AS date), CAST('2027-07-25' AS date));
INSERT INTO MAHKUM VALUES ('10000000062','Rauf',    'Sen',      CAST('1975-06-04' AS date), 'K11', CAST('2018-11-11' AS date), CAST('2024-11-11' AS date));
INSERT INTO MAHKUM VALUES ('10000000063','Sami',    'Taskin',   CAST('1991-10-28' AS date), 'K11', CAST('2022-04-03' AS date), CAST('2025-10-03' AS date));
INSERT INTO MAHKUM VALUES ('10000000064','Sefik',   'Ucar',     CAST('1968-01-17' AS date), 'K11', CAST('2013-09-09' AS date), CAST('2025-09-09' AS date));
INSERT INTO MAHKUM VALUES ('10000000065','Taner',   'Veli',     CAST('1986-04-23' AS date), 'K11', CAST('2021-02-17' AS date), CAST('2026-02-17' AS date));
INSERT INTO MAHKUM VALUES ('10000000066','Tevfik',  'Yuksel',   CAST('1979-09-30' AS date), 'K11', CAST('2020-05-12' AS date), CAST('2025-11-12' AS date));

-- K12 (Blok C)
INSERT INTO MAHKUM VALUES ('10000000067','Ulas',    'Zengin',   CAST('1993-07-07' AS date), 'K12', CAST('2023-04-24' AS date), CAST('2028-04-24' AS date));
INSERT INTO MAHKUM VALUES ('10000000068','Vasfi',   'Akbulut',  CAST('1980-02-15' AS date), 'K12', CAST('2020-08-06' AS date), CAST('2025-08-06' AS date));
INSERT INTO MAHKUM VALUES ('10000000069','Yasar',   'Balli',    CAST('1977-11-03' AS date), 'K12', CAST('2019-03-20' AS date), CAST('2024-03-20' AS date));
INSERT INTO MAHKUM VALUES ('10000000070','Yuksel',  'Cevher',   CAST('1988-08-18' AS date), 'K12', CAST('2022-01-29' AS date), CAST('2026-07-29' AS date));
INSERT INTO MAHKUM VALUES ('10000000071','Ziya',    'Dinc',     CAST('1974-05-26' AS date), 'K12', CAST('2018-10-04' AS date), CAST('2024-10-04' AS date));
INSERT INTO MAHKUM VALUES ('10000000072','Ahmet',   'Ege',      CAST('1995-12-09' AS date), 'K12', CAST('2023-08-18' AS date), CAST('2028-08-18' AS date));

-- K13 (Blok C)
INSERT INTO MAHKUM VALUES ('10000000073','Bekir',   'Filiz',    CAST('1970-04-14' AS date), 'K13', CAST('2016-07-30' AS date), CAST('2024-07-30' AS date));
INSERT INTO MAHKUM VALUES ('10000000074','Cumhur',  'Guzel',    CAST('1984-01-31' AS date), 'K13', CAST('2021-04-06' AS date), CAST('2025-10-06' AS date));
INSERT INTO MAHKUM VALUES ('10000000075','Deniz',   'Hancer',   CAST('1992-06-17' AS date), 'K13', CAST('2022-06-01' AS date), CAST('2027-06-01' AS date));
INSERT INTO MAHKUM VALUES ('10000000076','Ekrem',   'Inceoglu', CAST('1978-09-05' AS date), 'K13', CAST('2020-03-15' AS date), CAST('2026-03-15' AS date));
INSERT INTO MAHKUM VALUES ('10000000077','Ferruh',  'Kacar',    CAST('1987-02-20' AS date), 'K13', CAST('2021-10-27' AS date), CAST('2025-04-27' AS date));
INSERT INTO MAHKUM VALUES ('10000000078','Gani',    'Limanoglu',CAST('1966-07-12' AS date), 'K13', CAST('2012-01-18' AS date), CAST('2024-01-18' AS date));

-- K14 (Blok C)
INSERT INTO MAHKUM VALUES ('10000000079','Hamdi',   'Mangir',   CAST('1981-11-24' AS date), 'K14', CAST('2021-05-14' AS date), CAST('2025-05-14' AS date));
INSERT INTO MAHKUM VALUES ('10000000080','Husrev',  'Nalcaci',  CAST('1973-03-08' AS date), 'K14', CAST('2019-09-09' AS date), CAST('2026-09-09' AS date));
INSERT INTO MAHKUM VALUES ('10000000081','Ihsan',   'Oflaz',    CAST('1989-06-19' AS date), 'K14', CAST('2022-07-11' AS date), CAST('2027-07-11' AS date));
INSERT INTO MAHKUM VALUES ('10000000082','Kadri',   'Pamuk',    CAST('1976-10-31' AS date), 'K14', CAST('2018-03-25' AS date), CAST('2025-03-25' AS date));
INSERT INTO MAHKUM VALUES ('10000000083','Kemal',   'Rustem',   CAST('1994-08-04' AS date), 'K14', CAST('2023-10-10' AS date), CAST('2028-10-10' AS date));
INSERT INTO MAHKUM VALUES ('10000000084','Lale',    'Sonmez',   CAST('1985-05-13' AS date), 'K14', CAST('2020-12-20' AS date), CAST('2025-06-20' AS date));

-- K15 (Blok C)
INSERT INTO MAHKUM VALUES ('10000000085','Mahmut',  'Tuncer',   CAST('1972-01-29' AS date), 'K15', CAST('2017-06-05' AS date), CAST('2025-06-05' AS date));
INSERT INTO MAHKUM VALUES ('10000000086','Naci',    'Ural',     CAST('1990-04-08' AS date), 'K15', CAST('2022-09-28' AS date), CAST('2027-09-28' AS date));
INSERT INTO MAHKUM VALUES ('10000000087','Orhan',   'Vardar',   CAST('1967-08-15' AS date), 'K15', CAST('2011-11-11' AS date), CAST('2023-11-11' AS date));
INSERT INTO MAHKUM VALUES ('10000000088','Peyami',  'Wisik',    CAST('1983-12-22' AS date), 'K15', CAST('2021-07-19' AS date), CAST('2024-07-19' AS date));
INSERT INTO MAHKUM VALUES ('10000000089','Rahmi',   'Yildiz',   CAST('1978-05-07' AS date), 'K15', CAST('2019-01-14' AS date), CAST('2025-07-14' AS date));
INSERT INTO MAHKUM VALUES ('10000000090','Sabri',   'Zorlu',    CAST('1986-09-01' AS date), 'K15', CAST('2020-11-30' AS date), CAST('2026-11-30' AS date));

-- K16 (Blok D)
INSERT INTO MAHKUM VALUES ('10000000091','Selim',   'Akcay',    CAST('1993-02-11' AS date), 'K16', CAST('2023-01-22' AS date), CAST('2028-01-22' AS date));
INSERT INTO MAHKUM VALUES ('10000000092','Sinan',   'Balci',    CAST('1975-07-26' AS date), 'K16', CAST('2018-05-05' AS date), CAST('2024-05-05' AS date));
INSERT INTO MAHKUM VALUES ('10000000093','Sahin',   'Ceylan',   CAST('1988-10-14' AS date), 'K16', CAST('2022-02-16' AS date), CAST('2026-02-16' AS date));
INSERT INTO MAHKUM VALUES ('10000000094','Tuncay',  'Duman',    CAST('1971-04-30' AS date), 'K16', CAST('2016-09-12' AS date), CAST('2025-09-12' AS date));
INSERT INTO MAHKUM VALUES ('10000000095','Turhan',  'Evren',    CAST('1980-12-07' AS date), 'K16', CAST('2020-04-04' AS date), CAST('2025-04-04' AS date));
INSERT INTO MAHKUM VALUES ('10000000096','Ugurcan', 'Feyiz',    CAST('1996-03-21' AS date), 'K16', CAST('2024-02-05' AS date), CAST('2029-02-05' AS date));

-- K17 (Blok D)
INSERT INTO MAHKUM VALUES ('10000000097','Vecdi',   'Gencer',   CAST('1982-08-09' AS date), 'K17', CAST('2021-06-16' AS date), CAST('2025-12-16' AS date));
INSERT INTO MAHKUM VALUES ('10000000098','Vedat',   'Hosgor',   CAST('1976-01-14' AS date), 'K17', CAST('2018-12-28' AS date), CAST('2024-12-28' AS date));
INSERT INTO MAHKUM VALUES ('10000000099','Yalcin',  'Icoz',     CAST('1991-05-02' AS date), 'K17', CAST('2022-08-07' AS date), CAST('2027-08-07' AS date));
INSERT INTO MAHKUM VALUES ('10000000100','Yasin',   'Karabiyik',CAST('1984-11-18' AS date), 'K17', CAST('2021-03-10' AS date), CAST('2025-09-10' AS date));
INSERT INTO MAHKUM VALUES ('10000000101','Zeki',    'Leblebici',CAST('1969-06-25' AS date), 'K17', CAST('2015-07-07' AS date), CAST('2025-07-07' AS date));
INSERT INTO MAHKUM VALUES ('10000000102','Zuhtu',   'Mentes',   CAST('1977-03-13' AS date), 'K17', CAST('2019-11-04' AS date), CAST('2026-05-04' AS date));

-- K18 (Blok D)
INSERT INTO MAHKUM VALUES ('10000000103','Abdurrahman','Nas',   CAST('1973-10-21' AS date), 'K18', CAST('2018-08-19' AS date), CAST('2024-08-19' AS date));
INSERT INTO MAHKUM VALUES ('10000000104','Adem',    'Ozer',     CAST('1989-02-07' AS date), 'K18', CAST('2022-03-31' AS date), CAST('2027-03-31' AS date));
INSERT INTO MAHKUM VALUES ('10000000105','Aydin',   'Portakal', CAST('1994-07-30' AS date), 'K18', CAST('2023-11-20' AS date), CAST('2028-11-20' AS date));
INSERT INTO MAHKUM VALUES ('10000000106','Aziz',    'Ridvan',   CAST('1981-05-16' AS date), 'K18', CAST('2021-08-24' AS date), CAST('2025-02-24' AS date));
INSERT INTO MAHKUM VALUES ('10000000107','Behzat',  'Serdar',   CAST('1966-12-04' AS date), 'K18', CAST('2013-04-16' AS date), CAST('2025-04-16' AS date));
INSERT INTO MAHKUM VALUES ('10000000108','Burhan',  'Teber',    CAST('1979-09-11' AS date), 'K18', CAST('2020-07-02' AS date), CAST('2026-01-02' AS date));

-- K19 (Blok D)
INSERT INTO MAHKUM VALUES ('10000000109','Cahit',   'Uraz',     CAST('1987-04-28' AS date), 'K19', CAST('2021-12-14' AS date), CAST('2025-12-14' AS date));
INSERT INTO MAHKUM VALUES ('10000000110','Celal',   'Vatan',    CAST('1974-08-05' AS date), 'K19', CAST('2019-04-22' AS date), CAST('2025-10-22' AS date));
INSERT INTO MAHKUM VALUES ('10000000111','Cevat',   'Yayla',    CAST('1992-01-17' AS date), 'K19', CAST('2022-10-08' AS date), CAST('2027-10-08' AS date));
INSERT INTO MAHKUM VALUES ('10000000112','Cihat',   'Zorba',    CAST('1983-06-03' AS date), 'K19', CAST('2021-02-03' AS date), CAST('2024-02-03' AS date));
INSERT INTO MAHKUM VALUES ('10000000113','Coskun',  'Altay',    CAST('1978-11-21' AS date), 'K19', CAST('2020-09-17' AS date), CAST('2026-03-17' AS date));
INSERT INTO MAHKUM VALUES ('10000000114','Dede',    'Boz',      CAST('1970-07-09' AS date), 'K19', CAST('2016-03-08' AS date), CAST('2024-03-08' AS date));

-- K20 (Blok D)
INSERT INTO MAHKUM VALUES ('10000000115','Denizcan','Cin',      CAST('1995-03-25' AS date), 'K20', CAST('2023-05-17' AS date), CAST('2028-05-17' AS date));
INSERT INTO MAHKUM VALUES ('10000000116','Dincer',  'Dagdelen', CAST('1986-10-12' AS date), 'K20', CAST('2020-12-09' AS date), CAST('2025-12-09' AS date));
INSERT INTO MAHKUM VALUES ('10000000117','Dogan',   'Elitas',   CAST('1975-05-19' AS date), 'K20', CAST('2017-07-23' AS date), CAST('2024-07-23' AS date));
INSERT INTO MAHKUM VALUES ('10000000118','Durali',  'Findik',   CAST('1993-08-30' AS date), 'K20', CAST('2022-12-12' AS date), CAST('2027-12-12' AS date));
INSERT INTO MAHKUM VALUES ('10000000119','Ebubekir','Gok',      CAST('1980-04-16' AS date), 'K20', CAST('2021-04-29' AS date), CAST('2026-10-29' AS date));
INSERT INTO MAHKUM VALUES ('10000000120','Edip',    'Harmanci', CAST('1967-01-08' AS date), 'K20', CAST('2012-06-14' AS date), CAST('2024-06-14' AS date));

-- K01-K04 ek mahkumlar 
INSERT INTO MAHKUM VALUES ('10000000121','Ekmel',   'Ilgaz',    CAST('1991-09-22' AS date), 'K01', CAST('2022-07-07' AS date), CAST('2027-07-07' AS date));
INSERT INTO MAHKUM VALUES ('10000000122','Emin',    'Kaptan',   CAST('1976-06-14' AS date), 'K02', CAST('2018-02-11' AS date), CAST('2024-02-11' AS date));
INSERT INTO MAHKUM VALUES ('10000000123','Emre',    'Lodos',    CAST('1998-11-01' AS date), 'K03', CAST('2024-04-30' AS date), CAST('2029-04-30' AS date));
INSERT INTO MAHKUM VALUES ('10000000124','Enes',    'Mangal',   CAST('1984-03-18' AS date), 'K04', CAST('2020-08-25' AS date), CAST('2026-08-25' AS date));
INSERT INTO MAHKUM VALUES ('10000000125','Ercument','Nergis',   CAST('1972-10-07' AS date), 'K05', CAST('2017-05-19' AS date), CAST('2025-05-19' AS date));
INSERT INTO MAHKUM VALUES ('10000000126','Erdogan', 'Ovaci',    CAST('1989-07-25' AS date), 'K06', CAST('2022-01-03' AS date), CAST('2025-07-03' AS date));
INSERT INTO MAHKUM VALUES ('10000000127','Ergin',   'Pamukcu',  CAST('1982-12-30' AS date), 'K07', CAST('2021-10-15' AS date), CAST('2026-10-15' AS date));
INSERT INTO MAHKUM VALUES ('10000000128','Erhan',   'Reis',     CAST('1994-04-12' AS date), 'K08', CAST('2023-03-06' AS date), CAST('2028-03-06' AS date));
INSERT INTO MAHKUM VALUES ('10000000129','Erkut',   'Suleyman', CAST('1979-08-19' AS date), 'K09', CAST('2019-12-22' AS date), CAST('2025-12-22' AS date));
INSERT INTO MAHKUM VALUES ('10000000130','Ersin',   'Talu',     CAST('1987-01-06' AS date), 'K10', CAST('2021-09-08' AS date), CAST('2024-09-08' AS date));

-- ============================================================
-- Veri yukleme: Suc kaydi
-- ============================================================
-- ============================================================
-- SUC_KAYDI INSERT (162 kayit)
-- 130 mahkumun hepsine 1'er suc, ilk 32 mahkuma +1'er ek suc
-- ============================================================

-- HER MAHKUM ICIN BIRER TEMEL SUC (130 Kayit)
INSERT INTO SUC_KAYDI VALUES (1001, 'Kasten Yaralama', 1095, '10000000001');
INSERT INTO SUC_KAYDI VALUES (1002, 'Hirsizlik', 730, '10000000002');
INSERT INTO SUC_KAYDI VALUES (1003, 'Uyusturucu Madde Ticareti', 1825, '10000000003');
INSERT INTO SUC_KAYDI VALUES (1004, 'Dolandiricilik', 1460, '10000000004');
INSERT INTO SUC_KAYDI VALUES (1005, 'Gasp ve Yagma', 2190, '10000000005');
INSERT INTO SUC_KAYDI VALUES (1006, 'Cinayet', 5475, '10000000006');
INSERT INTO SUC_KAYDI VALUES (1007, 'Silahli Soygun', 3650, '10000000007');
INSERT INTO SUC_KAYDI VALUES (1008, 'Belgede Sahtecilik', 1095, '10000000008');
INSERT INTO SUC_KAYDI VALUES (1009, 'Rusvet ve Irtikap', 1825, '10000000009');
INSERT INTO SUC_KAYDI VALUES (1010, 'Trafik Guvenligini Tehlikeye Sokma', 365, '10000000010');
INSERT INTO SUC_KAYDI VALUES (1011, 'Kasten Yaralama', 1460, '10000000011');
INSERT INTO SUC_KAYDI VALUES (1012, 'Hirsizlik', 1095, '10000000012');
INSERT INTO SUC_KAYDI VALUES (1013, 'Uyusturucu Madde Ticareti', 2555, '10000000013');
INSERT INTO SUC_KAYDI VALUES (1014, 'Gasp ve Yagma', 1825, '10000000014');
INSERT INTO SUC_KAYDI VALUES (1015, 'Dolandiricilik', 730, '10000000015');
INSERT INTO SUC_KAYDI VALUES (1016, 'Cinayet', 4380, '10000000016');
INSERT INTO SUC_KAYDI VALUES (1017, 'Kasten Yaralama', 1095, '10000000017');
INSERT INTO SUC_KAYDI VALUES (1018, 'Vergi Kacakciligi', 1460, '10000000018');
INSERT INTO SUC_KAYDI VALUES (1019, 'Hirsizlik', 730, '10000000019');
INSERT INTO SUC_KAYDI VALUES (1020, 'Silahli Soygun', 2920, '10000000020');
INSERT INTO SUC_KAYDI VALUES (1021, 'Uyusturucu Madde Ticareti', 1825, '10000000021');
INSERT INTO SUC_KAYDI VALUES (1022, 'Gasp ve Yagma', 2190, '10000000022');
INSERT INTO SUC_KAYDI VALUES (1023, 'Belgede Sahtecilik', 1095, '10000000023');
INSERT INTO SUC_KAYDI VALUES (1024, 'Kasten Yaralama', 730, '10000000024');
INSERT INTO SUC_KAYDI VALUES (1025, 'Hirsizlik', 1460, '10000000025');
INSERT INTO SUC_KAYDI VALUES (1026, 'Dolandiricilik', 1825, '10000000026');
INSERT INTO SUC_KAYDI VALUES (1027, 'Cinayet', 5110, '10000000027');
INSERT INTO SUC_KAYDI VALUES (1028, 'Uyusturucu Madde Ticareti', 2190, '10000000028');
INSERT INTO SUC_KAYDI VALUES (1029, 'Silahli Soygun', 3650, '10000000029');
INSERT INTO SUC_KAYDI VALUES (1030, 'Gasp ve Yagma', 1460, '10000000030');
INSERT INTO SUC_KAYDI VALUES (1031, 'Vergi Kacakciligi', 1095, '10000000031');
INSERT INTO SUC_KAYDI VALUES (1032, 'Kasten Yaralama', 730, '10000000032');
INSERT INTO SUC_KAYDI VALUES (1033, 'Hirsizlik', 1825, '10000000033');
INSERT INTO SUC_KAYDI VALUES (1034, 'Belgede Sahtecilik', 730, '10000000034');
INSERT INTO SUC_KAYDI VALUES (1035, 'Dolandiricilik', 1095, '10000000035');
INSERT INTO SUC_KAYDI VALUES (1036, 'Uyusturucu Madde Ticareti', 2555, '10000000036');
INSERT INTO SUC_KAYDI VALUES (1037, 'Gasp ve Yagma', 2190, '10000000037');
INSERT INTO SUC_KAYDI VALUES (1038, 'Cinayet', 5475, '10000000038');
INSERT INTO SUC_KAYDI VALUES (1039, 'Kasten Yaralama', 1460, '10000000039');
INSERT INTO SUC_KAYDI VALUES (1040, 'Hirsizlik', 730, '10000000040');
INSERT INTO SUC_KAYDI VALUES (1041, 'Silahli Soygun', 3285, '10000000041');
INSERT INTO SUC_KAYDI VALUES (1042, 'Trafik Guvenligini Tehlikeye Sokma', 365, '10000000042');
INSERT INTO SUC_KAYDI VALUES (1043, 'Dolandiricilik', 1095, '10000000043');
INSERT INTO SUC_KAYDI VALUES (1044, 'Uyusturucu Madde Ticareti', 1825, '10000000044');
INSERT INTO SUC_KAYDI VALUES (1045, 'Gasp ve Yagma', 2555, '10000000045');
INSERT INTO SUC_KAYDI VALUES (1046, 'Vergi Kacakciligi', 1460, '10000000046');
INSERT INTO SUC_KAYDI VALUES (1047, 'Kasten Yaralama', 1095, '10000000047');
INSERT INTO SUC_KAYDI VALUES (1048, 'Hirsizlik', 1825, '10000000048');
INSERT INTO SUC_KAYDI VALUES (1049, 'Cinayet', 4745, '10000000049');
INSERT INTO SUC_KAYDI VALUES (1050, 'Silahli Soygun', 3650, '10000000050');
INSERT INTO SUC_KAYDI VALUES (1051, 'Belgede Sahtecilik', 730, '10000000051');
INSERT INTO SUC_KAYDI VALUES (1052, 'Uyusturucu Madde Ticareti', 2190, '10000000052');
INSERT INTO SUC_KAYDI VALUES (1053, 'Dolandiricilik', 1460, '10000000053');
INSERT INTO SUC_KAYDI VALUES (1054, 'Gasp ve Yagma', 1825, '10000000054');
INSERT INTO SUC_KAYDI VALUES (1055, 'Kasten Yaralama', 730, '10000000055');
INSERT INTO SUC_KAYDI VALUES (1056, 'Hirsizlik', 1095, '10000000056');
INSERT INTO SUC_KAYDI VALUES (1057, 'Cinayet', 5110, '10000000057');
INSERT INTO SUC_KAYDI VALUES (1058, 'Silahli Soygun', 2920, '10000000058');
INSERT INTO SUC_KAYDI VALUES (1059, 'Trafik Guvenligini Tehlikeye Sokma', 365, '10000000059');
INSERT INTO SUC_KAYDI VALUES (1060, 'Vergi Kacakciligi', 1460, '10000000060');
INSERT INTO SUC_KAYDI VALUES (1061, 'Dolandiricilik', 1095, '10000000061');
INSERT INTO SUC_KAYDI VALUES (1062, 'Uyusturucu Madde Ticareti', 2555, '10000000062');
INSERT INTO SUC_KAYDI VALUES (1063, 'Gasp ve Yagma', 1825, '10000000063');
INSERT INTO SUC_KAYDI VALUES (1064, 'Kasten Yaralama', 1460, '10000000064');
INSERT INTO SUC_KAYDI VALUES (1065, 'Hirsizlik', 730, '10000000065');
INSERT INTO SUC_KAYDI VALUES (1066, 'Belgede Sahtecilik', 1095, '10000000066');
INSERT INTO SUC_KAYDI VALUES (1067, 'Cinayet', 4380, '10000000067');
INSERT INTO SUC_KAYDI VALUES (1068, 'Silahli Soygun', 3285, '10000000068');
INSERT INTO SUC_KAYDI VALUES (1069, 'Uyusturucu Madde Ticareti', 1825, '10000000069');
INSERT INTO SUC_KAYDI VALUES (1070, 'Dolandiricilik', 1460, '10000000070');
INSERT INTO SUC_KAYDI VALUES (1071, 'Gasp ve Yagma', 2190, '10000000071');
INSERT INTO SUC_KAYDI VALUES (1072, 'Kasten Yaralama', 730, '10000000072');
INSERT INTO SUC_KAYDI VALUES (1073, 'Hirsizlik', 1095, '10000000073');
INSERT INTO SUC_KAYDI VALUES (1074, 'Vergi Kacakciligi', 1825, '10000000074');
INSERT INTO SUC_KAYDI VALUES (1075, 'Silahli Soygun', 3650, '10000000075');
INSERT INTO SUC_KAYDI VALUES (1076, 'Trafik Guvenligini Tehlikeye Sokma', 365, '10000000076');
INSERT INTO SUC_KAYDI VALUES (1077, 'Cinayet', 5475, '10000000077');
INSERT INTO SUC_KAYDI VALUES (1078, 'Dolandiricilik', 1095, '10000000078');
INSERT INTO SUC_KAYDI VALUES (1079, 'Uyusturucu Madde Ticareti', 2190, '10000000079');
INSERT INTO SUC_KAYDI VALUES (1080, 'Gasp ve Yagma', 1825, '10000000080');
INSERT INTO SUC_KAYDI VALUES (1081, 'Kasten Yaralama', 1460, '10000000081');
INSERT INTO SUC_KAYDI VALUES (1082, 'Hirsizlik', 730, '10000000082');
INSERT INTO SUC_KAYDI VALUES (1083, 'Belgede Sahtecilik', 1095, '10000000083');
INSERT INTO SUC_KAYDI VALUES (1084, 'Cinayet', 4745, '10000000084');
INSERT INTO SUC_KAYDI VALUES (1085, 'Silahli Soygun', 2920, '10000000085');
INSERT INTO SUC_KAYDI VALUES (1086, 'Uyusturucu Madde Ticareti', 1825, '10000000086');
INSERT INTO SUC_KAYDI VALUES (1087, 'Dolandiricilik', 1460, '10000000087');
INSERT INTO SUC_KAYDI VALUES (1088, 'Gasp ve Yagma', 2555, '10000000088');
INSERT INTO SUC_KAYDI VALUES (1089, 'Kasten Yaralama', 1095, '10000000089');
INSERT INTO SUC_KAYDI VALUES (1090, 'Hirsizlik', 1825, '10000000090');
INSERT INTO SUC_KAYDI VALUES (1091, 'Vergi Kacakciligi', 730, '10000000091');
INSERT INTO SUC_KAYDI VALUES (1092, 'Cinayet', 5110, '10000000092');
INSERT INTO SUC_KAYDI VALUES (1093, 'Silahli Soygun', 3285, '10000000093');
INSERT INTO SUC_KAYDI VALUES (1094, 'Trafik Guvenligini Tehlikeye Sokma', 365, '10000000094');
INSERT INTO SUC_KAYDI VALUES (1095, 'Uyusturucu Madde Ticareti', 2190, '10000000095');
INSERT INTO SUC_KAYDI VALUES (1096, 'Dolandiricilik', 1095, '10000000096');
INSERT INTO SUC_KAYDI VALUES (1097, 'Gasp ve Yagma', 1825, '10000000097');
INSERT INTO SUC_KAYDI VALUES (1098, 'Kasten Yaralama', 1460, '10000000098');
INSERT INTO SUC_KAYDI VALUES (1099, 'Hirsizlik', 730, '10000000099');
INSERT INTO SUC_KAYDI VALUES (1100, 'Belgede Sahtecilik', 1095, '10000000100');
INSERT INTO SUC_KAYDI VALUES (1101, 'Cinayet', 4380, '10000000101');
INSERT INTO SUC_KAYDI VALUES (1102, 'Silahli Soygun', 3650, '10000000102');
INSERT INTO SUC_KAYDI VALUES (1103, 'Uyusturucu Madde Ticareti', 1825, '10000000103');
INSERT INTO SUC_KAYDI VALUES (1104, 'Dolandiricilik', 1460, '10000000104');
INSERT INTO SUC_KAYDI VALUES (1105, 'Gasp ve Yagma', 2190, '10000000105');
INSERT INTO SUC_KAYDI VALUES (1106, 'Kasten Yaralama', 730, '10000000106');
INSERT INTO SUC_KAYDI VALUES (1107, 'Hirsizlik', 1095, '10000000107');
INSERT INTO SUC_KAYDI VALUES (1108, 'Vergi Kacakciligi', 1825, '10000000108');
INSERT INTO SUC_KAYDI VALUES (1109, 'Cinayet', 5475, '10000000109');
INSERT INTO SUC_KAYDI VALUES (1110, 'Silahli Soygun', 2920, '10000000110');
INSERT INTO SUC_KAYDI VALUES (1111, 'Trafik Guvenligini Tehlikeye Sokma', 365, '10000000111');
INSERT INTO SUC_KAYDI VALUES (1112, 'Uyusturucu Madde Ticareti', 2555, '10000000112');
INSERT INTO SUC_KAYDI VALUES (1113, 'Dolandiricilik', 1095, '10000000113');
INSERT INTO SUC_KAYDI VALUES (1114, 'Gasp ve Yagma', 1825, '10000000114');
INSERT INTO SUC_KAYDI VALUES (1115, 'Kasten Yaralama', 1460, '10000000115');
INSERT INTO SUC_KAYDI VALUES (1116, 'Hirsizlik', 730, '10000000116');
INSERT INTO SUC_KAYDI VALUES (1117, 'Belgede Sahtecilik', 1095, '10000000117');
INSERT INTO SUC_KAYDI VALUES (1118, 'Cinayet', 4745, '10000000118');
INSERT INTO SUC_KAYDI VALUES (1119, 'Silahli Soygun', 3650, '10000000119');
INSERT INTO SUC_KAYDI VALUES (1120, 'Uyusturucu Madde Ticareti', 1825, '10000000120');
INSERT INTO SUC_KAYDI VALUES (1121, 'Dolandiricilik', 1460, '10000000121');
INSERT INTO SUC_KAYDI VALUES (1122, 'Gasp ve Yagma', 2190, '10000000122');
INSERT INTO SUC_KAYDI VALUES (1123, 'Kasten Yaralama', 1095, '10000000123');
INSERT INTO SUC_KAYDI VALUES (1124, 'Hirsizlik', 1825, '10000000124');
INSERT INTO SUC_KAYDI VALUES (1125, 'Vergi Kacakciligi', 730, '10000000125');
INSERT INTO SUC_KAYDI VALUES (1126, 'Cinayet', 5110, '10000000126');
INSERT INTO SUC_KAYDI VALUES (1127, 'Silahli Soygun', 3285, '10000000127');
INSERT INTO SUC_KAYDI VALUES (1128, 'Trafik Guvenligini Tehlikeye Sokma', 365, '10000000128');
INSERT INTO SUC_KAYDI VALUES (1129, 'Uyusturucu Madde Ticareti', 2190, '10000000129');
INSERT INTO SUC_KAYDI VALUES (1130, 'Dolandiricilik', 1095, '10000000130');

-- BAZI MAHKUMLAR ICIN IKINCI SUC KAYITLARI (Ilk 32 Mahkum Icin 32 Ek Kayit)
INSERT INTO SUC_KAYDI VALUES (1131, 'Belgede Sahtecilik', 365, '10000000001');
INSERT INTO SUC_KAYDI VALUES (1132, 'Gasp ve Yagma', 1095, '10000000002');
INSERT INTO SUC_KAYDI VALUES (1133, 'Silahli Soygun', 2555, '10000000003');
INSERT INTO SUC_KAYDI VALUES (1134, 'Vergi Kacakciligi', 730, '10000000004');
INSERT INTO SUC_KAYDI VALUES (1135, 'Kasten Yaralama', 1460, '10000000005');
INSERT INTO SUC_KAYDI VALUES (1136, 'Uyusturucu Madde Ticareti', 1825, '10000000006');
INSERT INTO SUC_KAYDI VALUES (1137, 'Dolandiricilik', 1095, '10000000007');
INSERT INTO SUC_KAYDI VALUES (1138, 'Hirsizlik', 730, '10000000008');
INSERT INTO SUC_KAYDI VALUES (1139, 'Trafik Guvenligini Tehlikeye Sokma', 365, '10000000009');
INSERT INTO SUC_KAYDI VALUES (1140, 'Kasten Yaralama', 1095, '10000000010');
INSERT INTO SUC_KAYDI VALUES (1141, 'Gasp ve Yagma', 1825, '10000000011');
INSERT INTO SUC_KAYDI VALUES (1142, 'Belgede Sahtecilik', 730, '10000000012');
INSERT INTO SUC_KAYDI VALUES (1143, 'Silahli Soygun', 3650, '10000000013');
INSERT INTO SUC_KAYDI VALUES (1144, 'Uyusturucu Madde Ticareti', 2190, '10000000014');
INSERT INTO SUC_KAYDI VALUES (1145, 'Vergi Kacakciligi', 1460, '10000000015');
INSERT INTO SUC_KAYDI VALUES (1146, 'Dolandiricilik', 1095, '10000000016');
INSERT INTO SUC_KAYDI VALUES (1147, 'Hirsizlik', 1825, '10000000017');
INSERT INTO SUC_KAYDI VALUES (1148, 'Kasten Yaralama', 730, '10000000018');
INSERT INTO SUC_KAYDI VALUES (1149, 'Trafik Guvenligini Tehlikeye Sokma', 365, '10000000019');
INSERT INTO SUC_KAYDI VALUES (1150, 'Belgede Sahtecilik', 1095, '10000000020');
INSERT INTO SUC_KAYDI VALUES (1151, 'Gasp ve Yagma', 2555, '10000000021');
INSERT INTO SUC_KAYDI VALUES (1152, 'Silahli Soygun', 3285, '10000000022');
INSERT INTO SUC_KAYDI VALUES (1153, 'Dolandiricilik', 1460, '10000000023');
INSERT INTO SUC_KAYDI VALUES (1154, 'Uyusturucu Madde Ticareti', 1825, '10000000024');
INSERT INTO SUC_KAYDI VALUES (1155, 'Vergi Kacakciligi', 730, '10000000025');
INSERT INTO SUC_KAYDI VALUES (1156, 'Hirsizlik', 1095, '10000000026');
INSERT INTO SUC_KAYDI VALUES (1157, 'Kasten Yaralama', 1460, '10000000027');
INSERT INTO SUC_KAYDI VALUES (1158, 'Trafik Guvenligini Tehlikeye Sokma', 365, '10000000028');
INSERT INTO SUC_KAYDI VALUES (1159, 'Belgede Sahtecilik', 730, '10000000029');
INSERT INTO SUC_KAYDI VALUES (1160, 'Gasp ve Yagma', 2190, '10000000030');
INSERT INTO SUC_KAYDI VALUES (1161, 'Dolandiricilik', 1095, '10000000031');
INSERT INTO SUC_KAYDI VALUES (1162, 'Silahli Soygun', 3650, '10000000032');

-- ============================================================
-- Veri yukleme: Memur vardiya
-- ============================================================
-- ============================================================
-- MEMUR_VARDIYA INSERT (Haftanin Gunleri Ile Esnek Vardiya)
-- DIKKAT: vardiya_gunu sutununun VARCHAR oldugundan emin ol!
-- ============================================================

-- =======================
-- 1. GUN: PAZARTESI
-- =======================
-- Diger Kadrolar (Sadece Gunduz)
INSERT INTO MEMUR_VARDIYA VALUES (1001, 'Pazartesi', 'Gunduz'); -- Mudur
INSERT INTO MEMUR_VARDIYA VALUES (1002, 'Pazartesi', 'Gunduz'); -- Basgardiyan
INSERT INTO MEMUR_VARDIYA VALUES (1004, 'Pazartesi', 'Gunduz'); -- Katip
INSERT INTO MEMUR_VARDIYA VALUES (1006, 'Pazartesi', 'Gunduz'); -- Asci
INSERT INTO MEMUR_VARDIYA VALUES (1014, 'Pazartesi', 'Gunduz'); -- Temizlikci
-- Gardiyanlar (Bloklar bos kalmiyor, sayilar esnek)
INSERT INTO MEMUR_VARDIYA VALUES (1022, 'Pazartesi', 'Gunduz'); -- A Blok
INSERT INTO MEMUR_VARDIYA VALUES (1024, 'Pazartesi', 'Gece');   -- A Blok
INSERT INTO MEMUR_VARDIYA VALUES (1025, 'Pazartesi', 'Gece');   -- A Blok
INSERT INTO MEMUR_VARDIYA VALUES (1026, 'Pazartesi', 'Gunduz'); -- B Blok
INSERT INTO MEMUR_VARDIYA VALUES (1027, 'Pazartesi', 'Gunduz'); -- B Blok
INSERT INTO MEMUR_VARDIYA VALUES (1028, 'Pazartesi', 'Gece');   -- B Blok
INSERT INTO MEMUR_VARDIYA VALUES (1030, 'Pazartesi', 'Gunduz'); -- C Blok
INSERT INTO MEMUR_VARDIYA VALUES (1032, 'Pazartesi', 'Gece');   -- C Blok
INSERT INTO MEMUR_VARDIYA VALUES (1034, 'Pazartesi', 'Gunduz'); -- D Blok
INSERT INTO MEMUR_VARDIYA VALUES (1035, 'Pazartesi', 'Gunduz'); -- D Blok
INSERT INTO MEMUR_VARDIYA VALUES (1037, 'Pazartesi', 'Gece');   -- D Blok

-- =======================
-- 2. GUN: SALI
-- =======================
-- Diger Kadrolar
INSERT INTO MEMUR_VARDIYA VALUES (1001, 'Sali', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1003, 'Sali', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1005, 'Sali', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1007, 'Sali', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1015, 'Sali', 'Gunduz'); 
-- Gardiyanlar 
INSERT INTO MEMUR_VARDIYA VALUES (1023, 'Sali', 'Gunduz'); -- A
INSERT INTO MEMUR_VARDIYA VALUES (1024, 'Sali', 'Gece');   -- A
INSERT INTO MEMUR_VARDIYA VALUES (1026, 'Sali', 'Gunduz'); -- B
INSERT INTO MEMUR_VARDIYA VALUES (1029, 'Sali', 'Gece');   -- B
INSERT INTO MEMUR_VARDIYA VALUES (1031, 'Sali', 'Gunduz'); -- C
INSERT INTO MEMUR_VARDIYA VALUES (1032, 'Sali', 'Gece');   -- C
INSERT INTO MEMUR_VARDIYA VALUES (1033, 'Sali', 'Gece');   -- C
INSERT INTO MEMUR_VARDIYA VALUES (1034, 'Sali', 'Gunduz'); -- D
INSERT INTO MEMUR_VARDIYA VALUES (1036, 'Sali', 'Gece');   -- D

-- =======================
-- 3. GUN: CARSAMBA
-- =======================
-- Diger Kadrolar
INSERT INTO MEMUR_VARDIYA VALUES (1001, 'Carsamba', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1002, 'Carsamba', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1004, 'Carsamba', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1008, 'Carsamba', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1016, 'Carsamba', 'Gunduz'); 
-- Gardiyanlar
INSERT INTO MEMUR_VARDIYA VALUES (1022, 'Carsamba', 'Gunduz'); -- A
INSERT INTO MEMUR_VARDIYA VALUES (1023, 'Carsamba', 'Gunduz'); -- A
INSERT INTO MEMUR_VARDIYA VALUES (1025, 'Carsamba', 'Gece');   -- A
INSERT INTO MEMUR_VARDIYA VALUES (1027, 'Carsamba', 'Gunduz'); -- B
INSERT INTO MEMUR_VARDIYA VALUES (1028, 'Carsamba', 'Gece');   -- B
INSERT INTO MEMUR_VARDIYA VALUES (1029, 'Carsamba', 'Gece');   -- B
INSERT INTO MEMUR_VARDIYA VALUES (1030, 'Carsamba', 'Gunduz'); -- C
INSERT INTO MEMUR_VARDIYA VALUES (1033, 'Carsamba', 'Gece');   -- C
INSERT INTO MEMUR_VARDIYA VALUES (1035, 'Carsamba', 'Gunduz'); -- D
INSERT INTO MEMUR_VARDIYA VALUES (1036, 'Carsamba', 'Gece');   -- D
INSERT INTO MEMUR_VARDIYA VALUES (1037, 'Carsamba', 'Gece');   -- D

-- =======================
-- 4. GUN: PERSEMBE
-- =======================
-- Diger Kadrolar
INSERT INTO MEMUR_VARDIYA VALUES (1001, 'Persembe', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1003, 'Persembe', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1005, 'Persembe', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1009, 'Persembe', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1017, 'Persembe', 'Gunduz'); 
-- Gardiyanlar
INSERT INTO MEMUR_VARDIYA VALUES (1023, 'Persembe', 'Gunduz'); -- A
INSERT INTO MEMUR_VARDIYA VALUES (1024, 'Persembe', 'Gece');   -- A
INSERT INTO MEMUR_VARDIYA VALUES (1026, 'Persembe', 'Gunduz'); -- B
INSERT INTO MEMUR_VARDIYA VALUES (1027, 'Persembe', 'Gunduz'); -- B
INSERT INTO MEMUR_VARDIYA VALUES (1029, 'Persembe', 'Gece');   -- B
INSERT INTO MEMUR_VARDIYA VALUES (1031, 'Persembe', 'Gunduz'); -- C
INSERT INTO MEMUR_VARDIYA VALUES (1032, 'Persembe', 'Gunduz'); -- C
INSERT INTO MEMUR_VARDIYA VALUES (1033, 'Persembe', 'Gece');   -- C
INSERT INTO MEMUR_VARDIYA VALUES (1034, 'Persembe', 'Gunduz'); -- D
INSERT INTO MEMUR_VARDIYA VALUES (1037, 'Persembe', 'Gece');   -- D

-- =======================
-- 5. GUN: CUMA
-- =======================
-- Diger Kadrolar
INSERT INTO MEMUR_VARDIYA VALUES (1001, 'Cuma', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1002, 'Cuma', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1004, 'Cuma', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1010, 'Cuma', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1018, 'Cuma', 'Gunduz'); 
-- Gardiyanlar
INSERT INTO MEMUR_VARDIYA VALUES (1022, 'Cuma', 'Gunduz'); -- A
INSERT INTO MEMUR_VARDIYA VALUES (1025, 'Cuma', 'Gece');   -- A
INSERT INTO MEMUR_VARDIYA VALUES (1028, 'Cuma', 'Gunduz'); -- B
INSERT INTO MEMUR_VARDIYA VALUES (1029, 'Cuma', 'Gece');   -- B
INSERT INTO MEMUR_VARDIYA VALUES (1030, 'Cuma', 'Gunduz'); -- C
INSERT INTO MEMUR_VARDIYA VALUES (1032, 'Cuma', 'Gece');   -- C
INSERT INTO MEMUR_VARDIYA VALUES (1035, 'Cuma', 'Gunduz'); -- D
INSERT INTO MEMUR_VARDIYA VALUES (1036, 'Cuma', 'Gece');   -- D

-- =======================
-- 6. GUN: CUMARTESI
-- =======================
-- Diger Kadrolar
INSERT INTO MEMUR_VARDIYA VALUES (1001, 'Cumartesi', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1003, 'Cumartesi', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1005, 'Cumartesi', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1011, 'Cumartesi', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1019, 'Cumartesi', 'Gunduz'); 
-- Gardiyanlar (Hafta sonu yogunlugu)
INSERT INTO MEMUR_VARDIYA VALUES (1022, 'Cumartesi', 'Gunduz'); -- A
INSERT INTO MEMUR_VARDIYA VALUES (1023, 'Cumartesi', 'Gunduz'); -- A
INSERT INTO MEMUR_VARDIYA VALUES (1024, 'Cumartesi', 'Gece');   -- A
INSERT INTO MEMUR_VARDIYA VALUES (1025, 'Cumartesi', 'Gece');   -- A
INSERT INTO MEMUR_VARDIYA VALUES (1026, 'Cumartesi', 'Gunduz'); -- B
INSERT INTO MEMUR_VARDIYA VALUES (1028, 'Cumartesi', 'Gece');   -- B
INSERT INTO MEMUR_VARDIYA VALUES (1031, 'Cumartesi', 'Gunduz'); -- C
INSERT INTO MEMUR_VARDIYA VALUES (1033, 'Cumartesi', 'Gece');   -- C
INSERT INTO MEMUR_VARDIYA VALUES (1034, 'Cumartesi', 'Gunduz'); -- D
INSERT INTO MEMUR_VARDIYA VALUES (1035, 'Cumartesi', 'Gunduz'); -- D
INSERT INTO MEMUR_VARDIYA VALUES (1036, 'Cumartesi', 'Gece');   -- D
INSERT INTO MEMUR_VARDIYA VALUES (1037, 'Cumartesi', 'Gece');   -- D

-- =======================
-- 7. GUN: PAZAR
-- =======================
-- Diger Kadrolar
INSERT INTO MEMUR_VARDIYA VALUES (1001, 'Pazar', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1002, 'Pazar', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1004, 'Pazar', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1012, 'Pazar', 'Gunduz'); 
INSERT INTO MEMUR_VARDIYA VALUES (1020, 'Pazar', 'Gunduz'); 
-- Gardiyanlar (Sakin Pazar nobeti)
INSERT INTO MEMUR_VARDIYA VALUES (1024, 'Pazar', 'Gunduz'); -- A
INSERT INTO MEMUR_VARDIYA VALUES (1022, 'Pazar', 'Gece');   -- A
INSERT INTO MEMUR_VARDIYA VALUES (1027, 'Pazar', 'Gunduz'); -- B
INSERT INTO MEMUR_VARDIYA VALUES (1029, 'Pazar', 'Gece');   -- B
INSERT INTO MEMUR_VARDIYA VALUES (1032, 'Pazar', 'Gunduz'); -- C
INSERT INTO MEMUR_VARDIYA VALUES (1030, 'Pazar', 'Gece');   -- C
INSERT INTO MEMUR_VARDIYA VALUES (1037, 'Pazar', 'Gunduz'); -- D
INSERT INTO MEMUR_VARDIYA VALUES (1034, 'Pazar', 'Gece');   -- D

-- ============================================================
-- Veri yukleme: Memur blok
-- ============================================================
-- ============================================================
-- MEMUR_BLOK INSERT (28 Kayit)
-- Basgardiyanlar, Temizlikciler ve Gardiyanlarin Blok Atamalari
-- ============================================================

-- Basgardiyanlar (2 kisi - Her biri 2 bloktan sorumlu)
INSERT INTO MEMUR_BLOK VALUES (1002, 'A');
INSERT INTO MEMUR_BLOK VALUES (1002, 'B');
INSERT INTO MEMUR_BLOK VALUES (1003, 'C');
INSERT INTO MEMUR_BLOK VALUES (1003, 'D');

-- Temizlikciler (8 kisi - Her bloga 2 kisi)
INSERT INTO MEMUR_BLOK VALUES (1014, 'A');
INSERT INTO MEMUR_BLOK VALUES (1015, 'A');

INSERT INTO MEMUR_BLOK VALUES (1016, 'B');
INSERT INTO MEMUR_BLOK VALUES (1017, 'B');

INSERT INTO MEMUR_BLOK VALUES (1018, 'C');
INSERT INTO MEMUR_BLOK VALUES (1019, 'C');

INSERT INTO MEMUR_BLOK VALUES (1020, 'D');
INSERT INTO MEMUR_BLOK VALUES (1021, 'D');

-- Gardiyanlar (16 kisi - Her bloga 4 kisi)
INSERT INTO MEMUR_BLOK VALUES (1022, 'A');
INSERT INTO MEMUR_BLOK VALUES (1023, 'A');
INSERT INTO MEMUR_BLOK VALUES (1024, 'A');
INSERT INTO MEMUR_BLOK VALUES (1025, 'A');

INSERT INTO MEMUR_BLOK VALUES (1026, 'B');
INSERT INTO MEMUR_BLOK VALUES (1027, 'B');
INSERT INTO MEMUR_BLOK VALUES (1028, 'B');
INSERT INTO MEMUR_BLOK VALUES (1029, 'B');

INSERT INTO MEMUR_BLOK VALUES (1030, 'C');
INSERT INTO MEMUR_BLOK VALUES (1031, 'C');
INSERT INTO MEMUR_BLOK VALUES (1032, 'C');
INSERT INTO MEMUR_BLOK VALUES (1033, 'C');

INSERT INTO MEMUR_BLOK VALUES (1034, 'D');
INSERT INTO MEMUR_BLOK VALUES (1035, 'D');
INSERT INTO MEMUR_BLOK VALUES (1036, 'D');
INSERT INTO MEMUR_BLOK VALUES (1037, 'D');

-- ============================================================
-- Veri yukleme: Ziyaretci telefon
-- ============================================================
-- ============================================================
-- ZIYARETCI_TEL INSERT (70 kayit)
-- ============================================================

-- Her ziyaretciye ait 1 adet telefon numarasi (60 Kayit)
INSERT INTO ZIYARETCI_TEL VALUES ('20000000001', '05321000001');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000002', '05321000002');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000003', '05321000003');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000004', '05321000004');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000005', '05321000005');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000006', '05321000006');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000007', '05321000007');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000008', '05321000008');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000009', '05321000009');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000010', '05321000010');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000011', '05321000011');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000012', '05321000012');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000013', '05321000013');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000014', '05321000014');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000015', '05321000015');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000016', '05321000016');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000017', '05321000017');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000018', '05321000018');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000019', '05321000019');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000020', '05321000020');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000021', '05321000021');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000022', '05321000022');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000023', '05321000023');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000024', '05321000024');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000025', '05321000025');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000026', '05321000026');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000027', '05321000027');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000028', '05321000028');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000029', '05321000029');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000030', '05321000030');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000031', '05321000031');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000032', '05321000032');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000033', '05321000033');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000034', '05321000034');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000035', '05321000035');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000036', '05321000036');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000037', '05321000037');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000038', '05321000038');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000039', '05321000039');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000040', '05321000040');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000041', '05321000041');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000042', '05321000042');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000043', '05321000043');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000044', '05321000044');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000045', '05321000045');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000046', '05321000046');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000047', '05321000047');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000048', '05321000048');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000049', '05321000049');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000050', '05321000050');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000051', '05321000051');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000052', '05321000052');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000053', '05321000053');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000054', '05321000054');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000055', '05321000055');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000056', '05321000056');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000057', '05321000057');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000058', '05321000058');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000059', '05321000059');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000060', '05321000060');

-- Bazi ziyaretciler icin ikinci (ek) telefon numaralari (10 Kayit)
INSERT INTO ZIYARETCI_TEL VALUES ('20000000001', '05552000001');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000002', '05552000002');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000003', '05552000003');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000004', '05552000004');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000005', '05552000005');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000006', '05552000006');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000007', '05552000007');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000008', '05552000008');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000009', '05552000009');
INSERT INTO ZIYARETCI_TEL VALUES ('20000000010', '05552000010');

-- ============================================================
-- Veri yukleme: Ziyaret
-- ============================================================
-- ============================================================
-- ZIYARET INSERT (80 kayit)
-- ============================================================

-- SENARYO 1: Bir Ziyaretcinin Birden Fazla Mahkumu Ziyaret Etmesi
-- Ziyaretci 1 (Avukat), 4 farkli mahkumu ayni gun ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000001', '20000000001', 1022, CAST('2024-05-10' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000002', '20000000001', 1022, CAST('2024-05-10' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000003', '20000000001', 1022, CAST('2024-05-10' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000004', '20000000001', 1023, CAST('2024-05-10' AS date), 'Avukat');

-- Ziyaretci 2 (Kardes), icerideki iki kardesini ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000010', '20000000002', 1024, CAST('2024-06-15' AS date), 'Kardes');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000011', '20000000002', 1024, CAST('2024-06-15' AS date), 'Kardes');

-- Ziyaretci 3 (Avukat), 3 farkli mahkumu ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000020', '20000000003', 1025, CAST('2024-07-20' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000021', '20000000003', 1025, CAST('2024-07-20' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000022', '20000000003', 1026, CAST('2024-07-20' AS date), 'Avukat');

-- Ziyaretci 4 (Kuzen), icerideki akrabalarini ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000030', '20000000004', 1027, CAST('2024-08-05' AS date), 'Kuzen');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000031', '20000000004', 1027, CAST('2024-08-05' AS date), 'Kuzen');

-- Ziyaretci 5 (Avukat), 3 farkli mahkumu ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000040', '20000000005', 1028, CAST('2024-09-12' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000041', '20000000005', 1028, CAST('2024-09-12' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000042', '20000000005', 1029, CAST('2024-09-12' AS date), 'Avukat');

-- Ziyaretci 6 (Arkadas), 2 farkli mahkumu ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000050', '20000000006', 1030, CAST('2024-10-01' AS date), 'Arkadas');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000055', '20000000006', 1030, CAST('2024-10-01' AS date), 'Arkadas');


-- SENARYO 2: Bir Ziyaretcinin Ayni Mahkumu Farkli Tarihlerde Ziyaret Etmesi
-- Ziyaretci 7 (Es), mahkumu 5 farkli tarihte ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000060', '20000000007', 1031, CAST('2024-01-10' AS date), 'Es');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000060', '20000000007', 1032, CAST('2024-02-10' AS date), 'Es');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000060', '20000000007', 1033, CAST('2024-03-10' AS date), 'Es');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000060', '20000000007', 1034, CAST('2024-04-10' AS date), 'Es');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000060', '20000000007', 1035, CAST('2024-05-10' AS date), 'Es');

-- Ziyaretci 8 (Anne), mahkumu 4 farkli tarihte ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000061', '20000000008', 1036, CAST('2024-06-15' AS date), 'Anne');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000061', '20000000008', 1037, CAST('2024-07-15' AS date), 'Anne');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000061', '20000000008', 1022, CAST('2024-08-15' AS date), 'Anne');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000061', '20000000008', 1023, CAST('2024-09-15' AS date), 'Anne');

-- Ziyaretci 9 (Baba), mahkumu 3 farkli tarihte ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000062', '20000000009', 1024, CAST('2024-10-01' AS date), 'Baba');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000062', '20000000009', 1025, CAST('2024-11-01' AS date), 'Baba');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000062', '20000000009', 1026, CAST('2024-12-01' AS date), 'Baba');

-- Ziyaretci 10 (Es), mahkumu 3 farkli tarihte ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000063', '20000000010', 1027, CAST('2025-01-05' AS date), 'Es');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000063', '20000000010', 1028, CAST('2025-02-05' AS date), 'Es');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000063', '20000000010', 1029, CAST('2025-03-05' AS date), 'Es');

-- Ziyaretci 11 (Kardes), mahkumu 3 farkli tarihte ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000064', '20000000011', 1030, CAST('2025-04-20' AS date), 'Kardes');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000064', '20000000011', 1031, CAST('2025-05-20' AS date), 'Kardes');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000064', '20000000011', 1032, CAST('2025-06-20' AS date), 'Kardes');

-- Ziyaretci 12 (Arkadas), mahkumu 2 farkli tarihte ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000065', '20000000012', 1033, CAST('2025-07-10' AS date), 'Arkadas');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000065', '20000000012', 1034, CAST('2025-08-10' AS date), 'Arkadas');

-- Ziyaretci 13 (Es), mahkumu 2 farkli tarihte ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000066', '20000000013', 1035, CAST('2025-09-15' AS date), 'Es');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000066', '20000000013', 1036, CAST('2025-10-15' AS date), 'Es');

-- Ziyaretci 14 (Anne), mahkumu 2 farkli tarihte ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000067', '20000000014', 1037, CAST('2025-11-01' AS date), 'Anne');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000067', '20000000014', 1022, CAST('2025-12-01' AS date), 'Anne');


-- SENARYO 3: Hem Birden Fazla Mahkum Hem de Farkli Tarihler (Karma)
-- Ziyaretci 15 (Avukat), 2 muvekkilini 2'ser kez ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000070', '20000000015', 1023, CAST('2025-01-10' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000071', '20000000015', 1023, CAST('2025-01-10' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000070', '20000000015', 1024, CAST('2025-02-10' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000071', '20000000015', 1024, CAST('2025-02-10' AS date), 'Avukat');

-- Ziyaretci 16 (Baba), iki oglunu farkli aylarda ziyaret ediyor
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000080', '20000000016', 1025, CAST('2025-03-15' AS date), 'Baba');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000081', '20000000016', 1025, CAST('2025-03-15' AS date), 'Baba');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000080', '20000000016', 1026, CAST('2025-04-15' AS date), 'Baba');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000081', '20000000016', 1026, CAST('2025-04-15' AS date), 'Baba');


-- SENARYO 4: Standart Tekil Ziyaretler (Kalan 32 Kayit)
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000082', '20000000017', 1027, CAST('2025-01-11' AS date), 'Es');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000083', '20000000018', 1028, CAST('2025-02-12' AS date), 'Anne');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000084', '20000000019', 1029, CAST('2025-03-13' AS date), 'Baba');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000085', '20000000020', 1030, CAST('2025-04-14' AS date), 'Kardes');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000086', '20000000021', 1031, CAST('2025-05-15' AS date), 'Arkadas');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000087', '20000000022', 1032, CAST('2025-06-16' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000088', '20000000023', 1033, CAST('2025-07-17' AS date), 'Es');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000089', '20000000024', 1034, CAST('2025-08-18' AS date), 'Anne');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000090', '20000000025', 1035, CAST('2025-09-19' AS date), 'Baba');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000091', '20000000026', 1036, CAST('2025-10-20' AS date), 'Kardes');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000092', '20000000027', 1037, CAST('2025-11-21' AS date), 'Arkadas');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000093', '20000000028', 1022, CAST('2025-12-22' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000094', '20000000029', 1023, CAST('2026-01-02' AS date), 'Kuzen');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000095', '20000000030', 1024, CAST('2026-02-03' AS date), 'Es');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000096', '20000000031', 1025, CAST('2026-03-04' AS date), 'Anne');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000097', '20000000032', 1026, CAST('2026-04-05' AS date), 'Baba');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000098', '20000000033', 1027, CAST('2026-05-06' AS date), 'Kardes');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000099', '20000000034', 1028, CAST('2026-01-07' AS date), 'Arkadas');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000100', '20000000035', 1029, CAST('2026-02-08' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000101', '20000000036', 1030, CAST('2026-03-09' AS date), 'Es');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000102', '20000000037', 1031, CAST('2026-04-10' AS date), 'Anne');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000103', '20000000038', 1032, CAST('2026-05-11' AS date), 'Baba');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000104', '20000000039', 1033, CAST('2025-01-20' AS date), 'Kardes');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000105', '20000000040', 1034, CAST('2025-02-21' AS date), 'Arkadas');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000106', '20000000041', 1035, CAST('2025-03-22' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000107', '20000000042', 1036, CAST('2025-04-23' AS date), 'Es');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000108', '20000000043', 1037, CAST('2025-05-24' AS date), 'Anne');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000109', '20000000044', 1022, CAST('2025-06-25' AS date), 'Baba');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000110', '20000000045', 1023, CAST('2025-07-26' AS date), 'Kardes');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000111', '20000000046', 1024, CAST('2025-08-27' AS date), 'Arkadas');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000112', '20000000047', 1025, CAST('2025-09-28' AS date), 'Avukat');
INSERT INTO ZIYARET (mahkum_tc, ziyaretci_tc, sicil_no, gorus_tarihi, yakinlik_derecesi) VALUES ('10000000113', '20000000048', 1026, CAST('2025-10-29' AS date), 'Kuzen');
COMMIT TRANSACTION;
GO

CREATE OR ALTER PROCEDURE dbo.TOPLU_TAHLIYE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.MAHKUM
    SET kogus_no = NULL
    WHERE cikis_tarihi IS NOT NULL
      AND cikis_tarihi < CAST(GETDATE() AS date);
END;
GO

-- Proseduru elle calistirmak icin:
-- EXEC dbo.TOPLU_TAHLIYE;

SELECT
    (SELECT COUNT(*) FROM dbo.BLOK) AS blok_sayisi,
    (SELECT COUNT(*) FROM dbo.KOGUS) AS kogus_sayisi,
    (SELECT COUNT(*) FROM dbo.MAHKUM) AS mahkum_sayisi,
    (SELECT COUNT(*) FROM dbo.MEMUR) AS memur_sayisi,
    (SELECT COUNT(*) FROM dbo.ZIYARETCI) AS ziyaretci_sayisi,
    (SELECT COUNT(*) FROM dbo.ZIYARET) AS ziyaret_sayisi;
GO



