BEGIN;

-- category
INSERT INTO category (id, name) VALUES
    (1, 'Sarapan'),
    (2, 'Hidangan Utama'),
    (3, 'Sup dan Berkuah'),
    (4, 'Camilan'),
    (5, 'Kue dan Dessert'),
    (6, 'Minuman'),
    (7, 'Vegetarian'),
    (8, 'Seafood'),
    (9, 'Olahan Ayam dan Daging'),
    (10, 'Masakan Nusantara');

-- account
INSERT INTO account (id, name, password, username, email, phone, bio, picture, role) VALUES
    (1, 'Diviana Ilham', '$2a$10$r835fedKBD0oN4Zf2Zb9vuf9uum4YBGoqaxiNACnsVjzoaKbI1nOS', 'diviana', 'diviana.ilham@mail.com', '0812345678', 'Gue admin!', NULL, 'admin'),
    (2, 'James Buntaran', '$2a$10$WZLNYXS.8N2c2zwD3YoK3O6aXfMjNGIk2cbcIrj6pfkCD0ZVC.ElW', 'jamesbuntaran', 'james.buntaran@mail.com', '085512345678', 'Hai, gua buntaran!', NULL, 'user'),
    (3, 'Mahendra Agape', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'mahendraagape', 'mahendra.agape@example.com', '081234567890', NULL, NULL, 'user'),
    (4, 'Bernard Hocky', '$2a$10$nvw5GStg5fghbu5PoqUqHOZlBjAk3Ym0SZg1RzSb8bQ90eu7r0L9q', 'bernardhocky', 'bernardhocky@gmail.com', '08551153217', NULL, NULL, 'user'),
    (5, 'Agape', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'agape', 'agape@gmail.com', '123', NULL, NULL, 'user'),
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
    (16, 'Siti Rahmawati', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'sitirahma', 'siti.rahmawati@mail.com', '081322110001', 'Suka masak masakan rumahan.', NULL, 'user'),
    (17, 'Budi Santoso', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'budisantoso', 'budi.santoso@mail.com', '081322110002', NULL, NULL, 'user'),
    (18, 'Ayu Lestari', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'ayulestari', 'ayu.lestari@mail.com', '081322110003', 'Pecinta sarapan sehat.', NULL, 'user'),
    (19, 'Rizky Pratama', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'rizkypratama', 'rizky.pratama@mail.com', '081322110004', NULL, NULL, 'user'),
    (20, 'Dewi Anggraini', '$2a$10$mf.pikVOOiXfEMY/ccGhwO9I0WhG6jQu21TBZLqADwxBTgPHC2Kky', 'dewianggraini', 'dewi.anggraini@mail.com', '081322110005', NULL, NULL, 'user');

