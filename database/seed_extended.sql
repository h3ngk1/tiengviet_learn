USE tiengviet_learn;

CREATE TEMPORARY TABLE extended_vocabulary_seed (
    level_id INT UNSIGNED NOT NULL,
    topic_id INT UNSIGNED NOT NULL,
    vietnamese VARCHAR(255) NOT NULL,
    pronunciation VARCHAR(255) NULL,
    part_of_speech VARCHAR(80) NULL,
    meaning_en VARCHAR(255) NULL,
    meaning_id VARCHAR(255) NULL,
    example_vi TEXT NULL,
    example_en TEXT NULL,
    example_id TEXT NULL,
    notes TEXT NULL
);

INSERT INTO extended_vocabulary_seed (level_id, topic_id, vietnamese, pronunciation, part_of_speech, meaning_en, meaning_id, example_vi, example_en, example_id, notes) VALUES
(1, 6, 'làm', 'lahm', 'verb', 'to do / to work', 'melakukan / bekerja', 'Tôi làm việc ở nhà.', 'I work at home.', 'Saya bekerja di rumah.', NULL),
(1, 6, 'ngủ', 'ngoo', 'verb', 'to sleep', 'tidur', 'Tôi ngủ lúc mười giờ.', 'I sleep at ten o’clock.', 'Saya tidur jam sepuluh.', NULL),
(1, 6, 'đọc', 'dawk', 'verb', 'to read', 'membaca', 'Em đọc sách tiếng Việt.', 'I read a Vietnamese book.', 'Saya membaca buku bahasa Vietnam.', NULL),
(1, 6, 'viết', 'vyet', 'verb', 'to write', 'menulis', 'Tôi viết từ mới vào vở.', 'I write new words in a notebook.', 'Saya menulis kata baru di buku tulis.', NULL),
(1, 6, 'nghe', 'ngheh', 'verb', 'to listen / hear', 'mendengar / menyimak', 'Tôi nghe tiếng Việt mỗi ngày.', 'I listen to Vietnamese every day.', 'Saya mendengar bahasa Vietnam setiap hari.', NULL),
(1, 6, 'xem', 'sem', 'verb', 'to watch / see', 'menonton / melihat', 'Chúng tôi xem phim Việt Nam.', 'We watch a Vietnamese movie.', 'Kami menonton film Vietnam.', NULL),
(1, 6, 'thích', 'thik', 'verb', 'to like', 'suka', 'Tôi thích cà phê sữa.', 'I like milk coffee.', 'Saya suka kopi susu.', NULL),
(1, 6, 'muốn', 'moon', 'verb', 'to want', 'ingin', 'Bạn muốn ăn gì?', 'What do you want to eat?', 'Kamu ingin makan apa?', NULL),
(1, 6, 'cần', 'kun', 'verb', 'to need', 'perlu / membutuhkan', 'Tôi cần học thêm từ vựng.', 'I need to learn more vocabulary.', 'Saya perlu belajar lebih banyak kosakata.', NULL),
(1, 6, 'biết', 'byet', 'verb', 'to know', 'tahu', 'Tôi biết một chút tiếng Việt.', 'I know a little Vietnamese.', 'Saya tahu sedikit bahasa Vietnam.', NULL),
(1, 8, 'vui', 'voo-ee', 'adjective', 'happy / fun', 'senang / menyenangkan', 'Hôm nay tôi rất vui.', 'Today I am very happy.', 'Hari ini saya sangat senang.', NULL),
(1, 8, 'buồn', 'boon', 'adjective', 'sad', 'sedih', 'Cô ấy hơi buồn.', 'She is a little sad.', 'Dia agak sedih.', NULL),
(1, 8, 'mệt', 'met', 'adjective', 'tired', 'lelah', 'Tôi mệt sau khi đi làm.', 'I am tired after going to work.', 'Saya lelah setelah bekerja.', NULL),
(1, 8, 'bận', 'bun', 'adjective', 'busy', 'sibuk', 'Ngày mai tôi rất bận.', 'Tomorrow I am very busy.', 'Besok saya sangat sibuk.', NULL),
(1, 8, 'nóng', 'nawng', 'adjective', 'hot', 'panas', 'Hôm nay trời nóng.', 'The weather is hot today.', 'Cuaca hari ini panas.', NULL),
(1, 8, 'lạnh', 'lanh', 'adjective', 'cold', 'dingin', 'Nước này lạnh.', 'This water is cold.', 'Air ini dingin.', NULL),
(1, 8, 'mới', 'moy', 'adjective', 'new', 'baru', 'Tôi học một từ mới.', 'I learn one new word.', 'Saya belajar satu kata baru.', NULL),
(1, 8, 'cũ', 'koo', 'adjective', 'old / used', 'lama / bekas', 'Đây là sách cũ.', 'This is an old book.', 'Ini buku lama.', NULL),
(1, 5, 'sữa', 'soo-ah', 'noun', 'milk', 'susu', 'Em uống sữa buổi sáng.', 'I drink milk in the morning.', 'Saya minum susu pada pagi hari.', NULL),
(1, 5, 'đường', 'duhng', 'noun', 'sugar', 'gula', 'Cà phê này có nhiều đường.', 'This coffee has a lot of sugar.', 'Kopi ini punya banyak gula.', 'Also means road/street depending on context.'),
(1, 5, 'muối', 'moo-ee', 'noun', 'salt', 'garam', 'Món này cần một chút muối.', 'This dish needs a little salt.', 'Makanan ini perlu sedikit garam.', NULL),
(1, 5, 'thịt', 'thit', 'noun', 'meat', 'daging', 'Tôi ăn cơm với thịt.', 'I eat rice with meat.', 'Saya makan nasi dengan daging.', NULL),
(1, 5, 'cá', 'kah', 'noun', 'fish', 'ikan', 'Mẹ tôi nấu cá rất ngon.', 'My mother cooks fish very well.', 'Ibu saya memasak ikan sangat enak.', NULL),
(1, 5, 'rau', 'row', 'noun', 'vegetables', 'sayur', 'Tôi thích ăn rau.', 'I like eating vegetables.', 'Saya suka makan sayur.', NULL),
(1, 5, 'trứng', 'choong', 'noun', 'egg', 'telur', 'Tôi ăn bánh mì với trứng.', 'I eat banh mi with egg.', 'Saya makan banh mi dengan telur.', NULL),
(1, 5, 'súp', 'soop', 'noun', 'soup', 'sup', 'Súp này nóng và ngon.', 'This soup is hot and delicious.', 'Sup ini panas dan enak.', NULL),
(1, 7, 'bây giờ', 'bai zio', 'time expression', 'now', 'sekarang', 'Bây giờ tôi học bài.', 'Now I study the lesson.', 'Sekarang saya belajar pelajaran.', NULL),
(1, 7, 'sau', 'sow', 'time/place word', 'after / behind', 'setelah / belakang', 'Tôi đi sau bạn.', 'I go after you.', 'Saya pergi setelah kamu.', NULL),
(1, 7, 'trước', 'chook', 'time/place word', 'before / in front', 'sebelum / depan', 'Tôi đến trước tám giờ.', 'I arrive before eight o’clock.', 'Saya tiba sebelum jam delapan.', NULL),
(1, 7, 'tuần', 'toon', 'noun', 'week', 'minggu', 'Tuần này tôi học nhiều.', 'This week I study a lot.', 'Minggu ini saya belajar banyak.', NULL),
(1, 7, 'tháng', 'thahng', 'noun', 'month', 'bulan', 'Tháng này tôi đi Hà Nội.', 'This month I go to Hanoi.', 'Bulan ini saya pergi ke Hanoi.', NULL),
(1, 7, 'năm sau', 'nahm sow', 'time expression', 'next year', 'tahun depan', 'Năm sau tôi muốn đến Việt Nam.', 'Next year I want to go to Vietnam.', 'Tahun depan saya ingin pergi ke Vietnam.', NULL),
(2, 9, 'xe buýt', 'seh bweet', 'noun', 'bus', 'bus', 'Tôi đi xe buýt đến trường.', 'I go to school by bus.', 'Saya pergi ke sekolah dengan bus.', NULL),
(2, 9, 'taxi', 'tak-see', 'noun', 'taxi', 'taksi', 'Taxi ở trước khách sạn.', 'The taxi is in front of the hotel.', 'Taksi ada di depan hotel.', NULL),
(2, 9, 'chợ', 'chuh', 'noun', 'market', 'pasar', 'Tôi mua rau ở chợ.', 'I buy vegetables at the market.', 'Saya membeli sayur di pasar.', NULL),
(2, 9, 'bệnh viện', 'benh vee-en', 'noun', 'hospital', 'rumah sakit', 'Bệnh viện ở gần đây không?', 'Is the hospital near here?', 'Apakah rumah sakit dekat dari sini?', NULL),
(2, 9, 'trường học', 'chuong hawk', 'noun', 'school', 'sekolah', 'Trường học ở đường này.', 'The school is on this street.', 'Sekolah ada di jalan ini.', NULL),
(2, 9, 'nhà hàng', 'nyah hahng', 'noun', 'restaurant', 'restoran', 'Nhà hàng này bán phở ngon.', 'This restaurant sells delicious pho.', 'Restoran ini menjual pho yang enak.', NULL),
(2, 10, 'cửa hàng', 'koo-ah hahng', 'noun', 'shop / store', 'toko', 'Cửa hàng mở lúc tám giờ.', 'The shop opens at eight o’clock.', 'Toko buka jam delapan.', NULL),
(2, 10, 'áo', 'ow', 'noun', 'shirt / top', 'baju / atasan', 'Cái áo này đẹp nhưng đắt.', 'This shirt is beautiful but expensive.', 'Baju ini bagus tapi mahal.', NULL),
(2, 10, 'giày', 'zai', 'noun', 'shoes', 'sepatu', 'Tôi muốn mua giày mới.', 'I want to buy new shoes.', 'Saya ingin membeli sepatu baru.', NULL),
(2, 10, 'túi', 'too-ee', 'noun', 'bag', 'tas', 'Túi này nhỏ và rẻ.', 'This bag is small and cheap.', 'Tas ini kecil dan murah.', NULL);

INSERT INTO vocabulary (level_id, topic_id, vietnamese, pronunciation, part_of_speech, meaning_en, meaning_id, example_vi, example_en, example_id, notes)
SELECT s.level_id, s.topic_id, s.vietnamese, s.pronunciation, s.part_of_speech, s.meaning_en, s.meaning_id, s.example_vi, s.example_en, s.example_id, s.notes
FROM extended_vocabulary_seed s
WHERE NOT EXISTS (
    SELECT 1 FROM vocabulary v WHERE v.vietnamese = s.vietnamese AND v.topic_id = s.topic_id
);

INSERT INTO reviews (vocabulary_id, ease, interval_days, due_at)
SELECT v.id, 2.50, 0, CURDATE()
FROM vocabulary v
LEFT JOIN reviews r ON r.vocabulary_id = v.id
WHERE r.id IS NULL;

DROP TEMPORARY TABLE extended_vocabulary_seed;
