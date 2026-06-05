USE tiengviet_learn;

INSERT INTO settings (setting_key, setting_value) VALUES
('learner_name', 'Learner'),
('interface_language', 'both');

INSERT INTO levels (id, code, name, description, sort_order) VALUES
(1, 'A1', 'Beginner', 'Core survival Vietnamese: greetings, family, numbers, food, and simple daily sentences.', 1),
(2, 'A2', 'Elementary', 'Practical Vietnamese for travel, shopping, directions, time, and polite requests.', 2),
(3, 'B1', 'Intermediate', 'Longer sentences for stories, opinions, work, school, and common grammar patterns.', 3),
(4, 'B2', 'Upper Intermediate', 'Abstract topics, news-style reading, idioms, and more nuanced word usage.', 4);

INSERT INTO topics (id, name, description) VALUES
(1, 'Greetings', 'Meeting people and basic politeness.'),
(2, 'Pronouns', 'Common Vietnamese pronouns and address terms.'),
(3, 'Numbers', 'Basic numbers and counting.'),
(4, 'Family', 'Family members and relationships.'),
(5, 'Food and Drink', 'Common foods, drinks, and ordering words.'),
(6, 'Daily Verbs', 'High-frequency verbs for daily life.'),
(7, 'Time and Date', 'Time expressions and calendar words.'),
(8, 'Adjectives', 'Simple description words.'),
(9, 'Travel', 'Transportation, places, and movement.'),
(10, 'Shopping', 'Buying, prices, and simple requests.');

