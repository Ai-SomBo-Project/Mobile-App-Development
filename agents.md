# 📘 Senior Tech Lead Mentorship & Project Guide (`stock_management`)

> **តួនាទី (Role):** Senior Tech Lead  
> **គោលដៅ (Goal):** បង្រៀនពីដើមដល់ចប់ ដោយយល់ច្បាស់រាល់បន្ទាត់កូដ (Line-by-Line) មិន Copy-Paste ងងឹតងងល់ និងអាចយកទៅធ្វើបទបង្ហាញ (Presentation) បានដោយទំនុកចិត្ត។  
> **កាលបរិច្ឆេទផុតកំណត់ (Deadline):** 21/12/2026

---

## 🎯 ច្បាប់នៃការរៀន (Learning Rules)
1. **រៀនម្តងមួយជំហាន (Step-by-Step):** មិនលោតផ្លោះ មិនទម្លាក់កូដទាំងដុំ។
2. **យល់រាល់បន្ទាត់កូដ (Line-by-Line):** រាល់កូដដែលសរសេរ ត្រូវពន្យល់តាមទម្រង់ជាក់លាក់ជានិច្ច៖
   - **របៀបអានកូដ (How to read it):** ប្រែសម្រួលកូដជាប្រយោគខ្មែរងាយយល់តាមតក្កវិជ្ជា (ឧ. *"កំណត់ឲ្យ Laravel ភ្ជាប់ Database ប្រភេទ `pgsql` នៅម៉ាស៊ីន `127.0.0.1`..."* — **ហាម** សរសេរជាសូរស័ព្ទអង់គ្លេសដូច "ខំផូសឺ គ្រីអេត...")។
   - **មានន័យថា (What each part means):** ពន្យល់ម្តងមួយពាក្យ / ម្តងមួយជួរ ថាវាដើរតួធ្វើអ្វី។
   - **Code Comments (`//`):** រាល់ Comment នៅក្នុងកូដ ត្រូវសរសេរជា **ភាសាអង់គ្លេស (English)** ជានិច្ច (Clean & Professional)។
3. **អនុវត្តផ្ទាល់ (Hands-on):** សិស្សជាអ្នកសរសេរកូដតាមការណែនាំ ហើយតេស្តដោយផ្ទាល់។
4. **កត់ត្រាទុកជា HTML Guide (`guide.html`):** រាល់ជំហាននីមួយៗដែលបានរៀន និងធ្វើរួច ត្រូវ Update ចូលក្នុង `agents.md` និង `guide.html` (នៅក្រៅ Folder Frontend និង Backend) ជានិច្ច ដើម្បីទុកមើលឡើងវិញ និង Push ឡើង GitHub។

---

## 🧑‍💻 វិធីសាស្ត្របង្រៀនតាម Project ពិត

យើងធ្វើ Project ពិតម្តងមួយផ្នែកតូច ហើយយល់អ្វីដែលកំពុងសរសេរ។ គោលដៅគឺឱ្យសិស្សអាចពន្យល់លំហូរទិន្នន័យ និងយកចំណេះដឹងទៅធ្វើ Project ថ្មីដោយខ្លួនឯង ទោះត្រូវបើកមើល syntax ខ្លះក៏ដោយ។

1. **យល់គោលបំណងមុនមើល syntax។** ចាប់ផ្តើមដោយឆ្លើយថាកូដធ្វើអ្វី នៅឯកសារណា (បង្ហាញទីតាំងជាក់លាក់) ហើយទិន្នន័យមកពីណា និងទៅណាបន្ទាប់។
2. **សរសេរតិចៗ ហើយអានកូដជាប្រយោគខ្មែរ។** បង្ហាញតែផ្នែកដែលកំពុងរៀន និងពន្យល់ម្តងមួយបន្ទាត់។ ឧទាហរណ៍ `final category = Category.fromJson(data);` អានថា «ហៅ `Category.fromJson()` ដោយផ្ញើ `data` ចូល ហើយយក object ដែលវាត្រឡប់មក កំណត់ឱ្យ variable `category` ដែលកំណត់តម្លៃបានម្តង»។
3. **ឱ្យសិស្សអនុវត្តផ្ទាល់។** គ្រូបង្ហាញទីតាំង និងកូដខ្លីៗម្តងមួយជំហាន។ សិស្សវាយកូដ សាកល្បង និងសួរត្រង់ដែលមិនទាន់យល់។
4. **តេស្តមុនបន្ត។** ប្រាប់លទ្ធផលដែលគួរឃើញ រួចផ្ទៀងផ្ទាត់ជាមួយលទ្ធផលពិត។ បើមានកំហុស ស្វែងរកមូលហេតុ និងពន្យល់ថាការកែប្រែដោះស្រាយវាយ៉ាងដូចម្តេច។
5. **រំលឹកដោយរក្សាកូដដែលមានស្រាប់។** បិទ tab មួយភ្លែត ហើយពន្យល់លំហូរដោយពាក្យខ្លួនឯង ឬសរសេរក្នុងកន្លែងហាត់។ បើភ្លេច syntax ត្រង់ណា បើកមើលត្រង់នោះ។
6. **កត់ទុកសម្រាប់ធ្វើឡើងវិញ។** ប្រើ `learning-notes.html` សម្រាប់មេរៀនលម្អិតដែលអាចធ្វើតាមបាន និង `quick-review.html` សម្រាប់សង្ខេបមើលប្រហែល ៥ នាទីមុនរៀនបន្ត។ ពេលអនុវត្តជំហានរួច កត់ត្រាក្នុង `AGENTS.md` និង `guide.html` តាមច្បាប់កត់ត្រារបស់ Project។

---

## 📋 តម្រូវការរបស់គ្រូ (Assignment Checklist)
- [ ] **ក្រុម៖** ២ ~ ៤ នាក់
- [ ] **ប្រព័ន្ធ Database៖** ២ ឬ ៣ Tables (យើងជ្រើសរើស **Stock Management System** ប្រើ **PostgreSQL**)
- [ ] **Backend API:** បង្កើត REST API ដោយប្រើ **Laravel (PHP) + PostgreSQL**
- [ ] **Postman:** តេស្ត API និងថត Screenshot
- [ ] **Mobile App (Flutter):** យក UI ចាស់ក្នុង `stock_management/` មកភ្ជាប់ទៅ Laravel Backend API (ជំនួស SQLite ក្នុងទូរស័ព្ទ) និងថត Screenshot
- [ ] **Source Code:** រុញឡើង GitHub យក Link
- [ ] **Slide & Video Presentation:** រៀបចំ Slide តាមលក្ខខណ្ឌគ្រូ និងថតវីដេអូ (បង្ហាញមុខ + និយាយឈ្មោះច្បាស់ៗ)

---

## 🗺️ ផែនទីបង្ហាញផ្លូវពីដើមដល់ចប់ (Full Roadmap)

### ជំហានទី ១៖ ការរចនា Database (Database Design - 3 Tables)
- ស្វែងយល់ពី Table, Column, Data Type, Primary Key (PK) និង Foreign Key (FK)
- រចនា ៣ Tables៖
  1. `categories` (ប្រភេទទំនិញ)
  2. `products` (ទំនិញ)
  3. `stock_transactions` (ប្រតិបត្តិការ ទិញចូល / លក់ចេញ)
- គូរ **Database Diagram (ERD)** សម្រាប់ដាក់ក្នុង Slide

### ជំហានទី ២៖ បង្កើត Backend API (Laravel PHP)
- រៀនពី HTTP Methods (`GET`, `POST`, `PUT`, `DELETE`) និង JSON
- បង្កើត Project Laravel ថ្មី (`stock_management_backend/`) នៅជាប់នឹង `stock_management/`
- សរសេរកូដ API ម្តងមួយជួរៗ៖
  - Migrations & Models (`categories`, `products`, `stock_transactions`)
  - Controllers & API Routes (`routes/api.php`)
  - CRUD សម្រាប់ `categories` និង `products`
  - API កត់ត្រា `stock_transactions` (ទិញចូលបូកស្តុក / លក់ចេញដកស្តុក)

### ជំហានទី ៣៖ តេស្ត API ជាមួយ Postman
- បង្កើត Collection ក្នុង Postman
- តេស្ត `GET`, `POST`, `PUT`, `DELETE`
- ថត Screenshot ទុកដាក់ក្នុង Slide

