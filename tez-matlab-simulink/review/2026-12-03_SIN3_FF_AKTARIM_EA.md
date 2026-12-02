# Sin³ ileri besleme aktarımı ve K34 duyarlılığı — 03.12.2026

**Neden:** Jüri üyesi Emre Avcı'nın 02.12.2026 Word notu (Kesim 5.7.1): G(s) ve transfer
fonksiyonları açık değil, ileri beslemesiz ve ileri beslemeli TF ayrı gösterilmemiş, K14/K34
değişince kararlılık korunur mu, Bode'da 3. harmonik izi nerede. Çözümleme:
`tez-tamamlama/35_EMRE_AVCI_NOTLARI_ANALIZI_2026-12-02.md` §3. Karar: K-43 (devam), K-44.

**Betik:** `scripts/analiz_sin3_ff_aktarim_20261203.m` (proje kökünden `-batch`, ~1 dk).
**Yeni benzetim yok.** İP-6 ortalama modeli (`kararlilik_ortak_20261028.m`, 'tam' ağ, gerçekleme A:
sürekli denetleyici, 5 kHz ölçüm süzgeci, T_d = 2 µs), S4 KC kazançları (K14 = 0,44343,
K34 = 0,384306, φ4 = 0,6575°), 25 A, V_g tepe = Vac4_peak.
**Çıktı:** `results/sin3_ff_aktarim_20261203/` (`G_kutup_sifir.csv`, `Tff_50_150Hz.csv`,
`k34_olcek_umax.csv`, `analiz_gunlugu.txt`, şekil PNG/PDF); tez şekli
`yeni_tez/sekiller/b5/kararlilik_Tff_bode.pdf`.

## 1. Denetlenen sistem G(s) = i_L1 / v_inv

Tam ağ 5 kutup, 5 sıfır. Kutup–sıfır listesi:

| Tür | f_n (Hz) | ζ | Kaynak |
|---|---|---|---|
| kutup (gerçel) | 5,94 | 1 | seri toplam endüktans ve direnç, ω_p = R_Σ/L_Σ = 37,3 rad/s |
| kutup çifti | 2815,4 | 0,0041 | LCL rezonansı |
| sıfır çifti | 1719,8 | 0,0018 | antirezonans (C_f ∥ C_x ile L_2 dalı) |
| kutup çifti / sıfır çifti | 116 210 / 116 210 | 0,038 | EMC iç düğümü, birbirini götürür |
| sıfır (gerçel) | 397 900 | 1 | L1 ∥ R_p (çekirdek kaybı) |

İndirgenmiş biçim (tezde yazılan):

G(s) ≃ G₀ (1 + 2ζ_ar s/ω_ar + s²/ω_ar²) / [(1 + s/ω_p)(1 + 2ζ_r s/ω_r + s²/ω_r²)]

G₀ = 16,667 A/V = 1/R_Σ, R_Σ = R1 + 2R_dm + R2 = 0,060 Ω, L_Σ = L1 + 2L_dm + L2 = 1,608 mH ('tam' ağda iki diferansiyel kip kademesi: biri i1 dalında, biri L2 ile seri), ω_p = R_Σ/L_Σ = 37,31 rad/s (günlükteki 0,05985 Ω, tek L_dm ile hesaplanmış L_Σ = 1,604 mH çarpımıdır).
10 Hz–10 kHz aralığında indirgenmiş/tam oran 0,9997–1,0000, faz farkı en çok 1,44°
(rezonans çevresi). Yüksek frekansta |G(j2π·20 kHz)| = 0,01345 ≈ 1/(ωL1) = 0,01326.

## 2. İleri besleme aktarımı

Kapalı çevrim akımı üç dış girişin toplamıdır:

I_L1 = T_ref I_ref + T_ff U_ff + Y_g V_g,
T_ref = C K_pwm e^{-sTd} G/(1+L), T_ff = K_pwm e^{-sTd} G/(1+L) = S·K_pwm e^{-sTd} G, Y_g = G_g/(1+L).

Ü_ff = 0 (K14 = K34 = 0) için yalnız T_ff U_ff terimi düşer, payda 1 + L aynı kalır.

| Den. | h | |K_pwm e^{-sTd}G| (dB) | |T_ff| (dB) | |S| | |U_ff| | Çevrimsiz akım (A RMS) | T_ff ile akım (A RMS) |
|---|---|---|---|---|---|---|---|
| P | 1 | 52,46 | 30,36 | 0,0785 | 0,7317 | 217,3 | 17,05 |
| P | 3 | 42,94 | 30,21 | 0,2309 | 0,0961 | 9,529 | 2,200 |
| PI | 1 | 52,46 | 26,89 | 0,0526 | 0,7317 | 217,3 | 11,44 |
| PI | 3 | 42,94 | 30,33 | 0,2343 | 0,0961 | 9,529 | 2,232 |
| PIR | 1 | 52,46 | 9,58 | 0,0072 | 0,7317 | 217,3 | 1,559 |
| PIR | 3 | 42,94 | 29,54 | 0,2139 | 0,0961 | 9,529 | 2,038 |

