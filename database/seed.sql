BEGIN;

INSERT INTO chapters (title, position) VALUES ('Танилцуулга', 1), ('Өгөгдлийн төрлүүд', 2);

-- 1. Python гэж юу вэ?
INSERT INTO topics (chapter_id, slug, title, position)
SELECT id, 'intro', '1. Python гэж юу вэ?', 1 FROM chapters WHERE position = 1;
INSERT INTO blocks (topic_id, kind, content, position)
SELECT t.id, v.kind, v.content, v.position FROM topics t, (VALUES
('text', 'Python нь өндөр түвшний программчлалын хэл бөгөөд анх 1989 онд Нидерланд программист Guido van Rossum зохиосон байдаг.
Өндөр түвшний гэдэг нь машины хэл буюу 2т-ын тооллын системтэй төстэй биш, хүний хэлтэй илүү дөхүү программчлалын хэл юм.', 1)
) AS v(kind, content, position) WHERE t.slug = 'intro';

-- 2.1.1 String гэж юу вэ?
INSERT INTO topics (chapter_id, slug, title, position)
SELECT id, 'string-intro', '2.1.1 String гэж юу вэ?', 1 FROM chapters WHERE position = 2;
INSERT INTO blocks (topic_id, kind, content, position)
SELECT t.id, v.kind, v.content, v.position FROM topics t, (VALUES
('text', 'String өгөгдлийн төрөл нь тоо, үсэг, тэмдэг зэргийг өөртөө агуулсан тэмдэгт мөр юм.
Python хэлэнд тэмдэгт мөрийг '''' эсвэл "" хашилт дотор бичдэг.
Олон мөр тэмдэгт мөрийг """ """ хашилт дотор бичдэг.
print() функцийг ашиглан хувьсагчийг эсвэл тэмдэгт мөрийг хэвлэж болно.', 1),
('text', 'Жишээ:', 2),
('code', 'өгүүлбэр1 = "Сайн уу!"
өгүүлбэр2 = ''Сайн уу!''
өгүүлбэр3 = """
Сайн уу!
Тавтай морил!!
"""
print(өгүүлбэр1)        # -> Сайн уу!
print(өгүүлбэр2)        # -> Сайн уу!
print(өгүүлбэр3)', 3),
('text', 'len() функц тэмдэгт мөрийн уртыг (зай, тэмдгийг оролцуулан) олно.', 4),
('code', 'print(len(өгүүлбэр1))   # -> 8', 5),
('text', 'String-ийг үүсгэсний дараа өөрчилж болдоггүй (immutable).
Тиймээс өгүүлбэр1[0] = "М" гэвэл TypeError алдаа гарна.', 6)
) AS v(kind, content, position) WHERE t.slug = 'string-intro';

-- 2.1.2 String индекс ба slicing
INSERT INTO topics (chapter_id, slug, title, position)
SELECT id, 'string-slicing', '2.1.2 String индекс ба slicing', 2 FROM chapters WHERE position = 2;
INSERT INTO blocks (topic_id, kind, content, position)
SELECT t.id, v.kind, v.content, v.position FROM topics t, (VALUES
('text', 'Индекс:
Тэмдэгт мөрийн нэг үсгийг индекс ашиглан авч болдог.
Индекс нь 0-ээс эхэлдэг. Мөн араас нь тоолж болох ба -1 ээс эхэлдэг.
Индексээр хандах үед [] хаалт ашиглана.', 1),
('text', 'Жишээ:', 2),
('code', 'үг = "Монгол"
print(үг[0])            # -> М
print(үг[-1])           # -> л', 3),
('text', 'Slicing:
Хэд хэдэн үсгийг хэсэглэн авахыг slicing гэнэ.
Бичиглэл: мөр[эхлэл:төгсгөл:алхам]
Эхлэл дэх үсэг орно, төгсгөл дэх үсэг орохгүй.', 4),
('text', 'Жишээ:', 5),
('code', 'print(үг[0:3])          # -> Мон
print(үг[3:])           # -> гол
print(үг[:3])           # -> Мон
print(үг[-3:])          # -> гол
print(үг[::2])          # -> Мно
print(үг[::-1])         # -> логноМ', 6)
) AS v(kind, content, position) WHERE t.slug = 'string-slicing';

-- 2.1.3 Тэмдэгт мөр залгах (concatenate)
INSERT INTO topics (chapter_id, slug, title, position)
SELECT id, 'string-concatenate', '2.1.3 Тэмдэгт мөр залгах (concatenate)', 3 FROM chapters WHERE position = 2;
INSERT INTO blocks (topic_id, kind, content, position)
SELECT t.id, v.kind, v.content, v.position FROM topics t, (VALUES
('text', '+ тэмдгээр хоёр ба түүнээс олон тэмдэгт мөрийг залгана.', 1),
('text', 'Жишээ:', 2),
('code', 'овог = "Дорж"
нэр = "Бат"
print(овог + " " + нэр)         # -> Дорж Бат', 3),
('text', '* тэмдгээр тэмдэгт мөрийг давтана.', 4),
('code', 'print("Ха" * 3)                 # -> ХаХаХа', 5),
('text', 'Тоог тэмдэгт мөртэй шууд залгаж болохгүй. str() функцээр хөрвүүлнэ.', 6),
('code', 'нас = 20
print("Нас: " + str(нас))       # -> Нас: 20', 7)
) AS v(kind, content, position) WHERE t.slug = 'string-concatenate';

-- 2.1.4 Formatted string (f-string)
INSERT INTO topics (chapter_id, slug, title, position)
SELECT id, 'string-fstring', '2.1.4 Formatted string (f-string)', 4 FROM chapters WHERE position = 2;
INSERT INTO blocks (topic_id, kind, content, position)
SELECT t.id, v.kind, v.content, v.position FROM topics t, (VALUES
('text', 'Мөрийн өмнө f бичээд, {} хаалт дотор хувьсагч эсвэл илэрхийлэл оруулна.
Тоог str() хийх шаардлагагүй тул залгахаас илүү хялбар.', 1),
('text', 'Жишээ:', 2),
('code', 'print(f"{нэр} {нас} настай.")           # -> Бат 20 настай.
print(f"Дараа жил {нас + 1} хүрнэ.")    # -> Дараа жил 21 хүрнэ.', 3),
('text', 'Хэлбэржүүлэх:', 4),
('code', 'үнэ = 1234567.891
print(f"{үнэ:.2f}")         # -> 1234567.89
print(f"{үнэ:,.1f}")        # -> 1,234,567.9
print(f"{0.256:.1%}")       # -> 25.6%
print(f"{7:03}")            # -> 007
print(f"|{нэр:<6}|")        # -> |Бат   |
print(f"|{нэр:>6}|")        # -> |   Бат|
print(f"|{нэр:^7}|")        # -> |  Бат  |', 5)
) AS v(kind, content, position) WHERE t.slug = 'string-fstring';

-- 2.1.5 String-ийн method-ууд
INSERT INTO topics (chapter_id, slug, title, position)
SELECT id, 'string-methods', '2.1.5 String-ийн method-ууд', 5 FROM chapters WHERE position = 2;
INSERT INTO blocks (topic_id, kind, content, position)
SELECT t.id, v.kind, v.content, v.position FROM topics t, (VALUES
('text', 'Method нь тухайн өгөгдөл дээр цэг (.) тавьж дууддаг функц юм.
Method-ууд анхны мөрийг өөрчлөхгүй, үр дүнг шинээр буцаана.', 1),
('heading', 'Том, жижиг үсэг', 2),
('text', 'upper() - бүх үсгийг том болгоно.', 3),
('code', 'print("сайн".upper())                   # -> САЙН', 4),
('text', 'lower() - бүх үсгийг жижиг болгоно.', 5),
('code', 'print("САЙН".lower())                   # -> сайн', 6),
('text', 'capitalize() - эхний үсгийг том, бусдыг жижиг болгоно.', 7),
('code', 'print("сАЙН УУ".capitalize())           # -> Сайн уу', 8),
('text', 'title() - үг бүрийн эхний үсгийг том болгоно.', 9),
('code', 'print("улаан баатар".title())           # -> Улаан Баатар', 10),
('text', 'swapcase() - том үсгийг жижиг, жижгийг том болгоно.', 11),
('code', 'print("Бат".swapcase())                 # -> бАТ', 12),
('text', 'casefold() - харьцуулахад зориулж жижиг болгоно (lower-оос хүчтэй).', 13),
('code', 'print("Straße".casefold())              # -> strasse', 14),
('heading', 'Хайх, тоолох', 15),
('text', 'find() - хайсан хэсгийн эхний индекс. Олдохгүй бол -1.', 16),
('code', 'print("banana".find("na"))              # -> 2', 17),
('text', 'rfind() - хамгийн сүүлийн индекс. Олдохгүй бол -1.', 18),
('code', 'print("banana".rfind("na"))             # -> 4', 19),
('text', 'index() - find-тэй адил, гэхдээ олдохгүй бол ValueError алдаа гарна.', 20),
('code', 'print("banana".index("a"))              # -> 1', 21),
('text', 'rindex() - rfind-тэй адил, олдохгүй бол алдаа гарна.', 22),
('code', 'print("banana".rindex("a"))             # -> 5', 23),
('text', 'count() - хэдэн удаа орсныг тоолно.', 24),
('code', 'print("banana".count("a"))              # -> 3', 25),
('text', 'startswith() - заасан хэсгээр эхэлсэн эсэх.', 26),
('code', 'print("main.py".startswith("main"))     # -> True', 27),
('text', 'endswith() - заасан хэсгээр төгссөн эсэх.', 28),
('code', 'print("main.py".endswith(".py"))        # -> True', 29),
('heading', 'Солих, цэвэрлэх', 30),
('text', 'replace() - нэг хэсгийг өөр хэсгээр солино.', 31),
('code', 'print("муу өдөр".replace("муу", "сайн"))    # -> сайн өдөр', 32),
('text', 'strip() - хоёр захын хоосон зайг арилгана.', 33),
('code', 'print("  сайн  ".strip())               # -> сайн', 34),
('text', 'lstrip() - зүүн захыг цэвэрлэнэ.', 35),
('code', 'print("--сайн--".lstrip("-"))           # -> сайн--', 36),
('text', 'rstrip() - баруун захыг цэвэрлэнэ.', 37),
('code', 'print("--сайн--".rstrip("-"))           # -> --сайн', 38),
('text', 'removeprefix() - эхний заасан хэсгийг хасна (Python 3.9+).', 39),
('code', 'print("test_app".removeprefix("test_")) # -> app', 40),
('text', 'removesuffix() - төгсгөлийн заасан хэсгийг хасна (Python 3.9+).', 41),
('code', 'print("app.py".removesuffix(".py"))     # -> app', 42),
('text', 'expandtabs() - tab тэмдэгтийг хоосон зайгаар солино.', 43),
('code', 'print("a\tb".expandtabs(4))             # -> a   b', 44),
('text', 'maketrans(), translate() - олон тэмдэгтийг нэг дор солино.
maketrans() солих дүрмийг үүсгэж, translate() түүнийг хэрэгжүүлнэ.', 45),
('code', 'хүснэгт = str.maketrans("abc", "123")
print("aabbcc".translate(хүснэгт))      # -> 112233', 46),
('heading', 'Хуваах, нэгтгэх', 47),
('text', 'split() - тэмдэгт мөрийг хувааж жагсаалт болгоно.', 48),
('code', 'print("а,б,в".split(","))               # -> [''а'', ''б'', ''в'']', 49),
('text', 'rsplit() - баруун талаас нь хуваана.', 50),
('code', 'print("а,б,в".rsplit(",", 1))           # -> [''а,б'', ''в'']', 51),
('text', 'splitlines() - мөр мөрөөр нь хуваана.', 52),
('code', 'print("нэг\nхоёр".splitlines())         # -> [''нэг'', ''хоёр'']', 53),
('text', 'partition() - эхний тусгаарлагчаар 3 хэсэг болгоно.', 54),
('code', 'print("a=b=c".partition("="))           # -> (''a'', ''='', ''b=c'')', 55),
('text', 'rpartition() - сүүлийн тусгаарлагчаар 3 хэсэг болгоно.', 56),
('code', 'print("a=b=c".rpartition("="))          # -> (''a=b'', ''='', ''c'')', 57),
('text', 'join() - жагсаалтын мөрүүдийг тусгаарлагчаар залгана.', 58),
('code', 'print("-".join(["2026", "12", "10"]))   # -> 2026-12-10', 59),
('heading', 'Зэрэгцүүлэх', 60),
('text', 'center() - голд байрлуулна.', 61),
('code', 'print("Бат".center(7, "*"))             # -> **Бат**', 62),
('text', 'ljust() - зүүн тийш шахаж, баруун талыг дүүргэнэ.', 63),
('code', 'print("Бат".ljust(6, "."))              # -> Бат...', 64),
('text', 'rjust() - баруун тийш шахаж, зүүн талыг дүүргэнэ.', 65),
('code', 'print("Бат".rjust(6, "."))              # -> ...Бат', 66),
('text', 'zfill() - урдаас нь 0-ээр дүүргэнэ.', 67),
('code', 'print("42".zfill(5))                    # -> 00042', 68),
('heading', 'Шалгах (True эсвэл False буцаана)', 69),
('text', 'isalpha() - зөвхөн үсэг эсэх.', 70),
('code', 'print("Бат".isalpha())                  # -> True', 71),
('text', 'isdigit() - зөвхөн цифр эсэх.', 72),
('code', 'print("123".isdigit())                  # -> True', 73),
('text', 'isdecimal() - зөвхөн аравтын тооллын цифр эсэх.', 74),
('code', 'print("²".isdecimal())                  # -> False', 75),
('text', 'isnumeric() - тоон тэмдэгт эсэх (½ гэх мэтийг оруулна).', 76),
('code', 'print("½".isnumeric())                  # -> True', 77),
('text', 'isalnum() - зөвхөн үсэг, тоо эсэх.', 78),
('code', 'print("abc123".isalnum())               # -> True', 79),
('text', 'isspace() - зөвхөн хоосон зай эсэх.', 80),
('code', 'print("   ".isspace())                  # -> True', 81),
('text', 'islower() - үсгүүд нь бүгд жижиг эсэх.', 82),
('code', 'print("сайн".islower())                 # -> True', 83),
('text', 'isupper() - үсгүүд нь бүгд том эсэх.', 84),
('code', 'print("САЙН".isupper())                 # -> True', 85),
('text', 'istitle() - үг бүр том үсгээр эхэлсэн эсэх.', 86),
('code', 'print("Улаан Баатар".istitle())         # -> True', 87),
('text', 'isidentifier() - хувьсагчийн нэр болж чадах эсэх.', 88),
('code', 'print("нэр_1".isidentifier())           # -> True', 89),
('text', 'isascii() - зөвхөн ASCII тэмдэгт эсэх (кирилл бол False).', 90),
('code', 'print("Бат".isascii())                  # -> False', 91),
('text', 'isprintable() - бүх тэмдэгт нь хэвлэгдэх боломжтой эсэх.', 92),
('code', 'print("a\nb".isprintable())             # -> False', 93),
('heading', 'Бусад', 94),
('text', 'format() - {} хаалтны оронд утга оруулна (f-string-ээс өмнөх арга).', 95),
('code', 'print("{} {} настай.".format("Бат", 20))    # -> Бат 20 настай.', 96),
('text', 'format_map() - толиос утга авч оруулна.', 97),
('code', 'print("{name}".format_map({"name": "Бат"})) # -> Бат', 98),
('text', 'encode() - тэмдэгт мөрийг bytes болгоно.', 99),
('code', 'print("Бат".encode("utf-8"))            # -> b''\xd0\x91\xd0\xb0\xd1\x82''', 100)
) AS v(kind, content, position) WHERE t.slug = 'string-methods';

COMMIT;
