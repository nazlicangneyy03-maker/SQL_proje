DROP TABLE IF EXISTS siparis_detay;
DROP TABLE IF EXISTS siparis;
DROP TABLE IF EXISTS ürün;
DROP TABLE IF EXISTS satici;
DROP TABLE IF EXISTS kategori;
DROP TABLE IF EXISTS müsteri;
GO

CREATE TABLE "müsteri"(
    "id" BIGINT NOT NULL,
    "ad" VARCHAR(50) NOT NULL,
    "soyad" VARCHAR(50) NOT NULL,
    "email" VARCHAR(100) NOT NULL,
    "þehir" VARCHAR(50) NOT NULL,
    "kayit_tarihi" DATE NOT NULL,
    PRIMARY KEY ("id")
);

CREATE TABLE "kategori"(
    "id" BIGINT NOT NULL,
    "ad" VARCHAR(200) NOT NULL,
    PRIMARY KEY ("id")
);

CREATE TABLE "satici"(
    "id" BIGINT NOT NULL,
    "ad" VARCHAR(100) NOT NULL,
    PRIMARY KEY ("id")
);

CREATE TABLE "ürün"(
    "id" BIGINT NOT NULL,
    "ad" VARCHAR(100) NOT NULL,
    "fiyat" DECIMAL(10, 2) NOT NULL,
    "stok" INT NOT NULL,
    "kategori_id" BIGINT NOT NULL,
    "satici_id" BIGINT NOT NULL,
    PRIMARY KEY ("id"),
    FOREIGN KEY ("kategori_id") REFERENCES "kategori"("id"),
    FOREIGN KEY ("satici_id") REFERENCES "satici"("id")
);

CREATE TABLE "siparis"(
    "id" BIGINT NOT NULL,
    "müsteri_id" BIGINT NOT NULL,
    "tarih" DATE NOT NULL,
    "toplam_tutar" DECIMAL(10, 2) NOT NULL,
    "odeme_türü" VARCHAR(100) NOT NULL,
    PRIMARY KEY ("id"),
    FOREIGN KEY ("müsteri_id") REFERENCES "müsteri"("id")
);

CREATE TABLE "siparis_detay"(
    "id" BIGINT NOT NULL,
    "siparis_id" BIGINT NOT NULL,   
    "urun_id" BIGINT NOT NULL,      
    "adet" INT NOT NULL,
    "fiyat" DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY ("id"),
    FOREIGN KEY ("siparis_id") REFERENCES "siparis"("id"),
    FOREIGN KEY ("urun_id") REFERENCES "ürün"("id")
);