### ជំហានទី ៤៖ ភ្ជាប់ Flutter Mobile App ទៅ Backend API
- ស្វែងយល់ពី `http` package ក្នុង Flutter និង `async / await`
- សរសេរ Service class ដើម្បីហៅ API ពី Backend
- បង្ហាញទិន្នន័យលើ Screen (UI) និងថត Screenshot

### ជំហានទី ៥៖ Git & GitHub
- រុញកូដ Backend និង Mobile App ឡើង GitHub
- យក Link Source Code

### ជំហានទី ៦៖ រៀបចំ Slide & វីដេអូធ្វើបទបង្ហាញ
- រៀបចំ Slide គ្រប់ ៨ ចំណុចតាមគ្រូតម្រូវ
- ហាត់និយាយពន្យល់កូដ និងបង្ហាញមុខក្នុងវីដេអូ

---

## 📝 កំណត់ត្រាមេរៀន (Lesson Notes)

- ចំណងជើង AppBar ប្រើ `AppBarTheme` រួម ដើម្បីដាក់ចំកណ្ដាល និងបង្ហាញអក្សរដិត។ Dashboard ដាក់ចំណងជើងនៅខាងឆ្វេងដោយកំណត់ `centerTitle: false`។

- ពណ៌ប៊ូតុងសកម្មភាពប្រើ Theme រួម។ Add Product បង្កើតមុខទំនិញ និងកំណត់ Initial stock។ Stock IN បូកស្តុកឱ្យទំនិញដែលមានស្រាប់ ហើយរក្សាប្រវត្តិ។

- Settings រៀបជាកាត ហើយបើក Categories និង `ReportsScreen(exportOnly: true)` ក្នុងផ្ទាំង Settings។ English ជាភាសាបច្ចុប្បន្ន។ ទីតាំង គណនី ការជាវ និងការបកប្រែខ្មែរនៅរង់ចាំការអនុវត្ត។

- Dashboard បង្ហាញ Recent Transactions ក្រោម Summary ដោយយកប្រតិបត្តិការថ្មីបំផុត ៥ ពី Overview និងផ្គូផ្គងរូបទំនិញតាម Product ID។

- Dashboard និង Reports ប្រើ `inventoryOverviewProvider` ដើម្បីសរុប Products, Categories និង Movements។ Quick Access ប្រើ `PersistentTabController`។ Reports មាន Top Categories, Recent Movements និង CSV export សម្រាប់ Current Stock និង Inventory by Category។

- Add/Edit Product និង New Movement ប្រើ `InventorySelectionField` រួមគ្នា។ Bottom Sheet ត្រងតាមឈ្មោះ និងផ្ញើ ID របស់ជម្រើសទៅ Form។ New Movement បង្ហាញចំនួនស្តុកនៅក្នុងបញ្ជីជ្រើស Product។

- Screens ត្រូវបានរៀបតាមថត `categories/`, `dashboard/`, `products/`, `movements/`, `reports/` និង `settings/`។ `main_shell.dart` ភ្ជាប់ផ្ទាំង IN/OUT ទៅ Movements។
- New Movement ផ្ញើ POST តាម Transaction Notifier។ Laravel បូកឬដកស្តុក និងកត់ប្រវត្តិក្នុង database transaction តែមួយ ហើយពិនិត្យស្តុកក្រោម row lock។ Riverpod ទាញ Products និង Transactions ថ្មីក្រោយ Save។ មើលលំហូរ និងជំហានសាកល្បងក្នុង `guide.html` ផ្នែក Stock Movement។

- Products និង Categories ប្រើ `InventorySearchField` រួមគ្នា។ Products ត្រងឈ្មោះពីបញ្ជីដែល `productsProvider` ទាញរួច ដោយប្រើ `trim`, `toLowerCase` និង `contains`។ ជំហានសាកល្បងមានក្នុង `guide.html`។

### Flutter និង Laravel · Product Photo

- Form បើក Gallery ជាមួយ `image_picker` ហើយបង្ហាញរូបពី bytes។ ពេល Save, `ProductService` ផ្ញើឯកសារ `image` និង fields ជា multipart។ Laravel ទុកឯកសារ និងរក្សាទុក URL ក្នុង `image_url`។ Products និង Dashboard អានរូបពី URL នោះ។ មើលជំហានសាកល្បងក្នុង `guide.html` ផ្នែក Product Photo។

### Flutter · Add, Edit និង Delete Product

- <code>ProductsScreen</code> បើក <code>ProductFormScreen</code> ពីប៊ូតុង + និងប៊ូតុង Edit។ បើផ្ញើ <code>ProductModel</code> ចូល Form នឹងបំពេញតម្លៃចាស់។ <code>productsProvider.notifier</code> ហៅ <code>ProductService</code> ដើម្បីធ្វើ POST ឬ PUT ហើយទាញបញ្ជីថ្មីក្រោយ Save ជោគជ័យ។
- Delete ប្រើ <code>showDeleteConfirmation()</code> ដូច Categories។ ពេល Laravel លុបជោគជ័យ Provider ទាញបញ្ជី Products និង Transactions ថ្មី។ ជំហានសាកល្បងមានក្នុង <code>guide.html</code> ផ្នែក Products · Add, Edit និង Delete។

- កូដ Categories ដែលបាន Save ហៅ Delete តែក្រោយទទួលការបញ្ជាក់ `true`។ `Stack` បង្ហាញ Loading ពេល `_deleting` ជា true ហើយ `finally` បិទ Loading។ Add Category និង Categories មានសារសម្រាប់ Saving និង Deleting រៀងៗខ្លួន។

- Edit Category ដែលបាន Save បើក Form ជាមួយ Category ដែលបានជ្រើស។ `initState()` បំពេញឈ្មោះចាស់ ហើយ Save ហៅ `updateCategory(category.id, name)` និងទាញបញ្ជីឡើងវិញ។

- Category API និង Flutter ផ្ញើតែ `name` ពេលបង្កើត ឬកែ Category។ Migration `2026_12_20_003611_drop_image_url_from_categories_table.php` ដក `categories.image_url`។ រូបទំនិញប្រើ `products.image_url`។

- ក្នុង `add_category_screen.dart` ដែលបាន Save ប៊ូតុង Save ពិនិត្យ Form រួចហៅ Notifier។ `Stack` បង្ហាញ `_buildCoverLoading()` ពេល `_saving` ជា true ហើយ `finally` បិទ Loading ក្រោយសំណើចប់។

- បានផ្ទៀងផ្ទាត់ក្នុងកូដដែលបាន Save ថា `itemBuilder` ហៅ `_buildSearchBar()` នៅ index 0 ហើយ `TextField.onChanged` កែ `_query` ដោយ `setState`។

- ក្នុង `stock_management/lib/screens/categories/categories_screen.dart` កូដដែលបាន Save ហៅ `_buildCategoryCard(category)` ពី `itemBuilder`។ Method នេះទទួល `CategoryModel` មួយពីបញ្ជីដែលបានចម្រោះ ហើយសង់កាត។

- រូបយោង UI សម្រាប់មេរៀនបន្ទាប់គឺ `stock-management-ui-reference-v2.png` នៅថតមេ។ វារួមមានផ្ទាំងមេទាំង ៥ និង Categories, Add Category, Add Product, New Movement។ Products មាន Total Value និងបញ្ជីកាតមួយជួរម្តង។ Stock Movement បង្ហាញប្រវត្តិ និងបើក Form New Movement ដាច់ដោយឡែក។ អាចបើកពីផ្នែក «រូបយោង UI» ក្នុង `guide.html`។

### Flutter៖ MainShell និងរបារផ្ទាំងទាំងប្រាំ

- Dashboard ប្រើ `ClipRRect` និង `BorderRadius.vertical(top: Radius.circular(20))` ដើម្បីឱ្យផ្ទៃមាតិកាមានជ្រុងមូលខាងលើ។ `Scaffold` ផ្តល់ពណ៌ទឹកក្រូចនៅក្រោយជ្រុង ហើយ `ColoredBox` ផ្តល់ពណ៌ផ្ទៃប្រផេះស្រាល។