**Çapraz denetim:** 150 Hz değerleri (9,53 → 2,23 A PI, oranlar 0,231 / 0,234 / 0,214) İP-6
`runs/2026-10-28_kararlilik/frekans/sin3_bozucu_etkisi.csv` ile aynı, tezde Kesim 5.7.1 ikinci
paragrafında yazılı. Temel bileşenin 217 A "çevrimsiz" değeri fiziksel değildir: şebeke gerilimi
olmadan yalnız u_ff'nin sürdüğü akımdır, karşılaştırma için verilir (gerçek akım V_g ile birlikte
kurulur, tezdeki 25,18 A).

**3. harmonik izi:** L, S, T'de görünmez (K34 bunların içinde yok). Çevrimsiz yolda 150 Hz'de
42,9 dB, T_ff'de 30,3 dB (PI): fark 20 log₁₀|S(150 Hz)| = −12,6 dB. Şekilde 50 ve 150 Hz
noktaları işaretli.

## 3. K34 ölçeği ve doyum (25 A, kararlı durum, ortalama model)

Ölçek m = 0…3: (a) yalnız K34 → m·K34, (b) K14 ve K34 birlikte → m·(K14, K34).
u(θ) = Im{U₁e^{jθ}} + Im{U₃e^{j3θ}}, U_h = U_ff,h + C_h (I_ref,h − H_m I_h).

| Den. | Tür | |u|max aralığı (m = 0…3) | |u_ff|max (m = 3) | I_L1,1 aralığı (A RMS) | I_L1,3 (m = 3, A RMS) |
|---|---|---|---|---|---|
| P | a | 0,806–0,876 | 1,596 | 16,5–36,7 | 6,60 |
| P | b | 0,799–0,907 | 2,483 | 6,2–57,3 | 6,60 |
| PI | a | 0,819–0,829 | 1,596 | 22,7–31,5 | 6,70 |
| PI | b | 0,810–0,837 | 2,483 | 20,3–43,1 | 6,70 |
| PIR | a | 0,807–0,821 | 1,596 | 24,3–26,1 | 6,12 |
| PIR | b | 0,807–0,823 | 2,483 | 23,3–28,0 | 6,12 |

m = 1 (kalibre): PI |u|max = 0,819. **Hiçbir ölçekte kararlı durum |u|max 1'e ulaşmıyor.**
u_ff tek başına 1,6–2,5'e çıksa da geri besleme fazlayı karşılıyor (50 Hz'de |S| küçük), toplam
modülasyonu şebeke gerilimi ve endüktans düşümü belirliyor. Yanlış K34'ün bedeli kararlılık ya da
doyum değil, genlik hatası ve 3. harmonik akımıdır (PI: m = 3'te I₁ 31,5 A, I₃ 6,7 A).
Anahtarlamalı modelin kararlı durum |u|max değeri ≤ 0,93 (Tablo `tab:s4-tarama`); ortalama
modeldeki 0,82'den büyüklüğü, ortalama modelde bulunmayan anahtarlama etkilerinden gelir (ayrıştırılmadı).

**Doyumun girdiği tek durum geçici rejimdir:** 10 → 25 A basamakta doyum öncesi
|u_ff + u_fb|max = 1,49, zamanın %0,8'i doyumda (Tablo `tab:s4-basamak`). Doyum çevrim kazancını
azaltır (tanımlayıcı işlev < 1, yani λ < 1); λ = 0,05–50 taraması kararlılığın korunduğunu
gösterir (Kesim 5.7.2 sonu).

## 4. Tezde kullanım

- Kesim 5.7.1: G(s) indirgenmiş biçimi ve kutup–sıfır değerleri, s-alanı blok şeması (yeni TikZ),
  L/S/T, I_L1 = T_ref I_ref + T_ff U_ff + Y_g V_g, T_ff Bode şekli, 50/150 Hz değerleri.
- Yeni alt kesim "Doğrusal ayrımın geçerlilik sınırları": K34 ölçek sonucu (doyum yok, bedel izleme
  hatası/I₃), geçici doyum, süreksiz iletimde etkin kazanç (mevcut 0,14–0,71 ölçümü), gerçek
  donanımda PLL/Vrms yolu (nitel, ölçüm yok).

## 5. Sınırlar

- Ortalama model, sürekli iletim; 2,3 A'de süreksiz iletim nedeniyle geçerli değil (orada K34
  açık/kapalı enjeksiyon ölçümü yok, ayrı iş).
- PLL ideal; gerçek donanımın PLL/Vrms dinamiği modelde yok.