INSERT INTO müsteri (id, ad, soyad, email, þehir, kayit_tarihi) VALUES
(1, 'Ahmet', 'Yýlmaz', 'ahmet.yilmaz@gmail.com', 'Ýstanbul', '2023-01-05'),
(2, 'Ayþe', 'Demir', 'ayse.demir@gmail.com', 'Ankara', '2023-01-08'),
(3, 'Mehmet', 'Kara', 'mehmet.kara@gmail.com', 'Ýzmir', '2023-01-12'),
(4, 'Zeynep', 'Çetin', 'zeynep.cetin@gmail.com', 'Bursa', '2023-01-15'),
(5, 'Ali', 'Þahin', 'ali.sahin@gmail.com', 'Antalya', '2023-01-18'),
(6, 'Elif', 'Koç', 'elif.koc@gmail.com', 'Ýstanbul', '2023-01-20'),
(7, 'Fatma', 'Aydýn', 'fatma.aydin@gmail.com', 'Ýzmir', '2023-01-23'),
(8, 'Mert', 'Güneþ', 'mert.gunes@gmail.com', 'Ankara', '2023-01-26'),
(9, 'Ece', 'Taþ', 'ece.tas@gmail.com', 'Ýstanbul', '2023-01-28'),
(10, 'Burak', 'Öztürk', 'burak.ozturk@gmail.com', 'Ýzmir', '2023-02-01'),
(11, 'Selin', 'Er', 'selin.er@gmail.com', 'Antalya', '2023-02-03'),
(12, 'Can', 'Aslan', 'can.aslan@gmail.com', 'Bursa', '2023-02-06'),
(13, 'Deniz', 'Yalçýn', 'deniz.yalcin@gmail.com', 'Ýzmir', '2023-02-09'),
(14, 'Melisa', 'Kurt', 'melisa.kurt@gmail.com', 'Ankara', '2023-02-12'),
(15, 'Emre', 'Eren', 'emre.eren@gmail.com', 'Ýstanbul', '2023-02-15'),
(16, 'Buse', 'Yýldýz', 'buse.yildiz@gmail.com', 'Ýzmir', '2023-02-18'),
(17, 'Baran', 'Akýn', 'baran.akin@gmail.com', 'Ankara', '2023-02-20'),
(18, 'Gizem', 'Toprak', 'gizem.toprak@gmail.com', 'Bursa', '2023-02-23'),
(19, 'Onur', 'Kaya', 'onur.kaya@gmail.com', 'Ýstanbul', '2023-02-26'),
(20, 'Selma', 'Bozkurt', 'selma.bozkurt@gmail.com', 'Antalya', '2023-03-01'),
(21, 'Hakan', 'Gül', 'hakan.gul@gmail.com', 'Ýstanbul', '2023-03-03'),
(22, 'Derya', 'Tuna', 'derya.tuna@gmail.com', 'Ankara', '2023-03-06'),
(23, 'Ýrem', 'Saðlam', 'irem.saglam@gmail.com', 'Ýzmir', '2023-03-09'),
(24, 'Sinem', 'Çelik', 'sinem.celik@gmail.com', 'Ýstanbul', '2023-03-12'),
(25, 'Taha', 'Uzun', 'taha.uzun@gmail.com', 'Bursa', '2023-03-15'),
(26, 'Ayhan', 'Ersoy', 'ayhan.ersoy@gmail.com', 'Ankara', '2023-03-18'),
(27, 'Nisa', 'Karaaslan', 'nisa.karaaslan@gmail.com', 'Ýstanbul', '2023-03-21'),
(28, 'Kaan', 'Boz', 'kaan.boz@gmail.com', 'Ýzmir', '2023-03-24'),
(29, 'Naz', 'Türkmen', 'naz.turkmen@gmail.com', 'Bursa', '2023-03-27'),
(30, 'Yusuf', 'Avcý', 'yusuf.avci@gmail.com', 'Antalya', '2023-03-30'),
(31, 'Zeliha', 'Efe', 'zeliha.efe@gmail.com', 'Ankara', '2023-04-02'),
(32, 'Serhat', 'Ay', 'serhat.ay@gmail.com', 'Ýstanbul', '2023-04-05'),
(33, 'Asya', 'Doðan', 'asya.dogan@gmail.com', 'Ýzmir', '2023-04-08'),
(34, 'Cem', 'Polat', 'cem.polat@gmail.com', 'Antalya', '2023-04-10'),
(35, 'Esra', 'Yaman', 'esra.yaman@gmail.com', 'Ýstanbul', '2023-04-13'),
(36, 'Volkan', 'Korkmaz', 'volkan.korkmaz@gmail.com', 'Ankara', '2023-04-15'),
(37, 'Tuðçe', 'Arslan', 'tugce.arslan@gmail.com', 'Ýzmir', '2023-04-18'),
(38, 'Mete', 'Þen', 'mete.sen@gmail.com', 'Bursa', '2023-04-20'),
(39, 'Ela', 'Demirtaþ', 'ela.demirtas@gmail.com', 'Ýstanbul', '2023-04-23'),
(40, 'Eren', 'Koþar', 'eren.kosar@gmail.com', 'Antalya', '2023-04-25'),
(41, 'Bahar', 'Kýraç', 'bahar.kirac@gmail.com', 'Ýzmir', '2023-04-28'),
(42, 'Deniz', 'Sönmez', 'deniz.sonmez@gmail.com', 'Ankara', '2023-05-01'),
(43, 'Selin', 'Iþýk', 'selin.isik@gmail.com', 'Bursa', '2023-05-04'),
(44, 'Okan', 'Güler', 'okan.guler@gmail.com', 'Ýstanbul', '2023-05-07'),
(45, 'Pelin', 'Öz', 'pelin.oz@gmail.com', 'Antalya', '2023-05-09'),
(46, 'Kerem', 'Erden', 'kerem.erden@gmail.com', 'Ýzmir', '2023-05-12'),
(47, 'Melike', 'Altun', 'melike.altun@gmail.com', 'Ankara', '2023-05-15'),
(48, 'Yiðit', 'Çakýr', 'yigit.cakir@gmail.com', 'Ýstanbul', '2023-05-18'),
(49, 'Elvan', 'Durmaz', 'elvan.durmaz@gmail.com', 'Ýzmir', '2023-05-21'),
(50, 'Arda', 'Özer', 'arda.ozer@gmail.com', 'Bursa', '2023-05-25');