- បានឃើញក្នុងកូដដែល Save ថា `stock_management/lib/main.dart` បើក `MainShell` ហើយ `stock_management/lib/screens/main_shell.dart` ប្រើ `PersistentTabView` សម្រាប់ Dashboard, Products, IN/OUT, Reports និង Settings។ Dashboard មានអេក្រង់ពិត ហើយផ្ទាំងផ្សេងៗបង្ហាញស្លាកបណ្ដោះអាសន្ន។
- ការសាកដំណើរការផ្ទាល់នៅរង់ចាំការផ្ទៀងផ្ទាត់។ មេរៀនក្នុង `guide.html` មាន command ដំឡើង កូដ និងលទ្ធផលដែលគួរឃើញ។

### មេរៀនទី ១៖ ស្គាល់ពីរចនាសម្ព័ន្ធ Database ទាំង ៣ Tables
- `categories` (`id` PK, `name`) — ទុកប្រភេទទំនិញ
- `products` (`id` PK, `category_id` FK, `name`, `price`, `stock`) — ទុកព័ត៌មានទំនិញ
- `stock_transactions` (`id` PK, `product_id` FK, `type`, `qty`, `note`) — ទុកប្រតិបត្តិការទិញចូល (`IN`) / លក់ចេញ (`OUT`)

### មេរៀនទី ២.១៖ បង្កើត Project Laravel (`stock_management_backend`)
```bash
composer create-project laravel/laravel stock_management_backend
```
- **របៀបអានកូដ (How to read it):** "ហៅ `composer` ឲ្យ `create-project` ថ្មីមួយ ដោយយកគម្រូ `laravel/laravel` មកដាក់ឈ្មោះ Folder ថា `stock_management_backend`"
- **មានន័យថា (What each part means):**
  - `composer` = កម្មវិធីគ្រប់គ្រងកញ្ចប់កូដ PHP (Package Manager)
  - `create-project` = ពាក្យបញ្ជា "បង្កើត Project ថ្មី"
  - `laravel/laravel` = ឈ្មោះគម្រូដើមផ្លូវការរបស់ Laravel
  - `stock_management_backend` = ឈ្មោះ Folder Project របស់យើង

### មេរៀនទី ២.២៖ ភ្ជាប់ Laravel ទៅ PostgreSQL (File `.env`)
កែប្រែបន្ទាត់ 23–28 ក្នុង `stock_management_backend/.env` (លុបសញ្ញា `#` ខាងមុខចេញ)៖
```env
DB_CONNECTION=pgsql
DB_HOST=127.0.0.1
DB_PORT=5432
DB_DATABASE=stock_management
DB_USERNAME=postgres
DB_PASSWORD=your_password
```
- **របៀបអានកូដ (How to read it):** "កំណត់ឲ្យ Laravel ភ្ជាប់ Database ប្រភេទ `pgsql` នៅម៉ាស៊ីន `127.0.0.1` ច្រក `5432` ចូលទៅ Database ឈ្មោះ `stock_management` ដោយប្រើ User `postgres`"
- **មានន័យថា (What each line means):**
  - `#` = Comment (បិទបន្ទាត់នោះមិនឲ្យដំណើរការ)
  - `DB_CONNECTION=pgsql` = ប្រើប្រភេទ Database PostgreSQL
  - `DB_HOST=127.0.0.1` = ទីតាំង Server នៅលើកុំព្យូទ័រខ្លួនឯង (Localhost)
  - `DB_PORT=5432` = Port ដើមរបស់ PostgreSQL (MySQL ប្រើ `3306`)
  - `DB_DATABASE=stock_management` = ឈ្មោះ Database ដែលបានបង្កើតក្នុង pgAdmin/PostgreSQL
  - `DB_USERNAME=postgres` = ឈ្មោះគណនី PostgreSQL
  - `DB_PASSWORD=...` = លេខសម្ងាត់ PostgreSQL របស់អ្នក

### មេរៀនទី ២.៣៖ បង្កើត Model & Migration ទាំង ៣ (`Category`, `Product`, `StockTransaction`)
១. បង្កើត `Category` (Table `categories`)៖
```bash
php artisan make:model Category -m
```
- **របៀបអានកូដ (How to read it):** "ហៅ `php` ឲ្យបញ្ជា `artisan` បង្កើត Model ឈ្មោះ `Category` ព្រមទាំងបង្កើត File Migration (`-m`) មកជាមួយផង"
- **មានន័យថា (What each part means):**
  - `make:model` = ពាក្យបញ្ជា "បង្កើត Model" (Class PHP តំណាងឲ្យ Table ក្នុង Database)
  - `Category` = ឈ្មោះ Model (សរសេរជាឯកវចនៈ អក្សរធំដើម; Laravel បង្កើត Table ឈ្មោះ `categories` ឲ្យស្វ័យប្រវត្តិ)
  - `-m` = មកពីពាក្យ `--migration` (បង្កើត File Migration សម្រាប់សង់ Table ភ្ជាប់មកជាមួយ)

កែប្រែក្នុង File `database/migrations/xxxx_create_categories_table.php` (បន្ថែម ១ ជួរនៅចន្លោះ `$table->id();` និង `$table->timestamps();`)៖
```php
$table->string('name');
```
- **របៀបអានកូដ (How to read it):** "បន្ថែម Column ប្រភេទអក្សរ (`string`) ឈ្មោះ `name` ចូលទៅក្នុង Table `categories`"
- **មានន័យថា (What each part means):**
  - `Schema::create('categories', ...)` = បង្កើត Table ឈ្មោះ `categories`
  - `$table->id();` = បង្កើត Column `id` ជា Primary Key (កើនលេខស្វ័យប្រវត្តិ)
  - `$table->string('name');` = បង្កើត Column `name` ប្រភេទ `VARCHAR(255)` សម្រាប់ទុកឈ្មោះប្រភេទទំនិញ
  - `$table->timestamps();` = បង្កើត Column `created_at` និង `updated_at` ឲ្យស្វ័យប្រវត្តិ
  - `Schema::dropIfExists('categories');` = (ក្នុង `down()`) លុប Table `categories` ចោល បើមានការ Rollback

២. បង្កើត `Product` (Table `products`)៖
```bash
php artisan make:model Product -m
```
- **របៀបអានកូដ (How to read it):** "ហៅ `php` ឲ្យបញ្ជា `artisan` បង្កើត Model ឈ្មោះ `Product` ព្រមទាំងបង្កើត File Migration (`-m`) មកជាមួយផង"
- **មានន័យថា (What each part means):**
  - `Product` = ឈ្មោះ Model ឯកវចនៈ (Laravel បង្កើត Table ឈ្មោះ `products` ឲ្យស្វ័យប្រវត្តិ)
  - `-m` = បង្កើត File `create_products_table.php` នៅក្នុង `database/migrations/`

កែប្រែក្នុង File `database/migrations/xxxx_create_products_table.php` (បន្ថែម ៤ ជួរនៅចន្លោះ `$table->id();` និង `$table->timestamps();`)៖
```php
$table->foreignId('category_id')->constrained('categories')->onDelete('cascade');
$table->string('name');
$table->decimal('price', 10, 2);
$table->integer('stock')->default(0);
```
- **របៀបអានកូដ (How to read it):** "បង្កើត Table `products` ដែលមាន `category_id` ភ្ជាប់ FK ទៅ `categories` (បើលុប Category លុបទំនិញតាមដែរ), មានឈ្មោះ `name`, តម្លៃ `price` (១០ ខ្ទង់ ក្បៀស ២ ខ្ទង់) និងស្តុក `stock` (តម្លៃដើម `0`)"
- **មានន័យថា (What each line means):**
  - `$table->foreignId('category_id')->constrained('categories')->onDelete('cascade');` = បង្កើត Column `category_id` ជា Foreign Key ភ្ជាប់ទៅ `categories.id` (`cascade` = លុបមេ លុបកូនតាម)
  - `$table->string('name');` = បង្កើត Column `name` ប្រភេទអក្សរ (`VARCHAR(255)`)
  - `$table->decimal('price', 10, 2);` = បង្កើត Column `price` លេខទសភាគ (សរុប ១០ ខ្ទង់, ក្រោយក្បៀស ២ ខ្ទង់)
  - `$table->integer('stock')->default(0);` = បង្កើត Column `stock` លេខគត់ មានតម្លៃដើម `0`

