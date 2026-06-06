# Code Review Checklist

Checklist ini digunakan untuk menilai apakah pipeline data wrangling EHR sepsis sudah lebih mudah dipahami, transparan, dan dapat direproduksi setelah proses refactoring.

## A. Reproducibility

| No | Item Review | Status | Catatan |
|---|---|---|---|
| 1 | Dataset input sudah tersedia di folder `data/raw/`. | Ya | Dataset yang digunakan adalah `ehr_sepsis_sample.csv`. |
| 2 | Script dapat dijalankan ulang dari awal tanpa mengubah data secara manual. | Ya | Pipeline dijalankan melalui script R. |
| 3 | Output hasil wrangling disimpan di folder `data/processed/`. | Ya | Output refactor disimpan sebagai `ehr_sepsis_clean_refactored.csv`. |
| 4 | Struktur folder project mudah dipahami. | Ya | Folder dipisahkan menjadi `data`, `scripts`, `docs`, dan `report`. |
| 5 | Versi software dan package akan didokumentasikan. | Sebagian | Akan dilengkapi dengan `sessionInfo()` pada tahap akhir. |

## B. Transparency

| No | Item Review | Status | Catatan |
|---|---|---|---|
| 1 | Keputusan filtering data dijelaskan. | Ya | Pasien usia di bawah 18 tahun tidak dimasukkan dalam analisis. |
| 2 | Keputusan pembuatan indikator klinis dijelaskan. | Ya | Indikator dibuat dari suhu, heart rate, tekanan darah, respiratory rate, WBC, dan lactate. |
| 3 | Variabel turunan didokumentasikan. | Ya | Variabel turunan dijelaskan di `data_dictionary.md`. |
| 4 | Output pipeline awal dan refactor dibedakan. | Ya | Output awal dan output refactor menggunakan nama file berbeda. |
| 5 | Keputusan analitis dapat ditelusuri dari kode. | Ya | Script refactor menggunakan fungsi dan nama variabel yang lebih jelas. |

## C. Comprehensibility

| No | Item Review | Status | Catatan |
|---|---|---|---|
| 1 | Nama variabel lebih mudah dipahami. | Ya | Contoh: `sepsis_risk_score`, `risk_category`, `high_lactate_flag`. |
| 2 | Kode memiliki struktur yang jelas. | Ya | Script refactor dibagi menjadi beberapa bagian fungsi. |
| 3 | Kode memiliki heading atau pemisah bagian. | Ya | Setiap tahap pipeline diberi heading. |
| 4 | Kode menghindari nama variabel yang terlalu singkat dan ambigu. | Ya | Versi refactor tidak lagi memakai variabel seperti `a`, `b`, atau `h`. |
| 5 | Kode mudah dibaca oleh reviewer lain. | Ya | Alur pipeline dibuat dari load data, cleaning, indikator klinis, scoring, dan export output. |

## D. Conceptual Correctness

| No | Item Review | Status | Catatan |
|---|---|---|---|
| 1 | Pipeline melakukan proses yang sesuai dengan tujuan analisis. | Ya | Pipeline membuat skor risiko sepsis sederhana dari variabel klinis. |
| 2 | Indikator risiko memiliki alasan klinis yang masuk akal. | Ya | Demam, tachycardia, hypotension, tachypnea, WBC tinggi, dan lactate tinggi berkaitan dengan kondisi infeksi sistemik atau gangguan perfusi. |
| 3 | Nilai ekstrem klinis tidak langsung dianggap sebagai error. | Ya | Nilai seperti lactate tinggi tetap dipertahankan karena dapat bermakna secara klinis. |
| 4 | Tidak ada penggunaan variabel yang jelas berasal dari masa depan. | Ya | Pipeline hanya menggunakan variabel klinis yang tersedia pada dataset dummy. |
| 5 | Hasil model sederhana tetap perlu ditafsirkan secara klinis. | Ya | Skor risiko tidak dianggap sebagai diagnosis final, tetapi sebagai alat bantu penilaian. |

## E. Clinical Reasoning

| No | Item Review | Status | Catatan |
|---|---|---|---|
| 1 | Skor risiko tinggi dapat dijelaskan dari fitur klinis. | Ya | Risiko tinggi dapat berasal dari lactate tinggi, tekanan darah rendah, heart rate tinggi, atau WBC tinggi. |
| 2 | Hasil pipeline tidak langsung menggantikan keputusan klinisi. | Ya | Output digunakan sebagai clinical decision support sederhana. |
| 3 | Ada kemungkinan false alarm yang perlu dievaluasi. | Ya | Pasien bisa tampak stabil secara klinis meskipun memiliki beberapa parameter abnormal. |
| 4 | Ground truth dari EHR perlu dikritisi. | Ya | Label diagnosis pada EHR dapat dipengaruhi kesalahan input atau keterlambatan pencatatan. |
| 5 | Interpretasi hasil harus mempertimbangkan konteks bedside reality. | Ya | Data EHR tidak selalu menggambarkan kondisi klinis pasien secara lengkap. |

## Ringkasan Review

Berdasarkan checklist ini, versi `refactored_pipeline.R` lebih baik dibandingkan `bad_wrangle.R` karena memiliki struktur kode yang lebih jelas, nama variabel yang lebih informatif, dokumentasi keputusan analitis, dan alur yang lebih mudah direproduksi.
Namun, pipeline ini tetap merupakan contoh sederhana berbasis dataset dummy. Dalam penerapan pada data EHR nyata, validasi klinis, audit data, privasi pasien, dan evaluasi bias harus dilakukan lebih ketat.