INSERT INTO satici (id, ad) VALUES
(1, 'TrendyModa'),
(2, 'TechWorld'),
(3, 'ShoeStore'),
(4, 'BagHeaven'),
(5, 'HomeLine'),
(6, 'CosmoBeauty'),
(7, 'LuxWatch'),
(8, 'DailyWear'),
(9, 'StyleCorner'),
(10, 'ModernLife'),
(11, 'UrbanStyle'),
(12, 'SoftHome'),
(13, 'DreamShoes'),
(14, 'GoldenTime'),
(15, 'SilkySkin');


INSERT INTO kategori (id, ad) VALUES
(1, 'Giyim'),
(2, 'Saat ve Aksesuar'),
(3, 'Ayakkabý'),
(4, 'Çanta'),
(5, 'Ev ve Yaþam'),
(6, 'Ýç Giyim'),
(7, 'Kozmetik');

INSERT INTO ürün (id, ad, fiyat, stok, kategori_id, satici_id) VALUES
-- GÝYÝM (1)
(1, 'Tiþört', 250.00, 120, 1, 1),
(2, 'Kot Pantolon', 450.00, 80, 1, 8),
(3, 'Etek', 300.00, 60, 1, 9),
(4, 'Elbise', 600.00, 40, 1, 1),
(5, 'Sweatshirt', 400.00, 90, 1, 11),
(6, 'Mont', 1200.00, 25, 1, 10),
(7, 'Gömlek', 350.00, 70, 1, 8),
(8, 'Hýrka', 275.00, 50, 1, 11),
(9, 'Þort', 200.00, 60, 1, 9),
(10, 'Ceket', 900.00, 30, 1, 10),
(11, 'Takým Elbise', 1800.00, 15, 1, 8),
(12, 'Bluz', 320.00, 45, 1, 1),
(13, 'Kazak', 500.00, 35, 1, 11),
(14, 'Tayt', 220.00, 55, 1, 8),
(15, 'Yaðmurluk', 700.00, 20, 1, 10),

-- SAAT VE AKSESUAR (2)
(16, 'Klasik Kol Saati', 2500.00, 25, 2, 7),
(17, 'Spor Kol Saati', 1800.00, 30, 2, 14),
(18, 'Güneþ Gözlüðü', 900.00, 40, 2, 9),
(19, 'Küpe Seti', 350.00, 50, 2, 14),
(20, 'Bileklik', 400.00, 45, 2, 9),
(21, 'Kolye', 450.00, 40, 2, 14),
(22, 'Yüzük', 380.00, 50, 2, 14),
(23, 'Þapka', 275.00, 60, 2, 8),
(24, 'Cüzdan', 600.00, 40, 2, 9),
(25, 'Kemer', 300.00, 55, 2, 9),
(26, 'Atký', 200.00, 70, 2, 8),
(27, 'Eldiven', 250.00, 60, 2, 8),
(28, 'Broþ', 150.00, 45, 2, 14),
(29, 'Anahtarlýk', 120.00, 75, 2, 14),
(30, 'Gözlük Zinciri', 180.00, 50, 2, 9),