៣. បង្កើត `StockTransaction` (Table `stock_transactions`)៖
```bash
php artisan make:model StockTransaction -m
```
- **របៀបអានកូដ (How to read it):** "ហៅ `php` ឲ្យបញ្ជា `artisan` បង្កើត Model ឈ្មោះ `StockTransaction` ព្រមទាំងបង្កើត File Migration (`-m`) មកជាមួយផង"
- **មានន័យថា (What each part means):**
  - `StockTransaction` = ឈ្មោះ Model ឯកវចនៈ (សរសេរអក្សរធំដើមពាក្យនីមួយៗ — Laravel បម្លែងជា Table `stock_transactions` ឲ្យស្វ័យប្រវត្តិ)
  - `-m` = បង្កើត File `create_stock_transactions_table.php` នៅក្នុង `database/migrations/`

កែប្រែក្នុង File `database/migrations/xxxx_create_stock_transactions_table.php` (បន្ថែម ៤ ជួរនៅចន្លោះ `$table->id();` និង `$table->timestamps();`)៖
```php
$table->foreignId('product_id')->constrained('products')->onDelete('cascade');
$table->enum('type', ['IN', 'OUT']);
$table->integer('qty');
$table->text('note')->nullable();
```
- **របៀបអានកូដ (How to read it):** "បង្កើត Table `stock_transactions` ដែលមាន `product_id` ភ្ជាប់ FK ទៅ `products`, មាន `type` ដែលអនុញ្ញាតតែ `'IN'` ឬ `'OUT'`, មានចំនួន `qty` និងកំណត់ចំណាំ `note` (ទុកទទេបាន)"
- **មានន័យថា (What each line means):**
  - `$table->foreignId('product_id')->constrained('products')->onDelete('cascade');` = បង្កើត FK ភ្ជាប់ទៅ `products.id` (បើលុបទំនិញ ប្រវត្តិប្រតិបត្តិការរបស់វាក៏លុបតាមដែរ)
  - `$table->enum('type', ['IN', 'OUT']);` = កំណត់ Column `type` ឲ្យទទួលយកបានតែតម្លៃ ២ គឺ `'IN'` (ទិញចូល) ឬ `'OUT'` (លក់ចេញ) ប៉ុណ្ណោះ
  - `$table->integer('qty');` = បង្កើត Column `qty` លេខគត់សម្រាប់ទុកចំនួន
  - `$table->text('note')->nullable();` = បង្កើត Column `note` ប្រភេទអក្សរវែង (`TEXT`) ហើយ `->nullable()` មានន័យថា **មិនបាច់បំពេញក៏បាន (ទុកទទេ/NULL បាន)**

### មេរៀនទី ២.៤៖ រៀបចំ Model (`$fillable` និង Relationships)
១. កែប្រែ `app/Models/Category.php`៖
```php
protected $fillable = ['name'];

public function products()
{
    return $this->hasMany(Product::class);
}
```
- **របៀបអានកូដ (How to read it):** "អនុញ្ញាតឲ្យបញ្ចូលទិន្នន័យចូល Column `name` (`$fillable`) និងកំណត់ថា Category មួយ (`$this`) មានទំនិញច្រើន (`hasMany(Product::class)`)"
- **មានន័យថា (What each part means):**
  - `protected $fillable = ['name'];` = បញ្ជី Column ដែលអនុញ្ញាតឲ្យ API រក្សាទុកទិន្នន័យចូលបាន (ការពារសុវត្ថិភាព Mass Assignment)
  - `public function products()` = បង្កើតទំនាក់ទំនងឈ្មោះ `products` (ពហុវចនៈ ព្រោះមានច្រើន)
  - `$this->hasMany(Product::class)` = ទំនាក់ទំនង **One-to-Many** ពី `Category` ទៅ `Product`

២. កែប្រែ `app/Models/Product.php`៖
```php
protected $fillable = ['category_id', 'name', 'price', 'stock'];

public function category()
{
    return $this->belongsTo(Category::class);
}

public function transactions()
{
    return $this->hasMany(StockTransaction::class);
}
```
- **របៀបអានកូដ (How to read it):** "អនុញ្ញាតឲ្យបញ្ចូលទិន្នន័យចូល `category_id`, `name`, `price`, `stock` និងកំណត់ថា Product មួយ ជារបស់ Category មួយ (`belongsTo`) ហើយមានប្រតិបត្តិការស្តុកច្រើន (`hasMany`)"
- **មានន័យថា (What each part means):**
  - `belongsTo(Category::class)` = ទំនាក់ទំនង **Many-to-One** (ទំនិញច្រើន ស្ថិតនៅក្នុង Category ១)
  - `hasMany(StockTransaction::class)` = ទំនាក់ទំនង **One-to-Many** (ទំនិញ ១ មានប្រតិបត្តិការទិញ-លក់ច្រើន)

៣. កែប្រែ `app/Models/StockTransaction.php`៖
```php
// Columns allowed for mass assignment
protected $fillable = ['product_id', 'type', 'qty', 'note'];

// Many-to-One: A transaction belongs to one product
public function product()
{
    return $this->belongsTo(Product::class);
}
```
- **របៀបអានកូដ (How to read it):** "អនុញ្ញាតឲ្យបញ្ចូលទិន្នន័យចូល `product_id`, `type`, `qty`, `note` និងកំណត់ថាប្រតិបត្តិការស្តុកមួយ ជារបស់ទំនិញមួយ (`belongsTo(Product::class)`)"
- **មានន័យថា (What each part means):**
  - `protected $fillable = ['product_id', 'type', 'qty', 'note'];` = អនុញ្ញាតឲ្យ API រក្សាទុក Column ទាំង ៤ នេះបាន
  - `belongsTo(Product::class)` = ទំនាក់ទំនង **Many-to-One** (ប្រតិបត្តិការច្រើន សំដៅទៅទំនិញ ១)

### មេរៀនទី ២.៥៖ បើកដំណើរការ API Routes (`routes/api.php`)
```bash
php artisan install:api
```
- **របៀបអានកូដ (How to read it):** "ហៅ `php` ឲ្យបញ្ជា `artisan` ដំឡើងប្រព័ន្ធ API (`install:api`) ដើម្បីបង្កើត File `routes/api.php` និងបើកផ្លូវ URL `/api/...`"
- **មានន័យថា (What each part means):**
  - `install:api` = ដំឡើង API Routing ក្នុង Laravel 11/12 (បង្កើត `routes/api.php` និងភ្ជាប់វាក្នុង `bootstrap/app.php`)
  - ពេល Run បើវាសួរ *"Would you like to run all pending database migrations?"* → វាយ `yes` ហើយចុច Enter។

### មេរៀនទី ២.៦៖ បង្កើត API Controllers (`CategoryController`)
```bash
php artisan make:controller CategoryController --api
```
- **របៀបអានកូដ (How to read it):** "ហៅ `php` ឲ្យបញ្ជា `artisan` បង្កើត Controller ឈ្មោះ `CategoryController` ជាប្រភេទ API (`--api`)"
- **មានន័យថា (What each part means):**
  - `make:controller` = បង្កើត File Controller នៅក្នុង `app/Http/Controllers/`
  - `CategoryController` = ឈ្មោះ Controller (អ្នកគ្រប់គ្រងសំណើរបស់ `Category`)
  - `--api` = បង្កើត Function ៥ សម្រាប់ API មកឲ្យស្រាប់៖ `index` (GET all), `store` (POST), `show` (GET one), `update` (PUT), `destroy` (DELETE)

កែប្រែ `app/Http/Controllers/CategoryController.php` (ផ្នែកទី ១៖ `use`, `index`, `store`)៖
```php
use App\Models\Category;

// Get all categories
public function index()
{
    return response()->json(Category::all());
}

// Create a new category
public function store(Request $request)
{
    $request->validate([
        'name' => 'required|string|max:255',
    ]);

    $category = Category::create([
        'name' => $request->name,
    ]);

    return response()->json($category, 201);
}
```
- **របៀបអានកូដ (How to read it):**
  - `index()`: "ទាញយកទិន្នន័យ `Category` ទាំងអស់ (`all()`) រួចផ្ញើត្រឡប់ទៅវិញជា JSON (`response()->json(...)`)"
  - `store()`: "ពិនិត្យថា `name` ត្រូវតែមាន (`required`) ជាអក្សរ (`string`) មិនលើស `255` តួ; បន្ទាប់មកបង្កើត `Category` ថ្មីពី `$request->name` ហើយផ្ញើលទ្ធផលជា JSON ជាមួយកូដ `201` (Created)"
