' ======================================================================
' analisis_rencana_eurostat.prg
' Versi RENCANA APA ADANYA, DATA EUROSTAT: sama dengan analisis_rencana.prg,
' tetapi volume Belanda 2009 diisi dari Eurostat Comext (kosong di UN Comtrade)
'   Y = arus ekspor CPO (ton); X1 = nilai ekspor (USD); X2-X7 sesuai Bab 3
'   5 negara (Belanda, Spanyol, Italia, Jerman, Belgia), 2006-2025
'   CEM, FEM, REM -> uji Chow, Hausman -> uji asumsi pada model terpilih
'   -> GLS (cross-section weights) -> R2, F, t -> hipotesis X1-X7
'   -> analisis lanjutan: RED II per negara
'   -> grafik: Gambar 4.1 dan residual CEM terhadap nilai prediksi
'
' Disiapkan 13 Desember 2026 untuk EViews 10 atau lebih baru.
' Program ini belum diuji langsung di EViews.
' Dua baris memang DIPERKIRAKAN GAGAL dan menjadi bagian dari hasil:
'   eq_rem (REM tidak dapat diestimasi: 5 negara, 8 koefisien) dan
'   tab_hausman (karena eq_rem gagal).
'
' Cara menjalankan:
'   1. Ubah alamat folder pada baris "cd" di bawah jika berbeda.
'   2. File > Open > Programs... > pilih analisis_rencana_eurostat.prg > Run.
'   3. Pada jendela Run, isi "Maximum errors before halting" = 20.
'
' Hasil: hasil_rencana_eurostat.wf1 dan tabel_rencana_eurostat_*.rtf, gbr*.png
' ======================================================================

cd "D:\Ama\data\eviews"

' ----------------------------------------------------------------------
' 1. DATA: 5 negara x 20 tahun; hanya Belgia 2025 kosong (n = 99)
' ----------------------------------------------------------------------
wfopen panel_rencana_eurostat.xlsx range="data"
pagestruct(freq=a) negara @date(tahun)
smpl 2006 2025

' --- Statistik deskriptif (Tabel 4.2)
group g_deskriptif y x gdp er px
freeze(tab_deskriptif) g_deskriptif.stats

' ----------------------------------------------------------------------
' 2. ESTIMASI CEM, FEM, REM (Tabel 4.6)
' ----------------------------------------------------------------------
equation eq_cem.ls y c x gdp er px redi redii rediii
equation eq_fem.ls(cx=f) y c x gdp er px redi redii rediii
' REM dengan metode bawaan (Swamy-Arora): DIPERKIRAKAN GAGAL karena
' jumlah cross-section (5) tidak lebih besar daripada jumlah koefisien (8)
equation eq_rem.ls(cx=r) y c x gdp er px redi redii rediii

' ----------------------------------------------------------------------
' 3. PEMILIHAN MODEL (Tabel 4.7)
' ----------------------------------------------------------------------
freeze(tab_chow) eq_fem.fixedtest
' Uji Hausman: DIPERKIRAKAN GAGAL karena eq_rem tidak terbentuk
freeze(tab_hausman) eq_rem.ranhaus

' ----------------------------------------------------------------------
' 4. UJI ASUMSI pada model terpilih: CEM (uji Chow tidak menolak H0)
'    Jika uji Chow di EViews Anda memilih FEM, ganti eq_cem menjadi eq_fem
'    dan tambahkan (cx=f) pada eq_glejser.
' ----------------------------------------------------------------------
' (a) Heteroskedastisitas: uji Glejser (Tabel 4.8)
eq_cem.makeresids res_cem
series abs_res_cem = @abs(res_cem)
equation eq_glejser.ls abs_res_cem c x gdp er px redi redii rediii
' (b) Autokorelasi: Durbin-Watson (bandingkan dengan dL = 1.525, dU = 1.826)
scalar dw_cem = eq_cem.@dw
' (c) Multikolinearitas: R2 tinggi tetapi banyak variabel tidak signifikan (baca eq_cem)
scalar r2_cem = eq_cem.@r2
' (d) Normalitas: Jarque-Bera
freeze(tab_normalitas) eq_cem.hist

