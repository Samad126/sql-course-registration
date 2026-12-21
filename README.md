# Universitet Kurs Qeydiyyatı Sistemi

**University Course Registration Database**

Fənn: Praktikum: Python ilə data mühəndisliyi, Payız 2026. Bu layihə universitetin Qeydiyyat ofisinin bir böyük cədvəldə saxladığı məlumatı normallaşdırılmış (3NF) relyasiyalı verilənlər bazası ilə əvəz edir.

## Komanda

| Ad                   | Tələbə ID | Hissə                          |
| -------------------- | ------------ | ------------------------------- |
| Gülər İsmayıllı | M2026200805  | Normallaşdırma, ER diaqramı  |
| Qədim Qədimli     | M2026200782  | schema.sql, data.sql            |
| Səməd Ələkbərov | M2026200777  | queries.sql, Git/README, Docker |

## İstifadə olunan DBMS

**PostgreSQL** (Docker ilə, `postgres:19` image-i).

## Repozitoriya strukturu

| Fayl                                     | Təsvir                                     |
| ---------------------------------------- | ------------------------------------------- |
| `README.md`                            | Bu fayl: komanda, DBMS, işlətmə qaydası |
| `normalization.pdf`                    | Hissə 1: anomaliyalar, 1NF, 2NF, 3NF       |
| `er_diagram.png`                       | Hissə 2: ER diaqramı                      |
| `schema.sql`                           | Hissə 3: cədvəllərin yaradılması      |
| `data.sql`                             | Hissə 4: nümunə məlumatlar              |
| `queries.sql`                          | Hissə 5: 12 sorğu (Q1–Q12)               |
| `docker-compose.yml`, `.env.example` | Lokal PostgreSQL                            |

## Quraşdırma (Setup)

Layihəni klonladıqdan sonra bir dəfə aşağıdakı əmri işə salın:

```bash
./setup.sh
```

Bu əmr git hook-larını aktivləşdirir. Hook-lar aşağıdakı qaydaları yoxlayır:

- **Branch adı:** `<type>/<qisa-kebab-izah>` (məs. `feat/add-orders-table`). Tiplər: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `hotfix`.
- **Commit mesajı:** `type(scope?): izah` (məs. `feat: add orders table`). Tiplər: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`.

## 1. Normallaşdırma

Verilənlər bazasının layihələndirilməsi zamanı üç normallaşdırma mərhələsindən istifadə edilmişdir.

### 1NF – Birinci normal forma

- Çoxqiymətli `Phones` sütunu aradan qaldırılmışdır.
- Telefon nömrələri ayrıca `student_phones` cədvəlinə köçürülmüşdür.
- Hər xanada yalnız bir qiymət saxlanılır.

### 2NF – İkinci normal forma

- Mürəkkəb açardan qismən asılılıqlar müəyyən edilmişdir.
- Tələbə və kurs məlumatları qeydiyyat məlumatlarından ayrılmışdır.
- `students`, `courses` və `enrollments` cədvəlləri formalaşdırılmışdır.

### 3NF – Üçüncü normal forma

- Tranzitiv asılılıqlar aradan qaldırılmışdır.
- Fakültə və müəllim məlumatları ayrıca cədvəllərə bölünmüşdür.
- Məlumat təkrarlanması azaldılmışdır.

## 2. Cədvəllər arasındakı əlaqələr

Verilənlər bazasında aşağıdakı əlaqələr mövcuddur:

| Əlaqə                    | Kardinallıq      |
| -------------------------- | ----------------- |
| students → student_phones | One-to-Many (1:N) |
| departments → instructors | One-to-Many (1:N) |
| instructors → courses     | One-to-Many (1:N) |
| students → enrollments    | One-to-Many (1:N) |
| courses → enrollments     | One-to-Many (1:N) |

Kurs fakültə ilə birbaşa yox, müəllim vasitəsilə əlaqəlidir (`courses.instructor_id` → `instructors.department_id`).

Tələbələr və kurslar arasında Many-to-Many (M:N) əlaqəsi `enrollments` əlaqələndirici cədvəli vasitəsilə yaradılmışdır.

## 3. ER diaqramı

Layihənin ER diaqramı dbdiagram.io vasitəsilə hazırlanmışdır.

Diaqramda bütün 6 cədvəl, onların sütunları, Primary Key (PK), Foreign Key (FK) və cədvəllər arasındakı əlaqələr göstərilmişdir.

Diaqram faylı: `er_diagram.png`

## 4. Verilənlər bazasının işə salınması (Docker)

```bash
cp .env.example .env
```

`.env` faylında `POSTGRES_USER`, `POSTGRES_PASSWORD` və `POSTGRES_DB` dəyərlərini doldurun (məsələn `student`, `student123`, `course_registration`). `.env` faylı Git-ə əlavə olunmur.

```bash
docker compose up -d
```

## 5. Faylların işlədilmə ardıcıllığı

Fayllar **boş** verilənlər bazasında bu ardıcıllıqla işlədilir: `schema.sql` → `data.sql` → `queries.sql`.

Linux / macOS / Git Bash:

```bash
docker exec -i sql_course_db psql -U <POSTGRES_USER> -d <POSTGRES_DB> < schema.sql
docker exec -i sql_course_db psql -U <POSTGRES_USER> -d <POSTGRES_DB> < data.sql
docker exec -i sql_course_db psql -U <POSTGRES_USER> -d <POSTGRES_DB> < queries.sql
```

Windows PowerShell (`<` işləmir, `Get-Content` istifadə edin):

```powershell
Get-Content schema.sql  | docker exec -i sql_course_db psql -U <POSTGRES_USER> -d <POSTGRES_DB>
Get-Content data.sql    | docker exec -i sql_course_db psql -U <POSTGRES_USER> -d <POSTGRES_DB>
Get-Content queries.sql | docker exec -i sql_course_db psql -U <POSTGRES_USER> -d <POSTGRES_DB>
```

- `schema.sql` `DROP TABLE IF EXISTS ... CASCADE` ilə başlayır, ona görə təkrar işlədilə bilər.
- `data.sql` `TRUNCATE` ilə başlayır və cədvəlləri yenidən doldurur.
- `queries.sql` sonunda UPDATE (Q11) və DELETE (Q12) var, onlar məlumatı dəyişir. Təkrar işlətməzdən əvvəl `data.sql` yenidən işlədilməlidir.
- Tam təmizləmə: `docker compose down -v`, sonra `docker compose up -d`.

## 6. Nümunə məlumatlar

4 fakültə, 6 müəllim, 15 tələbə, 10 kurs və 45 qeydiyyat (Payız 2026 və Yaz 2026). Sorğuları dəstəkləyən xüsusi hallar:

- `PHYS210` kursunun heç bir tələbəsi yoxdur (Q6).
- `S115` tələbəsi heç bir kursa yazılmayıb.
- `S101`, `S102`, `S103` tələbələri Payız 2026-da 4 kurs götürür (Q8).

## 7. Sorğular (queries.sql)

| Sorğu | Təsvir                                                                        |
| ------ | ------------------------------------------------------------------------------ |
| Q1     | Tələbələr ada görə A → Z                                                |
| Q2     | Krediti 4 və daha çox olan kurslar                                           |
| Q3     | Adı `A` hərfi ilə başlayan tələbələr (`LIKE`)                      |
| Q4     | Qeydiyyatlar: tələbə, kurs, semestr, qiymət (`JOIN`)                     |
| Q5     | Kurslar müəllim və fakültə ilə                                           |
| Q6     | Hər kursdakı tələbə sayı, 0 olanlar daxil (`LEFT JOIN` + `GROUP BY`) |
| Q7     | Ən azı 3 tələbəsi olan kursların orta qiyməti (`HAVING`)              |
| Q8     | Payız 2026-da 3-dən çox kurs götürən tələbələr                       |
| Q9     | Orta qiyməti ümumi ortadan yüksək olan tələbələr (alt sorğu)          |
| Q10    | Payız 2026 ümumi kredit, çoxdan aza                                         |
| Q11    | `UPDATE`: səhv qiymətin düzəldilməsi                                    |
| Q12    | `DELETE`: tələbənin kursdan çıxması                                    |