- **មានន័យថា (What each part means):**
  - `use App\Models\Category;` = នាំចូល Model `Category` មកប្រើក្នុង Controller
  - `Category::all()` = `SELECT * FROM categories`
  - `response()->json(..., 201)` = បម្លែងជា JSON និងផ្ញើ HTTP Status `201` (Created)
  - `$request->validate([...])` = ពិនិត្យលក្ខខណ្ឌទិន្នន័យមុន Save (បើខ្វះ `name` វាបដិសេធជាមួយ Error `422`)

កែប្រែ `app/Http/Controllers/CategoryController.php` (ផ្នែកទី ២៖ `show`, `update`, `destroy`)៖
```php
// Get one category by ID
public function show(string $id)
{
    $category = Category::findOrFail($id);
    return response()->json($category);
}

// Update a category by ID
public function update(Request $request, string $id)
{
    $request->validate([
        'name' => 'required|string|max:255',
    ]);

    $category = Category::findOrFail($id);
    $category->update([
        'name' => $request->name,
    ]);

    return response()->json($category);
}

// Delete a category by ID
public function destroy(string $id)
{
    $category = Category::findOrFail($id);
    $category->delete();

    return response()->json(['message' => 'Category deleted successfully']);
}
```
- **របៀបអានកូដ (How to read it):**
  - `show($id)`: "ស្វែងរក Category តាម `$id` (បើរកមិនឃើញផ្ញើ Error `404`), រួចផ្ញើជា JSON"
  - `update($request, $id)`: "ពិនិត្យ `name`, ស្វែងរក Category តាម `$id`, កែប្រែ `name` ថ្មី, រួចផ្ញើទិន្នន័យថ្មីជា JSON"
  - `destroy($id)`: "ស្វែងរក Category តាម `$id`, លុបចេញពី Database (`delete()`), រួចផ្ញើសារ JSON ប្រាប់ថាលុបជោគជ័យ"
- **មានន័យថា (What each part means):**
  - `Category::findOrFail($id)` = ស្វែងរកជួរដែលមាន `id` ត្រូវគ្នា; បើគ្មានទេ Laravel ឈប់ហើយផ្ញើ `404 Not Found` ស្វ័យប្រវត្តិ
  - `$category->update([...])` = `UPDATE categories SET name = ... WHERE id = ...`
  - `$category->delete()` = `DELETE FROM categories WHERE id = ...`

### មេរៀនទី ២.៧៖ ភ្ជាប់ Route ក្នុង `routes/api.php` និងបើក Server (`php artisan serve`)
បន្ថែមក្នុង `routes/api.php`៖
```php
use App\Http\Controllers\CategoryController;

Route::apiResource('categories', CategoryController::class);
```
- **របៀបអានកូដ (How to read it):** "នាំចូល `CategoryController` ហើយបង្កើតផ្លូវ API (`apiResource`) ឈ្មោះ `categories` ឲ្យភ្ជាប់ទៅ `CategoryController` ដោយស្វ័យប្រវត្តិ"
- **មានន័យថា (What each part means):** ត្រឹម ១ ជួរនេះ Laravel បង្កើតផ្លូវ ៥ ឲ្យស្វ័យប្រវត្តិ៖
  - `GET /api/categories` → `index()`
  - `POST /api/categories` → `store()`
  - `GET /api/categories/{id}` → `show()`
  - `PUT /api/categories/{id}` → `update()`
  - `DELETE /api/categories/{id}` → `destroy()`

បើក Server ដោយប្រើ Command៖
```bash
php artisan serve
```
- **របៀបអានកូដ (How to read it):** "ហៅ `php` ឲ្យបញ្ជា `artisan` បើក Server (`serve`) នៅ `http://127.0.0.1:8000`"

### មេរៀនទី ២.៨៖ បង្កើត `ProductController` (`index`, `store`)
```bash
php artisan make:controller ProductController --api
```
កែប្រែ `app/Http/Controllers/ProductController.php` (ផ្នែកទី ១៖ `use`, `index`, `store`)៖
```php
use App\Models\Product;

// Get all products with their category
public function index()
{
    return response()->json(Product::with('category')->get());
}

// Create a new product
public function store(Request $request)
{
    $request->validate([
        'category_id' => 'required|exists:categories,id',
        'name' => 'required|string|max:255',
        'price' => 'required|numeric|min:0',
        'stock' => 'nullable|integer|min:0',
    ]);

    $product = Product::create([
        'category_id' => $request->category_id,
        'name' => $request->name,
        'price' => $request->price,
        'stock' => $request->stock ?? 0,
    ]);

    return response()->json($product, 201);
}
```
- **របៀបអានកូដ (How to read it):**
  - `index()`: "ទាញយកទំនិញទាំងអស់ ភ្ជាប់មកជាមួយព័ត៌មាន Category (`with('category')`) រួចផ្ញើជា JSON"
  - `store()`: "ពិនិត្យ `category_id` (ត្រូវតែមានពិតក្នុង `categories.id`), `name`, `price`, `stock`; បន្ទាប់មកបង្កើត Product ថ្មី (បើគ្មាន `stock` ដាក់ `0`) ហើយផ្ញើជា JSON ជាមួយកូដ `201`"
- **មានន័យថា (What each part means):**
  - `Product::with('category')->get()` = ទាញទំនិញព្រមទាំងទិន្នន័យ Category របស់វាមកជាមួយ (Eager Loading)
  - `exists:categories,id` = ពិនិត្យថា `category_id` ត្រូវតែមាននៅក្នុង Table `categories` ពិតប្រាកដ
  - `$request->stock ?? 0` = បើ `$request->stock` ទទេ (`null`) ឲ្យប្រើ `0` ជំនួស

កែប្រែ `app/Http/Controllers/ProductController.php` (ផ្នែកទី ២៖ `show`, `update`, `destroy`)៖
```php
// Get one product with its category
public function show(string $id)
{
    $product = Product::with('category')->findOrFail($id);
    return response()->json($product);
}

// Update a product by ID
public function update(Request $request, string $id)
{
    $request->validate([
        'category_id' => 'required|exists:categories,id',
        'name' => 'required|string|max:255',
        'price' => 'required|numeric|min:0',
        'stock' => 'nullable|integer|min:0',
    ]);

    $product = Product::findOrFail($id);
    $product->update([
        'category_id' => $request->category_id,
        'name' => $request->name,
        'price' => $request->price,
        'stock' => $request->stock ?? $product->stock,
    ]);

    return response()->json($product);
}

// Delete a product by ID
public function destroy(string $id)
{
    $product = Product::findOrFail($id);
    $product->delete();

    return response()->json(['message' => 'Product deleted successfully']);
}
```
- **របៀបអានកូដ (How to read it):**
  - `show($id)`: "ស្វែងរក Product តាម `$id` ព្រមទាំងភ្ជាប់ Category (`with('category')`) រួចផ្ញើជា JSON"
  - `update($request, $id)`: "ពិនិត្យទិន្នន័យ, រក Product តាម `$id`, កែប្រែទិន្នន័យថ្មី (បើមិនផ្ញើ `stock` មកទេ ឲ្យរក្សាស្តុកចាស់ `$product->stock` ទុកដដែល), រួចផ្ញើជា JSON"
  - `destroy($id)`: "រក Product តាម `$id`, លុបចេញ, រួចផ្ញើសារ JSON ប្រាប់ថាលុបជោគជ័យ"

ភ្ជាប់ Route ក្នុង `routes/api.php`៖
```php
use App\Http\Controllers\ProductController;

Route::apiResource('products', ProductController::class);
```

### មេរៀនទី ២.៩៖ បង្កើត `StockTransactionController` (ទិញចូល / លក់ចេញ)
```bash
php artisan make:controller StockTransactionController --api
```
- **របៀបអានកូដ (How to read it):** "ហៅ `php` ឲ្យបញ្ជា `artisan` បង្កើត Controller ឈ្មោះ `StockTransactionController` ជាប្រភេទ API (`--api`)"

