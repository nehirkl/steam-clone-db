-- 1. ADIM: Tüm tabloları temizle ve ID sayaçlarını 1'e sıfırla
TRUNCATE ulkeler, kategoriler, yayincilar, kullanicilar, oyunlar, kutuphane, sepet, oyun_yorumlari, arkadasliklar, basarimlar RESTART IDENTITY;

-- 2. ADIM: Temel Tablolar (Referanslar)
INSERT INTO ulkeler (ulke_adi, para_birimi) VALUES 
('Türkiye', 'TL'), ('USA', 'USD'), ('Germany', 'EUR'), ('United Kingdom', 'GBP'), ('Japan', 'JPY'),
('Russia', 'RUB'), ('Brazil', 'BRL'), ('Canada', 'CAD'), ('France', 'EUR'), ('China', 'CNY');

INSERT INTO kategoriler (kategori_adi, aciklama) VALUES 
('Aksiyon', 'Hızlı refleksler gerektiren oyunlar.'), ('Strateji', 'Taktiksel zeka oyunları.'),
('RYO (RPG)', 'Rol yapma oyunları.'), ('Korku', 'Gerilim oyunları.'),
('Spor', 'Spor simülasyonları.'), ('Yarış', 'Hız oyunları.'),
('Macera', 'Keşif oyunları.'), ('Simülasyon', 'Hayat simülasyonları.'),
('Bağımsız (Indie)', 'Özgün yapımlar.'), ('FPS', 'Nişancılık oyunları.');

INSERT INTO yayincilar (yayinci_adi, websitesi, merkez_ofis) VALUES 
('Rockstar Games', 'rockstargames.com', 'New York'), ('Ubisoft', 'ubisoft.com', 'Paris'),
('Electronic Arts', 'ea.com', 'Redwood City'), ('Valve Corporation', 'valvesoftware.com', 'Bellevue'),
('CD Projekt Red', 'cdprojektred.com', 'Varşova'), ('Activision', 'activision.com', 'Santa Monica'),
('Bethesda', 'bethesda.net', 'Rockville'), ('Square Enix', 'square-enix.com', 'Tokyo'),
('Capcom', 'capcom.com', 'Osaka'), ('Epic Games', 'epicgames.com', 'Cary');

-- 3. ADIM: Ana Veri Tabloları (Artık ID'ler 1'den başlayacak)
INSERT INTO kullanicilar (kullanici_adi, email, sifre, cuzdan_bakiyesi, ulke_id) VALUES 
('Geralt_of_Rivia', 'witcher@mail.com', 'yen123', 550.00, 3),
('Arthur_Morgan', 'outlaw@mail.com', 'lumbago', 25.50, 2),
('Master_Chief', 'spartan117@mail.com', 'cortana', 0.00, 2),
('Lara_Croft', 'raider@mail.com', 'tomb123', 1200.00, 4),
('Kratos_Dad', 'boy@mail.com', 'axe44', 45.00, 1),
('Ellie_Williams', 'lastofus@mail.com', 'joel', 10.00, 2),
('Agent_47', 'hitman@mail.com', 'silent', 47.47, 3),
('Ezio_Auditore', 'assassin@mail.com', 'rome', 300.00, 9),
('Commander_Shepard', 'n7@mail.com', 'normandy', 85.00, 2),
('Trevor_Philips', 'psycho@mail.com', 'chaos', 0.00, 2);

INSERT INTO oyunlar (oyun_adi, fiyat, cikis_tarihi, kategori_id, yayinci_id) VALUES 
('The Witcher 3', 249.99, '2015-05-19', 3, 5),
('Red Dead Redemption 2', 1150.00, '2018-10-26', 1, 1),
('Halo Infinite', 0.00, '2021-12-08', 10, 4),
('Tomb Raider', 180.00, '2013-03-05', 7, 8),
('God of War', 899.00, '2018-04-20', 1, 10),
('The Last of Us Part I', 1099.00, '2022-09-02', 4, 6),
('Hitman 3', 450.00, '2021-01-20', 1, 8),
('Assassin''s Creed Mirage', 850.00, '2023-10-05', 7, 2),
('Mass Effect Edition', 550.00, '2021-05-14', 3, 3),
('GTA V', 500.00, '2013-09-17', 1, 1);

-- 4. ADIM: İlişki Tabloları (Artık hepsi 1-10 arası ID'leri görecek)
INSERT INTO kutuphane (kullanici_id, oyun_id, oynama_suresi) VALUES 
(1, 1, 120.5), (2, 2, 85.0), (3, 3, 300.2), (4, 4, 45.5), (5, 5, 150.0), 
(6, 6, 20.0), (7, 7, 65.0), (8, 8, 90.0), (9, 9, 110.0), (10, 10, 500.0);

INSERT INTO oyun_yorumlari (kullanici_id, oyun_id, yorum_metni, puan) VALUES 
(1, 1, 'Efsane bir hikaye.', 5), (2, 2, 'At sürmek çok gerçekçi.', 5), (5, 5, 'Boy!', 5);