-- ============================================================
-- MEMUR_VARDIYA INSERT (Haftanin Gunleri Ile Esnek Vardiya)
-- DIKKAT: vardiya_gunu sutununun VARCHAR2 oldugundan emin ol!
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

COMMIT;