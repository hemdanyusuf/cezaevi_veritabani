-- BLOK
CREATE TABLE BLOK (
    blok_no VARCHAR2(10) PRIMARY KEY,
    blok_kapasite NUMBER
);

-- MEMUR
CREATE TABLE MEMUR (
    sicil_no NUMBER PRIMARY KEY,
    memur_ad VARCHAR2(50),
    memur_soyad VARCHAR2(50),
    unvan VARCHAR2(50)
);

-- ZIYARETCI
CREATE TABLE ZIYARETCI (
    ziyaretci_tc CHAR(11) PRIMARY KEY,
    z_ad VARCHAR2(50),
    z_soyad VARCHAR2(50)
);

-- KOGUS
CREATE TABLE KOGUS (
    kogus_no VARCHAR2(10) PRIMARY KEY,
    kogus_kapasite NUMBER,
    gorus_gunu DATE,
    blok_no VARCHAR2(10),

    CONSTRAINT fk_kogus_blok
        FOREIGN KEY (blok_no) REFERENCES BLOK(blok_no)
        ON DELETE CASCADE
);

-- MAHKUM
CREATE TABLE MAHKUM (
    mahkum_tc CHAR(11) PRIMARY KEY,
    mahkum_ad VARCHAR2(50),
    mahkum_soyad VARCHAR2(50),
    dg_tarihi DATE,
    kogus_no VARCHAR2(10),
    giris_tarihi DATE NOT NULL,
    cikis_tarihi DATE,

    CONSTRAINT fk_mahkum_kogus
        FOREIGN KEY (kogus_no) REFERENCES KOGUS(kogus_no)
        ON DELETE SET NULL
);

-- SUC_KAYDI
CREATE TABLE SUC_KAYDI (
    dosya_no NUMBER PRIMARY KEY,
    suc_turu VARCHAR2(100),
    ceza_suresi NUMBER,
    mahkum_tc CHAR(11),

    CONSTRAINT fk_suc_mahkum
        FOREIGN KEY (mahkum_tc) REFERENCES MAHKUM(mahkum_tc)
        ON DELETE CASCADE
);

-- MEMUR_VARDIYA
CREATE TABLE MEMUR_VARDIYA (
    sicil_no NUMBER,
    vardiya_gunu DATE,
    vardiya_tipi VARCHAR2(20),

    CONSTRAINT pk_memur_vardiya
        PRIMARY KEY (sicil_no, vardiya_gunu),

    CONSTRAINT fk_vardiya_memur
        FOREIGN KEY (sicil_no) REFERENCES MEMUR(sicil_no)
        ON DELETE CASCADE,

    CONSTRAINT chk_vardiya
        CHECK (vardiya_tipi IN ('Gunduz', 'Gece'))
);

-- MEMUR_BLOK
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

-- ZIYARETCI_TEL
CREATE TABLE ZIYARETCI_TEL (
    ziyaretci_tc CHAR(11),
    tel_no VARCHAR2(15),

    CONSTRAINT pk_ziyaretci_tel
        PRIMARY KEY (ziyaretci_tc, tel_no),

    CONSTRAINT fk_tel_ziyaretci
        FOREIGN KEY (ziyaretci_tc) REFERENCES ZIYARETCI(ziyaretci_tc)
        ON DELETE CASCADE
);

-- ZIYARET
CREATE TABLE ZIYARET (
    mahkum_tc CHAR(11),
    ziyaretci_tc CHAR(11),
    sicil_no NUMBER,
    gorus_tarihi DATE,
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
