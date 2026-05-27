--------------------------------------------------------
-- ANA TABLOLAR (ÖNCE BUNLAR KURULMALI)
--------------------------------------------------------

-- 1. BLOK TABLOSU
CREATE TABLE BLOK (
    blok_no VARCHAR2(10) PRIMARY KEY,
    blok_kapasite NUMBER NOT NULL
);

-- 2. MEMUR TABLOSU
CREATE TABLE MEMUR (
    sicil_no NUMBER PRIMARY KEY,
    memur_ad VARCHAR2(50) NOT NULL,
    memur_soyad VARCHAR2(50) NOT NULL,
    unvan VARCHAR2(50)
);

-- 3. ZIYARETCI TABLOSU
CREATE TABLE ZIYARETCI (
    ziyaretci_tc CHAR(11) PRIMARY KEY,
    z_ad VARCHAR2(50) NOT NULL,
    z_soyad VARCHAR2(50) NOT NULL
);

--------------------------------------------------------
-- İLİŞKİLİ TABLOLAR (YABANCI ANAHTAR İÇERENLER)
--------------------------------------------------------

-- 4. KOGUS TABLOSU
CREATE TABLE KOGUS (
    kogus_no VARCHAR2(10) PRIMARY KEY,
    kogus_kapasite NUMBER NOT NULL,
    gorus_gunu VARCHAR2(20), -- 'Carsamba' gibi metin tutar
    blok_no VARCHAR2(10),

    CONSTRAINT fk_kogus_blok
        FOREIGN KEY (blok_no) REFERENCES BLOK(blok_no)
        ON DELETE CASCADE
);

-- 5. MAHKUM TABLOSU
CREATE TABLE MAHKUM (
    mahkum_tc CHAR(11) PRIMARY KEY,
    mahkum_ad VARCHAR2(50) NOT NULL,
    mahkum_soyad VARCHAR2(50) NOT NULL,
    dg_tarihi DATE,
    kogus_no VARCHAR2(10),
    giris_tarihi DATE DEFAULT SYSDATE NOT NULL, -- Otomatik kayıt tarihini atar
    cikis_tarihi DATE,

    CONSTRAINT fk_mahkum_kogus
        FOREIGN KEY (kogus_no) REFERENCES KOGUS(kogus_no)
        ON DELETE SET NULL
);

-- 6. SUC_KAYDI TABLOSU
CREATE TABLE SUC_KAYDI (
    dosya_no NUMBER PRIMARY KEY,
    suc_turu VARCHAR2(200) NOT NULL,
    ceza_suresi NUMBER,
    mahkum_tc CHAR(11),

    CONSTRAINT fk_suc_mahkum
        FOREIGN KEY (mahkum_tc) REFERENCES MAHKUM(mahkum_tc)
        ON DELETE CASCADE
);

-- 7. MEMUR_VARDIYA TABLOSU
CREATE TABLE MEMUR_VARDIYA (
    sicil_no NUMBER,
    vardiya_gunu VARCHAR2(15), -- 'Pazartesi' gibi gün ismi tutar
    vardiya_tipi VARCHAR2(20) NOT NULL,

    CONSTRAINT pk_memur_vardiya
        PRIMARY KEY (sicil_no, vardiya_gunu),

    CONSTRAINT fk_vardiya_memur
        FOREIGN KEY (sicil_no) REFERENCES MEMUR(sicil_no)
        ON DELETE CASCADE,

    -- Sadece geçerli günlerin girilmesini sağlayan kilit:
    CONSTRAINT chk_vardiya_gunu
        CHECK (vardiya_gunu IN ('Pazartesi', 'Sali', 'Carsamba', 'Persembe', 'Cuma', 'Cumartesi', 'Pazar')),

    CONSTRAINT chk_vardiya
        CHECK (vardiya_tipi IN ('Gunduz', 'Gece'))
);

-- 8. MEMUR_BLOK TABLOSU
CREATE TABLE MEMUR_BLOK (
    sicil_no NUMBER,
    blok_no VARCHAR2(10),

    CONSTRAINT pk_memur_blok
        PRIMARY KEY (sicil_no, blok_no),

    CONSTRAINT fk_mb_memur
        FOREIGN KEY (sicil_no) REFERENCES MEMUR(sicil_no)
        ON DELETE CASCADE,

    CONSTRAINT fk_mb_blok
        FOREIGN KEY (blok_no) REFERENCES BLOK(blok_no)
        ON DELETE CASCADE
);

-- 9. ZIYARETCI_TEL TABLOSU
CREATE TABLE ZIYARETCI_TEL (
    ziyaretci_tc CHAR(11),
    tel_no VARCHAR2(15),

    CONSTRAINT pk_ziyaretci_tel
        PRIMARY KEY (ziyaretci_tc, tel_no),

    CONSTRAINT fk_tel_ziyaretci
        FOREIGN KEY (ziyaretci_tc) REFERENCES ZIYARETCI(ziyaretci_tc)
        ON DELETE CASCADE
);

-- 10. ZIYARET TABLOSU
CREATE TABLE ZIYARET (
    mahkum_tc CHAR(11),
    ziyaretci_tc CHAR(11),
    sicil_no NUMBER,
    gorus_tarihi DATE DEFAULT SYSDATE, -- Görüş saatiyle birlikte otomatik kaydeder
    yakinlik_derecesi VARCHAR2(30),

    CONSTRAINT pk_ziyaret
        PRIMARY KEY (mahkum_tc, ziyaretci_tc, gorus_tarihi),

    CONSTRAINT fk_z_mahkum
        FOREIGN KEY (mahkum_tc) REFERENCES MAHKUM(mahkum_tc)
        ON DELETE CASCADE,

    CONSTRAINT fk_z_ziyaretci
        FOREIGN KEY (ziyaretci_tc) REFERENCES ZIYARETCI(ziyaretci_tc)
        ON DELETE CASCADE,

    CONSTRAINT fk_z_memur
        FOREIGN KEY (sicil_no) REFERENCES MEMUR(sicil_no)
        ON DELETE SET NULL
);