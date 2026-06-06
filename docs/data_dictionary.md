# Data Dictionary

Data dictionary ini menjelaskan variabel yang digunakan dalam dataset dummy EHR sepsis. 
Dataset ini bersifat sintetik dan tidak berasal dari pasien nyata.

## Informasi Umum Dataset

Nama file input:

- `data/raw/ehr_sepsis_sample.csv`

Nama file output hasil pipeline awal:

- `data/processed/ehr_sepsis_clean.csv`

Nama file output hasil pipeline refactor:

- `data/processed/ehr_sepsis_clean_refactored.csv`

Jumlah data:

- 30 baris pasien sintetik
- 11 variabel awal
- beberapa variabel tambahan setelah proses data wrangling

## Variabel Input

| Nama Variabel | Tipe Data | Satuan / Nilai | Deskripsi |
|---|---|---|---|
| patient_id | character | P001, P002, dst. | ID pasien sintetik. ID ini tidak mewakili pasien nyata. |
| age | numeric | tahun | Usia pasien. Digunakan untuk menggambarkan karakteristik dasar pasien. |
| sex | character | M / F | Jenis kelamin pasien sintetik. |
| temperature_c | numeric | derajat Celsius | Suhu tubuh pasien. Nilai tinggi dapat menjadi salah satu indikator respons infeksi. |
| heart_rate | numeric | bpm | Denyut jantung pasien per menit. Denyut jantung tinggi dapat menunjukkan respons fisiologis terhadap infeksi atau stres tubuh. |
| systolic_bp | numeric | mmHg | Tekanan darah sistolik. Nilai rendah dapat menjadi tanda gangguan sirkulasi atau kondisi klinis yang memburuk. |
| respiratory_rate | numeric | napas per menit | Frekuensi napas pasien. Frekuensi napas tinggi dapat menjadi indikator gangguan respirasi atau respons sistemik. |
| wbc | numeric | 10^9/L | White blood cell count. Nilai tinggi dapat berkaitan dengan proses inflamasi atau infeksi. |
| lactate | numeric | mmol/L | Kadar laktat. Nilai laktat tinggi dapat menunjukkan gangguan perfusi jaringan dan perlu diperhatikan dalam konteks sepsis. |
| suspected_infection | character | yes / no | Menunjukkan apakah terdapat dugaan infeksi pada pasien. |
| sepsis_label | numeric | 0 / 1 | Label sepsis sintetik. Nilai 1 menunjukkan pasien dikategorikan sepsis, sedangkan 0 menunjukkan tidak sepsis. |

## Variabel Turunan pada Pipeline Refactor

| Nama Variabel | Tipe Data | Nilai | Deskripsi |
|---|---|---|---|
| fever_flag | logical | TRUE / FALSE | Bernilai TRUE jika suhu tubuh lebih dari 38 derajat Celsius. |
| tachycardia_flag | logical | TRUE / FALSE | Bernilai TRUE jika heart rate lebih dari 100 bpm. |
| hypotension_flag | logical | TRUE / FALSE | Bernilai TRUE jika tekanan darah sistolik kurang dari 90 mmHg. |
| tachypnea_flag | logical | TRUE / FALSE | Bernilai TRUE jika respiratory rate lebih dari 22 napas per menit. |
| high_wbc_flag | logical | TRUE / FALSE | Bernilai TRUE jika nilai WBC lebih dari 12 x 10^9/L. |
| high_lactate_flag | logical | TRUE / FALSE | Bernilai TRUE jika kadar laktat lebih dari 2 mmol/L. |
| sepsis_risk_score | numeric | 0 sampai 6 | Skor sederhana yang dihitung dari jumlah indikator klinis yang bernilai TRUE. |
| risk_category | character | Low Risk, Moderate Risk, High Risk | Kategori risiko berdasarkan nilai sepsis_risk_score. |

## Catatan Keputusan Analitis

Beberapa keputusan analitis yang digunakan dalam pipeline ini adalah:

1. Pasien dengan usia di bawah 18 tahun tidak dimasukkan dalam analisis karena contoh kasus difokuskan pada pasien dewasa.
2. Nilai suhu tubuh lebih dari 38 derajat Celsius digunakan sebagai indikator demam.
3. Heart rate lebih dari 100 bpm digunakan sebagai indikator tachycardia.
4. Systolic blood pressure kurang dari 90 mmHg digunakan sebagai indikator hypotension.
5. Respiratory rate lebih dari 22 napas per menit digunakan sebagai indikator tachypnea.
6. WBC lebih dari 12 x 10^9/L digunakan sebagai indikator leukositosis.
7. Lactate lebih dari 2 mmol/L digunakan sebagai indikator peningkatan risiko gangguan perfusi jaringan.

## Catatan Privasi

Dataset ini adalah dataset dummy sehingga tidak mengandung identitas pasien nyata. 
Namun, jika pipeline ini diterapkan pada data EHR sebenarnya, variabel seperti patient_id harus diganti dengan ID anonim atau hash, dan quasi-identifier seperti usia perlu dikelompokkan untuk mengurangi risiko identifikasi ulang.