INSERT INTO vocabulary (level_id, topic_id, vietnamese, pronunciation, part_of_speech, meaning_en, meaning_id, example_vi, example_en, example_id, notes) VALUES
(1, 1, 'xin chào', 'sin chow', 'phrase', 'hello', 'halo', 'Xin chào, tôi là Lan.', 'Hello, I am Lan.', 'Halo, saya Lan.', 'Safe greeting in most situations.'),
(1, 1, 'chào buổi sáng', 'chow boo-ee sahng', 'phrase', 'good morning', 'selamat pagi', 'Chào buổi sáng, bạn khỏe không?', 'Good morning, are you well?', 'Selamat pagi, apakah kamu sehat?', NULL),
(1, 1, 'cảm ơn', 'gahm un', 'phrase', 'thank you', 'terima kasih', 'Cảm ơn bạn rất nhiều.', 'Thank you very much.', 'Terima kasih banyak.', NULL),
(1, 1, 'xin lỗi', 'sin loy', 'phrase', 'sorry / excuse me', 'maaf / permisi', 'Xin lỗi, nhà ga ở đâu?', 'Excuse me, where is the train station?', 'Permisi, stasiun ada di mana?', NULL),
(1, 1, 'tạm biệt', 'tahm byet', 'phrase', 'goodbye', 'selamat tinggal / sampai jumpa', 'Tạm biệt, hẹn gặp lại.', 'Goodbye, see you again.', 'Sampai jumpa, bertemu lagi nanti.', NULL),
(1, 1, 'khỏe', 'khwe', 'adjective', 'healthy / well', 'sehat / baik', 'Tôi khỏe, cảm ơn.', 'I am well, thank you.', 'Saya baik, terima kasih.', NULL),
(1, 2, 'tôi', 'toy', 'pronoun', 'I / me', 'saya / aku', 'Tôi học tiếng Việt.', 'I study Vietnamese.', 'Saya belajar bahasa Vietnam.', 'Neutral and common for learners.'),
(1, 2, 'bạn', 'bahn', 'pronoun', 'you / friend', 'kamu / teman', 'Bạn tên là gì?', 'What is your name?', 'Nama kamu siapa?', NULL),
(1, 2, 'anh', 'an', 'pronoun', 'older brother / you/he for older male', 'kakak laki-laki / panggilan pria lebih tua', 'Anh có khỏe không?', 'Are you well?', 'Apakah Anda sehat?', NULL),
(1, 2, 'chị', 'chee', 'pronoun', 'older sister / you/she for older female', 'kakak perempuan / panggilan wanita lebih tua', 'Chị uống cà phê không?', 'Do you drink coffee?', 'Apakah Kakak minum kopi?', NULL),
(1, 2, 'em', 'em', 'pronoun', 'younger sibling / I for younger speaker', 'adik / saya untuk pembicara lebih muda', 'Em là sinh viên.', 'I am a student.', 'Saya adalah mahasiswa.', NULL),
(1, 2, 'chúng tôi', 'choong toy', 'pronoun', 'we', 'kami', 'Chúng tôi sống ở Hà Nội.', 'We live in Hanoi.', 'Kami tinggal di Hanoi.', NULL),
(1, 3, 'một', 'moht', 'number', 'one', 'satu', 'Tôi có một quyển sách.', 'I have one book.', 'Saya punya satu buku.', NULL),
(1, 3, 'hai', 'high', 'number', 'two', 'dua', 'Hai người đang học.', 'Two people are studying.', 'Dua orang sedang belajar.', NULL),
(1, 3, 'ba', 'bah', 'number', 'three', 'tiga', 'Tôi ăn ba quả táo.', 'I eat three apples.', 'Saya makan tiga apel.', NULL),
(1, 3, 'bốn', 'bohn', 'number', 'four', 'empat', 'Nhà tôi có bốn người.', 'My family has four people.', 'Keluarga saya ada empat orang.', NULL),
(1, 3, 'năm', 'nahm', 'number', 'five / year', 'lima / tahun', 'Năm nay tôi học tiếng Việt.', 'This year I study Vietnamese.', 'Tahun ini saya belajar bahasa Vietnam.', 'Tone/context distinguish number and year.'),
(1, 3, 'mười', 'moo-ee', 'number', 'ten', 'sepuluh', 'Tôi có mười phút.', 'I have ten minutes.', 'Saya punya sepuluh menit.', NULL),
(1, 4, 'gia đình', 'zah dinh', 'noun', 'family', 'keluarga', 'Gia đình tôi rất vui.', 'My family is very happy.', 'Keluarga saya sangat senang.', NULL),
(1, 4, 'bố', 'boh', 'noun', 'father', 'ayah', 'Bố tôi là giáo viên.', 'My father is a teacher.', 'Ayah saya adalah guru.', NULL),
(1, 4, 'mẹ', 'meh', 'noun', 'mother', 'ibu', 'Mẹ tôi nấu ăn ngon.', 'My mother cooks well.', 'Ibu saya memasak enak.', NULL),
(1, 4, 'con', 'kon', 'noun', 'child', 'anak', 'Con tôi thích đọc sách.', 'My child likes reading books.', 'Anak saya suka membaca buku.', NULL),
(1, 4, 'ông', 'ohng', 'noun', 'grandfather / older man', 'kakek / pria tua', 'Ông tôi uống trà.', 'My grandfather drinks tea.', 'Kakek saya minum teh.', NULL),
(1, 4, 'bà', 'bah', 'noun', 'grandmother / older woman', 'nenek / wanita tua', 'Bà tôi rất hiền.', 'My grandmother is very kind.', 'Nenek saya sangat baik hati.', NULL),
(1, 5, 'cơm', 'kuhm', 'noun', 'rice / meal', 'nasi / makan', 'Tôi ăn cơm trưa.', 'I eat lunch.', 'Saya makan siang.', NULL),
(1, 5, 'phở', 'fuh', 'noun', 'pho noodle soup', 'pho / sup mi Vietnam', 'Phở bò rất ngon.', 'Beef pho is very delicious.', 'Pho sapi sangat enak.', NULL),
(1, 5, 'bánh mì', 'bahn mee', 'noun', 'bread / Vietnamese sandwich', 'roti / sandwich Vietnam', 'Tôi mua một bánh mì.', 'I buy one banh mi.', 'Saya membeli satu banh mi.', NULL),
(1, 5, 'nước', 'nuhk', 'noun', 'water / country', 'air / negara', 'Tôi uống nước.', 'I drink water.', 'Saya minum air.', NULL),
(1, 5, 'cà phê', 'kah feh', 'noun', 'coffee', 'kopi', 'Bạn uống cà phê không?', 'Do you drink coffee?', 'Apakah kamu minum kopi?', NULL),
(1, 5, 'trà', 'chah', 'noun', 'tea', 'teh', 'Mẹ tôi thích trà nóng.', 'My mother likes hot tea.', 'Ibu saya suka teh panas.', NULL),
(1, 6, 'ăn', 'an', 'verb', 'to eat', 'makan', 'Tôi ăn phở.', 'I eat pho.', 'Saya makan pho.', NULL),
(1, 6, 'uống', 'oong', 'verb', 'to drink', 'minum', 'Anh ấy uống nước.', 'He drinks water.', 'Dia minum air.', NULL),
(1, 6, 'đi', 'dee', 'verb', 'to go', 'pergi', 'Tôi đi học.', 'I go to school.', 'Saya pergi ke sekolah.', NULL),
(1, 6, 'đến', 'den', 'verb', 'to arrive / come to', 'datang / tiba', 'Bạn đến từ đâu?', 'Where do you come from?', 'Kamu berasal dari mana?', NULL),
(1, 6, 'học', 'hawk', 'verb', 'to study / learn', 'belajar', 'Chúng tôi học tiếng Việt mỗi ngày.', 'We study Vietnamese every day.', 'Kami belajar bahasa Vietnam setiap hari.', NULL),
(1, 6, 'nói', 'noy', 'verb', 'to speak / say', 'berbicara / mengatakan', 'Tôi nói tiếng Anh.', 'I speak English.', 'Saya berbicara bahasa Inggris.', NULL),
(1, 7, 'hôm nay', 'hom nai', 'time expression', 'today', 'hari ini', 'Hôm nay trời đẹp.', 'The weather is beautiful today.', 'Cuaca hari ini indah.', NULL),
(1, 7, 'ngày mai', 'ngai my', 'time expression', 'tomorrow', 'besok', 'Ngày mai tôi đi làm.', 'Tomorrow I go to work.', 'Besok saya pergi bekerja.', NULL),
(1, 7, 'hôm qua', 'hom kwa', 'time expression', 'yesterday', 'kemarin', 'Hôm qua tôi học bài.', 'Yesterday I studied the lesson.', 'Kemarin saya belajar pelajaran.', NULL),
(1, 7, 'buổi sáng', 'boo-ee sahng', 'noun', 'morning', 'pagi', 'Buổi sáng tôi uống cà phê.', 'In the morning I drink coffee.', 'Pada pagi hari saya minum kopi.', NULL),
(1, 7, 'buổi tối', 'boo-ee toy', 'noun', 'evening / night', 'malam', 'Buổi tối tôi đọc sách.', 'In the evening I read books.', 'Pada malam hari saya membaca buku.', NULL),
(1, 8, 'ngon', 'ngon', 'adjective', 'delicious', 'enak', 'Món này rất ngon.', 'This dish is very delicious.', 'Makanan ini sangat enak.', NULL),
(1, 8, 'đẹp', 'dep', 'adjective', 'beautiful', 'indah / cantik', 'Hà Nội rất đẹp.', 'Hanoi is very beautiful.', 'Hanoi sangat indah.', NULL),
(1, 8, 'lớn', 'luhn', 'adjective', 'big', 'besar', 'Nhà này rất lớn.', 'This house is very big.', 'Rumah ini sangat besar.', NULL),
(1, 8, 'nhỏ', 'nyaw', 'adjective', 'small', 'kecil', 'Quán cà phê này nhỏ.', 'This coffee shop is small.', 'Kafe ini kecil.', NULL),
(1, 8, 'dễ', 'zeh', 'adjective', 'easy', 'mudah', 'Bài này dễ.', 'This lesson is easy.', 'Pelajaran ini mudah.', NULL),
(1, 8, 'khó', 'khaw', 'adjective', 'difficult', 'sulit', 'Phát âm tiếng Việt khó.', 'Vietnamese pronunciation is difficult.', 'Pelafalan bahasa Vietnam sulit.', NULL),
(2, 9, 'sân bay', 'sun bay', 'noun', 'airport', 'bandara', 'Sân bay ở xa không?', 'Is the airport far?', 'Apakah bandara jauh?', NULL),
(2, 9, 'nhà ga', 'nyah gah', 'noun', 'train station', 'stasiun', 'Nhà ga ở gần đây.', 'The train station is near here.', 'Stasiun dekat dari sini.', NULL),
(2, 9, 'khách sạn', 'khach sahn', 'noun', 'hotel', 'hotel', 'Khách sạn này sạch sẽ.', 'This hotel is clean.', 'Hotel ini bersih.', NULL),
(2, 9, 'bản đồ', 'bahn do', 'noun', 'map', 'peta', 'Tôi cần một bản đồ.', 'I need a map.', 'Saya perlu sebuah peta.', NULL),
(2, 9, 'đường', 'duhng', 'noun', 'road / street / sugar', 'jalan / gula', 'Đường này đi đến chợ.', 'This road goes to the market.', 'Jalan ini menuju pasar.', NULL),
(2, 10, 'bao nhiêu', 'bow nyew', 'question phrase', 'how much / how many', 'berapa', 'Cái này bao nhiêu tiền?', 'How much is this?', 'Ini harganya berapa?', NULL),
(2, 10, 'tiền', 'tyen', 'noun', 'money', 'uang', 'Tôi không có nhiều tiền.', 'I do not have much money.', 'Saya tidak punya banyak uang.', NULL),
(2, 10, 'mua', 'moo-ah', 'verb', 'to buy', 'membeli', 'Tôi muốn mua nước.', 'I want to buy water.', 'Saya ingin membeli air.', NULL),
(2, 10, 'bán', 'bahn', 'verb', 'to sell', 'menjual', 'Cửa hàng này bán bánh mì.', 'This shop sells banh mi.', 'Toko ini menjual banh mi.', NULL),
(2, 10, 'rẻ', 'reh', 'adjective', 'cheap', 'murah', 'Cái áo này rẻ.', 'This shirt is cheap.', 'Baju ini murah.', NULL),
(2, 10, 'đắt', 'dat', 'adjective', 'expensive', 'mahal', 'Nhà hàng đó hơi đắt.', 'That restaurant is a little expensive.', 'Restoran itu agak mahal.', NULL);

