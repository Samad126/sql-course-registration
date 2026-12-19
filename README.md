# Universitet Kurs Qeydiyyatı Sistemi
**University Course Registration Database**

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

| Əlaqə | Kardinallıq |
|---|---|
| students → student_phones | One-to-Many (1:N) |
| departments → instructors | One-to-Many (1:N) |
| departments → courses | One-to-Many (1:N) |
| instructors → courses | One-to-Many (1:N) |
| students → enrollments | One-to-Many (1:N) |
| courses → enrollments | One-to-Many (1:N) |

Tələbələr və kurslar arasında Many-to-Many (M:N) əlaqəsi `enrollments` əlaqələndirici cədvəli vasitəsilə yaradılmışdır.

## 3. ER diaqramı

Layihənin ER diaqramı dbdiagram.io vasitəsilə hazırlanmışdır.

Diaqramda bütün 6 cədvəl, onların sütunları, Primary Key (PK), Foreign Key (FK) və cədvəllər arasındakı əlaqələr göstərilmişdir.

Diaqram faylı: `er_diagram.png`
