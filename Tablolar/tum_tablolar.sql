-- 1. BLOK TABLOSU
CREATE TABLE BLOK (
    blok_no VARCHAR2(10) PRIMARY KEY,
    blok_kapasite NUMBER
);

-- 2. MEMUR TABLOSU
CREATE TABLE MEMUR (
    sicil_no NUMBER PRIMARY KEY,
    memur_ad VARCHAR2(50),
    memur_soyad VARCHAR2(50),
    unvan VARCHAR2(50)
);

-- 3. ZIYARETCI TABLOSU
CREATE TABLE ZIYARETCI (
    ziyaretci_tc CHAR(11) PRIMARY KEY,
    z_ad VARCHAR2(50),
    z_soyad VARCHAR2(50)
);

-- 4. KOGUS TABLOSU
CREATE TABLE KOGUS (
    kogus_no VARCHAR2(10) PRIMARY KEY,
    kogus_kapasite NUMBER,
    gorus_gunu VARCHAR2(20),
    blok_no VARCHAR2(10),
    CONSTRAINT fk_kogus_blok FOREIGN KEY (blok_no) REFERENCES BLOK(blok_no) ON DELETE CASCADE
);

-- 5. MAHKUM TABLOSU
CREATE TABLE MAHKUM (
    mahkum_tc CHAR(11) PRIMARY KEY,
    mahkum_ad VARCHAR2(50),
    mahkum_soyad VARCHAR2(50),
    dg_tarihi DATE,
    kogus_no VARCHAR2(10),
    giris_tarihi DATE,
    cikis_tarihi DATE,
    CONSTRAINT fk_mahkum_kogus FOREIGN KEY (kogus_no) REFERENCES KOGUS(kogus_no) ON DELETE SET NULL
);

-- 6. SUC_KAYDI TABLOSU
CREATE TABLE SUC_KAYDI (
    dosya_no NUMBER PRIMARY KEY,
    suc_turu VARCHAR2(100),
    ceza_suresi NUMBER,
    mahkum_tc CHAR(11),
    CONSTRAINT fk_suc_mahkum FOREIGN KEY (mahkum_tc) REFERENCES MAHKUM(mahkum_tc) ON DELETE CASCADE
);

-- 7. MEMUR_VARDIYA TABLOSU (Geliştirildi)
CREATE TABLE MEMUR_VARDIYA (
    sicil_no NUMBER,
    vardiya_gunu VARCHAR2(20),
    vardiya_tipi VARCHAR2(20),
    -- Değişiklik: Bir memur aynı gün sadece bir vardiyada olabilir kısıtı
    CONSTRAINT pk_memur_vardiya PRIMARY KEY (sicil_no, vardiya_gunu), 
    CONSTRAINT fk_vardiya_memur FOREIGN KEY (sicil_no) REFERENCES MEMUR(sicil_no) ON DELETE CASCADE,
    -- Ekstra: Veri girişini standartlaştırma kısıtı
    CONSTRAINT chk_vardiya_tipi CHECK (vardiya_tipi IN ('Gunduz', 'Gece', 'Aksam'))
);

-- 8. MEMUR_SORUMLULUK TABLOSU
CREATE TABLE MEMUR_SORUMLULUK (
    sicil_no NUMBER,
    blok_no VARCHAR2(10),
    CONSTRAINT pk_memur_sorumluluk PRIMARY KEY (sicil_no, blok_no),
    CONSTRAINT fk_sorum_memur FOREIGN KEY (sicil_no) REFERENCES MEMUR(sicil_no) ON DELETE CASCADE,
    CONSTRAINT fk_sorum_blok FOREIGN KEY (blok_no) REFERENCES BLOK(blok_no) ON DELETE CASCADE
);

-- 9. ZIYARETCI_TEL TABLOSU
CREATE TABLE ZIYARETCI_TEL (
    ziyaretci_tc CHAR(11),
    tel_no VARCHAR2(15),
    CONSTRAINT pk_ziyaretci_tel PRIMARY KEY (ziyaretci_tc, tel_no),
    CONSTRAINT fk_tel_ziyaretci FOREIGN KEY (ziyaretci_tc) REFERENCES ZIYARETCI(ziyaretci_tc) ON DELETE CASCADE
);

-- 10. ZIYARET TABLOSU
CREATE TABLE ZIYARET (
    mahkum_tc CHAR(11),
    ziyaretci_tc CHAR(11),
    gorus_tarihi DATE,
    yakinlik_derecesi VARCHAR2(30),
    sicil_no NUMBER,
    CONSTRAINT pk_ziyaret PRIMARY KEY (mahkum_tc, ziyaretci_tc, gorus_tarihi),
    CONSTRAINT fk_ziyaret_mahkum FOREIGN KEY (mahkum_tc) REFERENCES MAHKUM(mahkum_tc) ON DELETE CASCADE,
    CONSTRAINT fk_ziyaret_ziyaretci FOREIGN KEY (ziyaretci_tc) REFERENCES ZIYARETCI(ziyaretci_tc) ON DELETE CASCADE,
    CONSTRAINT fk_ziyaret_memur FOREIGN KEY (sicil_no) REFERENCES MEMUR(sicil_no) ON DELETE SET NULL
);