' ----------------------------------------------------------------------
' 5. PERBAIKAN GLS: CEM + GLS cross-section weights (Tabel 4.10, 4.11)
' ----------------------------------------------------------------------
equation eq_gls.ls(wgt=cxdiag) y c x gdp er px redi redii rediii
scalar dw_gls = eq_gls.@dw
freeze(tab_normalitas_gls) eq_gls.hist

' ----------------------------------------------------------------------
' 6. ANALISIS LANJUTAN: RED II per negara (Tabel 4.12)
' ----------------------------------------------------------------------
series redii_bel = redii * (negara = "BEL")
series redii_deu = redii * (negara = "DEU")
series redii_esp = redii * (negara = "ESP")
series redii_ita = redii * (negara = "ITA")
series redii_nld = redii * (negara = "NLD")
equation eq_redii_negara.ls(wgt=cxdiag) y c x gdp er px redi rediii redii_bel redii_deu redii_esp redii_ita redii_nld

' ----------------------------------------------------------------------
' 7. GRAFIK (objek grafik di workfile, juga disimpan sebagai PNG)
'    gbr4_1_rencana_eurostat.png: volume ekspor per negara (Gambar 4.1)
'    gbr_residual_prediksi_rencana_eurostat.png: residual CEM terhadap nilai prediksi
'      ("melihat pola grafik", uji heteroskedastisitas)
'    Histogram residual + Jarque-Bera sudah ada sebagai tab_normalitas (bagian 4d).
' ----------------------------------------------------------------------
' (a) Gambar 4.1: satu garis per negara dalam satu grafik (panel=combine);
'     tahun tanpa volume tampil sebagai garis terputus
series y_ribu = y / 1000
y_ribu.displayname Volume ekspor (ribu ton)
freeze(gbr4_1) y_ribu.line(panel=combine)
gbr4_1.addtext(t) "Gambar 4.1 Volume ekspor CPO Indonesia ke lima negara tujuan, 2006-2025, data Eurostat"
gbr4_1.addtext(l) "Volume ekspor (ribu ton)"
gbr4_1.save(t=png) gbr4_1_rencana_eurostat

' (b) Residual CEM terhadap nilai prediksi: pola melebar atau menyempit
'     menandakan heteroskedastisitas
series yhat_cem = y - res_cem
yhat_cem.displayname Nilai prediksi CEM (ton)
res_cem.displayname Residual CEM (ton)
group g_residual_prediksi yhat_cem res_cem
freeze(gbr_residual_prediksi) g_residual_prediksi.scat
gbr_residual_prediksi.addtext(t) "Residual terhadap nilai prediksi (CEM), data Eurostat"
gbr_residual_prediksi.save(t=png) gbr_residual_prediksi_rencana_eurostat

' ----------------------------------------------------------------------
' 8. TABEL OUTPUT dan simpan
' ----------------------------------------------------------------------
freeze(tab_eq_cem) eq_cem.output
freeze(tab_eq_fem) eq_fem.output
freeze(tab_eq_glejser) eq_glejser.output
freeze(tab_eq_gls) eq_gls.output
freeze(tab_eq_redii_negara) eq_redii_negara.output
wfsave hasil_rencana_eurostat

' Opsional: ekspor ke RTF. Jika tidak didukung, salin tabel dari hasil_rencana_eurostat.wf1.
tab_deskriptif.save(t=rtf) tabel_rencana_eurostat_4_2_deskriptif
tab_eq_cem.save(t=rtf) tabel_rencana_eurostat_4_6a_cem
tab_eq_fem.save(t=rtf) tabel_rencana_eurostat_4_6b_fem
tab_chow.save(t=rtf) tabel_rencana_eurostat_4_7_chow
tab_eq_glejser.save(t=rtf) tabel_rencana_eurostat_4_8_glejser
tab_eq_gls.save(t=rtf) tabel_rencana_eurostat_4_10_gls
tab_eq_redii_negara.save(t=rtf) tabel_rencana_eurostat_4_12_redii_per_negara
wfsave hasil_rencana_eurostat
