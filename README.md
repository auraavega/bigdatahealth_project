# Big Data Kesehatan: Reproducible EHR Sepsis Pipeline

## Deskripsi Project

Project ini dibuat untuk memenuhi tugas tambahan mata kuliah Big Data dalam Dunia Kesehatan. 
Fokus utama project ini adalah menerapkan prinsip reproduksibilitas, transparansi keputusan analitis, audit kode menggunakan Git, dan penalaran klinis pada data Rekam Medis Elektronik atau Electronic Health Record (EHR).

Kasus yang digunakan adalah prediksi risiko sepsis menggunakan dataset dummy. 
Dataset ini tidak berasal dari pasien nyata, sehingga aman digunakan untuk latihan analisis dan dokumentasi.

## Tujuan

Tujuan dari project ini adalah:

1. Membuat contoh pipeline data wrangling kesehatan yang belum terstruktur.
2. Melakukan refactoring agar kode lebih mudah dipahami dan direproduksi.
3. Mendokumentasikan dataset, versi software, dan keputusan analitis.
4. Menjelaskan protokol aksesibilitas dan privasi data kesehatan.
5. Menunjukkan clinical reasoning dan interpretabilitas hasil model sederhana.

## Struktur Folder

Struktur folder project ini terdiri dari:

- `data/raw/` berisi dataset dummy EHR sepsis.
- `data/processed/` berisi output hasil data wrangling.
- `scripts/` berisi script R untuk pembuatan dataset, pipeline awal, dan pipeline hasil refactor.
- `docs/` berisi dokumentasi pendukung seperti data dictionary dan code review checklist.
- `report/` berisi laporan akhir dalam format PDF.
- `README.md` berisi dokumentasi utama repository.

## Dataset

Dataset yang digunakan adalah dataset dummy EHR sepsis yang berisi 30 baris data pasien. Variabel yang digunakan meliputi:

- `patient_id`
- `age`
- `sex`
- `temperature_c`
- `heart_rate`
- `systolic_bp`
- `respiratory_rate`
- `wbc`
- `lactate`
- `suspected_infection`
- `sepsis_label`

Dataset ini digunakan hanya untuk simulasi proses data wrangling, audit kode, dan penalaran klinis. Karena dataset ini bersifat dummy, tidak ada data pasien nyata yang digunakan dalam project ini.

## Script yang Digunakan

### dummy_dataset.R

Script ini digunakan untuk membuat dataset dummy EHR sepsis dan menyimpannya ke folder `data/raw`.

### bad_wrangle.R

Script ini merupakan versi awal pipeline data wrangling yang sengaja dibuat belum rapi. 
Script ini masih memiliki beberapa kelemahan, seperti nama variabel yang kurang jelas, tidak menggunakan fungsi, dan belum memiliki komentar yang menjelaskan alasan analitis.

### refactored_pipeline.R

Script ini merupakan versi refactor dari pipeline data wrangling. 
Kode dibuat lebih mudah dipahami dengan pembagian fungsi, nama variabel yang lebih jelas, alur yang lebih terstruktur, dan komentar yang menjelaskan alasan klinis di balik beberapa keputusan analitis.

## Cara Menjalankan Project

Project dapat dijalankan melalui Console RStudio dengan urutan berikut:

1. Membuat dataset dummy:

`source("scripts/create_dummy_dataset.R")`

2. Menjalankan pipeline awal yang belum terstruktur:

`source("scripts/bad_wrangle.R")`

3. Menjalankan pipeline hasil refactor:

`source("scripts/refactored_pipeline.R")`

Output hasil data wrangling akan tersimpan di folder `data/processed/`.

## Software dan Package

Project ini menggunakan bahasa pemrograman R.

Package utama yang digunakan:

- `dplyr`
- `readr`
- `tidyverse`

Informasi versi R dan package akan didokumentasikan menggunakan `sessionInfo()` pada tahap dokumentasi akhir.

## Audit Git

Project ini menggunakan Git untuk menunjukkan proses perubahan kode dari versi awal ke versi yang lebih rapi.

Commit utama dalam project ini:

- `Initial bad R wrangling script`
- `Refactor R pipeline for reproducibility and clinical transparency`

Commit pertama menunjukkan script awal yang belum terstruktur. 
Commit kedua menunjukkan proses refactoring pipeline agar lebih mudah dipahami, lebih transparan, dan lebih mudah direproduksi.
