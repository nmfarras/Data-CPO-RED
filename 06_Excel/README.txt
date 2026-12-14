EXCEL
=====

olah_data_excel.xlsx (versi rencana Bab 3: 5 negara termasuk Belgia)
- olah_data     : data yang sama dengan 05_EViews/panel_rencana.xlsx, dicatat negara tujuan (impor dari Indonesia), 2006-2025.
                  Kolom berjudul abu-abu berisi rumus Excel: harga ekspor (nilai / volume), kurs IDR/EUR, nilai tukar riil, dan dummy RED.
                  Volume Belanda 2009 dan Belgia 2025 kosong, sehingga harga ekspornya juga kosong.
- olah_data_eurostat : (tab oranye) sama dengan olah_data, tetapi volume Belanda 2009 (sel kuning) diisi dari Eurostat Comext (768,056.9 ton),
                  karena UN Comtrade hanya memuat nilainya. Data lainnya tetap UN Comtrade. Sama dengan 05_EViews/panel_rencana_eurostat.xlsx.
- keterangan    : arti setiap kolom dan rumusnya.
- Gbr4.1        : usulan Gambar 4.1 (volume ekspor per negara). Tabelnya diambil dari olah_data dengan rumus IF:
                  nilai bila volume ada, #N/A bila tidak (tulisan #N/A disembunyikan, grafik terputus).
- Gbr4.1 Eurostat : Gambar 4.1 yang sama dari olah_data_eurostat (tab oranye), sehingga Belanda 2009 tidak terputus.
- Tabel periode : usulan Tabel 4.3-4.5 (rata-rata volume, pangsa negara, nilai, dan harga per periode kebijakan) dengan rumus AVERAGEIFS.
- Gbr1.5 sampai Gbr1.8 : grafik Bab 1 (Gambar 5-8) yang dibuat ulang dari UN Comtrade, sebagai pembanding grafik di draf.

Bila Excel menanyakan pembaruan perhitungan saat file dibuka, pilih ya; semua rumus dihitung ulang otomatis.