INSERT INTO sentences (level_id, topic_id, vietnamese, translation_en, translation_id, notes) VALUES
(1, 1, 'Xin chào, bạn tên là gì?', 'Hello, what is your name?', 'Halo, siapa nama kamu?', 'A basic first meeting sentence.'),
(1, 1, 'Tôi tên là Minh. Rất vui được gặp bạn.', 'My name is Minh. Nice to meet you.', 'Nama saya Minh. Senang bertemu denganmu.', NULL),
(1, 5, 'Tôi muốn một tô phở và một ly nước.', 'I want one bowl of pho and one glass of water.', 'Saya ingin satu mangkuk pho dan satu gelas air.', NULL),
(1, 6, 'Mỗi ngày tôi học tiếng Việt mười phút.', 'Every day I study Vietnamese for ten minutes.', 'Setiap hari saya belajar bahasa Vietnam selama sepuluh menit.', NULL),
(1, 7, 'Hôm nay tôi đi học, ngày mai tôi đi làm.', 'Today I go to school, tomorrow I go to work.', 'Hari ini saya pergi ke sekolah, besok saya pergi bekerja.', NULL),
(1, 4, 'Gia đình tôi có bốn người: bố, mẹ, em gái và tôi.', 'My family has four people: father, mother, younger sister, and me.', 'Keluarga saya ada empat orang: ayah, ibu, adik perempuan, dan saya.', NULL),
(2, 9, 'Xin lỗi, khách sạn này ở đâu?', 'Excuse me, where is this hotel?', 'Permisi, hotel ini ada di mana?', NULL),
(2, 9, 'Tôi muốn đi đến sân bay bằng taxi.', 'I want to go to the airport by taxi.', 'Saya ingin pergi ke bandara dengan taksi.', NULL),
(2, 10, 'Cái này bao nhiêu tiền? Có rẻ hơn không?', 'How much is this? Is there a cheaper one?', 'Ini berapa harganya? Ada yang lebih murah?', NULL),
(2, 10, 'Tôi chỉ xem thôi, cảm ơn.', 'I am only looking, thank you.', 'Saya hanya melihat-lihat, terima kasih.', NULL);

INSERT INTO grammar_notes (level_id, topic_id, title, explanation, example_vi, example_en, example_id) VALUES
(1, 1, 'Basic sentence: Subject + Verb/Object', 'Vietnamese often uses a direct word order similar to English: subject first, then action or description.', 'Tôi học tiếng Việt.', 'I study Vietnamese.', 'Saya belajar bahasa Vietnam.'),
(1, 8, 'Using rất for very', 'Place rất before an adjective to mean very.', 'Phở rất ngon.', 'Pho is very delicious.', 'Pho sangat enak.'),
(1, 1, 'Yes/no questions with không', 'Put không at the end of a statement to turn it into a yes/no question.', 'Bạn khỏe không?', 'Are you well?', 'Apakah kamu sehat?'),
(2, 10, 'Want to with muốn', 'Use muốn before a verb or noun phrase to say want to or want.', 'Tôi muốn mua cà phê.', 'I want to buy coffee.', 'Saya ingin membeli kopi.');

INSERT INTO reviews (vocabulary_id, ease, interval_days, due_at)
SELECT id, 2.50, 0, CURDATE() FROM vocabulary;
