# Emre Avcı notları — küçük düzeltmeler (ilk tur), 02.12.2026

Taban: hocalara gönderilen Kasım sürümü, git etiketi `hocalara-gonderilen-2026-11-24` (cfac66a),
notsuz PDF `yeni_tez/tez_guncel_2026-11-24_hocalara_gonderilen.pdf`. Yeni derleme:
`yeni_tez/tez_guncel_2026-12-02.pdf` (207 sayfa). Tezde her değişiklik yeşil ve "EA-n" etiketlidir
(n = Avcı'nın not numarası, `35a_EMRE_AVCI_NOTLARI_METIN_2026-12-02.txt`). Karar: K-43. Eklenen cümleler jüriye yanıt diliyle değil, çevresindeki paragrafın akışına (önceki cümleyle bağ, giriş–gelişme–sonuç) uyacak biçimde yazılmıştır (03.12.2026 düzeltmesi).
Kasım sürümüyle tam fark: `git diff hocalara-gonderilen-2026-11-24 -- yeni_tez/bolumler`.

| EA | Yer | Eski | Yeni |
|---|---|---|---|
| 3 | 2.3 başlığı | Fotovoltaik Çalışma Profili, Kısmi Yükte Verim ve Harmonik Bozulma | Eviricinin Kısmi Yük Çalışma Profili, Verim ve Harmonik Bozulma |
| 4 | 2.3 ilk paragraf başı | — | 2.2'deki hafif yük mekanizmalarından geçiş: önemin kısmi yük süresine bağlı olduğu, eviricinin kaynağın ya da depolama biriminin talebine göre uzun süre anma altında çalıştığı, kısmi yükün FV örneği üzerinden ele alındığı (3 cümle, eklendi) |
| 5 | 2.4 başlığı | Şebeke Akım Kontrolü ve İleri Besleme Yaklaşımları | Evirici Şebeke Akımı Denetimi ve İleri Besleme Yaklaşımları |
| 7 | 3.3 başlığı | Düşük Güç Eşdeğer Modeli | T-Tipi Faz Kolunun Düşük Güçte Senkron Alçaltıcı Eşdeğeri |
| 9 | 3.4.1 başlığı | Şebeke tarafı endüktansı $L_2$ | Şebeke tarafı endüktansı $L_2$'nin tanımı ve etkisi |
| 10 | 3.5.1 başlığı | Benzetim modelinde denetim ve kapı mantığı | Benzetim modelinde denetim ve kapı işareti üretimi |
| 10 | 4.3.1 başlığı | Kapı mantığının benzetim modelinde doğrulanması ve senaryo eşlemesi | Kapı işareti üretim kurallarının benzetim modelinde doğrulanması ve senaryo eşlemesi |
| 11 | Bölüm 3 giriş paragrafı | "…model kurulmakta ve benzetim modelinin devre şemasına ve kapı mantığına göre doğrulanması verilmektedir." | Cümle ikiye bölündü, ikinci cümle terimi tanımlar: "Bölümün sonunda benzetim modeli, devre şemasına ve modülasyon komutundan $Q_1$–$Q_4$ anahtarlarının kapı işaretlerini üreten kurallara, yani kapı mantığına (gate logic) göre doğrulanmaktadır." |
| 12 | Bölüm 4 başlığı | DÜŞÜK GÜÇ ANALİZİ VE NÖTR ANAHTAR SUSTURMA YÖNTEMİ | ŞEBEKE BAĞLANTILI T-TİPİ EVİRİCİDE DÜŞÜK GÜÇ ANALİZİ VE NÖTR ANAHTAR SUSTURMA YÖNTEMİ |
| 13 | Bölüm 4 ikinci paragraf başı | — | Düşük güç tanımı (2 cümle, eklendi), ardından gelen "S1'deki klasik senkron anahtarlamanın düşük güçte…" cümlesine zemin: şebekeye aktarılan aktif gücün anma değerinin küçük bir kesri, ortalama endüktör akımının $I_{\mathrm{B}}$ sınır akımının altında kaldığı bölge (Eş. `eq:sinir-akimi`) |
| 17 | Tablo 2.1 | Tablo metin bloğundan dar, kenarları içeride | Tablo metin genişliğinde (`tabularx`), altyazıda etiket |
| 27 | 5.7 giriş paragrafı | "…karakteristik denklemin dışında kaldığı gösterilmiştir." | "…karakteristik denklemin dışında kaldığı Eşitlik (5.18)–(5.20) ile gösterilmektedir." |

## İkinci tur: Kesim 5.7.1 (Word belgesi, etiket EA-W), 03.12.2026 — K-44

| Yer | Değişiklik |
|---|---|
| 5.7.1 başlığı | "Sin³ teriminin çevrimdeki konumu" → "Akım çevriminin aktarım fonksiyonları ve Sin³ girişi" |
| 5.7.1 ilk paragraf | G(s)'nin kutup–sıfır yapısı ve indirgenmiş biçimi (yeni Eşitlik `eq:g-indirgenmis`), sayısal değerler |
| 5.7.1 | Yeni Şekil: s-alanı blok şeması (`fig:s4-s-alani-blok`), u_ff çevrim dışı giriş olarak |
| 5.7.1 | Kapalı çevrim denklemi I_L1 = T_ref I_ref + T_ff U_ff + Y_g V_g biçimine getirildi, ileri beslemesiz durum açıkça yazıldı, K14 için de geçerli olduğu eklendi |
| 5.7.1 | Yeni Şekil: T_ff Bode (`fig:kararlilik-tff`), 150 Hz'de 3. harmonik izi (42,9 → 30,3 dB), PIR'de 50 Hz çentiği |
| 5.7.4 | Üç yeni paragraf: ileri besleme kazançları ve doyum (K34 0–3× ölçeğinde doyum yok), süreksiz iletimde çalışma noktası (mevcut kanıtla), ölçülen şebeke gerilimi ileri beslemesiyle karşılaştırma (Lu2016, Xu2017, Wang2024) |
| 5.8 Değerlendirme | T_ff aktarımı ve "üç katına kadar doyum yok" cümlesi |
| Kaynakça | Xu2017 (Avcı'nın önerdiği makale, Crossref ile doğrulandı) |

Kanıt: `tez-matlab-simulink/review/2026-12-03_SIN3_FF_AKTARIM_EA.md`.

**Üçüncü tur (03.12.2026):** 5.7.4 paragrafları jüriye soru davet etmeyecek biçimde yeniden yazıldı
(eksiklik ve olasılık dili çıkarıldı, yerine eldeki kanıt kondu). Terminoloji denetimi
(`37_EA_EKLERI_TERMINOLOJI_DENETIMI_2026-12-03.md`) bulguları uygulandı: sıfır frekans kazancı,
geri beslemesiz yol, üçüncü harmonik bileşeni, çevrim kazancı (loop gain), Laplace gösterimi tanımı,
K14+K34 = 0,828, simgeler listesi (tamamlayıcı duyarlılık, T_ff), 2.4 başlığı "Eviricide Şebeke Akımı
Denetimi …", blok şemasında (s) etiketleri. Ayrıntı: K-44.

## Dördüncü tur (03.12.2026): başlık ve içerik notları — K-45

| EA | Yer | Değişiklik |
|---|---|---|
| 1 | Kapak, iç kapak, onay, beyan, Özet/Summary başlıkları | TR "Şebeke Bağlantılı Enerji Depolama Sistemleri İçin Yüksek Verimli Yeni Bir T-Tipi Dönüştürücü Yapısı ve Düşük Güç Performansının İyileştirilmesi", EN "A New High-Efficiency T-Type Converter Structure for Grid-Connected Energy Storage Systems and Improvement of Low-Power Performance" |
| 1 | Kesim 1.3 | Başlık–katkı eşleme cümlesi yeni başlığa göre |
| 15 | Kesim 2.1 | Yeni Şekil 2.2 (geleneksel ↔ GT-tipi güç elektroniği katları) ve bağlayıcı paragraf, Bölüm 7.x'te atıf |
| 19 | Kesim 3.1 | Dört telli bağlantı ve DA bara orta noktası paragrafı |
| 23 | Bölüm 4.5 | Susturmanın güç aralığı paragrafı |
| 25 | Kesim 5.6.1, Şekil 5.5 | Sönümleme paragrafı, altyazıya denetleyici ve geri besleme notu |

## Beşinci tur (03.12.2026)

- **2,3 A K34 = 0 enjeksiyon koşusu** (`tez-matlab-simulink/review/2026-12-03_S4_2p3A_K34_ENJEKSIYON.md`): Kesim 5.7.4 süreksiz iletim paragrafına K34 açık/kapalı etkin kazanç, çevrim kazancı ve izleme farkı (+%2,3 ↔ −%44,7) eklendi (EA-W).
- **Terminoloji temizliği** (Avcı'dan bağımsız, renksiz): "senkron-buck" → "senkron alçaltıcı" (Özet, Bölüm 3, 4, 8), 2.4'te "PI/PR kontrolü" → "denetimi" ve Sin³'ün "ölçülen şebeke işaretinden" değil "şebekeye kilitli θ açısından" üretildiği, iki şekil altyazısında "gerçekleme (A)" → "analog eşdeğer".
- **Belgeler:** `34_JURI_ONERILERINE_YANIT_2026-12-03` (numaralar tez.aux'tan, Avcı turu işlendi), `38_EMRE_AVCI_DEGISIKLIK_OZETI` (Avcı'ya değişiklik özeti, numaralar tez.aux'tan).

Avcı notlarından açık iş kalmadı.