-- AYAKKABI (3)
(31, 'Spor Ayakkabý', 1200.00, 50, 3, 3),
(32, 'Bot', 1500.00, 40, 3, 13),
(33, 'Topuklu Ayakkabý', 900.00, 35, 3, 3),
(34, 'Babet', 500.00, 45, 3, 13),
(35, 'Terlik', 300.00, 60, 3, 3),
(36, 'Klasik Ayakkabý', 1100.00, 30, 3, 3),
(37, 'Sneaker', 1400.00, 35, 3, 3),
(38, 'Koþu Ayakkabýsý', 1350.00, 25, 3, 13),
(39, 'Sandalet', 400.00, 55, 3, 13),
(40, 'Ev Terliði', 250.00, 70, 3, 5),
(41, 'Loafer', 950.00, 30, 3, 3),
(42, 'Çizme', 1600.00, 20, 3, 13),
(43, 'Plaj Terliði', 220.00, 60, 3, 5),
(44, 'Outdoor Bot', 1700.00, 25, 3, 13),
(45, 'Spor Sneaker', 1300.00, 45, 3, 3),

-- ÇANTA (4)
(46, 'Omuz Çantasý', 700.00, 40, 4, 4),
(47, 'Sýrt Çantasý', 800.00, 35, 4, 4),
(48, 'El Çantasý', 650.00, 45, 4, 4),
(49, 'Bel Çantasý', 500.00, 50, 4, 9),
(50, 'Cüzdan', 400.00, 70, 4, 9),
(51, 'Laptop Çantasý', 900.00, 30, 4, 10),
(52, 'Postacý Çanta', 600.00, 55, 4, 4),
(53, 'Kumaþ Çanta', 250.00, 60, 4, 8),
(54, 'Küçük El Çantasý', 450.00, 50, 4, 4),
(55, 'Kanvas Çanta', 300.00, 65, 4, 8),
(56, 'Abiye Çanta', 1200.00, 20, 4, 9),
(57, 'Plaj Çantasý', 350.00, 75, 4, 8),
(58, 'Spor Çanta', 700.00, 40, 4, 3),
(59, 'Kadýn Cüzdan', 500.00, 50, 4, 9),
(60, 'Erkek Cüzdan', 550.00, 45, 4, 9),

-- EV VE YAÞAM (5)
(61, 'Kupa Bardak', 120.00, 150, 5, 5),
(62, 'Yastýk', 250.00, 90, 5, 12),
(63, 'Battaniye', 400.00, 70, 5, 12),
(64, 'Nevresim Takýmý', 850.00, 40, 5, 12),
(65, 'Tablo', 600.00, 30, 5, 5),
(66, 'Vazo', 300.00, 50, 5, 5),
(67, 'Lamba', 750.00, 35, 5, 10),
(68, 'Perde', 700.00, 40, 5, 12),
(69, 'Kilim', 950.00, 25, 5, 12),
(70, 'Mum', 180.00, 80, 5, 5),
(71, 'Dekoratif Ayna', 1100.00, 20, 5, 12),
(72, 'Saksý', 200.00, 60, 5, 5),
(73, 'Banyo Seti', 350.00, 50, 5, 12),
(74, 'Abajur', 600.00, 40, 5, 10),
(75, 'Halý', 1200.00, 15, 5, 12),