-- recipe
INSERT INTO recipe (id, account_id, title, picture, description, instructions) VALUES
    (1, 1, 'Nasi Goreng Kampung', NULL, 'Nasi goreng sederhana berbumbu bawang, cabai, dan terasi bakar.', '1. Haluskan bawang merah, bawang putih, cabai, dan terasi.
2. Panaskan minyak, tumis bumbu halus hingga harum.
3. Geser bumbu, buat orak-arik telur di sisi wajan.
4. Masukkan nasi, kecap manis, dan garam, aduk hingga rata dan panas.
5. Taburkan daun bawang, angkat, lalu sajikan.'),
    (2, 1, 'Soto Ayam Lamongan', NULL, 'Soto ayam berkuah kuning bening dengan soun, telur, dan seledri.', '1. Rebus ayam dengan air hingga empuk, angkat, lalu suwir.
2. Haluskan bawang merah, bawang putih, kunyit, jahe, dan kemiri, lalu tumis hingga harum.
3. Masukkan tumisan, serai, daun jeruk, dan daun salam ke dalam kaldu, masak 20 menit, beri garam.
4. Tata soun, suwiran ayam, telur, dan seledri di mangkuk, lalu siram kuah panas.
5. Sajikan dengan perasan jeruk nipis.'),
    (3, 1, 'Es Teh Lemon Madu', NULL, 'Teh dingin segar dengan irisan lemon dan madu.', '1. Seduh teh celup dengan air panas selama 5 menit, lalu angkat kantong tehnya.
2. Larutkan madu ke dalam teh selagi hangat.
3. Dinginkan sebentar, lalu tuang ke gelas berisi es batu.
4. Tambahkan irisan lemon dan daun mint.'),
    (4, 1, 'Pisang Goreng Crispy', NULL, 'Pisang goreng bertepung renyah dengan rasa manis alami.', '1. Campur terigu, maizena, tepung beras, gula, dan garam.
2. Tuang air dingin sedikit demi sedikit hingga adonan agak kental.
3. Celupkan pisang ke adonan hingga terlapisi.
4. Goreng dalam minyak panas hingga keemasan dan renyah, lalu tiriskan.'),
    (5, 1, 'Tumis Kangkung Terasi', NULL, 'Tumis kangkung pedas gurih dengan bumbu terasi.', '1. Panaskan minyak, tumis bawang putih, cabai, dan terasi hingga harum.
2. Masukkan kangkung, aduk cepat dengan api besar.
3. Tambahkan saus tiram, garam, dan gula.
4. Masak sekitar 2 menit hingga layu tetapi tetap hijau, lalu angkat.'),
    (6, 2, 'Ayam Goreng Kremes', NULL, 'Ayam goreng berbumbu kuning dengan taburan kremes renyah.', '1. Haluskan bawang putih, ketumbar, kunyit, dan garam.
2. Ungkep ayam bersama bumbu, serai, daun salam, dan air hingga air menyusut.
3. Campur sisa air ungkepan dengan tepung beras dan terigu hingga menjadi adonan cair.
4. Goreng ayam hingga kecokelatan, lalu tuang adonan tipis-tipis ke minyak hingga menjadi kremes.
5. Angkat ayam dan kremes, tiriskan, lalu sajikan.'),
    (7, 2, 'Mie Goreng Jawa', NULL, 'Mie goreng manis gurih dengan ayam suwir dan sawi.', '1. Haluskan bawang merah, bawang putih, dan cabai rawit.
2. Tumis bumbu halus hingga harum, masukkan telur dan orak-arik.
3. Tambahkan ayam suwir dan sawi, aduk sebentar.
4. Masukkan mie, kecap manis, merica, dan garam, aduk hingga meresap.
5. Angkat dan sajikan hangat.'),
    (8, 2, 'Es Kopi Susu Gula Aren', NULL, 'Kopi susu dingin dengan pemanis gula aren cair.', '1. Tuang gula aren cair ke dalam gelas.
2. Isi gelas dengan es batu dan tuang susu.
3. Tuang kopi perlahan di atas susu.
4. Aduk sebelum diminum.'),
    (9, 2, 'Bakwan Sayur', NULL, 'Gorengan sayur renyah dari kol, wortel, dan tauge.', '1. Campur terigu, tepung beras, bawang putih, garam, dan merica.
2. Tuang air, aduk hingga adonan kental.
3. Masukkan kol, wortel, tauge, dan daun bawang, aduk rata.
4. Goreng sesendok adonan dalam minyak panas hingga keemasan, lalu tiriskan.'),
    (10, 3, 'Bubur Ayam', NULL, 'Bubur nasi lembut dengan suwiran ayam, cakwe, dan kerupuk.', '1. Cuci beras, masak dengan air, daun salam, dan garam sambil sesekali diaduk hingga menjadi bubur.
2. Rebus dada ayam hingga matang, lalu suwir halus.
3. Tuang bubur ke mangkuk, tambahkan suwiran ayam.
4. Taburi bawang goreng dan seledri, tambahkan kecap asin, cakwe, dan kerupuk.'),
    (11, 3, 'Sate Ayam Madu', NULL, 'Sate ayam bumbu kecap madu yang dibakar hingga harum.', '1. Haluskan bawang putih dan bawang merah, campur dengan kecap, madu, ketumbar, garam, dan minyak.
2. Rendam ayam dalam bumbu minimal 1 jam.
3. Tusuk ayam pada tusuk sate.
4. Bakar sambil sesekali dioles sisa bumbu hingga matang dan sedikit gosong.'),
    (12, 3, 'Brownies Kukus Cokelat', NULL, 'Brownies kukus lembut dengan rasa cokelat pekat.', '1. Lelehkan cokelat dan mentega dengan cara tim, lalu dinginkan.
2. Kocok telur dan gula hingga mengembang dan pucat.
3. Masukkan campuran cokelat, lalu ayak terigu, cokelat bubuk, baking powder, dan garam, aduk rata.
4. Tuang ke loyang beralas kertas roti, kukus 30 menit.
5. Dinginkan sebelum dipotong.'),
    (13, 3, 'Gado-gado Betawi', NULL, 'Sayuran rebus dengan bumbu kacang tanah yang gurih manis.', '1. Rebus bayam, kol, dan tauge sebentar, lalu tiriskan.
2. Haluskan kacang goreng, bawang putih, cabai rawit, gula merah, dan garam.
3. Campurkan bumbu dengan air asam jawa dan air hingga kental.
4. Tata sayuran, kentang, tahu, tempe, dan telur di piring, lalu siram dengan bumbu kacang.'),
    (14, 4, 'Spaghetti Aglio e Olio', NULL, 'Pasta sederhana dengan bawang putih, minyak zaitun, dan cabai.', '1. Rebus spaghetti dalam air bergaram hingga al dente, sisakan sedikit air rebusan.
2. Panaskan minyak zaitun, tumis bawang putih dengan api kecil hingga keemasan.
3. Tambahkan cabai flakes dan sedikit air rebusan.
4. Masukkan spaghetti, aduk hingga terlapisi, lalu taburi peterseli.'),
    (15, 4, 'Chicken Teriyaki Rice Bowl', NULL, 'Nasi dengan ayam saus teriyaki dan brokoli kukus.', '1. Campur kecap asin, mirin, gula, jahe, dan bawang putih menjadi saus.
2. Panggang ayam dengan minyak hingga kedua sisi cokelat.
3. Tuang saus, masak hingga mengental dan melapisi ayam.
4. Potong ayam, sajikan di atas nasi bersama brokoli, taburi wijen.'),
    (16, 4, 'Smoothie Mangga Pisang', NULL, 'Smoothie segar dari mangga, pisang, dan yogurt.', '1. Kupas dan potong mangga serta pisang.
2. Masukkan semua bahan ke blender.
3. Blender hingga halus, lalu tuang ke gelas.'),
    (17, 4, 'Pancake Pisang', NULL, 'Pancake empuk dengan potongan pisang dan madu.', '1. Campur terigu, gula, baking powder, dan garam.
2. Kocok telur dengan susu dan mentega leleh, lalu tuang ke bahan kering, aduk sebentar.
3. Tuang adonan ke wajan antilengket, tambahkan irisan pisang.
4. Balik saat muncul gelembung, masak hingga keemasan, lalu siram madu.'),
    (18, 5, 'Rawon Daging Sapi', NULL, 'Sup daging sapi hitam dari kluwek khas Jawa Timur.', '1. Rebus daging hingga empuk, potong dadu, saring kaldunya.
2. Haluskan kluwek, bawang merah, bawang putih, kunyit, ketumbar, dan kemiri, lalu tumis hingga harum.
3. Masukkan tumisan, lengkuas, serai, dan daun jeruk ke kaldu bersama daging, masak 30 menit, beri garam.
4. Sajikan dengan tauge dan telur asin.'),
    (19, 5, 'Pepes Ikan Mas', NULL, 'Ikan mas dibungkus daun pisang dengan bumbu kemangi.', '1. Bersihkan ikan, lumuri air jeruk nipis dan garam.
2. Haluskan bawang merah, bawang putih, cabai, kemiri, dan kunyit.
3. Lumuri ikan dengan bumbu, letakkan di daun pisang bersama kemangi, tomat, dan serai.
4. Bungkus rapat dan sematkan, lalu kukus 40 menit.
5. Bakar sebentar di atas teflon agar harum.'),
    (20, 5, 'Es Cendol', NULL, 'Minuman cendol dengan santan dan gula merah cair.', '1. Campur hunkwe, tepung beras, air pandan, dan sedikit garam, masak sambil diaduk hingga kental.
2. Cetak adonan ke saringan berlubang di atas air es hingga membentuk cendol.
3. Didihkan gula merah dengan air hingga larut, saring.
4. Rebus santan dengan sedikit garam, dinginkan.
5. Susun cendol, es serut, santan, dan gula merah di gelas.'),
    (21, 5, 'Tempe Mendoan', NULL, 'Tempe tipis bertepung berbumbu daun bawang, digoreng setengah matang.', '1. Campur terigu, tepung beras, bawang putih, ketumbar, kunyit, garam, dan daun bawang.
2. Tuang air hingga adonan agak encer.
3. Celupkan tempe ke adonan.
4. Goreng sebentar hingga setengah matang dan tepung belum terlalu kering.'),
    (22, 6, 'Nasi Uduk', NULL, 'Nasi gurih santan dengan bawang goreng.', '1. Cuci beras dan tiriskan.
2. Campur beras, santan, air, serai, daun salam, daun jeruk, dan garam dalam panci.
3. Masak sambil diaduk hingga santan terserap, lalu kukus 25 menit.
4. Sajikan dengan taburan bawang goreng.'),
    (23, 6, 'Ikan Bakar Bumbu Kecap', NULL, 'Ikan nila bakar dengan olesan kecap bawang.', '1. Lumuri ikan dengan perasan jeruk nipis dan garam, diamkan 15 menit.
2. Haluskan bawang putih, bawang merah, dan cabai, tumis dengan minyak, lalu campur dengan kecap.
3. Bakar ikan sambil dioles bumbu hingga matang dan harum.'),
    (24, 6, 'Es Campur', NULL, 'Es serut dengan alpukat, cincau, nangka, dan susu.', '1. Siapkan alpukat, kelapa muda, nangka, dan cincau di dalam mangkuk.
2. Tambahkan es serut.
3. Siram dengan sirup dan susu kental manis.'),
    (25, 6, 'Perkedel Kentang', NULL, 'Perkedel kentang goreng dengan aroma pala dan seledri.', '1. Campur kentang halus dengan bawang putih, bawang goreng, seledri, pala, garam, dan merica.
2. Bentuk bulat pipih.
3. Kocok telur, celupkan perkedel ke telur.
4. Goreng hingga keemasan, tiriskan.'),
    (26, 7, 'Capcay Kuah', NULL, 'Tumis aneka sayur berkuah dengan bumbu bawang putih.', '1. Tumis bawang putih dengan minyak hingga harum.
2. Masukkan wortel, kembang kol, dan brokoli, tumis sebentar.
3. Tuang air, kecap asin, dan garam, masak hingga mendidih.
4. Masukkan sawi putih dan jamur, lalu kentalkan dengan larutan maizena.'),
    (27, 7, 'Ayam Kecap Bawang Bombay', NULL, 'Ayam masak kecap manis dengan bawang bombay.', '1. Tumis bawang putih dan bawang bombay hingga layu.
2. Masukkan ayam, aduk hingga berubah warna.
3. Tambahkan kecap manis, saus tiram, merica, garam, dan air.
4. Masak dengan api kecil hingga ayam empuk dan bumbu meresap.'),
    (28, 7, 'Udang Saus Padang', NULL, 'Udang dengan saus pedas manis ala rumah makan Padang.', '1. Haluskan bawang putih, cabai keriting, cabai rawit, dan jahe, lalu tumis bersama bawang bombay.
2. Tuang saus tomat, saus tiram, gula, garam, dan air.
3. Masukkan udang, masak hingga berubah warna merah.
4. Kentalkan dengan larutan maizena, lalu angkat.'),
    (29, 7, 'Onde-onde', NULL, 'Bola ketan isi kacang hijau berbalut wijen.', '1. Campur kacang hijau halus dengan gula, bentuk bulat kecil sebagai isian.
2. Campur tepung ketan, kentang, garam, dan air hingga kalis.
3. Pipihkan adonan, isi dengan kacang hijau, bulatkan.
4. Gulingkan pada wijen dan goreng dengan api sedang hingga mengembang keemasan.'),
    (30, 8, 'Omelet Sayur Keju', NULL, 'Omelet telur dengan tomat, bawang bombay, dan keju.', '1. Kocok telur dengan susu, garam, dan merica.
2. Lelehkan mentega, tumis bawang bombay dan tomat sebentar.
3. Tuang telur, masak dengan api kecil.
4. Taburkan keju dan daun bawang, lipat dua, lalu angkat.'),
    (31, 8, 'Gulai Ayam', NULL, 'Gulai ayam berkuah santan kuning dengan rempah.', '1. Haluskan bawang merah, bawang putih, cabai, kunyit, jahe, dan ketumbar.
2. Tumis bumbu halus bersama lengkuas, serai, daun salam, dan daun jeruk.
3. Masukkan ayam, aduk hingga berubah warna.
4. Tuang santan, beri garam, masak dengan api kecil hingga ayam empuk dan kuah mengental.'),
    (32, 8, 'Klepon', NULL, 'Bola ketan hijau berisi gula merah dengan parutan kelapa.', '1. Campur tepung ketan dengan air pandan hingga adonan dapat dibentuk.
2. Ambil adonan, isi dengan gula merah, bulatkan.
3. Rebus dalam air mendidih hingga mengapung.
4. Angkat, tiriskan, lalu gulingkan pada kelapa parut.'),
    (33, 8, 'Wedang Jahe', NULL, 'Minuman jahe hangat dengan serai dan kayu manis.', '1. Didihkan air bersama jahe, serai, kayu manis, dan cengkeh.
2. Masak dengan api kecil 10 menit.
3. Masukkan gula merah hingga larut.
4. Saring, lalu sajikan hangat.'),
    (34, 9, 'Tahu Isi Sayuran', NULL, 'Tahu goreng berisi sayuran tumis yang renyah.', '1. Tumis bawang putih, wortel, kol, dan tauge dengan sedikit minyak, beri garam dan merica.
2. Isi tahu dengan tumisan sayur.
3. Campur terigu dengan air sebagai pelapis, celupkan tahu.
4. Goreng hingga keemasan.'),
    (35, 9, 'Bakso Sapi Kuah', NULL, 'Bakso sapi kenyal dalam kuah kaldu bening dengan mie dan sawi.', '1. Haluskan daging, es batu, bawang putih, garam, dan merica dengan food processor.
2. Campur adonan dengan tapioka, bentuk bola-bola.
3. Rebus bola hingga mengapung, angkat.
4. Didihkan kaldu, masukkan bakso, sawi, dan mie.
5. Sajikan dengan bawang goreng dan seledri.'),
    (36, 9, 'Puding Cokelat Susu', NULL, 'Puding cokelat lembut dari agar-agar dan susu.', '1. Campur agar-agar, cokelat bubuk, gula, dan garam dalam panci.
2. Tuang susu dan air, aduk hingga rata.
3. Masak sambil diaduk hingga mendidih.
4. Tuang ke cetakan dan dinginkan hingga set.'),
    (37, 9, 'Cumi Goreng Tepung', NULL, 'Cumi renyah berbalut tepung berbumbu.', '1. Lumuri cumi dengan air jeruk nipis, garam, dan merica, diamkan 10 menit.
2. Campur terigu, maizena, dan bawang putih bubuk.
3. Celupkan cumi ke telur kocok, lalu gulingkan pada campuran tepung.
4. Goreng sebentar hingga keemasan agar tidak alot.'),
    (38, 10, 'Nasi Goreng Seafood', NULL, 'Nasi goreng dengan udang dan cumi.', '1. Haluskan bawang putih, bawang merah, dan cabai, lalu tumis hingga harum.
2. Masukkan udang dan cumi, masak hingga berubah warna.
3. Tambahkan telur, orak-arik, lalu masukkan nasi.
4. Beri kecap manis, saus tiram, dan garam, aduk rata, lalu taburkan daun bawang.'),
    (39, 10, 'Rendang Daging Sapi', NULL, 'Daging sapi dimasak lama dalam santan dan rempah hingga kering.', '1. Haluskan cabai, bawang merah, bawang putih, jahe, kunyit, dan ketumbar.
2. Masukkan bumbu halus, santan, lengkuas, serai, daun jeruk, daun kunyit, dan asam kandis ke dalam wajan besar.
3. Masukkan daging, masak sambil diaduk dengan api sedang.
4. Kecilkan api, terus masak 3 sampai 4 jam hingga santan mengering dan daging berwarna cokelat gelap.
5. Tambahkan garam sesuai selera.'),
    (40, 10, 'Teh Tarik', NULL, 'Teh susu kental manis yang ditarik hingga berbusa.', '1. Seduh teh dengan air mendidih selama 5 menit.
2. Tambahkan susu kental manis, susu evaporasi, dan gula.
3. Tuang bolak-balik antara dua gelas dari ketinggian hingga berbusa.
4. Sajikan hangat.'),
    (41, 10, 'Kue Lumpur Kentang', NULL, 'Kue lumpur lembut berbahan kentang dan santan.', '1. Campur kentang halus, terigu, gula, dan garam.
2. Tuang santan dan telur sedikit demi sedikit, aduk hingga halus.
3. Masukkan margarin dan vanili.
4. Tuang ke cetakan yang sudah dipanaskan, beri kismis, masak dengan api kecil hingga matang.'),
    (42, 11, 'Soto Betawi', NULL, 'Soto sapi berkuah santan dan susu.', '1. Rebus daging dengan air hingga empuk.
2. Haluskan bawang merah, bawang putih, kemiri, dan pala, lalu tumis bersama serai dan daun salam.
3. Masukkan tumisan ke kaldu, tambahkan santan dan susu, masak hingga mendidih.
4. Beri garam, sajikan dengan tomat, seledri, dan bawang goreng.'),
    (43, 11, 'Sayur Asem', NULL, 'Sayur asam segar dengan jagung, kacang panjang, dan labu siam.', '1. Haluskan bawang merah, bawang putih, cabai, dan terasi.
2. Didihkan air bersama bumbu halus dan jagung.
3. Masukkan melinjo, labu siam, dan asam jawa, masak hingga setengah empuk.
4. Tambahkan kacang panjang, tomat, gula merah, dan garam, masak hingga matang.'),
    (44, 11, 'Tempe Orek', NULL, 'Tempe goreng bumbu kecap manis pedas.', '1. Goreng tempe hingga kering, tiriskan.
2. Tumis bawang merah, bawang putih, cabai, dan daun salam.
3. Masukkan tempe, kecap manis, gula merah, dan garam.
4. Aduk hingga bumbu meresap dan agak kering.'),
    (45, 11, 'Roti Bakar Cokelat Keju', NULL, 'Roti panggang isi cokelat meises dan keju.', '1. Oles satu sisi roti dengan mentega.
2. Susun cokelat meises, keju, dan susu kental manis pada sisi tanpa mentega.
3. Tutup dengan roti lain.
4. Panggang di atas teflon hingga cokelat kecokelatan dan keju meleleh.'),
    (46, 12, 'Ayam Bakar Madu', NULL, 'Ayam bakar dengan olesan bumbu kecap dan madu.', '1. Haluskan bawang putih dan jahe, campur dengan kecap, madu, garam, merica, minyak, dan air jeruk nipis.
2. Marinasi ayam minimal 2 jam.
3. Panggang ayam di api sedang sambil dioles sisa bumbu.
4. Angkat saat matang dan berwarna cokelat mengilap.'),
    (47, 12, 'Lontong Sayur', NULL, 'Lontong dengan sayur labu siam santan, tahu, dan telur.', '1. Haluskan bawang merah, bawang putih, cabai, dan kemiri, lalu tumis bersama serai, lengkuas, dan daun salam.
2. Tuang santan, masak sambil diaduk hingga mendidih.
3. Masukkan labu siam dan tahu, beri garam, masak hingga labu siam empuk.
4. Sajikan di atas lontong dengan telur rebus dan kerupuk.'),
    (48, 12, 'Salad Buah Yogurt', NULL, 'Potongan buah segar dengan saus yogurt dan madu.', '1. Campur apel, melon, semangka, dan anggur dalam mangkuk besar.
2. Aduk yogurt dengan madu.
3. Tuang saus ke atas buah, aduk perlahan.
4. Dinginkan sebelum disajikan.'),
    (49, 12, 'Es Kelapa Muda', NULL, 'Kelapa muda dengan sirup gula dan perasan jeruk nipis.', '1. Larutkan gula dengan air, dinginkan.
2. Masukkan daging kelapa ke gelas.
3. Tuang air gula dan perasan jeruk nipis.
4. Tambahkan es batu.'),
    (50, 13, 'Spaghetti Bolognese', NULL, 'Spaghetti dengan saus daging sapi dan tomat.', '1. Tumis bawang bombay dan bawang putih dalam minyak zaitun.
2. Masukkan daging, masak hingga berubah warna.
3. Tambahkan tomat, pasta tomat, oregano, garam, dan merica, masak 25 menit.
4. Rebus spaghetti hingga al dente, sajikan dengan saus.'),
    (51, 13, 'Tumis Brokoli Udang', NULL, 'Tumis brokoli dan udang bumbu bawang putih.', '1. Rebus brokoli sebentar, tiriskan.
2. Tumis bawang putih hingga harum.
3. Masukkan udang hingga berubah warna.
4. Tambahkan brokoli, saus tiram, kecap asin, air, dan garam.
5. Kentalkan dengan larutan maizena.'),
    (52, 13, 'Cireng', NULL, 'Camilan aci goreng khas Sunda dengan tekstur kenyal.', '1. Campur tapioka, terigu, bawang putih, daun bawang, garam, dan kaldu bubuk.
2. Tuang air panas, aduk lalu uleni hingga kalis.
3. Bentuk bulat pipih.
4. Goreng hingga mengembang dan kecokelatan.'),
    (53, 13, 'Cokelat Panas', NULL, 'Minuman cokelat hangat dari cokelat batangan.', '1. Panaskan susu hingga hampir mendidih.
2. Masukkan cokelat dan gula, aduk hingga larut.
3. Tambahkan vanili, lalu sajikan hangat.'),
    (54, 14, 'Pecel Lele', NULL, 'Lele goreng dengan sambal terasi dan lalapan.', '1. Haluskan kunyit, bawang putih, dan garam untuk melumuri lele, diamkan 20 menit.
2. Goreng lele hingga kering dan renyah.
3. Ulek cabai rawit, tomat, terasi, dan gula menjadi sambal.
4. Sajikan lele dengan sambal, timun, dan kemangi.'),
    (55, 14, 'Bubur Kacang Hijau', NULL, 'Bubur kacang hijau hangat dengan santan dan jahe.', '1. Rebus kacang hijau dengan air, jahe, dan pandan hingga empuk.
2. Masukkan gula merah hingga larut.
3. Tuang santan dan garam, aduk hingga mendidih.
4. Sajikan hangat.'),
    (56, 14, 'Nasi Kuning', NULL, 'Nasi kuning gurih santan dan kunyit.', '1. Cuci beras, campur dengan santan, air kunyit, air, serai, daun salam, daun jeruk, dan garam.
2. Masak hingga santan terserap.
3. Kukus 25 menit.
4. Sajikan dengan bawang goreng.'),
    (57, 14, 'Opor Ayam', NULL, 'Ayam kuah santan putih dengan bumbu lembut.', '1. Haluskan bawang merah, bawang putih, kemiri, ketumbar, jahe, dan kunyit.
2. Tumis bumbu halus dengan serai, daun salam, dan lengkuas.
3. Masukkan ayam, aduk hingga berubah warna.
4. Tuang santan, beri garam dan gula, masak dengan api kecil hingga ayam empuk.'),
    (58, 15, 'Mie Rebus', NULL, 'Mie kuning berkuah dengan telur dan sawi.', '1. Haluskan bawang putih dan kemiri, tumis hingga harum.
2. Tuang kaldu, beri garam dan merica, didihkan.
3. Masukkan mie, telur, dan sawi, masak hingga matang.
4. Taburkan bawang goreng sebelum disajikan.'),
    (59, 15, 'Sup Jagung Telur', NULL, 'Sup jagung manis dengan telur kocok.', '1. Tumis bawang putih hingga harum.
2. Tuang kaldu, masukkan jagung dan wortel, masak hingga empuk.
3. Beri garam, merica, dan larutan maizena.
4. Tuang telur kocok sambil diaduk, taburi daun bawang.'),
    (60, 15, 'Terong Balado', NULL, 'Terong goreng dengan sambal balado merah.', '1. Goreng terong hingga layu, tiriskan.
2. Haluskan cabai, bawang merah, bawang putih, dan tomat, lalu tumis hingga matang.
3. Beri gula, garam, dan perasan jeruk nipis.
4. Masukkan terong, aduk perlahan hingga bumbu menempel.'),
    (61, 15, 'Donat Kentang', NULL, 'Donat empuk berbahan dasar kentang.', '1. Campur terigu, kentang, gula, ragi, dan garam.
2. Tambahkan susu dan telur, uleni hingga kalis, masukkan mentega.
3. Diamkan 45 menit hingga mengembang.
4. Bentuk donat, istirahatkan 15 menit.
5. Goreng hingga keemasan, taburi gula halus.'),
    (62, 16, 'Kolak Pisang Ubi', NULL, 'Kolak manis berkuah santan dengan pisang dan ubi.', '1. Didihkan air dengan gula merah dan pandan hingga gula larut.
2. Masukkan ubi, masak hingga setengah empuk.
3. Masukkan pisang, santan, dan garam.
4. Masak dengan api kecil sambil diaduk hingga matang.'),
    (63, 16, 'Ayam Rica-Rica', NULL, 'Ayam pedas khas Manado dengan kemangi.', '1. Lumuri ayam dengan jeruk nipis dan sedikit garam, lalu goreng setengah matang.
2. Haluskan cabai, bawang merah, bawang putih, dan jahe.
3. Tumis bumbu dengan serai dan daun jeruk, masukkan ayam.
4. Tambahkan sedikit air dan garam, masak hingga meresap, lalu masukkan kemangi.'),
    (64, 17, 'Pempek Kapal Selam', NULL, 'Pempek isi telur dengan kuah cuko.', '1. Campur ikan, tapioka, air es, bawang putih, dan garam hingga kalis.
2. Pipihkan adonan, isi dengan telur mentah, tutup rapat.
3. Rebus hingga mengapung, lalu goreng hingga keemasan.
4. Rebus gula merah, cabai rawit halus, cuka, dan air untuk membuat cuko.
5. Sajikan pempek dengan kuah cuko.'),
    (65, 17, 'Nasi Liwet Sunda', NULL, 'Nasi liwet gurih dengan ikan teri dan petai.', '1. Tumis bawang merah, bawang putih, dan cabai rawit hingga harum.
2. Masukkan teri, aduk sebentar.
3. Campur dengan beras, air, serai, daun salam, daun jeruk, petai, dan garam.
4. Masak hingga air terserap, lalu kukus 20 menit.'),
    (66, 17, 'Es Jeruk Peras', NULL, 'Jeruk peras segar dengan sirup gula.', '1. Peras jeruk, saring bijinya.
2. Larutkan gula dengan air.
3. Campurkan air jeruk, sirup gula, dan es batu.
4. Aduk dan sajikan.'),
    (67, 18, 'Overnight Oats Pisang', NULL, 'Oat yang direndam semalaman dengan susu dan pisang.', '1. Campur oat, susu, yogurt, madu, dan chia seed dalam toples.
2. Simpan di kulkas semalaman.
3. Tambahkan irisan pisang sebelum disantap.'),
    (68, 18, 'Bolu Pisang Panggang', NULL, 'Bolu pisang lembut yang dipanggang.', '1. Kocok telur dan gula hingga mengembang.
2. Masukkan pisang dan minyak.
3. Ayak terigu, baking powder, garam, dan kayu manis, aduk rata.
4. Tuang ke loyang, panggang 175 derajat Celsius selama 40 menit.'),
    (69, 19, 'Ayam Geprek', NULL, 'Ayam goreng tepung dengan sambal bawang yang digeprek.', '1. Celupkan ayam ke air es lalu gulingkan pada tepung bumbu hingga tebal.
2. Goreng hingga keemasan.
3. Ulek cabai rawit, bawang putih, dan garam, tuang sedikit minyak panas.
4. Geprek ayam di atas sambal.'),
    (70, 19, 'Mie Ayam', NULL, 'Mie dengan topping ayam kecap dan sawi.', '1. Tumis bawang putih dan jahe, masukkan ayam.
2. Tambahkan kecap manis, garam, dan sedikit kaldu hingga meresap.
3. Rebus mie dan sawi.
4. Tata mie, topping ayam, dan bawang goreng, sajikan dengan kuah kaldu.'),
    (71, 19, 'Es Alpukat Kocok', NULL, 'Minuman alpukat dengan susu dan cokelat.', '1. Kerok daging alpukat.
2. Kocok atau blender bersama susu, gula, dan es batu.
3. Tuang ke gelas, siram susu kental cokelat.'),
    (72, 20, 'Sayur Bayam Bening', NULL, 'Sayur bening dengan bayam, jagung, dan bawang putih.', '1. Didihkan air dengan bawang merah, bawang putih, dan jagung.
2. Masak hingga jagung empuk.
3. Beri garam dan gula, masukkan bayam, masak sebentar hingga layu.'),
    (73, 20, 'Dadar Jagung', NULL, 'Dadar jagung berbumbu daun bawang.', '1. Campur jagung, terigu, telur, daun bawang, bawang putih, garam, dan merica.
2. Ambil satu sendok adonan, pipihkan.
3. Goreng hingga kedua sisi kecokelatan.');

-- recipe_category
INSERT INTO recipe_category (recipe_id, category_id) VALUES
    (1, 1),
    (1, 2),
    (1, 10),
    (2, 3),
    (2, 9),
    (2, 10),
    (3, 6),
    (3, 7),
    (4, 4),
    (4, 5),
    (4, 7),
    (4, 10),
    (5, 2),
    (5, 10),
    (6, 9),
    (6, 2),
    (6, 10),
    (7, 2),
    (7, 9),
    (7, 10),
    (8, 6),
    (8, 7),
    (9, 4),
    (9, 7),
    (9, 10),
    (10, 1),
    (10, 9),
    (10, 10),
    (11, 9),
    (11, 2),
    (11, 10),
    (12, 5),
    (12, 4),
    (12, 7),
    (13, 7),
    (13, 2),
    (13, 10),
    (14, 2),
    (14, 7),
    (15, 2),
    (15, 9),
    (16, 6),
    (16, 7),
    (17, 1),
    (17, 5),
    (17, 7),
    (18, 3),
    (18, 9),
    (18, 10),
    (19, 8),
    (19, 10),
    (19, 2),
    (20, 6),
    (20, 5),
    (20, 10),
    (20, 7),
    (21, 4),
    (21, 7),
    (21, 10),
    (22, 1),
    (22, 2),
    (22, 10),
    (22, 7),
    (23, 8),
    (23, 10),
    (23, 2),
    (24, 6),
    (24, 5),
    (24, 10),
    (24, 7),
    (25, 4),
    (25, 7),
    (25, 10),
    (26, 3),
    (26, 7),
    (26, 2),
    (27, 9),
    (27, 2),
    (27, 10),
    (28, 8),
    (28, 2),
    (28, 10),
    (29, 4),
    (29, 5),
    (29, 10),
    (29, 7),
    (30, 1),
    (30, 7),
    (31, 9),
    (31, 3),
    (31, 10),
    (31, 2),
    (32, 5),
    (32, 4),
    (32, 10),
    (32, 7),
    (33, 6),
    (33, 10),
    (33, 7),
    (34, 4),
    (34, 7),
    (34, 10),
    (35, 3),
    (35, 9),
    (35, 10),
    (36, 5),
    (36, 7),
    (37, 8),
    (37, 4),
    (38, 8),
    (38, 2),
    (39, 9),
    (39, 10),
    (39, 2),
    (40, 6),
    (40, 7),
    (41, 5),
    (41, 4),
    (41, 10),
    (41, 7),
    (42, 3),
    (42, 9),
    (42, 10),
    (43, 3),
    (43, 10),
    (44, 2),
    (44, 7),
    (44, 10),
    (45, 1),
    (45, 4),
    (45, 7),
    (46, 9),
    (46, 2),
    (47, 1),
    (47, 3),
    (47, 10),
    (48, 5),
    (48, 7),
    (48, 1),
    (49, 6),
    (49, 10),
    (49, 7),
    (50, 2),
    (50, 9),
    (51, 8),
    (51, 2),
    (52, 4),
    (52, 10),
    (52, 7),
    (53, 6),
    (53, 7),
    (54, 8),
    (54, 10),
    (54, 2),
    (55, 5),
    (55, 1),
    (55, 10),
    (55, 7),
    (56, 2),
    (56, 10),
    (56, 7),
    (57, 9),
    (57, 3),
    (57, 10),
    (57, 2),
    (58, 3),
    (58, 2),
    (58, 10),
    (59, 3),
    (59, 7),
    (59, 1),
    (60, 2),
    (60, 7),
    (60, 10),
    (61, 5),
    (61, 4),
    (61, 7),
    (62, 5),
    (62, 10),
    (62, 7),
    (62, 6),
    (63, 9),
    (63, 2),
    (63, 10),
    (64, 8),
    (64, 4),
    (64, 10),
    (65, 2),
    (65, 10),
    (66, 6),
    (66, 7),
    (67, 1),
    (67, 7),
    (68, 5),
    (68, 4),
    (68, 7),
    (69, 9),
    (69, 2),
    (69, 10),
    (70, 2),
    (70, 9),
    (70, 10),
    (71, 6),
    (71, 7),
    (71, 10),
    (72, 3),
    (72, 7),
    (72, 10),
    (73, 4),
    (73, 7),
    (73, 10);

-- recipe_ingredient
INSERT INTO recipe_ingredient (recipe_id, name, quantity, unit, notes) VALUES
    (1, 'Nasi putih', 3, 'piring', 'sebaiknya nasi dingin'),
    (1, 'Bawang merah', 4, 'siung', NULL),
    (1, 'Bawang putih', 2, 'siung', NULL),
    (1, 'Cabai merah keriting', 3, 'buah', NULL),
    (1, 'Terasi bakar', 0.5, 'sdt', NULL),
    (1, 'Kecap manis', 2, 'sdm', NULL),
    (1, 'Telur ayam', 2, 'butir', NULL),
    (1, 'Garam', 0.5, 'sdt', NULL),
    (1, 'Minyak goreng', 3, 'sdm', NULL),
    (1, 'Daun bawang', 1, 'batang', 'diiris'),
    (2, 'Ayam kampung', 600, 'g', 'dipotong'),
    (2, 'Air', 2000, 'ml', NULL),
    (2, 'Serai', 2, 'batang', 'digeprek'),
    (2, 'Daun jeruk', 3, 'lembar', NULL),
    (2, 'Daun salam', 2, 'lembar', NULL),
    (2, 'Bawang merah', 6, 'siung', NULL),
    (2, 'Bawang putih', 4, 'siung', NULL),
    (2, 'Kunyit', 3, 'cm', NULL),
    (2, 'Jahe', 2, 'cm', NULL),
    (2, 'Kemiri', 3, 'butir', NULL),
    (2, 'Garam', 1.5, 'sdt', NULL),
    (2, 'Telur rebus', 3, 'butir', NULL),
    (2, 'Soun', 50, 'g', 'diseduh'),
    (2, 'Seledri', 2, 'batang', 'diiris'),
    (2, 'Jeruk nipis', 2, 'buah', NULL),
    (3, 'Teh celup', 3, 'kantong', NULL),
    (3, 'Air panas', 500, 'ml', NULL),
    (3, 'Lemon', 1, 'buah', 'diiris'),
    (3, 'Madu', 3, 'sdm', NULL),
    (3, 'Es batu', 200, 'g', NULL),
    (3, 'Daun mint', 5, 'lembar', 'opsional'),
    (4, 'Pisang kepok', 6, 'buah', 'dibelah'),
    (4, 'Tepung terigu', 100, 'g', NULL),
    (4, 'Tepung maizena', 2, 'sdm', NULL),
    (4, 'Tepung beras', 2, 'sdm', NULL),
    (4, 'Air dingin', 150, 'ml', NULL),
    (4, 'Garam', 0.25, 'sdt', NULL),
    (4, 'Gula pasir', 2, 'sdm', NULL),
    (4, 'Minyak goreng', 500, 'ml', NULL),
    (5, 'Kangkung', 2, 'ikat', 'dipotong'),
    (5, 'Bawang putih', 3, 'siung', 'diiris'),
    (5, 'Cabai merah', 2, 'buah', 'diiris'),
    (5, 'Terasi', 0.5, 'sdt', NULL),
    (5, 'Saus tiram', 1, 'sdm', NULL),
    (5, 'Garam', 0.5, 'sdt', NULL),
    (5, 'Gula pasir', 0.5, 'sdt', NULL),
    (5, 'Minyak goreng', 2, 'sdm', NULL),
    (6, 'Ayam', 800, 'g', 'dipotong delapan'),
    (6, 'Air', 500, 'ml', NULL),
    (6, 'Bawang putih', 5, 'siung', NULL),
    (6, 'Ketumbar', 1, 'sdt', NULL),
    (6, 'Kunyit', 2, 'cm', NULL),
    (6, 'Serai', 2, 'batang', 'digeprek'),
    (6, 'Daun salam', 3, 'lembar', NULL),
    (6, 'Garam', 1, 'sdt', NULL),
    (6, 'Tepung beras', 4, 'sdm', NULL),
    (6, 'Tepung terigu', 2, 'sdm', NULL),
    (6, 'Minyak goreng', 600, 'ml', NULL),
    (7, 'Mie telur', 250, 'g', 'direbus'),
    (7, 'Bawang merah', 4, 'siung', NULL),
    (7, 'Bawang putih', 3, 'siung', NULL),
    (7, 'Ayam rebus suwir', 100, 'g', NULL),
    (7, 'Sawi hijau', 100, 'g', NULL),
    (7, 'Telur ayam', 2, 'butir', NULL),
    (7, 'Kecap manis', 3, 'sdm', NULL),
    (7, 'Cabai rawit', 5, 'buah', NULL),
    (7, 'Merica bubuk', 0.25, 'sdt', NULL),
    (7, 'Garam', 0.5, 'sdt', NULL),
    (7, 'Minyak goreng', 3, 'sdm', NULL),
    (8, 'Espresso atau kopi seduh kuat', 60, 'ml', NULL),
    (8, 'Susu cair dingin', 150, 'ml', NULL),
    (8, 'Gula aren cair', 2, 'sdm', NULL),
    (8, 'Es batu', 150, 'g', NULL),
    (9, 'Kol', 150, 'g', 'diiris tipis'),
    (9, 'Wortel', 1, 'buah', 'diparut kasar'),
    (9, 'Tauge', 50, 'g', NULL),
    (9, 'Daun bawang', 2, 'batang', 'diiris'),
    (9, 'Tepung terigu', 100, 'g', NULL),
    (9, 'Tepung beras', 2, 'sdm', NULL),
    (9, 'Bawang putih', 2, 'siung', 'dihaluskan'),
    (9, 'Garam', 1, 'sdt', NULL),
    (9, 'Merica bubuk', 0.25, 'sdt', NULL),
    (9, 'Air', 120, 'ml', NULL),
    (9, 'Minyak goreng', 500, 'ml', NULL),
    (10, 'Beras', 150, 'g', NULL),
    (10, 'Air', 1500, 'ml', NULL),
    (10, 'Daun salam', 2, 'lembar', NULL),
    (10, 'Garam', 1.5, 'sdt', NULL),
    (10, 'Dada ayam', 200, 'g', 'direbus dan disuwir'),
    (10, 'Bawang goreng', 2, 'sdm', NULL),
    (10, 'Seledri', 1, 'batang', 'diiris'),
    (10, 'Kecap asin', 1, 'sdm', NULL),
    (10, 'Cakwe', 2, 'buah', 'dipotong'),
    (10, 'Kerupuk', 4, 'buah', NULL),
    (11, 'Paha ayam fillet', 500, 'g', 'dipotong dadu'),
    (11, 'Kecap manis', 4, 'sdm', NULL),
    (11, 'Madu', 2, 'sdm', NULL),
    (11, 'Bawang putih', 3, 'siung', NULL),
    (11, 'Bawang merah', 3, 'siung', NULL),
    (11, 'Ketumbar bubuk', 1, 'sdt', NULL),
    (11, 'Garam', 1, 'sdt', NULL),
    (11, 'Minyak goreng', 2, 'sdm', NULL),
    (11, 'Tusuk sate', 20, 'buah', NULL),
    (12, 'Dark cooking chocolate', 150, 'g', NULL),
    (12, 'Mentega', 100, 'g', NULL),
    (12, 'Telur ayam', 3, 'butir', NULL),
    (12, 'Gula pasir', 100, 'g', NULL),
    (12, 'Tepung terigu', 80, 'g', NULL),
    (12, 'Cokelat bubuk', 20, 'g', NULL),
    (12, 'Baking powder', 0.5, 'sdt', NULL),
    (12, 'Garam', 0.25, 'sdt', NULL),
    (13, 'Kentang', 2, 'buah', 'direbus'),
    (13, 'Bayam', 100, 'g', NULL),
    (13, 'Kol', 100, 'g', NULL),
    (13, 'Tauge', 100, 'g', NULL),
    (13, 'Tahu goreng', 2, 'potong', NULL),
    (13, 'Tempe goreng', 100, 'g', NULL),
    (13, 'Telur rebus', 2, 'butir', NULL),
    (13, 'Kacang tanah goreng', 150, 'g', NULL),
    (13, 'Gula merah', 2, 'sdm', NULL),
    (13, 'Bawang putih', 2, 'siung', NULL),
    (13, 'Cabai rawit', 4, 'buah', NULL),
    (13, 'Air asam jawa', 1, 'sdm', NULL),
    (13, 'Garam', 1, 'sdt', NULL),
    (13, 'Air', 200, 'ml', NULL),
    (14, 'Spaghetti', 200, 'g', NULL),
    (14, 'Bawang putih', 6, 'siung', 'diiris tipis'),
    (14, 'Cabai kering flakes', 1, 'sdt', NULL),
    (14, 'Minyak zaitun', 4, 'sdm', NULL),
    (14, 'Peterseli cincang', 1, 'sdm', NULL),
    (14, 'Garam', 1, 'sdt', NULL),
    (15, 'Paha ayam tanpa tulang', 300, 'g', NULL),
    (15, 'Kecap asin Jepang', 3, 'sdm', NULL),
    (15, 'Mirin', 2, 'sdm', NULL),
    (15, 'Gula pasir', 1, 'sdm', NULL),
    (15, 'Jahe parut', 1, 'sdt', NULL),
    (15, 'Bawang putih', 2, 'siung', 'dicincang'),
    (15, 'Nasi putih', 2, 'porsi', NULL),
    (15, 'Brokoli', 100, 'g', 'dikukus'),
    (15, 'Wijen sangrai', 1, 'sdt', NULL),
    (15, 'Minyak goreng', 1, 'sdm', NULL),
    (16, 'Mangga matang', 1, 'buah', NULL),
    (16, 'Pisang', 1, 'buah', NULL),
    (16, 'Yogurt plain', 150, 'g', NULL),
    (16, 'Susu cair', 100, 'ml', NULL),
    (16, 'Madu', 1, 'sdm', NULL),
    (16, 'Es batu', 5, 'buah', NULL),
    (17, 'Tepung terigu', 150, 'g', NULL),
    (17, 'Susu cair', 200, 'ml', NULL),
    (17, 'Telur ayam', 1, 'butir', NULL),
    (17, 'Gula pasir', 2, 'sdm', NULL),
    (17, 'Baking powder', 1, 'sdt', NULL),
    (17, 'Garam', 0.25, 'sdt', NULL),
    (17, 'Pisang', 2, 'buah', 'diiris'),
    (17, 'Mentega leleh', 2, 'sdm', NULL),
    (17, 'Madu', 2, 'sdm', 'untuk disiram'),
    (18, 'Daging sapi sandung lamur', 500, 'g', NULL),
    (18, 'Air', 2000, 'ml', NULL),
    (18, 'Kluwek', 4, 'butir', 'diambil isinya'),
    (18, 'Bawang merah', 6, 'siung', NULL),
    (18, 'Bawang putih', 4, 'siung', NULL),
    (18, 'Kunyit', 2, 'cm', NULL),
    (18, 'Lengkuas', 3, 'cm', 'digeprek'),
    (18, 'Serai', 2, 'batang', 'digeprek'),
    (18, 'Daun jeruk', 3, 'lembar', NULL),
    (18, 'Ketumbar', 1, 'sdt', NULL),
    (18, 'Kemiri', 3, 'butir', NULL),
    (18, 'Garam', 2, 'sdt', NULL),
    (18, 'Tauge pendek', 100, 'g', NULL),
    (18, 'Telur asin', 2, 'butir', NULL),
    (19, 'Ikan mas', 1, 'ekor', 'sekitar 600 g'),
    (19, 'Daun kemangi', 1, 'genggam', NULL),
    (19, 'Tomat', 1, 'buah', 'diiris'),
    (19, 'Bawang merah', 5, 'siung', NULL),
    (19, 'Bawang putih', 3, 'siung', NULL),
    (19, 'Cabai merah', 3, 'buah', NULL),
    (19, 'Kemiri', 2, 'butir', NULL),
    (19, 'Kunyit', 1, 'cm', NULL),
    (19, 'Serai', 1, 'batang', 'digeprek'),
    (19, 'Daun pisang', 4, 'lembar', NULL),
    (19, 'Garam', 1, 'sdt', NULL),
    (19, 'Air jeruk nipis', 1, 'sdm', NULL),
    (20, 'Tepung hunkwe', 50, 'g', NULL),
    (20, 'Tepung beras', 20, 'g', NULL),
    (20, 'Air pandan', 400, 'ml', NULL),
    (20, 'Santan', 400, 'ml', NULL),
    (20, 'Gula merah', 100, 'g', NULL),
    (20, 'Air', 100, 'ml', NULL),
    (20, 'Garam', 0.5, 'sdt', NULL),
    (20, 'Es serut', 200, 'g', NULL),
    (21, 'Tempe', 300, 'g', 'diiris tipis'),
    (21, 'Tepung terigu', 100, 'g', NULL),
    (21, 'Tepung beras', 2, 'sdm', NULL),
    (21, 'Daun bawang', 3, 'batang', 'diiris'),
    (21, 'Bawang putih', 2, 'siung', 'dihaluskan'),
    (21, 'Ketumbar bubuk', 0.5, 'sdt', NULL),
    (21, 'Kunyit bubuk', 0.5, 'sdt', NULL),
    (21, 'Garam', 1, 'sdt', NULL),
    (21, 'Air', 150, 'ml', NULL),
    (21, 'Minyak goreng', 500, 'ml', NULL),
    (22, 'Beras', 300, 'g', NULL),
    (22, 'Santan', 400, 'ml', NULL),
    (22, 'Air', 200, 'ml', NULL),
    (22, 'Serai', 2, 'batang', 'digeprek'),
    (22, 'Daun salam', 2, 'lembar', NULL),
    (22, 'Daun jeruk', 2, 'lembar', NULL),
    (22, 'Garam', 1, 'sdt', NULL),
    (22, 'Bawang goreng', 3, 'sdm', NULL),
    (23, 'Ikan nila', 2, 'ekor', NULL),
    (23, 'Kecap manis', 4, 'sdm', NULL),
    (23, 'Bawang putih', 3, 'siung', NULL),
    (23, 'Bawang merah', 3, 'siung', NULL),
    (23, 'Cabai merah', 2, 'buah', NULL),
    (23, 'Jeruk nipis', 1, 'buah', NULL),
    (23, 'Garam', 1, 'sdt', NULL),
    (23, 'Minyak goreng', 2, 'sdm', NULL),
    (24, 'Alpukat', 1, 'buah', 'dipotong dadu'),
    (24, 'Kelapa muda', 100, 'g', NULL),
    (24, 'Nangka', 50, 'g', NULL),
    (24, 'Cincau hijau', 100, 'g', NULL),
    (24, 'Sirup merah', 4, 'sdm', NULL),
    (24, 'Susu kental manis', 3, 'sdm', NULL),
    (24, 'Es serut', 300, 'g', NULL),
    (25, 'Kentang', 500, 'g', 'direbus dan dihaluskan'),
    (25, 'Telur ayam', 2, 'butir', NULL),
    (25, 'Bawang putih', 2, 'siung', 'dihaluskan'),
    (25, 'Bawang goreng', 2, 'sdm', NULL),
    (25, 'Seledri', 1, 'batang', 'diiris'),
    (25, 'Pala bubuk', 0.25, 'sdt', NULL),
    (25, 'Garam', 1, 'sdt', NULL),
    (25, 'Merica bubuk', 0.5, 'sdt', NULL),
    (25, 'Minyak goreng', 500, 'ml', NULL),
    (26, 'Kembang kol', 100, 'g', NULL),
    (26, 'Brokoli', 100, 'g', NULL),
    (26, 'Wortel', 1, 'buah', 'diiris'),
    (26, 'Sawi putih', 100, 'g', NULL),
    (26, 'Jamur kancing', 50, 'g', NULL),
    (26, 'Bawang putih', 3, 'siung', 'dicincang'),
    (26, 'Kecap asin', 1, 'sdm', NULL),
    (26, 'Maizena', 1, 'sdm', 'dilarutkan dengan air'),
    (26, 'Garam', 0.5, 'sdt', NULL),
    (26, 'Air', 300, 'ml', NULL),
    (26, 'Minyak goreng', 2, 'sdm', NULL),
    (27, 'Ayam', 500, 'g', 'dipotong'),
    (27, 'Bawang bombay', 1, 'buah', 'diiris'),
    (27, 'Bawang putih', 4, 'siung', 'dicincang'),
    (27, 'Kecap manis', 4, 'sdm', NULL),
    (27, 'Saus tiram', 1, 'sdm', NULL),
    (27, 'Merica bubuk', 0.5, 'sdt', NULL),
    (27, 'Garam', 0.5, 'sdt', NULL),
    (27, 'Air', 150, 'ml', NULL),
    (27, 'Minyak goreng', 3, 'sdm', NULL),
    (28, 'Udang', 400, 'g', 'dikupas'),
    (28, 'Bawang bombay', 1, 'buah', 'diiris'),
    (28, 'Bawang putih', 4, 'siung', NULL),
    (28, 'Cabai merah keriting', 5, 'buah', NULL),
    (28, 'Cabai rawit', 5, 'buah', NULL),
    (28, 'Saus tomat', 3, 'sdm', NULL),
    (28, 'Saus tiram', 1, 'sdm', NULL),
    (28, 'Gula pasir', 1, 'sdt', NULL),
    (28, 'Garam', 0.5, 'sdt', NULL),
    (28, 'Air', 100, 'ml', NULL),
    (28, 'Maizena', 1, 'sdt', NULL),
    (28, 'Jahe', 1, 'cm', NULL),
    (29, 'Tepung ketan', 200, 'g', NULL),
    (29, 'Kentang rebus halus', 50, 'g', NULL),
    (29, 'Air', 120, 'ml', NULL),
    (29, 'Kacang hijau kupas', 100, 'g', 'direbus dan dihaluskan'),
    (29, 'Gula pasir', 80, 'g', NULL),
    (29, 'Wijen putih', 100, 'g', NULL),
    (29, 'Garam', 0.25, 'sdt', NULL),
    (29, 'Minyak goreng', 500, 'ml', NULL),
    (30, 'Telur ayam', 3, 'butir', NULL),
    (30, 'Tomat', 0.5, 'buah', 'dicincang'),
    (30, 'Bawang bombay', 0.25, 'buah', 'dicincang'),
    (30, 'Daun bawang', 1, 'batang', 'diiris'),
    (30, 'Susu cair', 2, 'sdm', NULL),
    (30, 'Keju parut', 30, 'g', NULL),
    (30, 'Garam', 0.25, 'sdt', NULL),
    (30, 'Merica bubuk', 0.25, 'sdt', NULL),
    (30, 'Mentega', 1, 'sdm', NULL),
    (31, 'Ayam', 600, 'g', 'dipotong'),
    (31, 'Santan', 600, 'ml', NULL),
    (31, 'Bawang merah', 6, 'siung', NULL),
    (31, 'Bawang putih', 4, 'siung', NULL),
    (31, 'Cabai merah', 4, 'buah', NULL),
    (31, 'Kunyit', 3, 'cm', NULL),
    (31, 'Jahe', 2, 'cm', NULL),
    (31, 'Lengkuas', 3, 'cm', 'digeprek'),
    (31, 'Serai', 2, 'batang', 'digeprek'),
    (31, 'Daun salam', 2, 'lembar', NULL),
    (31, 'Daun jeruk', 3, 'lembar', NULL),
    (31, 'Ketumbar', 1, 'sdt', NULL),
    (31, 'Garam', 1.5, 'sdt', NULL),
    (31, 'Minyak goreng', 3, 'sdm', NULL),
    (32, 'Tepung ketan', 200, 'g', NULL),
    (32, 'Air pandan', 150, 'ml', NULL),
    (32, 'Garam', 0.25, 'sdt', NULL),
    (32, 'Gula merah', 100, 'g', 'disisir halus'),
    (32, 'Kelapa parut', 100, 'g', 'dikukus dengan sedikit garam'),
    (33, 'Jahe', 50, 'g', 'digeprek'),
    (33, 'Air', 700, 'ml', NULL),
    (33, 'Gula merah', 3, 'sdm', NULL),
    (33, 'Serai', 1, 'batang', 'digeprek'),
    (33, 'Kayu manis', 1, 'batang', NULL),
    (33, 'Cengkeh', 3, 'butir', NULL),
    (34, 'Tahu pong', 8, 'buah', NULL),
    (34, 'Wortel', 1, 'buah', 'diparut'),
    (34, 'Tauge', 50, 'g', NULL),
    (34, 'Kol', 50, 'g', 'diiris halus'),
    (34, 'Bawang putih', 2, 'siung', NULL),
    (34, 'Garam', 0.5, 'sdt', NULL),
    (34, 'Merica bubuk', 0.25, 'sdt', NULL),
    (34, 'Tepung terigu', 100, 'g', NULL),
    (34, 'Air', 100, 'ml', NULL),
    (34, 'Minyak goreng', 500, 'ml', NULL),
    (35, 'Daging giling sapi', 500, 'g', NULL),
    (35, 'Tepung tapioka', 100, 'g', NULL),
    (35, 'Es batu', 50, 'g', NULL),
    (35, 'Bawang putih', 4, 'siung', NULL),
    (35, 'Garam', 2, 'sdt', NULL),
    (35, 'Merica bubuk', 1, 'sdt', NULL),
    (35, 'Kaldu sapi', 1500, 'ml', NULL),
    (35, 'Mie kuning', 200, 'g', NULL),
    (35, 'Sawi hijau', 100, 'g', NULL),
    (35, 'Bawang goreng', 2, 'sdm', NULL),
    (35, 'Seledri', 1, 'batang', 'diiris'),
    (36, 'Agar-agar bubuk', 7, 'g', NULL),
    (36, 'Cokelat bubuk', 3, 'sdm', NULL),
    (36, 'Gula pasir', 100, 'g', NULL),
    (36, 'Susu cair', 500, 'ml', NULL),
    (36, 'Air', 300, 'ml', NULL),
    (36, 'Garam', 0.25, 'sdt', NULL),
    (37, 'Cumi-cumi', 300, 'g', 'dipotong cincin'),
    (37, 'Tepung terigu', 100, 'g', NULL),
    (37, 'Tepung maizena', 50, 'g', NULL),
    (37, 'Bawang putih bubuk', 1, 'sdt', NULL),
    (37, 'Garam', 1, 'sdt', NULL),
    (37, 'Merica bubuk', 0.5, 'sdt', NULL),
    (37, 'Telur ayam', 1, 'butir', NULL),
    (37, 'Air jeruk nipis', 1, 'sdm', NULL),
    (37, 'Minyak goreng', 500, 'ml', NULL),
    (38, 'Nasi putih', 3, 'piring', NULL),
    (38, 'Udang', 150, 'g', 'dikupas'),
    (38, 'Cumi-cumi', 100, 'g', 'dipotong'),
    (38, 'Bawang putih', 3, 'siung', NULL),
    (38, 'Bawang merah', 3, 'siung', NULL),
    (38, 'Cabai merah', 3, 'buah', NULL),
    (38, 'Kecap manis', 2, 'sdm', NULL),
    (38, 'Saus tiram', 1, 'sdm', NULL),
    (38, 'Telur ayam', 2, 'butir', NULL),
    (38, 'Daun bawang', 2, 'batang', 'diiris'),
    (38, 'Garam', 0.5, 'sdt', NULL),
    (38, 'Minyak goreng', 3, 'sdm', NULL),
    (39, 'Daging sapi', 1000, 'g', 'dipotong besar'),
    (39, 'Santan kental', 1000, 'ml', NULL),
    (39, 'Cabai merah keriting', 100, 'g', NULL),
    (39, 'Bawang merah', 10, 'siung', NULL),
    (39, 'Bawang putih', 6, 'siung', NULL),
    (39, 'Jahe', 3, 'cm', NULL),
    (39, 'Kunyit', 3, 'cm', NULL),
    (39, 'Lengkuas', 4, 'cm', 'digeprek'),
    (39, 'Serai', 3, 'batang', 'digeprek'),
    (39, 'Daun jeruk', 5, 'lembar', NULL),
    (39, 'Daun kunyit', 2, 'lembar', NULL),
    (39, 'Ketumbar', 1, 'sdt', NULL),
    (39, 'Asam kandis', 3, 'keping', NULL),
    (39, 'Garam', 2, 'sdt', NULL),
    (40, 'Teh celup', 3, 'kantong', NULL),
    (40, 'Air', 400, 'ml', NULL),
    (40, 'Susu kental manis', 3, 'sdm', NULL),
    (40, 'Susu evaporasi', 100, 'ml', NULL),
    (40, 'Gula pasir', 1, 'sdm', NULL),
    (41, 'Kentang', 250, 'g', 'dikukus dan dihaluskan'),
    (41, 'Tepung terigu', 125, 'g', NULL),
    (41, 'Santan', 400, 'ml', NULL),
    (41, 'Telur ayam', 3, 'butir', NULL),
    (41, 'Gula pasir', 100, 'g', NULL),
    (41, 'Margarin leleh', 50, 'g', NULL),
    (41, 'Vanili bubuk', 0.5, 'sdt', NULL),
    (41, 'Kismis', 30, 'g', NULL),
    (41, 'Garam', 0.5, 'sdt', NULL),
    (42, 'Daging sapi', 500, 'g', 'dipotong dadu'),
    (42, 'Air', 1500, 'ml', NULL),
    (42, 'Santan', 400, 'ml', NULL),
    (42, 'Susu cair', 200, 'ml', NULL),
    (42, 'Bawang merah', 6, 'siung', NULL),
    (42, 'Bawang putih', 4, 'siung', NULL),
    (42, 'Kemiri', 3, 'butir', NULL),
    (42, 'Pala bubuk', 0.25, 'sdt', NULL),
    (42, 'Serai', 2, 'batang', 'digeprek'),
    (42, 'Daun salam', 2, 'lembar', NULL),
    (42, 'Garam', 2, 'sdt', NULL),
    (42, 'Tomat', 2, 'buah', 'dipotong'),
    (42, 'Seledri', 1, 'batang', NULL),
    (42, 'Bawang goreng', 2, 'sdm', NULL),
    (43, 'Jagung manis', 1, 'buah', 'dipotong'),
    (43, 'Kacang panjang', 100, 'g', NULL),
    (43, 'Labu siam', 1, 'buah', NULL),
    (43, 'Melinjo', 50, 'g', NULL),
    (43, 'Asam jawa', 2, 'sdm', NULL),
    (43, 'Tomat', 1, 'buah', NULL),
    (43, 'Bawang merah', 4, 'siung', NULL),
    (43, 'Bawang putih', 2, 'siung', NULL),
    (43, 'Cabai merah', 2, 'buah', NULL),
    (43, 'Terasi', 0.5, 'sdt', NULL),
    (43, 'Gula merah', 1, 'sdm', NULL),
    (43, 'Garam', 1, 'sdt', NULL),
    (43, 'Air', 1200, 'ml', NULL),
    (44, 'Tempe', 300, 'g', 'dipotong korek api'),
    (44, 'Bawang merah', 4, 'siung', 'diiris'),
    (44, 'Bawang putih', 2, 'siung', 'diiris'),
    (44, 'Cabai merah', 3, 'buah', 'diiris'),
    (44, 'Kecap manis', 3, 'sdm', NULL),
    (44, 'Gula merah', 1, 'sdm', NULL),
    (44, 'Garam', 0.5, 'sdt', NULL),
    (44, 'Daun salam', 2, 'lembar', NULL),
    (44, 'Minyak goreng', 300, 'ml', NULL),
    (45, 'Roti tawar', 4, 'lembar', NULL),
    (45, 'Mentega', 2, 'sdm', NULL),
    (45, 'Cokelat meises', 3, 'sdm', NULL),
    (45, 'Keju cheddar parut', 40, 'g', NULL),
    (45, 'Susu kental manis', 2, 'sdm', NULL),
    (46, 'Ayam', 800, 'g', 'dipotong'),
    (46, 'Madu', 3, 'sdm', NULL),
    (46, 'Kecap manis', 3, 'sdm', NULL),
    (46, 'Bawang putih', 4, 'siung', NULL),
    (46, 'Jahe', 2, 'cm', NULL),
    (46, 'Garam', 1, 'sdt', NULL),
    (46, 'Merica bubuk', 0.5, 'sdt', NULL),
    (46, 'Minyak goreng', 2, 'sdm', NULL),
    (46, 'Air jeruk nipis', 1, 'sdm', NULL),
    (47, 'Lontong', 4, 'potong', NULL),
    (47, 'Labu siam', 1, 'buah', 'diiris korek api'),
    (47, 'Santan', 500, 'ml', NULL),
    (47, 'Tahu', 2, 'potong', 'digoreng'),
    (47, 'Telur rebus', 3, 'butir', NULL),
    (47, 'Bawang merah', 5, 'siung', NULL),
    (47, 'Bawang putih', 3, 'siung', NULL),
    (47, 'Cabai merah', 3, 'buah', NULL),
    (47, 'Kemiri', 2, 'butir', NULL),
    (47, 'Serai', 1, 'batang', 'digeprek'),
    (47, 'Lengkuas', 2, 'cm', 'digeprek'),
    (47, 'Daun salam', 2, 'lembar', NULL),
    (47, 'Garam', 1, 'sdt', NULL),
    (47, 'Kerupuk', 4, 'buah', NULL),
    (48, 'Apel', 1, 'buah', 'dipotong dadu'),
    (48, 'Melon', 150, 'g', NULL),
    (48, 'Semangka', 150, 'g', NULL),
    (48, 'Anggur', 100, 'g', 'dibelah'),
    (48, 'Yogurt plain', 150, 'g', NULL),
    (48, 'Madu', 2, 'sdm', NULL),
    (48, 'Keju cheddar parut', 20, 'g', 'opsional'),
    (49, 'Kelapa muda', 2, 'buah', 'dikerok dagingnya'),
    (49, 'Gula pasir', 3, 'sdm', NULL),
    (49, 'Air', 300, 'ml', NULL),
    (49, 'Jeruk nipis', 1, 'buah', NULL),
    (49, 'Es batu', 200, 'g', NULL),
    (50, 'Spaghetti', 200, 'g', NULL),
    (50, 'Daging giling sapi', 250, 'g', NULL),
    (50, 'Bawang bombay', 1, 'buah', 'dicincang'),
    (50, 'Bawang putih', 3, 'siung', 'dicincang'),
    (50, 'Tomat kalengan', 400, 'g', NULL),
    (50, 'Pasta tomat', 2, 'sdm', NULL),
    (50, 'Oregano kering', 1, 'sdt', NULL),
    (50, 'Garam', 1, 'sdt', NULL),
    (50, 'Merica bubuk', 0.5, 'sdt', NULL),
    (50, 'Minyak zaitun', 2, 'sdm', NULL),
    (51, 'Brokoli', 200, 'g', NULL),
    (51, 'Udang', 200, 'g', 'dikupas'),
    (51, 'Bawang putih', 4, 'siung', 'dicincang'),
    (51, 'Saus tiram', 1, 'sdm', NULL),
    (51, 'Kecap asin', 1, 'sdm', NULL),
    (51, 'Maizena', 1, 'sdt', NULL),
    (51, 'Air', 100, 'ml', NULL),
    (51, 'Garam', 0.25, 'sdt', NULL),
    (51, 'Minyak goreng', 2, 'sdm', NULL),
    (52, 'Tepung tapioka', 250, 'g', NULL),
    (52, 'Tepung terigu', 2, 'sdm', NULL),
    (52, 'Bawang putih', 3, 'siung', 'dihaluskan'),
    (52, 'Daun bawang', 2, 'batang', 'diiris'),
    (52, 'Garam', 1, 'sdt', NULL),
    (52, 'Kaldu bubuk', 0.5, 'sdt', NULL),
    (52, 'Air panas', 200, 'ml', NULL),
    (52, 'Minyak goreng', 500, 'ml', NULL),
    (53, 'Susu cair', 300, 'ml', NULL),
    (53, 'Cokelat batang', 50, 'g', 'dicincang'),
    (53, 'Gula pasir', 1, 'sdm', NULL),
    (53, 'Vanili cair', 0.25, 'sdt', NULL),
    (54, 'Ikan lele', 2, 'ekor', NULL),
    (54, 'Kunyit', 2, 'cm', NULL),
    (54, 'Bawang putih', 3, 'siung', NULL),
    (54, 'Garam', 1, 'sdt', NULL),
    (54, 'Cabai rawit', 10, 'buah', NULL),
    (54, 'Tomat', 1, 'buah', NULL),
    (54, 'Terasi bakar', 0.5, 'sdt', NULL),
    (54, 'Gula pasir', 0.5, 'sdt', NULL),
    (54, 'Timun', 1, 'buah', NULL),
    (54, 'Kemangi', 1, 'genggam', NULL),
    (54, 'Minyak goreng', 500, 'ml', NULL),
    (55, 'Kacang hijau', 150, 'g', NULL),
    (55, 'Air', 1000, 'ml', NULL),
    (55, 'Santan', 200, 'ml', NULL),
    (55, 'Gula merah', 100, 'g', NULL),
    (55, 'Jahe', 2, 'cm', 'digeprek'),
    (55, 'Daun pandan', 2, 'lembar', NULL),
    (55, 'Garam', 0.25, 'sdt', NULL),
    (56, 'Beras', 300, 'g', NULL),
    (56, 'Santan', 400, 'ml', NULL),
    (56, 'Air', 100, 'ml', NULL),
    (56, 'Kunyit', 3, 'cm', 'diparut dan diperas airnya'),
    (56, 'Serai', 2, 'batang', 'digeprek'),
    (56, 'Daun salam', 2, 'lembar', NULL),
    (56, 'Daun jeruk', 2, 'lembar', NULL),
    (56, 'Garam', 1, 'sdt', NULL),
    (56, 'Bawang goreng', 2, 'sdm', NULL),
    (57, 'Ayam', 700, 'g', 'dipotong'),
    (57, 'Santan', 700, 'ml', NULL),
    (57, 'Bawang merah', 6, 'siung', NULL),
    (57, 'Bawang putih', 4, 'siung', NULL),
    (57, 'Kemiri', 4, 'butir', NULL),
    (57, 'Ketumbar', 1, 'sdt', NULL),
    (57, 'Jahe', 2, 'cm', NULL),
    (57, 'Kunyit', 1, 'cm', NULL),
    (57, 'Serai', 2, 'batang', 'digeprek'),
    (57, 'Daun salam', 2, 'lembar', NULL),
    (57, 'Lengkuas', 3, 'cm', 'digeprek'),
    (57, 'Garam', 1.5, 'sdt', NULL),
    (57, 'Gula pasir', 0.5, 'sdt', NULL),
    (57, 'Minyak goreng', 3, 'sdm', NULL),
    (58, 'Mie telur', 200, 'g', NULL),
    (58, 'Telur ayam', 1, 'butir', NULL),
    (58, 'Sawi hijau', 100, 'g', NULL),
    (58, 'Bawang putih', 3, 'siung', NULL),
    (58, 'Kemiri', 2, 'butir', NULL),
    (58, 'Kaldu ayam', 600, 'ml', NULL),
    (58, 'Garam', 0.5, 'sdt', NULL),
    (58, 'Merica bubuk', 0.25, 'sdt', NULL),
    (58, 'Bawang goreng', 1, 'sdm', NULL),
    (58, 'Minyak goreng', 1, 'sdm', NULL),
    (59, 'Jagung manis pipil', 200, 'g', NULL),
    (59, 'Telur ayam', 2, 'butir', 'dikocok'),
    (59, 'Wortel', 1, 'buah', 'dipotong dadu kecil'),
    (59, 'Kaldu sayur', 700, 'ml', NULL),
    (59, 'Bawang putih', 2, 'siung', 'dicincang'),
    (59, 'Maizena', 1, 'sdm', 'dilarutkan'),
    (59, 'Garam', 0.5, 'sdt', NULL),
    (59, 'Merica bubuk', 0.25, 'sdt', NULL),
    (59, 'Daun bawang', 1, 'batang', 'diiris'),
    (59, 'Minyak goreng', 1, 'sdm', NULL),
    (60, 'Terong ungu', 3, 'buah', 'dipotong'),
    (60, 'Cabai merah keriting', 8, 'buah', NULL),
    (60, 'Bawang merah', 4, 'siung', NULL),
    (60, 'Bawang putih', 3, 'siung', NULL),
    (60, 'Tomat', 1, 'buah', NULL),
    (60, 'Gula pasir', 1, 'sdt', NULL),
    (60, 'Garam', 1, 'sdt', NULL),
    (60, 'Jeruk nipis', 0.5, 'buah', NULL),
    (60, 'Minyak goreng', 300, 'ml', NULL),
    (61, 'Tepung terigu protein tinggi', 300, 'g', NULL),
    (61, 'Kentang rebus halus', 100, 'g', NULL),
    (61, 'Gula pasir', 50, 'g', NULL),
    (61, 'Ragi instan', 1, 'sdt', NULL),
    (61, 'Susu cair', 100, 'ml', NULL),
    (61, 'Telur ayam', 1, 'butir', NULL),
    (61, 'Mentega', 40, 'g', NULL),
    (61, 'Garam', 0.5, 'sdt', NULL),
    (61, 'Minyak goreng', 500, 'ml', NULL),
    (61, 'Gula halus', 3, 'sdm', 'untuk taburan'),
    (62, 'Pisang kepok', 4, 'buah', 'dipotong'),
    (62, 'Ubi jalar', 200, 'g', 'dipotong'),
    (62, 'Santan', 500, 'ml', NULL),
    (62, 'Gula merah', 100, 'g', NULL),
    (62, 'Air', 300, 'ml', NULL),
    (62, 'Daun pandan', 2, 'lembar', NULL),
    (62, 'Garam', 0.25, 'sdt', NULL),
    (63, 'Ayam', 700, 'g', 'dipotong'),
    (63, 'Cabai merah keriting', 10, 'buah', NULL),
    (63, 'Cabai rawit', 10, 'buah', NULL),
    (63, 'Bawang merah', 6, 'siung', NULL),
    (63, 'Bawang putih', 4, 'siung', NULL),
    (63, 'Jahe', 2, 'cm', NULL),
    (63, 'Serai', 2, 'batang', 'digeprek'),
    (63, 'Daun jeruk', 4, 'lembar', NULL),
    (63, 'Daun kemangi', 1, 'genggam', NULL),
    (63, 'Garam', 1.5, 'sdt', NULL),
    (63, 'Jeruk nipis', 1, 'buah', NULL),
    (63, 'Minyak goreng', 3, 'sdm', NULL),
    (64, 'Ikan tenggiri giling', 250, 'g', NULL),
    (64, 'Tepung tapioka', 200, 'g', NULL),
    (64, 'Air es', 100, 'ml', NULL),
    (64, 'Bawang putih', 3, 'siung', 'dihaluskan'),
    (64, 'Garam', 1, 'sdt', NULL),
    (64, 'Telur ayam', 3, 'butir', NULL),
    (64, 'Gula merah', 100, 'g', NULL),
    (64, 'Cabai rawit', 10, 'buah', NULL),
    (64, 'Cuka', 2, 'sdm', NULL),
    (64, 'Air untuk cuko', 400, 'ml', NULL),
    (65, 'Beras', 400, 'g', NULL),
    (65, 'Air', 600, 'ml', NULL),
    (65, 'Ikan teri', 50, 'g', NULL),
    (65, 'Serai', 2, 'batang', 'digeprek'),
    (65, 'Daun salam', 3, 'lembar', NULL),
    (65, 'Bawang merah', 5, 'siung', 'diiris'),
    (65, 'Bawang putih', 3, 'siung', 'diiris'),
    (65, 'Cabai rawit', 5, 'buah', NULL),
    (65, 'Daun jeruk', 2, 'lembar', NULL),
    (65, 'Garam', 1, 'sdt', NULL),
    (65, 'Petai', 1, 'papan', NULL),
    (66, 'Jeruk peras', 4, 'buah', NULL),
    (66, 'Gula pasir', 2, 'sdm', NULL),
    (66, 'Air', 200, 'ml', NULL),
    (66, 'Es batu', 150, 'g', NULL),
    (67, 'Oat gulung', 50, 'g', NULL),
    (67, 'Susu cair', 150, 'ml', NULL),
    (67, 'Yogurt plain', 50, 'g', NULL),
    (67, 'Pisang', 1, 'buah', 'diiris'),
    (67, 'Madu', 1, 'sdm', NULL),
    (67, 'Chia seed', 1, 'sdt', NULL),
    (68, 'Pisang matang', 3, 'buah', 'dihaluskan'),
    (68, 'Telur ayam', 2, 'butir', NULL),
    (68, 'Gula pasir', 80, 'g', NULL),
    (68, 'Minyak sayur', 80, 'ml', NULL),
    (68, 'Tepung terigu', 200, 'g', NULL),
    (68, 'Baking powder', 1, 'sdt', NULL),
    (68, 'Garam', 0.25, 'sdt', NULL),
    (68, 'Kayu manis bubuk', 0.5, 'sdt', NULL),
    (69, 'Dada ayam fillet', 300, 'g', NULL),
    (69, 'Tepung bumbu serbaguna', 150, 'g', NULL),
    (69, 'Air es', 100, 'ml', NULL),
    (69, 'Cabai rawit', 15, 'buah', NULL),
    (69, 'Bawang putih', 3, 'siung', NULL),
    (69, 'Garam', 0.5, 'sdt', NULL),
    (69, 'Minyak goreng', 500, 'ml', NULL),
    (70, 'Mie telur', 250, 'g', NULL),
    (70, 'Dada ayam', 200, 'g', 'dicincang'),
    (70, 'Kecap manis', 3, 'sdm', NULL),
    (70, 'Bawang putih', 3, 'siung', NULL),
    (70, 'Jahe', 1, 'cm', NULL),
    (70, 'Sawi hijau', 100, 'g', NULL),
    (70, 'Minyak goreng', 3, 'sdm', NULL),
    (70, 'Bawang goreng', 1, 'sdm', NULL),
    (70, 'Garam', 0.5, 'sdt', NULL),
    (70, 'Kaldu ayam', 300, 'ml', NULL),
    (71, 'Alpukat matang', 2, 'buah', NULL),
    (71, 'Susu cair', 200, 'ml', NULL),
    (71, 'Susu kental cokelat', 3, 'sdm', NULL),
    (71, 'Gula pasir', 2, 'sdm', NULL),
    (71, 'Es batu', 100, 'g', NULL),
    (72, 'Bayam', 2, 'ikat', NULL),
    (72, 'Jagung manis', 1, 'buah', 'dipotong'),
    (72, 'Bawang merah', 3, 'siung', 'diiris'),
    (72, 'Bawang putih', 2, 'siung', 'digeprek'),
    (72, 'Garam', 1, 'sdt', NULL),
    (72, 'Gula pasir', 0.5, 'sdt', NULL),
    (72, 'Air', 800, 'ml', NULL),
    (73, 'Jagung manis pipil', 200, 'g', NULL),
    (73, 'Tepung terigu', 4, 'sdm', NULL),
    (73, 'Telur ayam', 1, 'butir', NULL),
    (73, 'Daun bawang', 1, 'batang', 'diiris'),
    (73, 'Bawang putih', 2, 'siung', 'dihaluskan'),
    (73, 'Garam', 0.5, 'sdt', NULL),
    (73, 'Merica bubuk', 0.25, 'sdt', NULL),
    (73, 'Minyak goreng', 200, 'ml', NULL);

-- sinkronisasi sequence SERIAL
SELECT setval(pg_get_serial_sequence('category', 'id'), (SELECT MAX(id) FROM category));
SELECT setval(pg_get_serial_sequence('account', 'id'), (SELECT MAX(id) FROM account));
SELECT setval(pg_get_serial_sequence('recipe', 'id'), (SELECT MAX(id) FROM recipe));

COMMIT;