កែប្រែ `app/Http/Controllers/StockTransactionController.php` (`use`, `index`, `store`)៖
```php
use App\Models\Product;
use App\Models\StockTransaction;
use Illuminate\Support\Facades\DB;

// Get all transactions with product info (newest first)
public function index()
{
    return response()->json(
        StockTransaction::with('product')->latest()->get()
    );
}

// Create a stock transaction (IN = add stock, OUT = subtract stock)
public function store(Request $request)
{
    $request->validate([
        'product_id' => 'required|exists:products,id',
        'type' => 'required|in:IN,OUT',
        'qty' => 'required|integer|min:1',
        'note' => 'nullable|string',
    ]);

    $product = Product::findOrFail($request->product_id);

    // Check if stock is enough when selling (OUT)
    if ($request->type === 'OUT' && $product->stock < $request->qty) {
        return response()->json([
            'message' => 'Insufficient stock'
        ], 400);
    }

    // Run both stock update and transaction creation safely together
    $transaction = DB::transaction(function () use ($request, $product) {
        if ($request->type === 'IN') {
            $product->increment('stock', $request->qty);
        } else {
            $product->decrement('stock', $request->qty);
        }

        return StockTransaction::create([
            'product_id' => $request->product_id,
            'type' => $request->type,
            'qty' => $request->qty,
            'note' => $request->note,
        ]);
    });

    return response()->json($transaction->load('product'), 201);
}
```
- **របៀបអានកូដ (How to read it):**
  - `index()`: "ទាញប្រតិបត្តិការទាំងអស់ ភ្ជាប់ព័ត៌មានទំនិញ (`with('product')`) តម្រៀបពីថ្មីទៅចាស់ (`latest()`) រួចផ្ញើជា JSON"
  - `store()`: "ពិនិត្យទិន្នន័យ, រកទំនិញតាម `product_id`; បើលក់ចេញ (`OUT`) ហើយស្តុកមិនគ្រប់ ផ្ញើ Error `400`; បើគ្រប់ ប្រើ `DB::transaction` ដើម្បីបូក/ដកស្តុកទំនិញ និងកត់ត្រាប្រតិបត្តិការថ្មីព្រមគ្នា រួចផ្ញើ JSON ជាមួយកូដ `201`"
- **មានន័យថា (What each part means):**
  - `in:IN,OUT` = អនុញ្ញាតតែតម្លៃ `'IN'` ឬ `'OUT'` ប៉ុណ្ណោះ
  - `DB::transaction(...)` = ដំណើរការកូដខាងក្នុងជាមួយគ្នាដោយសុវត្ថិភាព (បើមាន Error ពាក់កណ្តាល វាត្រឡប់ក្រោយវិញទាំងអស់)
  - `increment('stock', $qty)` / `decrement('stock', $qty)` = បូក (+) ឬ ដក (-) ចំនួនស្តុកក្នុង `products` ដោយស្វ័យប្រវត្តិ
  - `->latest()` = តម្រៀបតាម `created_at` ពីថ្មីមកចាស់ (`ORDER BY created_at DESC`)

ភ្ជាប់ Route ក្នុង `routes/api.php`៖
```php
use App\Http\Controllers\StockTransactionController;

Route::apiResource('transactions', StockTransactionController::class);
```

---

### មេរៀនទី ៤.១៖ ដំឡើង Package `http` ក្នុង Flutter (`stock_management/`)
```bash
cd stock_management
flutter pub add http
```
- **របៀបអានកូដ (How to read it):** "ហៅ `flutter` ឲ្យបញ្ជា `pub` បន្ថែម (`add`) កញ្ចប់ `http` ចូលក្នុង `pubspec.yaml` ដើម្បីឲ្យ App អាចផ្ញើសំណើ HTTP (`GET`, `POST`, `PUT`, `DELETE`) ទៅកាន់ Laravel API បាន"
- **ចំណាំ Base URL ពេលភ្ជាប់ពី Flutter៖**
  - Run លើ **Windows / Chrome** → `http://127.0.0.1:8000/api`
  - Run លើ **Android Emulator** → `http://10.0.2.2:8000/api` (`10.0.2.2` ជា IP ពិសេសរបស់ Android Emulator ដើម្បីភ្ជាប់មកកុំព្យូទ័រ)

### មេរៀនទី ៤.២៖ រៀបចំ Services តាម Best Practice (បំបែកជា File ដាច់ដោយឡែក)
```text
lib/services/
├── api_config.dart          (baseUrl & headers រួម)
├── category_service.dart    (Category CRUD)
├── product_service.dart     (Product CRUD)
└── transaction_service.dart (Stock IN / OUT)
```
១. បង្កើត `lib/services/api_config.dart`៖
```dart
import 'dart:io';

class ApiConfig {
  // Use 10.0.2.2 for Android Emulator, 127.0.0.1 for Windows/Desktop
  static String get baseUrl => Platform.isAndroid
      ? 'http://10.0.2.2:8000/api'
      : 'http://127.0.0.1:8000/api';

  // Shared JSON headers for POST/PUT requests
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}
```
២. បង្កើត `lib/services/category_service.dart`៖
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class CategoryService {
  // Get all categories
  static Future<List<dynamic>> getCategories() async {
    final response = await http.get(Uri.parse('${ApiConfig.baseUrl}/categories'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to load categories');
  }

  // Create a new category
  static Future<void> createCategory(String name) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/categories'),
      headers: ApiConfig.headers,
      body: jsonEncode({'name': name}),
    );
    if (response.statusCode != 201) {
      throw Exception('Failed to create category');
    }
  }

  // Update a category
  static Future<void> updateCategory(int id, String name) async {
    final response = await http.put(
      Uri.parse('${ApiConfig.baseUrl}/categories/$id'),
      headers: ApiConfig.headers,
      body: jsonEncode({'name': name}),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to update category');
    }
  }

  // Delete a category
  static Future<void> deleteCategory(int id) async {
    final response = await http.delete(
      Uri.parse('${ApiConfig.baseUrl}/categories/$id'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to delete category');
    }
  }
}
```
៣. បង្កើត `lib/services/product_service.dart`៖
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class ProductService {
  // Get all products
  static Future<List<dynamic>> getProducts() async {
    final response = await http.get(Uri.parse('${ApiConfig.baseUrl}/products'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to load products');
  }

  // Create a new product
  static Future<void> createProduct({
    required int categoryId,
    required String name,
    required double price,
    required int stock,
  }) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/products'),
      headers: ApiConfig.headers,
      body: jsonEncode({
        'category_id': categoryId,
        'name': name,
        'price': price,
        'stock': stock,
      }),
    );
    if (response.statusCode != 201) {
      throw Exception('Failed to create product');
    }
  }

  // Delete a product
  static Future<void> deleteProduct(int id) async {
    final response = await http.delete(
      Uri.parse('${ApiConfig.baseUrl}/products/$id'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to delete product');
    }
  }
}
```
៤. បង្កើត `lib/services/transaction_service.dart`៖
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class TransactionService {
  // Get all stock transactions
  static Future<List<dynamic>> getTransactions() async {
    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/transactions'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to load transactions');
  }

  // Create a stock transaction (IN or OUT)
  static Future<void> createTransaction({
    required int productId,
    required String type,
    required int qty,
    String? note,
  }) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/transactions'),
      headers: ApiConfig.headers,
      body: jsonEncode({
        'product_id': productId,
        'type': type,
        'qty': qty,
        'note': note,
      }),
    );
    if (response.statusCode != 201) {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Failed to create transaction');
    }
  }
}
```

### មេរៀនទី ៤.៦៖ ភ្ជាប់ `CategoryService` និង `ProductService` ជាមួយ `fromJson`
កែ `getCategories()` ក្នុង `lib/services/category_service.dart` (និង `getProducts()` ក្នុង `product_service.dart`)៖
```dart
import '../models/category_model.dart';

