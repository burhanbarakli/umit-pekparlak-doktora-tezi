# S4 PI 2,3 A, K34 açık/kapalı enjeksiyon ölçümü — 03.12.2026

**Neden:** Emre Avcı Word notu ("K14/K34 ne yaparsam yapayım kararlı kalır mı?") ve
`2026-12-03_SIN3_FF_AKTARIM_EA.md` §5'teki açık nokta: 2,3 A'de K34 kapalı ölçüm yoktu (yalnız 25 A'de vardı).
Karar: K-44 (devam).

**Koşu:** `MK=model_b bash scripts/queue_kararlilik_20261028.sh 3600 PI2p3_K340_A` (kuyruğa yeni durum eklendi).
`run_enjeksiyon_kararlilik_20261028('PI2p3_K340_A','PI',2.3,0.11, …, 'tonlar',[212.5 525 1037.5], 'ust',struct('K34',0))`.
Anahtarlamalı S4 ölçüm kopyası (`runs/2026-10-28_kararlilik/model_b`), Accelerator, 0,11 s, pencere 0,03–0,11 s,
ton genliği 0,015. Etkin değerler (kosu_bilgisi.txt): K14 = 0,44343, **K34 = 0**, φ4 = 0,6575°, C_dc = 5,6 mF.
Duvar süresi 1687 s. Karşılaştırma: aynı ayarlarla 28.10.2026'da koşulan `PI2p3_K34_A` (K34 = 0,384306).
Çıktı: `runs/2026-10-28_kararlilik/results/PI2p3_K340_A/` (metrik.csv, tonlar.csv, arka_plan.csv, olcum.mat).

## Sonuçlar

| Büyüklük | K34 açık (PI2p3_K34_A) | K34 = 0 (PI2p3_K340_A) |
|---|---|---|
| I_L1,1 (A RMS) | 2,352 | 1,272 |
| Genlik hatası | +%2,27 | −%44,7 |
| Faz hatası | +1,4° | −16,8° |
| I_L1,3 (A RMS) | 0,124 | 0,455 |
| L_1 akımı THD (h ≤ 50) | %10,2 | %39,1 |
| \|u\|max, doyum oranı | 0,877, %0 | 0,575, %0 |

Çevrim kazancı L = −U_fb/U_x ve köprünün etkin kazancı K_ef = V_inv/U_x:

| f (Hz) | L, K34 açık | L, K34 = 0 | K_ef/K_pwm, K34 açık | K_ef/K_pwm, K34 = 0 |
|---|---|---|---|---|
| 212,5 | −7,25 dB / −25,8° | −9,47 dB / −20,5° | 0,142, +84° | 0,118, +87° |
| 525 | −8,11 dB / −30,1° | −10,17 dB / −23,7° | 0,346, +74° | 0,263, +80° |
| 1037,5 | −10,05 dB / −48,8° | −11,00 dB / −40,4° | 0,710, +57° | 0,640, +64° |

## Yorum

1. **Kararlılık:** K34 = 0 iken de çevrim kazancı 212–1037 Hz'de −9,5 ile −11 dB arasında ve fazı −40°'tan öndedir.
   Etkin kazanç 0,12–0,64 kat, λ = 0,05–50 kararlı aralığının içindedir. K34 açık/kapalı farkı 1–2 dB ve 5–8° olup
   fazın daha önde olduğu yöndedir. Kararlılık sonucu K34'ten bağımsızdır (25 A sonucuyla aynı yönde).
2. **Fark iki benzetimin farklı akımda çalışmasından gelir** (25 A'deki gibi): K34 = 0 iken akım 1,27 A'e düşmekte,
   süreksiz iletim genişlemekte ve etkin kazanç azalmaktadır.
3. **İzleme:** Düşük akımda Sin³ terimi izleme başarımını belirgin biçimde artırmaktadır. Aynı 0,11 s benzetim
   süresinde K34 = 0 iken PI çevrimi referansın yarısına ulaşamamaktadır (−%44,7, THD %39). Doyum yoktur
   (|u|max 0,575), sınır etkin kazancın düşüklüğüdür. **Not:** 0,11 s içinde integratörün tam oturup oturmadığı
   ayrıca denetlenmedi; tezde "aynı benzetim süresinde" diye yazılır, kararlı durum iddiası yapılmaz.
4. Ölçüm belirsizliği 2,3 A için ayrıca hesaplanmadı (25 A'de ±0,8–1,4 dB / ±6–10°, 212–1037 Hz). Arka plan
   satırları `arka_plan.csv` içinde.

## Tezde kullanım

Kesim 5.7.4 "Süreksiz iletimde çalışma noktası" paragrafı: K34 açık/kapalı etkin kazanç aralıkları, L düzeyi,
kararlılığın korunduğu ve izleme farkı (+%2,3 ↔ −%44,7, THD %10,2 ↔ %39,1, aynı benzetim süresi).
