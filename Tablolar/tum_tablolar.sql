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