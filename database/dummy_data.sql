-- Dummy data for PostgreSQL
-- Account: 51 rows total (15 existing accounts + 36 generated accounts)
-- Category, recipe, recipe_category, recipe_ingredient: 50 rows each
-- Existing account picture bytes were omitted because the supplied hex data was truncated.

BEGIN;

INSERT INTO account (id, name, password, username, email, phone, bio, picture, role) VALUES
(4, 'Bernard Hocky', '$2a$10$nvw5GStg5fghbu5PoqUqHOZlBjAk3Ym0SZg1RzSb8bQ90eu7r0L9q', 'bernardhocky', 'bernardhocky@gmail.com', '08551153217', NULL, NULL, 'user'),
(5, 'Agape', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'agape', 'agape@gmail.com', '123', NULL, NULL, 'user'),
(2, 'James Buntaran', '$2a$10$WZLNYXS.8N2c2zwD3YoK3O6aXfMjNGIk2cbcIrj6pfkCD0ZVC.ElW', 'jamesbuntaran', 'james.buntaran@mail.com', '085512345678', 'Hai, gua buntaran!', NULL, 'user'),
(3, 'Mahendra Agape', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'mahendraagape', 'mahendra.agape@example.com', '081234567890', NULL, NULL, 'user'),
(1, 'Diviana Ilham', '$2a$10$r835fedKBD0oN4Zf2Zb9vuf9uum4YBGoqaxiNACnsVjzoaKbI1nOS', 'diviana', 'diviana.ilham@mail.com', '0812345678', 'Gue admin!', NULL, 'admin'),
(6, 'Husnul Hakim', '$2a$10$fDLUiz87AqvbOwq.NHhz4uKxblQPxy6Xm7Z9yYcaUovnroeN5RzEK', 'husnulhakim', 'husnulhakim@unpar.ac.id', '08123109481', NULL, NULL, 'user'),
(7, 'Lionov W.', '$2a$10$OStX3ue3YMfNGtL9IzfeAuxHjlxz/r2MQLbIPqiIiHDQLMyjB62/S', 'lionov', 'lionov@unpar.ac.id', '01391804810', NULL, NULL, 'user'),
(8, 'Mariskha Tri Adithia', '$2a$10$QFW6aQyEQNFIYroaVHdOBuzIsq8Mn6Rw9.bZdKm0zLdtu7e0Etye.', 'mariskha', 'mariskha@unpar.ac.id', '081930410', NULL, NULL, 'user'),
(9, 'Luciana Abednego', '$2a$10$3waHev0rA4p8DGD34fQqROv8.Pio.eVHFNgWeK3nBF0wPPK1nTp5q', 'luciana', 'luciana@unpar.ac.id', '0817249817491', NULL, NULL, 'user'),
(10, 'Keenan Adiwijaya Leman', '$2a$10$ibtMZHN7j5SPzzrhZFXyUuhsSWLqujS7pdj0UT7OeHFWiFBFRxvjy', 'keenan.leman', 'keenan.leman@unpar.ac.id', '081437149874', NULL, NULL, 'user'),
(11, 'Tri Basuki Joewono', '$2a$10$W5wrfB2jCt3TM6wuRygGIOrX06BNlwi9WEyYiX6MdwIV42S0FmrRy', 'tribas', 'tribas@unpar.ac.id', '0818357619834719', NULL, NULL, 'user'),
(12, 'Hengky Muljana', '$2a$10$3BDPiNuxe5FRel55xsTy/uNipM7I06DXG6jLVN1AWMEXKHbuqmmOa', 'warek.unpar', 'hengky@unpar.ac.id', '08318947194', NULL, NULL, 'user'),
(13, 'Kevin Natawijaya', '$2a$10$mO4dVpyJqKeNUxat4nGQDOFmf591NDIKbU2TyJeCYX5TXPBuHfmoC', 'kevin.natawijaya', 'kevin.natawijaya@unpar.ac.id', '08984179487', NULL, NULL, 'user'),
(14, 'Gugie Triadi', '$2a$10$U9phI5zfV/is/WbToi8zse8.BL1bLx1LqoxVeZQgltFFpqNZnAoQu', 'gugcihuaha', 'gugie@unpar.ac.id', '08317613419847', NULL, NULL, 'user'),
(15, 'Jonathan Hoseanna', '$2a$10$vwc.BrTdVvhc0BKLzpTPTu1cn9u4Yd4ksmciFnlfUoGFuC7z214Qu', 'jonathan.hoseanna', 'kaprodi_mat.fs@unpar.ac.id', '0835184719487', NULL, NULL, 'user'),
(16, 'Aditya Pratama', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'aditya.pratama', 'aditya.pratama@example.com', '083746317213', 'Pengguna aplikasi resep nomor 16.', NULL, 'user'),
(17, 'Nadia Wijaya', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'nadia.wijaya', 'nadia.wijaya@example.com', '089697354961', NULL, NULL, 'user'),
(18, 'Rafael Saputra', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'rafael.saputra', 'rafael.saputra@example.com', '082181241943', NULL, NULL, 'user'),
(19, 'Michelle Kusuma', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'michelle.kusuma', 'michelle.kusuma@example.com', '081958682846', 'Pengguna aplikasi resep nomor 19.', NULL, 'user'),
(20, 'Felix Halim', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'felix.halim', 'felix.halim@example.com', '084163119785', NULL, NULL, 'user'),
(21, 'Clara Permata', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'clara.permata', 'clara.permata@example.com', '089963334018', NULL, NULL, 'user'),
(22, 'Darren Gunawan', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'darren.gunawan', 'darren.gunawan@example.com', '082812140441', 'Pengguna aplikasi resep nomor 22.', NULL, 'user'),
(23, 'Salsa Santoso', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'salsa.santoso', 'salsa.santoso@example.com', '081127978094', NULL, NULL, 'user'),
(24, 'Jonathan Lesmana', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'jonathan.lesmana', 'jonathan.lesmana@example.com', '081939042955', NULL, NULL, 'admin'),
(25, 'Tania Putri', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'tania.putri', 'tania.putri@example.com', '089703905715', 'Pengguna aplikasi resep nomor 25.', NULL, 'user'),
(26, 'Kevin Mahendra', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'kevin.mahendra', 'kevin.mahendra@example.com', '087635473142', NULL, NULL, 'user'),
(27, 'Aurelia Tan', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'aurelia.tan', 'aurelia.tan@example.com', '086241752544', NULL, NULL, 'user'),
(28, 'Bima Setiawan', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'bima.setiawan', 'bima.setiawan@example.com', '087825844140', 'Pengguna aplikasi resep nomor 28.', NULL, 'user'),
(29, 'Cynthia Anggraini', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'cynthia.anggraini', 'cynthia.anggraini@example.com', '084460967357', NULL, NULL, 'user'),
(30, 'Daniel Hartono', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'daniel.hartono', 'daniel.hartono@example.com', '088293453178', NULL, NULL, 'user'),
(31, 'Putri Lestari', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'putri.lestari', 'putri.lestari@example.com', '086756332150', 'Pengguna aplikasi resep nomor 31.', NULL, 'user'),
(32, 'Ethan Pratama', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'ethan.pratama', 'ethan.pratama@example.com', '081667779376', NULL, NULL, 'user'),
(33, 'Maya Wijaya', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'maya.wijaya', 'maya.wijaya@example.com', '082445662585', NULL, NULL, 'user'),
(34, 'Farhan Saputra', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'farhan.saputra', 'farhan.saputra@example.com', '085693307665', 'Pengguna aplikasi resep nomor 34.', NULL, 'user'),
(35, 'Olivia Kusuma', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'olivia.kusuma', 'olivia.kusuma@example.com', '085710360983', NULL, NULL, 'user'),
(36, 'Reza Halim', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'reza.halim', 'reza.halim@example.com', '088934927891', NULL, NULL, 'user'),
(37, 'Nathalie Permata', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'nathalie.permata', 'nathalie.permata@example.com', '087887950851', 'Pengguna aplikasi resep nomor 37.', NULL, 'user'),
(38, 'Samuel Gunawan', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'samuel.gunawan', 'samuel.gunawan@example.com', '084466589567', NULL, NULL, 'user'),
(39, 'Jessica Santoso', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'jessica.santoso', 'jessica.santoso@example.com', '088429141456', NULL, NULL, 'user'),
(40, 'Rizky Lesmana', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'rizky.lesmana', 'rizky.lesmana@example.com', '083303082117', 'Pengguna aplikasi resep nomor 40.', NULL, 'user'),
(41, 'Amanda Putri', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'amanda.putri', 'amanda.putri@example.com', '082625792787', NULL, NULL, 'admin'),
(42, 'Bryan Mahendra', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'bryan.mahendra', 'bryan.mahendra@example.com', '087665963761', NULL, NULL, 'user'),
(43, 'Vania Tan', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'vania.tan', 'vania.tan@example.com', '088995970241', 'Pengguna aplikasi resep nomor 43.', NULL, 'user'),
(44, 'Andreas Setiawan', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'andreas.setiawan', 'andreas.setiawan@example.com', '083479708607', NULL, NULL, 'user'),
(45, 'Celine Anggraini', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'celine.anggraini', 'celine.anggraini@example.com', '084026113008', NULL, NULL, 'user'),
(46, 'Dimas Hartono', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'dimas.hartono', 'dimas.hartono@example.com', '089786748825', 'Pengguna aplikasi resep nomor 46.', NULL, 'user'),
(47, 'Grace Lestari', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'grace.lestari', 'grace.lestari@example.com', '085728765136', NULL, NULL, 'user'),
(48, 'Alvin Pratama', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'alvin.pratama', 'alvin.pratama@example.com', '086488854841', NULL, NULL, 'user'),
(49, 'Stephanie Wijaya', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'stephanie.wijaya', 'stephanie.wijaya@example.com', '082566942273', 'Pengguna aplikasi resep nomor 49.', NULL, 'user'),
(50, 'Fajar Saputra', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'fajar.saputra', 'fajar.saputra@example.com', '086884882440', NULL, NULL, 'user'),
(51, 'Intan Kusuma', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'intan.kusuma', 'intan.kusuma@example.com', '083783290795', NULL, NULL, 'user');