-- ÝÇ GÝYÝM (6)
(76, 'Pijama Takýmý', 450.00, 60, 6, 8),
(77, 'Atlet', 150.00, 100, 6, 8),
(78, 'Ýçlik', 200.00, 90, 6, 8),
(79, 'Boxer', 120.00, 120, 6, 8),
(80, 'Sütyen', 250.00, 70, 6, 8),
(81, 'Külot', 100.00, 150, 6, 8),
(82, 'Çorap', 80.00, 200, 6, 8),
(83, 'Termal Ýçlik', 300.00, 40, 6, 8),
(84, 'Gecelik', 400.00, 60, 6, 8),
(85, 'Sabahlýk', 500.00, 30, 6, 8),
(86, 'Erkek Atlet', 130.00, 90, 6, 8),
(87, 'Kadýn Atlet', 140.00, 100, 6, 8),
(88, 'Korse', 350.00, 50, 6, 8),
(89, 'Dizlik', 180.00, 70, 6, 8),
(90, 'Büstiyer', 280.00, 40, 6, 8),

-- KOZMETÝK (7)
(91, 'Fondöten', 450.00, 80, 7, 6),
(92, 'Ruj', 180.00, 120, 7, 6),
(93, 'Maskara', 200.00, 100, 7, 6),
(94, 'Allýk', 220.00, 90, 7, 6),
(95, 'Eyeliner', 190.00, 110, 7, 6),
(96, 'Far Paleti', 400.00, 60, 7, 6),
(97, 'Nemlendirici Krem', 350.00, 70, 7, 6),
(98, 'Yüz Temizleme Jeli', 300.00, 80, 7, 6),
(99, 'Þampuan', 180.00, 100, 7, 6),
(100, 'Saç Kremi', 160.00, 100, 7, 6),
(101, 'Parfüm', 650.00, 50, 7, 6),
(102, 'Vücut Losyonu', 280.00, 70, 7, 6),
(103, 'Deodorant', 220.00, 90, 7, 6),
(104, 'El Kremi', 150.00, 110, 7, 6),
(105, 'Makyaj Süngeri', 80.00, 150, 7, 6);

-- Önce sipariþ tablosunu temizleyelim
DELETE FROM siparis_detay;
DELETE FROM siparis;

-- 10 adet örnek sipariþ ekleyelim
INSERT INTO siparis (id, müsteri_id, tarih, toplam_tutar, odeme_türü) VALUES
(1, 1, '2023-05-01', 1450.00, 'Kredi Kartý'),
(2, 2, '2023-05-02', 750.00, 'Kapýda Ödeme'),
(3, 3, '2023-05-03', 450.00, 'Kredi Kartý'),
(4, 4, '2023-05-04', 1800.00, 'Kapýda Ödeme'),
(5, 5, '2023-05-05', 1200.00, 'Kredi Kartý'),
(6, 6, '2023-05-06', 900.00, 'Kapýda Ödeme'),
(7, 7, '2023-05-07', 1350.00, 'Kredi Kartý'),
(8, 8, '2023-05-08', 650.00, 'Kapýda Ödeme'),
(9, 9, '2023-05-09', 2000.00, 'Kredi Kartý'),
(10, 10, '2023-05-10', 700.00, 'Kapýda Ödeme');

-- Sipariþ detaylarý ekleyelim (ürün tablosundaki id’lere uygun)
INSERT INTO siparis_detay (id, siparis_id, urun_id, adet, fiyat) VALUES
(1, 1, 1, 20, 250.00),
(2, 1, 2, 10, 450.00),
(3, 2, 3, 19, 300.00),
(4, 2, 4, 18, 600.00),
(5, 3, 5, 29, 400.00),
(6, 4, 6, 18, 1200.00),
(7, 4, 7, 17, 350.00),
(8, 5, 8, 18, 275.00),
(9, 5, 9, 29, 200.00),
(10, 6, 10, 19, 900.00),
(11, 7, 11, 18, 1800.00),
(12, 8, 12, 28, 320.00),
(13, 9, 13, 17, 500.00),
(14, 9, 14, 16, 220.00),
(15, 10, 15, 10, 700.00);