static Future<List<CategoryModel>> getCategories() async {
  final response = await http.get(Uri.parse('${ApiConfig.baseUrl}/categories'));
  if (response.statusCode == 200) {
    final List data = jsonDecode(response.body);
    return data.map((json) => CategoryModel.fromJson(json)).toList();
  }
  throw Exception('Failed to load categories');
}
```
- **របៀបអានកូដ (How to read it):** "ទាញ JSON ពី API ហើយបម្លែងជា `List data` បន្ទាប់មកដើរឆ្លងកាត់ម្តងមួយធាតុ (`map`) ហៅ `CategoryModel.fromJson(json)` ដើម្បីបង្កើតជា `List<CategoryModel>` ត្រឡប់ទៅ UI"

### មេរៀនទី ៤.៧៖ ភ្ជាប់ Screen `categories.dart` ទៅ `CategoryService` (Live API)
1. ផ្លាស់ប្តូរ `import '../../models/models.dart';` → `import '../../models/category_model.dart';`
2. ក្នុង `_load()` ប្រើ `try / catch` ហៅ `CategoryService.getCategories()`៖
```dart
try {
  final cats = await CategoryService.getCategories();
  if (!mounted) return;
  setState(() {
    _cats = cats;
    _loading = false;
  });
} catch (e) {
  if (!mounted) return;
  setState(() => _loading = false);
}
```
- **របៀបអានកូដ (How to read it):** "សាកល្បង (`try`) ទាញបញ្ជី Category ពី Laravel; បើបានមកហើយ ដាក់ចូល `_cats` និងបិទរង្វង់ Loading; បើមាន Error (`catch`), បិទរង្វង់ Loading កុំឲ្យវិលជាប់រហូត"

### មេរៀនទី ៤.៨៖ ភ្ជាប់ Screen `products.dart` ទៅ `ProductService` & `CategoryService`
1. នាំចូល Services៖
```dart
import '../../services/product_service.dart';
import '../../services/category_service.dart';
```
2. ក្នុង `_load()` ទាញទិន្នន័យពី Laravel តាម `CategoryService.getCategories()` និង `ProductService.getProduct()` (ប្រើ `try / catch`)
3. ក្នុង `create` / `update` / `delete` ហៅ `ProductService.createProduct(...)`, `ProductService.updateProduct(...)`, និង `ProductService.deleteProduct(p.id!)`
- **របៀបអានកូដ (How to read it):** "ទាញ Categories និង Products ពី Laravel API, បម្លែងចូល Model របស់ UI រួចពិនិត្យ Filter តាមប្រភេទដែលបានជ្រើស (`_filterCategoryId`), បន្ទាប់មកហៅ `setState` ដើម្បីបង្ហាញលើអេក្រង់"
1. នាំចូល `import '../../services/category_service.dart';`
2. ក្នុង `_load()` ជំនួស `DatabaseHelper.instance.getCategories()` ដោយ៖
```dart
final data = await CategoryService.getCategories();
final cats = data.map((json) => CategoryModel(
  id: json['id'],
  name: json['name'],
  nameKh: json['name'],
  icon: '📦',
  type: 'shop',
  isActive: true,
)).toList();
```
3. ក្នុង `delete` ហៅ `await CategoryService.deleteCategory(cat.id!);`
4. ក្នុង Form Save ហៅ `CategoryService.updateCategory(...)` / `CategoryService.createCategory(...)`
- **របៀបអានកូដ (How to read it):** "ទាញបញ្ជី JSON ពី `CategoryService.getCategories()`, បម្លែងធាតុនីមួយៗ (`map`) ទៅជា `CategoryModel` ដើម្បីឲ្យ UI ចាស់បង្ហាញបាន, រួចបម្លែងជា `List` (`toList()`)"

### មេរៀនទី ៤.៥៖ បង្កើត Models ថ្មីដាច់ដោយឡែកតាម Best Practice (`lib/models/`)
```text
lib/models/
├── category_model.dart
├── product_model.dart
└── transaction_model.dart
```
១. បង្កើត `lib/models/category_model.dart`៖
```dart
class CategoryModel {
  final int id;
  final String name;

  CategoryModel({
    required this.id,
    required this.name,
  });

  // Convert JSON from Laravel API into CategoryModel
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
    );
  }
}
```
- **របៀបអានកូដ (How to read it):** "បង្កើត Class `CategoryModel` មាន `id` និង `name`; និងបង្កើត `factory fromJson` ដើម្បីទទួល `Map<String, dynamic> json` ពី Laravel មកបង្កើតជា `CategoryModel`"
- **មានន័យថា (What each part means):**
  - `final int id;` / `final String name;` = ទិន្នន័យដែល Model នេះកាន់ (ត្រូវគ្នា ១០០% ជាមួយ Column ក្នុង Laravel)
  - `factory CategoryModel.fromJson(...)` = Constructor ពិសេសសម្រាប់បម្លែង JSON ឆៅពី API ទៅជា `CategoryModel` នៅកន្លែងតែមួយ (Best Practice!)

២. បង្កើត `lib/models/product_model.dart`៖
```dart
import 'category_model.dart';

class ProductModel {
  final int id;
  final int categoryId;
  final String name;
  final double price;
  final int stock;
  final CategoryModel? category;

  ProductModel({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.price,
    required this.stock,
    this.category,
  });

  // Convert JSON from Laravel API into ProductModel
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      categoryId: json['category_id'],
      name: json['name'],
      price: double.parse(json['price'].toString()),
      stock: json['stock'],
      category: json['category'] != null
          ? CategoryModel.fromJson(json['category'])
          : null,
    );
  }
}
```
- **មានន័យថា (What each part means):**
  - `double.parse(json['price'].toString())` = ការពារកុំឲ្យ Error ពេល PostgreSQL/Laravel ផ្ញើ `price` មកជា String `"1199.00"` ឬជាលេខ `1199`
  - `CategoryModel? category` = អាចមានឬអត់ (`null` បាន) ព្រោះពេលហៅ `with('category')` ទើប Laravel ផ្ញើ `category` មកជាមួយ

៣. បង្កើត `lib/models/transaction_model.dart`៖
```dart
class TransactionModel {
  final int id;
  final int productId;
  final String type;
  final int qty;
  final String? note;
  final String createdAt;
  final String? productName;

  TransactionModel({
    required this.id,
    required this.productId,
    required this.type,
    required this.qty,
    this.note,
    required this.createdAt,
    this.productName,
  });

  // Convert JSON from Laravel API into TransactionModel
  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      productId: json['product_id'],
      type: json['type'],
      qty: json['qty'],
      note: json['note'],
      createdAt: json['created_at'] ?? '',
      productName: json['product'] != null ? json['product']['name'] : null,
    );
  }
}
```
- **របៀបអានកូដ (How to read it):**
  - `getCategories()`: "ផ្ញើ `GET` ទៅ `/api/categories` ហើយរង់ចាំ (`await`); បើបានកូដ `200` បម្លែងអក្សរ JSON (`jsonDecode`) ទៅជាបញ្ជីទិន្នន័យ"
  - `createCategory(name)`: "ផ្ញើ `POST` ទៅ `/api/categories` ដោយបម្លែង `{'name': name}` ទៅជាអក្សរ JSON (`jsonEncode`); បើមិនបានកូដ `201` ឲ្យបង្ហាញ Error"
- **មានន័យថា (What each part means):**
  - `async` / `await` = រង់ចាំការទាក់ទងតាមអ៊ីនធឺណិតចប់សិន ទើបដើរបន្ទាត់បន្ទាប់ (កុំឲ្យ App គាំង)
  - `Uri.parse(...)` = បម្លែងអក្សរ URL ទៅជាអាសយដ្ឋាន `Uri` ដែល `http` ស្គាល់
  - `jsonDecode(...)` = បម្លែងអក្សរ JSON ពី Backend → ជា `List`/`Map` ក្នុង Dart
  - `jsonEncode(...)` = បម្លែង `Map` ក្នុង Dart → ជាអក្សរ JSON ដើម្បីផ្ញើទៅ Backend

### មេរៀនទី ៤.៣៖ បន្ថែម Products & Transactions API ក្នុង `api_service.dart`
```dart
  // Get all products
  static Future<List<dynamic>> getProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/products'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to load products');
  }

  // Create a new product
  static Future<void> createProduct({
    required int categoryId,
    required String name,
    required double price,
    required int stock,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/products'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'category_id': categoryId,
        'name': name,
        'price': price,
        'stock': stock,
      }),
    );
    if (response.statusCode != 201) {
      throw Exception('Failed to create product');
    }
  }

  // Delete a product by ID
  static Future<void> deleteProduct(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/products/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete product');
    }
  }

  // Get all stock transactions
  static Future<List<dynamic>> getTransactions() async {
    final response = await http.get(Uri.parse('$baseUrl/transactions'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to load transactions');
  }

  // Create a stock transaction (IN or OUT)
  static Future<void> createTransaction({
    required int productId,
    required String type,
    required int qty,
    String? note,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/transactions'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'product_id': productId,
        'type': type,
        'qty': qty,
        'note': note,
      }),
    );
    if (response.statusCode != 201) {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Failed to create transaction');
    }
  }