INSERT INTO category (id, name) VALUES
(1, 'Sarapan'),
(2, 'Makan Siang'),
(3, 'Makan Malam'),
(4, 'Camilan'),
(5, 'Dessert'),
(6, 'Minuman'),
(7, 'Masakan Indonesia'),
(8, 'Masakan Jepang'),
(9, 'Masakan Korea'),
(10, 'Masakan Italia'),
(11, 'Masakan Barat'),
(12, 'Masakan Chinese'),
(13, 'Vegetarian'),
(14, 'Vegan'),
(15, 'Seafood'),
(16, 'Ayam'),
(17, 'Daging Sapi'),
(18, 'Sayuran'),
(19, 'Sup'),
(20, 'Salad'),
(21, 'Pasta'),
(22, 'Nasi'),
(23, 'Mi'),
(24, 'Roti'),
(25, 'Kue'),
(26, 'Gorengan'),
(27, 'Pedas'),
(28, 'Rendah Kalori'),
(29, 'Tinggi Protein'),
(30, 'Makanan Anak'),
(31, 'Makanan Praktis'),
(32, 'Menu Diet'),
(33, 'Bebas Gluten'),
(34, 'Tanpa Susu'),
(35, 'Tradisional'),
(36, 'Modern'),
(37, 'Hidangan Berkuah'),
(38, 'Hidangan Panggang'),
(39, 'Hidangan Kukus'),
(40, 'Hidangan Tumis'),
(41, 'Sambal'),
(42, 'Lauk'),
(43, 'Pembuka'),
(44, 'Penutup'),
(45, 'Resep Rumahan'),
(46, 'Menu Hemat'),
(47, 'Menu Spesial'),
(48, 'Makanan Beku'),
(49, 'Olahan Telur'),
(50, 'Olahan Tahu');