UPDATE ürün
SET fiyat = fiyat * 0.90
WHERE kategori_id = 5;

UPDATE ürün
SET fiyat = fiyat * 0.90
WHERE kategori_id = 5
  AND ad NOT IN ('Kupa Bardak', 'Mum', 'Lamba', 'Tablo');

  SELECT ad, stok
FROM ürün
WHERE stok < 10;

-- SORGULAR

SELECT TOP 5
    m.id,
    m.ad,
    m.soyad,
    m. email,
    COUNT(s.id) AS toplam_siparis
FROM müsteri m
LEFT JOIN siparis s ON m.id = s.müsteri_id
GROUP BY m.id, m.ad, m.soyad, m.email
ORDER BY toplam_siparis DESC;

SELECT TOP 10
    u.ad AS urun,
    SUM(sd.adet) AS toplam_satis
FROM siparis_detay sd
JOIN ürün u ON sd.urun_id = u.id
GROUP BY u.ad
ORDER BY toplam_satis DESC;

SELECT TOP 10
    s.ad AS satici,
    SUM(sd.adet * sd.fiyat) AS toplam_ciro
FROM siparis_detay sd
JOIN ürün u ON sd.urun_id = u.id
JOIN satici s ON u.satici_id = s.id
GROUP BY s.ad
ORDER BY toplam_ciro DESC;

SELECT þehir, COUNT(*) AS musteri_sayisi
FROM müsteri
GROUP BY þehir
ORDER BY musteri_sayisi DESC;

SELECT k.ad AS kategori, SUM(sd.adet * sd.fiyat) AS toplam_satis
FROM siparis_detay sd
JOIN ürün u ON sd.urun_id = u.id
JOIN kategori k ON u.kategori_id = k.id
GROUP BY k.ad
ORDER BY toplam_satis DESC;

SELECT FORMAT(s.tarih, 'yyyy-MM') AS yil_ay, COUNT(*) AS siparis_sayisi
FROM siparis s
GROUP BY FORMAT(s.tarih, 'yyyy-MM')
ORDER BY yil_ay;

SELECT 
    s.id AS siparis_id,
    m.ad + ' ' + m.soyad AS musteri,
    u.ad AS urun,
    satici.ad AS satici,
    sd.adet,
    sd.fiyat
FROM siparis_detay sd
JOIN siparis s ON sd.siparis_id = s.id
JOIN müsteri m ON s.müsteri_id = m.id
JOIN ürün u ON sd.urun_id = u.id
JOIN satici ON u.satici_id = satici.id;

SELECT u.ad
FROM ürün u
LEFT JOIN siparis_detay sd ON u.id = sd.urun_id
WHERE sd.urun_id IS NULL;

SELECT m.ad + ' ' + m.soyad AS musteri
FROM müsteri m
LEFT JOIN siparis s ON m.id = s.müsteri_id
WHERE s.id IS NULL;


/*
Satýþ ve Ürün Yönetim Sistemi

1. ER Diyagramý: müsteri, kategori, satici, ürün, siparis, siparis_detay tablolarý ve iliþkileri tasarlandý.

2. Tablolar oluþturuldu ve PRIMARY/FOREIGN KEY kýsýtlamalarýyla veri bütünlüðü saðlandý.

3. Örnek veriler eklendi; sipariþler ve sipariþ detaylarý girildi.

4. Ürün fiyatlarý ve stoklar güncellendi.

5. Raporlama sorgularý hazýrlandý: 
   - En çok sipariþ veren müþteriler
   - En çok satýlan ürünler
   - Satýcý cirolarý
   - Þehir ve kategori bazlý toplamlar
   - Aylara göre sipariþ sayýsý
   - Hiç satýlmamýþ ürünler / sipariþ vermemiþ müþteriler

6. Sorunlar: FOREIGN KEY hatalarý ve TOP N sorgularýndaki yanlýþ sayýmlar ? veri ve ekleme sýrasý düzenlendi.
*/