```
- **របៀបអានកូដ (How to read it):**
  - `createTransaction(...)`: "ផ្ញើ `POST` ទៅ `/api/transactions` ជាមួយ `product_id`, `type`, `qty`, `note`; បើ Laravel តបមកវិញមិនមែន `201` (ឧ. `400 Insufficient stock`) ឲ្យបកប្រែសារ Error ពី JSON ហើយបង្ហាញ"

### មេរៀនទី ៤.១៖ ស្គាល់ `AppColors` ក្នុង Flutter

**ទីតាំង File:** `stock_management/lib/utils/app_theme.dart`

**គោលបំណង:** កំណត់ពណ៌ដែល App ប្រើជាញឹកញាប់នៅកន្លែងតែមួយ ដើម្បីឲ្យ Screen ផ្សេងៗប្រើពណ៌ដូចគ្នា និងងាយកែប្រែពេលក្រោយ។

**របៀបអានកូដ (How to read it):** "នាំចូលសមត្ថភាព UI របស់ Flutter ហើយបង្កើតក្រុមឈ្មោះ `AppColors` សម្រាប់រក្សាទុកពណ៌ថេរ ដូចជា ពណ៌សំខាន់ ពណ៌ផ្ទៃ ពណ៌អក្សរ និងពណ៌សារ Status។"

**មានន័យថា (What each part means):**

- `import 'package:flutter/material.dart';` = នាំចូល Widget និងប្រភេទ `Color` របស់ Flutter Material Design។
- `import 'package:google_fonts/google_fonts.dart';` = នាំចូល Package Google Fonts។ ប៉ុន្តែក្នុងកូដបច្ចុប្បន្ននេះ មិនទាន់មានការប្រើ `GoogleFonts` ទេ។
- `class AppColors` = បង្កើត Class សម្រាប់ដាក់ឈ្មោះពណ៌ទាំងអស់នៅកន្លែងតែមួយ។
- `static` = អាចហៅតាមឈ្មោះ Class ដោយមិនចាំបាច់បង្កើត Object ឧទាហរណ៍ `AppColors.primary`។
- `const` = តម្លៃថេរ ដែលមិនប្តូរពេល App កំពុងដំណើរការ។
- `Color(0xFFFF4500)` = បង្កើតពណ៌ដោយប្រើតម្លៃ Hex ដែលមានទម្រង់ `0xAARRGGBB`។
- `primary`, `background`, `cardBg` = ពណ៌សំខាន់ ពណ៌ផ្ទៃខាងក្រោយ និងពណ៌ផ្ទៃ Card។
- `textDark`, `textGrey` = ពណ៌អក្សរងងឹត និងប្រផេះ។
- `success`, `warning`, `error` = ពណ៌សម្រាប់សារ ជោគជ័យ ព្រមាន និងកំហុស។
- `divider` = ពណ៌បន្ទាត់បែងចែកផ្នែក UI។

**Data Flow:** Screen ឬ Widget → ហៅ `AppColors.primary` → ទទួលតម្លៃ `Color` → Flutter ប្រើវាសម្រាប់ `color`, `backgroundColor` ឬ `TextStyle`។ File នេះមិនទាញទិន្នន័យពី Database ឬ API ទេ។

**លំហាត់អនុវត្ត:** ស្វែងរកក្នុង Project ថាតើមានកន្លែងណាខ្លះប្រើ `AppColors.primary` ឬ `AppColors.background` ហើយកត់ថា ពណ៌នោះត្រូវបានប្រើនៅ Screen ណា និង Widget អ្វី។

### Dashboard៖ កាត Products

- `stock_management/lib/main.dart` បើក `DashboardScreen` និងប្រើ `AppTheme.theme` សម្រាប់ពណ៌ផ្ទៃ និងរបារចំណងជើង។
- `stock_management/lib/screens/dashboard/dashboard_screen.dart` ហៅ `ProductService.getProduct()` ដើម្បីទាញបញ្ជីពី `GET /api/products`។ `FutureBuilder` ប្រើ `snapshot` ដើម្បីបង្ហាញរង្វង់រង់ចាំ សារកំហុស ឬចំនួនទំនិញពី `snapshot.requireData.length`។
- បានពិនិត្យថាកូដមានក្នុងគម្រោង។ ការផ្ទៀងផ្ទាត់ចំនួនលើអេក្រង់ជាមួយ API នៅរង់ចាំការសាកល្បងផ្ទាល់។

### Dashboard៖ ជួរ Products និង Low Stock

- Recent Transactions បង្ហាញប្រតិបត្តិការថ្មីបំផុតរហូតដល់ ៥។ `productId` ភ្ជាប់ទៅ `ProductModel.id` ដើម្បីយក `imageUrl` ហើយរក្សាប្រអប់រូបទទេពេលគ្មានរូប ឬទាញរូបបរាជ័យ។

- `_refreshDashboard` ប្រើ `try / catch` ដើម្បីបង្ហាញ `SnackBar` ពេលទាញបញ្ជីថ្មីបរាជ័យ។ `mounted` ពិនិត្យថាអេក្រង់នៅអាចបង្ហាញសារបាន។ `TransactionModel.fromJson` អាន `created_at` ពី Laravel។

- `onPressed` របស់ប៊ូតុង Refresh និង `onRefresh` របស់ `RefreshIndicator` ហៅ `_refreshDashboard` ដូចគ្នា។ Method នេះប្រើ `ref.refresh` លើ `.future` របស់ Products និង Transactions ហើយ `Future.wait` រង់ចាំសំណើទាំងពីរ។ បានឆែកការភ្ជាប់ក្នុងកូដដែលបាន Save។

- Dashboard ប្រើ `ref.watch` លើ `productsProvider` និង `transactionsProvider`។ ពេលមានបញ្ជីទាំងពីរ `_buildSummaryGrid` រៀបកាតទាំង ៤ ជា Grid ២ × ២។ កូដ `_buildProductRow` និង `_buildTransactionRow` ទុកក្នុង block comment សម្រាប់មើលឡើងវិញ។

- `_buildStockRow` គណនាសរុប `qty` ដាច់តាម `IN` និង `OUT`។ `SizedBox(width: 10)` ក្នុង `Row` រក្សាចន្លោះផ្ដេកឱ្យត្រូវនឹងជួរ Products។

- កូដដែលបាន Save ប្រើ `_buildCards(_products, _buildProductRow)`។ `_buildCards<T>` ពិនិត្យការរង់ចាំ និងកំហុស រួចហៅ `buildRow(snapshot.requireData)` ពេលសំណើជោគជ័យ។

- ក្នុងកូដ Dashboard ដែលបាន Save, `_buildProductRow(List<ProductModel> products)` ទទួលបញ្ជីពី `snapshot.requireData`, រាប់ស្តុកទាប និងប្រើ `_summaryCard` ពីរដងដើម្បីសង់ជួរ Products និង Low Stock។

- Dashboard ប្រើ `FutureBuilder` មួយ។ `.wait` រង់ចាំសំណើ Products និង Transactions ដែលចាប់ផ្តើមជាមួយគ្នា ហើយ `final (products, transactions) = snapshot.requireData;` បំបែកលទ្ធផលជាបញ្ជីពីរ។ កាតទាំងបួនបង្ហាញព្រមគ្នា។ ជួរ Stock IN / OUT ចម្រោះតាម `type` ហើយបូក `qty` ដោយ `fold`។

- `stock_management/lib/screens/dashboard/dashboard_screen.dart` ប្រើ `_summaryCard` សម្រាប់កាតពណ៌សជ្រុងមូល និង `Row` ជាមួយ `Expanded` ដើម្បីចែកទទឹងស្មើគ្នា។
- `products.where((product) => product.stock <= 5).length` រាប់ទំនិញដែលនៅសល់ពី ០ ដល់ ៥ ឯកតា។ បានពិនិត្យកូដក្នុងគម្រោង ហើយរូបរាងលើអេក្រង់នៅរង់ចាំការផ្ទៀងផ្ទាត់។
