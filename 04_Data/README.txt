DATA
====

Folder ini berisi data yang dipakai untuk mengecek angka Bab 1 dan untuk analisis regresi.

1. panel_cpo_red.xlsx (data yang mudah dibaca)
   - Sheet "data": 5 negara (Belanda, Spanyol, Italia, Jerman, Belgia) x tahun 2006-2025.
   - Sheet "keterangan": arti setiap kolom dan sumbernya.
   - Kolom berjudul abu-abu berisi rumus Excel (harga ekspor, volume total, kurs IDR/EUR, nilai tukar riil, dummy RED, ln);
     kolom lain adalah data sumber apa adanya.
   - Ada dua sisi pencatatan ekspor CPO (HS 151110) dari UN Comtrade:
       * dicatat Indonesia: nilai_ekspor_usd, volume_ekspor_ton;
       * dicatat negara tujuan (impor dari Indonesia): mirror_impor_usd, mirror_impor_ton.
     Menurut catatan Indonesia, ekspor ke Belgia hampir selalu nol. Karena itu, analisis versi rencana Bab 3
     (5 negara termasuk Belgia) memakai catatan negara tujuan.
   - Variabel World Bank: PDB per kapita riil (USD 2015), IHK (2010 = 100), kurs, dan nilai tukar riil.

2. eurostat_impor_NL_BE_dari_ID_151110.xlsx (data Eurostat yang mudah dibaca)
   - Impor CPO (HS 151110) Belanda dan Belgia dari Indonesia, 2006-2025, menurut Eurostat Comext: nilai (euro) dan volume (ton).
   - Di sebelahnya ada angka UN Comtrade untuk pembanding, serta selisihnya (%). Volume ton dan selisih berupa rumus Excel.
   - Sumber volume Belanda 2009 yang tidak tercatat di UN Comtrade.

3. mentah/ (data mentah, hasil unduhan API apa adanya, format JSON)
   File JSON dapat dibuka dengan Notepad atau browser, tetapi lebih mudah membaca kedua file Excel di atas.
   - comtrade_idn_exports.json             : ekspor CPO (HS 151110) Indonesia ke 5 negara, dicatat Indonesia
   - comtrade_idn_exports_151190.json      : ekspor minyak sawit olahan (HS 151190) Indonesia ke 5 negara
   - comtrade_mirror_imports.json          : impor CPO 5 negara dari Indonesia, dicatat negara tujuan
   - comtrade_idn_exports_allpartners.json : ekspor CPO Indonesia ke semua negara (untuk peringkat negara tujuan)
   - comtrade_eu27_imports_world_idn_mys.json : impor CPO 27 negara Uni Eropa dari dunia, Indonesia, dan Malaysia (Gambar 5 dan 8 Bab 1)
   - comtrade_bab1_checks.json             : seri untuk mengecek angka Bab 1 (ekspor dunia, pangsa, pemasok Belanda)
   - worldbank.json, worldbank_fra.json    : World Development Indicators (PDB per kapita, PDB, IHK, kurs)
   - eurostat/comext_DS-045409_NL_BE_from_ID_151110.json : impor CPO Belanda dan Belgia dari Indonesia, 2006-2025 (Eurostat Comext)
   Laporan USDA bukan data mentah; salinannya ada di 03_Referensi/policy.

4. Catatan data
   - Belanda 2009: UN Comtrade hanya memuat nilai (483.6 juta USD), tanpa volume. Eurostat Comext mencatat volumenya
     768,056.9 ton; untuk 2006-2012 volume Belanda di Eurostat sama persis dengan UN Comtrade.
   - Belgia 2025: praktis tidak ada impor CPO dari Indonesia (145 USD, tanpa volume), baik di UN Comtrade maupun Eurostat.
   - Data tahun 2025 dari sebagian negara masih bisa direvisi.

5. Entri daftar pustaka untuk data ini
   - United Nations. (2026). UN Comtrade database: HS 151110 dan 151190, Indonesia dan negara anggota Uni Eropa, 2005-2025 [Data set]. Diakses 13 Desember 2026, dari https://comtradeplus.un.org/
   - World Bank. (n.d.-a). Consumer price index (2010 = 100) [Data set]. World Development Indicators. Diakses 13 Desember 2026, dari https://data.worldbank.org/indicator/FP.CPI.TOTL
   - World Bank. (n.d.-b). GDP per capita (constant 2015 US$) [Data set]. World Development Indicators. Diakses 13 Desember 2026, dari https://data.worldbank.org/indicator/NY.GDP.PCAP.KD
   - World Bank. (n.d.-c). Official exchange rate (LCU per US$, period average) [Data set]. World Development Indicators. Diakses 13 Desember 2026, dari https://data.worldbank.org/indicator/PA.NUS.FCRF
   - Eurostat. (2026). EU trade since 1988 by HS2-4-6 and CN8 (DS-045409) [Data set]. Diakses 13 Desember 2026, dari https://ec.europa.eu/eurostat/databrowser/view/ds-045409/default/table?lang=en