INSERT INTO recipe (id, account_id, title, picture, description, instructions) VALUES
(1, 1, 'Nasi Goreng Kampung', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(2, 2, 'Ayam Teriyaki', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(3, 3, 'Soto Ayam', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(4, 4, 'Spaghetti Aglio e Olio', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(5, 5, 'Rendang Sapi', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(6, 6, 'Capcay Kuah', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(7, 7, 'Pancake Pisang', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(8, 8, 'Mie Goreng Jawa', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(9, 9, 'Sup Jagung', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(10, 10, 'Salad Sayur Segar', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(11, 11, 'Ikan Bakar Kecap', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(12, 12, 'Omelet Keju', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(13, 13, 'Sate Ayam', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(14, 14, 'Gado-Gado', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(15, 15, 'Chicken Katsu', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(16, 16, 'Bubur Ayam', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(17, 17, 'Tumis Kangkung', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(18, 18, 'Bakwan Sayur', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(19, 19, 'Pasta Carbonara', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(20, 20, 'Tom Yum', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(21, 21, 'Martabak Telur', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(22, 22, 'Perkedel Kentang', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(23, 23, 'Tahu Cabe Garam', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(24, 24, 'Sop Iga', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(25, 25, 'Roti Bakar Cokelat', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(26, 26, 'Udang Saus Padang', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(27, 27, 'Kari Ayam', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(28, 28, 'Nasi Uduk', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(29, 29, 'Pempek', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(30, 30, 'Es Teh Lemon', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(31, 31, 'Smoothie Mangga', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(32, 32, 'Puding Cokelat', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(33, 33, 'Brownies Kukus', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(34, 34, 'Klepon', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(35, 35, 'Kue Pisang', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(36, 36, 'Sushi Roll Sederhana', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(37, 37, 'Kimchi Fried Rice', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(38, 38, 'Beef Burger', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(39, 39, 'Cream Soup Jamur', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(40, 40, 'Tempe Mendoan', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(41, 41, 'Sayur Asem', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(42, 42, 'Rawon', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(43, 43, 'Lontong Sayur', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(44, 44, 'Sambal Matah', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(45, 45, 'Telur Balado', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(46, 46, 'Kentang Wedges', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(47, 47, 'Pizza Roti Tawar', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(48, 48, 'Tumis Buncis', NULL, 'Menu lezat untuk dinikmati bersama keluarga.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(49, 49, 'Sup Bakso', NULL, 'Hidangan rumahan yang mudah dibuat dan cocok disajikan kapan saja.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.'),
(50, 50, 'Kolak Pisang', NULL, 'Resep sederhana dengan bahan yang mudah ditemukan.', '1. Siapkan dan bersihkan semua bahan.
2. Potong bahan sesuai kebutuhan.
3. Panaskan minyak, lalu masak bumbu hingga harum.
4. Masukkan bahan utama dan masak hingga matang.
5. Koreksi rasa dan sajikan.');

INSERT INTO recipe_category (recipe_id, category_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25),
(26, 26),
(27, 27),
(28, 28),
(29, 29),
(30, 30),
(31, 31),
(32, 32),
(33, 33),
(34, 34),
(35, 35),
(36, 36),
(37, 37),
(38, 38),
(39, 39),
(40, 40),
(41, 41),
(42, 42),
(43, 43),
(44, 44),
(45, 45),
(46, 46),
(47, 47),
(48, 48),
(49, 49),
(50, 50);

INSERT INTO recipe_ingredient (recipe_id, name, quantity, unit, notes) VALUES
(1, 'Beras', 200.00, 'gram', 'Cuci hingga bersih'),
(1, 'Telur', 2.00, 'butir', 'Kocok lepas'),
(1, 'Bawang putih', 3.00, 'siung', 'Cincang halus'),
(1, 'Bawang merah', 4.00, 'siung', 'Iris tipis'),
(1, 'Cabai merah', 3.00, 'buah', 'Iris'),
(1, 'Kecap manis', 2.00, 'sdm', NULL),
(1, 'Daun bawang', 1.00, 'batang', 'Iris'),
(2, 'Garam', 1.00, 'sdt', NULL),
(2, 'Dada ayam', 250.00, 'gram', 'Potong dadu'),
(2, 'Kecap asin', 2.00, 'sdm', NULL),
(2, 'Saus teriyaki', 3.00, 'sdm', NULL),
(2, 'Bawang putih', 2.00, 'siung', 'Cincang'),
(2, 'Jahe', 1.00, 'cm', 'Parut'),
(2, 'Madu', 1.00, 'sdm', NULL),
(3, 'Minyak wijen', 1.00, 'sdt', NULL),
(3, 'Ayam', 300.00, 'gram', 'Potong kecil'),
(3, 'Serai', 2.00, 'batang', 'Memarkan'),
(3, 'Daun salam', 2.00, 'lembar', NULL),
(3, 'Daun jeruk', 3.00, 'lembar', 'Sobek'),
(3, 'Jahe', 2.00, 'cm', 'Memarkan'),
(3, 'Kunyit', 2.00, 'cm', 'Haluskan'),
(4, 'Bawang putih', 3.00, 'siung', 'Haluskan'),
(4, 'Bawang merah', 5.00, 'siung', 'Haluskan'),
(4, 'Spaghetti', 200.00, 'gram', 'Rebus hingga al dente'),
(4, 'Minyak zaitun', 3.00, 'sdm', NULL),
(4, 'Cabai kering', 1.00, 'sdt', 'Hancurkan'),
(4, 'Parsley', 2.00, 'sdm', 'Cincang'),
(5, 'Garam', 1.00, 'sdt', NULL),
(5, 'Keju parmesan', 30.00, 'gram', 'Parut'),
(5, 'Daging sapi', 500.00, 'gram', 'Potong kotak'),
(5, 'Santan', 400.00, 'ml', NULL),
(5, 'Serai', 2.00, 'batang', 'Memarkan'),
(5, 'Daun jeruk', 4.00, 'lembar', NULL),
(5, 'Lengkuas', 3.00, 'cm', 'Memarkan'),
(6, 'Cabai merah', 6.00, 'buah', 'Haluskan'),
(6, 'Bawang merah', 8.00, 'siung', 'Haluskan'),
(6, 'Bawang putih', 4.00, 'siung', 'Haluskan'),
(6, 'Wortel', 1.00, 'buah', 'Iris'),
(6, 'Kembang kol', 100.00, 'gram', 'Potong per kuntum'),
(6, 'Sawi hijau', 100.00, 'gram', 'Potong'),
(6, 'Jagung muda', 5.00, 'buah', 'Belah dua'),
(7, 'Bawang putih', 3.00, 'siung', 'Cincang'),
(7, 'Kaldu ayam', 500.00, 'ml', NULL),
(7, 'Saus tiram', 2.00, 'sdm', NULL),
(7, 'Pisang', 2.00, 'buah', 'Haluskan'),
(7, 'Tepung terigu', 150.00, 'gram', NULL),
(7, 'Telur', 1.00, 'butir', NULL),
(7, 'Susu cair', 120.00, 'ml', NULL),
(8, 'Gula pasir', 2.00, 'sdm', NULL),
(8, 'Baking powder', 1.00, 'sdt', NULL),
(8, 'Mentega', 2.00, 'sdm', 'Lelehkan'),
(8, 'Mi telur', 200.00, 'gram', 'Rebus setengah matang'),
(8, 'Ayam suwir', 100.00, 'gram', NULL),
(8, 'Kol', 100.00, 'gram', 'Iris'),
(8, 'Bawang putih', 3.00, 'siung', 'Haluskan'),
(9, 'Kecap manis', 3.00, 'sdm', NULL),
(9, 'Telur', 1.00, 'butir', NULL),
(9, 'Daun bawang', 1.00, 'batang', 'Iris'),
(9, 'Jagung manis', 2.00, 'buah', 'Pipil'),
(9, 'Susu cair', 200.00, 'ml', NULL),
(9, 'Kaldu ayam', 400.00, 'ml', NULL),
(10, 'Bawang bombai', 0.50, 'buah', 'Cincang'),
(10, 'Tepung maizena', 1.00, 'sdm', 'Larutkan'),
(10, 'Merica', 0.50, 'sdt', NULL),
(10, 'Selada', 100.00, 'gram', 'Cuci bersih'),
(10, 'Tomat', 2.00, 'buah', 'Potong'),
(10, 'Mentimun', 1.00, 'buah', 'Iris'),
(10, 'Wortel', 1.00, 'buah', 'Serut'),
(11, 'Jagung manis', 0.50, 'buah', 'Rebus dan pipil'),
(11, 'Minyak zaitun', 2.00, 'sdm', NULL),
(11, 'Air lemon', 1.00, 'sdm', NULL),
(11, 'Ikan nila', 2.00, 'ekor', 'Bersihkan'),
(11, 'Kecap manis', 3.00, 'sdm', NULL),
(11, 'Bawang putih', 3.00, 'siung', 'Haluskan'),
(11, 'Bawang merah', 4.00, 'siung', 'Haluskan'),
(12, 'Jeruk nipis', 1.00, 'buah', 'Ambil airnya'),
(12, 'Ketumbar', 1.00, 'sdt', 'Haluskan'),
(12, 'Garam', 1.00, 'sdt', NULL),
(12, 'Telur', 3.00, 'butir', NULL),
(12, 'Keju cheddar', 50.00, 'gram', 'Parut'),
(12, 'Susu cair', 2.00, 'sdm', NULL),
(12, 'Daun bawang', 1.00, 'batang', 'Iris'),
(13, 'Merica', 0.50, 'sdt', NULL),
(13, 'Mentega', 1.00, 'sdm', NULL),
(13, 'Daging ayam', 300.00, 'gram', 'Potong dadu'),
(13, 'Tusuk sate', 10.00, 'buah', NULL),
(13, 'Kecap manis', 4.00, 'sdm', NULL),
(13, 'Kacang tanah', 100.00, 'gram', 'Sangrai dan haluskan'),
(13, 'Bawang putih', 3.00, 'siung', 'Haluskan'),
(14, 'Jeruk limau', 2.00, 'buah', 'Ambil airnya'),
(14, 'Garam', 1.00, 'sdt', NULL),
(14, 'Kacang panjang', 100.00, 'gram', 'Potong'),
(14, 'Tauge', 100.00, 'gram', 'Seduh'),
(14, 'Kol', 100.00, 'gram', 'Iris'),
(14, 'Kentang', 2.00, 'buah', 'Rebus'),
(14, 'Tahu', 2.00, 'potong', 'Kukus'),
(15, 'Kacang tanah', 150.00, 'gram', 'Goreng dan haluskan'),
(15, 'Gula merah', 30.00, 'gram', 'Sisir'),
(15, 'Dada ayam', 250.00, 'gram', 'Pipihkan'),
(15, 'Tepung terigu', 100.00, 'gram', NULL),
(15, 'Tepung roti', 100.00, 'gram', NULL),
(15, 'Telur', 1.00, 'butir', 'Kocok'),
(15, 'Garam', 1.00, 'sdt', NULL),
(16, 'Merica', 0.50, 'sdt', NULL),
(16, 'Minyak goreng', 300.00, 'ml', NULL),
(16, 'Beras', 150.00, 'gram', 'Cuci bersih'),
(16, 'Ayam', 150.00, 'gram', 'Rebus dan suwir'),
(16, 'Kaldu ayam', 700.00, 'ml', NULL),
(16, 'Jahe', 2.00, 'cm', 'Memarkan'),
(16, 'Bawang putih', 2.00, 'siung', 'Geprek'),
(17, 'Daun bawang', 1.00, 'batang', 'Iris'),
(17, 'Kecap asin', 1.00, 'sdm', NULL),
(17, 'Kangkung', 1.00, 'ikat', 'Petik dan cuci'),
(17, 'Bawang putih', 3.00, 'siung', 'Iris'),
(17, 'Cabai merah', 3.00, 'buah', 'Iris'),
(17, 'Terasi', 1.00, 'sdt', 'Bakar'),
(17, 'Saus tiram', 1.00, 'sdm', NULL),
(18, 'Garam', 0.50, 'sdt', NULL),
(18, 'Minyak goreng', 2.00, 'sdm', NULL),
(18, 'Tepung terigu', 150.00, 'gram', NULL),
(18, 'Wortel', 1.00, 'buah', 'Serut'),
(18, 'Kol', 100.00, 'gram', 'Iris'),
(18, 'Daun bawang', 1.00, 'batang', 'Iris'),
(18, 'Telur', 1.00, 'butir', NULL),
(19, 'Air', 120.00, 'ml', NULL),
(19, 'Garam', 1.00, 'sdt', NULL),
(19, 'Fettuccine', 200.00, 'gram', 'Rebus'),
(19, 'Krim masak', 150.00, 'ml', NULL),
(19, 'Susu cair', 100.00, 'ml', NULL),
(19, 'Keju parmesan', 40.00, 'gram', 'Parut'),
(19, 'Kuning telur', 2.00, 'butir', NULL),
(20, 'Bawang putih', 2.00, 'siung', 'Cincang'),
(20, 'Lada hitam', 0.50, 'sdt', NULL),
(20, 'Udang', 200.00, 'gram', 'Kupas dan bersihkan'),
(20, 'Jamur', 100.00, 'gram', 'Iris'),
(20, 'Serai', 1.00, 'batang', 'Memarkan'),
(20, 'Daun jeruk', 3.00, 'lembar', NULL),
(20, 'Cabai rawit', 3.00, 'buah', 'Memarkan'),
(21, 'Air jeruk nipis', 2.00, 'sdm', NULL),
(21, 'Kaldu udang', 500.00, 'ml', NULL),
(21, 'Kulit lumpia', 10.00, 'lembar', NULL),
(21, 'Telur', 3.00, 'butir', NULL),
(21, 'Daun bawang', 2.00, 'batang', 'Iris'),
(21, 'Daging cincang', 100.00, 'gram', NULL),
(21, 'Bawang putih', 2.00, 'siung', 'Cincang'),
(22, 'Merica', 0.50, 'sdt', NULL),
(22, 'Minyak goreng', 300.00, 'ml', NULL),
(22, 'Kentang', 3.00, 'buah', 'Rebus dan haluskan'),
(22, 'Daging cincang', 100.00, 'gram', NULL),
(22, 'Telur', 1.00, 'butir', NULL),
(22, 'Bawang goreng', 2.00, 'sdm', NULL),
(22, 'Seledri', 1.00, 'batang', 'Iris'),
(23, 'Pala', 0.25, 'sdt', NULL),
(23, 'Garam', 1.00, 'sdt', NULL),
(23, 'Tahu putih', 300.00, 'gram', 'Potong kotak'),
(23, 'Bawang putih', 4.00, 'siung', 'Cincang'),
(23, 'Cabai rawit', 5.00, 'buah', 'Iris'),
(23, 'Tepung maizena', 3.00, 'sdm', NULL),
(23, 'Daun bawang', 1.00, 'batang', 'Iris'),
(24, 'Garam', 0.50, 'sdt', NULL),
(24, 'Minyak goreng', 250.00, 'ml', NULL),
(24, 'Iga sapi', 500.00, 'gram', 'Rebus hingga empuk'),
(24, 'Wortel', 1.00, 'buah', 'Potong'),
(24, 'Kentang', 2.00, 'buah', 'Potong'),
(24, 'Bawang putih', 3.00, 'siung', 'Haluskan'),
(24, 'Pala', 0.50, 'sdt', NULL),
(25, 'Daun bawang', 1.00, 'batang', 'Iris'),
(25, 'Air', 1.00, 'liter', NULL),
(25, 'Roti tawar', 4.00, 'lembar', NULL),
(25, 'Meses cokelat', 3.00, 'sdm', NULL),
(25, 'Keju cheddar', 40.00, 'gram', 'Parut'),
(25, 'Susu kental manis', 2.00, 'sdm', NULL),
(25, 'Margarin', 2.00, 'sdm', NULL),
(26, 'Pisang', 1.00, 'buah', 'Iris'),
(26, 'Selai cokelat', 2.00, 'sdm', NULL),
(26, 'Udang', 300.00, 'gram', 'Bersihkan'),
(26, 'Saus sambal', 3.00, 'sdm', NULL),
(26, 'Saus tomat', 2.00, 'sdm', NULL),
(26, 'Bawang bombai', 0.50, 'buah', 'Iris'),
(26, 'Bawang putih', 3.00, 'siung', 'Cincang'),
(27, 'Cabai merah', 4.00, 'buah', 'Haluskan'),
(27, 'Jahe', 1.00, 'cm', 'Memarkan'),
(27, 'Ayam', 300.00, 'gram', 'Potong'),
(27, 'Santan', 300.00, 'ml', NULL),
(27, 'Bumbu kari', 2.00, 'sdm', NULL),
(27, 'Kentang', 2.00, 'buah', 'Potong'),
(27, 'Wortel', 1.00, 'buah', 'Potong'),
(28, 'Bawang bombai', 0.50, 'buah', 'Iris'),
(28, 'Daun salam', 2.00, 'lembar', NULL),
(28, 'Beras', 250.00, 'gram', 'Cuci bersih'),
(28, 'Santan', 200.00, 'ml', NULL),
(28, 'Serai', 1.00, 'batang', 'Memarkan'),
(28, 'Jahe', 1.00, 'cm', 'Memarkan'),
(29, 'Garam', 1.00, 'sdt', NULL),
(29, 'Air', 300.00, 'ml', NULL),
(29, 'Ikan tenggiri', 250.00, 'gram', 'Haluskan'),
(29, 'Tepung sagu', 150.00, 'gram', NULL),
(29, 'Bawang putih', 2.00, 'siung', 'Haluskan'),
(29, 'Putih telur', 1.00, 'butir', NULL),
(30, 'Air es', 50.00, 'ml', NULL),
(30, 'Cuka', 2.00, 'sdm', NULL),
(30, 'Teh celup', 2.00, 'kantong', NULL),
(30, 'Air panas', 300.00, 'ml', NULL),
(30, 'Lemon', 0.50, 'buah', 'Iris'),
(30, 'Gula cair', 2.00, 'sdm', NULL),
(30, 'Es batu', 1.00, 'gelas', NULL),
(31, 'Daun mint', 4.00, 'lembar', NULL),
(31, 'Mangga', 1.00, 'buah', 'Potong'),
(31, 'Yogurt plain', 100.00, 'ml', NULL),
(31, 'Susu cair', 100.00, 'ml', NULL),
(31, 'Madu', 1.00, 'sdm', NULL),
(31, 'Es batu', 5.00, 'buah', NULL),
(31, 'Pisang', 1.00, 'buah', 'Potong'),
(32, 'Susu cair', 500.00, 'ml', NULL),
(32, 'Bubuk agar-agar', 1.00, 'bungkus', NULL),
(32, 'Gula pasir', 80.00, 'gram', NULL),
(32, 'Bubuk kakao', 2.00, 'sdm', NULL),
(32, 'Cokelat batang', 50.00, 'gram', 'Lelehkan'),
(32, 'Garam', 0.25, 'sdt', NULL),
(32, 'Tepung terigu', 150.00, 'gram', NULL),
(33, 'Bubuk kakao', 30.00, 'gram', NULL),
(33, 'Telur', 2.00, 'butir', NULL),
(33, 'Gula pasir', 120.00, 'gram', NULL),
(33, 'Minyak sayur', 80.00, 'ml', NULL),
(33, 'Susu cair', 100.00, 'ml', NULL),
(33, 'Baking powder', 1.00, 'sdt', NULL),
(33, 'Tepung ketan', 200.00, 'gram', NULL),
(34, 'Tepung beras', 50.00, 'gram', NULL),
(34, 'Gula merah', 100.00, 'gram', 'Potong kecil'),
(34, 'Kelapa parut', 100.00, 'gram', 'Kukus'),
(34, 'Pasta pandan', 1.00, 'sdt', NULL),
(34, 'Garam', 0.50, 'sdt', NULL),
(34, 'Pisang', 3.00, 'buah', 'Haluskan'),
(34, 'Tepung terigu', 180.00, 'gram', NULL),
(35, 'Telur', 2.00, 'butir', NULL),
(35, 'Gula pasir', 100.00, 'gram', NULL),
(35, 'Mentega', 80.00, 'gram', 'Lelehkan'),
(35, 'Susu cair', 50.00, 'ml', NULL),
(35, 'Baking powder', 1.00, 'sdt', NULL),
(35, 'Beras sushi', 200.00, 'gram', 'Masak dan bumbui cuka'),
(35, 'Nori', 2.00, 'lembar', NULL),
(36, 'Mentimun', 0.50, 'buah', 'Potong memanjang'),
(36, 'Wortel', 0.50, 'buah', 'Potong memanjang'),
(36, 'Crab stick', 4.00, 'batang', NULL),
(36, 'Mayones', 2.00, 'sdm', NULL),
(36, 'Cuka beras', 2.00, 'sdm', NULL),
(36, 'Nasi putih', 300.00, 'gram', 'Dinginkan'),
(36, 'Kimchi', 100.00, 'gram', 'Potong'),
(37, 'Telur', 1.00, 'butir', NULL),
(37, 'Daun bawang', 1.00, 'batang', 'Iris'),
(37, 'Minyak wijen', 1.00, 'sdm', NULL),
(37, 'Kecap asin', 1.00, 'sdm', NULL),
(37, 'Bawang putih', 2.00, 'siung', 'Cincang'),
(37, 'Roti burger', 2.00, 'buah', NULL),
(37, 'Daging sapi giling', 200.00, 'gram', NULL),
(38, 'Keju cheddar', 2.00, 'lembar', NULL),
(38, 'Selada', 2.00, 'lembar', NULL),
(38, 'Tomat', 1.00, 'buah', 'Iris'),
(38, 'Bawang bombai', 0.50, 'buah', 'Iris'),
(38, 'Mayones', 2.00, 'sdm', NULL),
(38, 'Jamur kancing', 200.00, 'gram', 'Iris'),
(38, 'Susu cair', 300.00, 'ml', NULL),
(39, 'Krim masak', 100.00, 'ml', NULL),
(39, 'Bawang bombai', 0.50, 'buah', 'Cincang'),
(39, 'Bawang putih', 2.00, 'siung', 'Cincang'),
(39, 'Tepung terigu', 2.00, 'sdm', NULL),
(39, 'Kaldu ayam', 300.00, 'ml', NULL),
(39, 'Tempe', 250.00, 'gram', 'Iris tipis'),
(40, 'Tepung beras', 2.00, 'sdm', NULL),
(40, 'Daun bawang', 1.00, 'batang', 'Iris'),
(40, 'Bawang putih', 2.00, 'siung', 'Haluskan'),
(40, 'Ketumbar', 1.00, 'sdt', 'Haluskan'),
(40, 'Air', 150.00, 'ml', NULL),
(40, 'Kacang tanah', 50.00, 'gram', NULL),
(40, 'Mel对', 1.00, 'buah', 'Potong'),
(41, 'Labu siam', 0.50, 'buah', 'Potong'),
(41, 'Kacang panjang', 5.00, 'batang', 'Potong'),
(41, 'Jagung', 1.00, 'buah', 'Potong'),
(41, 'Asam jawa', 1.00, 'sdm', NULL),
(41, 'Bumbu halus', 3.00, 'sdm', NULL),
(41, 'Daging sapi', 300.00, 'gram', 'Potong dadu'),
(41, 'Kluwek', 3.00, 'buah', 'Ambil isinya'),
(42, 'Serai', 1.00, 'batang', 'Memarkan'),
(42, 'Daun jeruk', 3.00, 'lembar', NULL),
(42, 'Bawang merah', 5.00, 'siung', 'Haluskan'),
(42, 'Bawang putih', 3.00, 'siung', 'Haluskan'),
(42, 'Kunyit', 2.00, 'cm', 'Haluskan'),
(42, 'Lontong', 2.00, 'buah', 'Potong'),
(42, 'Labu siam', 0.50, 'buah', 'Iris'),
(43, 'Santan', 300.00, 'ml', NULL),
(43, 'Kacang panjang', 5.00, 'batang', 'Potong'),
(43, 'Telur', 2.00, 'butir', 'Rebus'),
(43, 'Bawang merah', 5.00, 'siung', 'Haluskan'),
(43, 'Bawang putih', 3.00, 'siung', 'Haluskan'),
(43, 'Cabai rawit', 8.00, 'buah', 'Iris'),
(44, 'Serai', 2.00, 'batang', 'Ambil bagian putih dan iris'),
(44, 'Daun jeruk', 4.00, 'lembar', 'Iris halus'),
(44, 'Jeruk limau', 2.00, 'buah', 'Ambil airnya'),
(44, 'Minyak kelapa', 3.00, 'sdm', 'Panaskan'),
(44, 'Garam', 0.50, 'sdt', NULL),
(44, 'Telur', 5.00, 'butir', 'Rebus dan kupas'),
(44, 'Cabai merah', 6.00, 'buah', 'Haluskan'),
(45, 'Bawang merah', 5.00, 'siung', 'Haluskan'),
(45, 'Bawang putih', 3.00, 'siung', 'Haluskan'),
(45, 'Tomat', 1.00, 'buah', 'Haluskan'),
(45, 'Daun jeruk', 2.00, 'lembar', NULL),
(45, 'Garam', 1.00, 'sdt', NULL),
(45, 'Kentang', 500.00, 'gram', 'Potong wedges'),
(45, 'Tepung maizena', 2.00, 'sdm', NULL),
(46, 'Paprika bubuk', 1.00, 'sdt', NULL),
(46, 'Bawang putih bubuk', 1.00, 'sdt', NULL),
(46, 'Minyak zaitun', 2.00, 'sdm', NULL),
(46, 'Garam', 1.00, 'sdt', NULL),
(46, 'Oregano', 0.50, 'sdt', NULL),
(46, 'Roti tawar', 4.00, 'lembar', NULL),
(46, 'Saus tomat', 3.00, 'sdm', NULL),
(47, 'Sosis', 2.00, 'buah', 'Iris'),
(47, 'Keju mozzarella', 80.00, 'gram', 'Parut'),
(47, 'Paprika', 0.50, 'buah', 'Potong dadu'),
(47, 'Bawang bombai', 0.50, 'buah', 'Iris'),
(47, 'Oregano', 0.50, 'sdt', NULL),
(47, 'Buncis', 200.00, 'gram', 'Potong serong'),
(47, 'Wortel', 1.00, 'buah', 'Iris'),
(48, 'Bawang putih', 3.00, 'siung', 'Cincang'),
(48, 'Bawang bombai', 0.50, 'buah', 'Iris'),
(48, 'Saus tiram', 1.00, 'sdm', NULL),
(48, 'Kecap asin', 1.00, 'sdm', NULL),
(48, 'Minyak goreng', 2.00, 'sdm', NULL),
(48, 'Bakso sapi', 10.00, 'butir', 'Belah dua'),
(48, 'Wortel', 1.00, 'buah', 'Iris'),
(49, 'Kentang', 1.00, 'buah', 'Potong'),
(49, 'Bawang putih', 3.00, 'siung', 'Geprek'),
(49, 'Daun bawang', 1.00, 'batang', 'Iris'),
(49, 'Seledri', 1.00, 'batang', 'Iris'),
(49, 'Kaldu sapi', 700.00, 'ml', NULL),
(49, 'Pisang kepok', 3.00, 'buah', 'Potong'),
(49, 'Santan', 300.00, 'ml', NULL),
(50, 'Gula merah', 100.00, 'gram', 'Sisir'),
(50, 'Daun pandan', 1.00, 'lembar', 'Simpulkan'),
(50, 'Garam', 0.25, 'sdt', NULL),
(50, 'Air', 200.00, 'ml', NULL),
(50, 'Nangka', 100.00, 'gram', 'Potong'),
(4, 'Oregano', 0.50, 'sdt', NULL),
(9, 'Bawang bombai', 0.50, 'buah', 'Iris tipis'),
(28, 'Daun pandan', 1.00, 'lembar', 'Simpulkan'),
(29, 'Tepung terigu', 2.00, 'sdm', NULL),
(39, 'Merica', 0.50, 'sdt', NULL),
(43, 'Lengkuas', 2.00, 'cm', 'Memarkan'),
(50, 'Kayu manis', 1.00, 'batang', NULL),
(50, 'Cengkeh', 2.00, 'buah', NULL);

-- Keep SERIAL sequences aligned with explicitly inserted IDs.
SELECT setval(pg_get_serial_sequence('account', 'id'), (SELECT MAX(id) FROM account));
SELECT setval(pg_get_serial_sequence('category', 'id'), (SELECT MAX(id) FROM category));
SELECT setval(pg_get_serial_sequence('recipe', 'id'), (SELECT MAX(id) FROM recipe));

COMMIT;