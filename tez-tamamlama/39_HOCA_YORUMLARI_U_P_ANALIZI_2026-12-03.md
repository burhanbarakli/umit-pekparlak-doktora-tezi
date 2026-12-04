# Halime Hoca'nın yorumları (`yorumlar_tez_U_P.pdf`) — çözümleme, 03.12.2026

**Kaynak:** `dosyalar/06_UMIT_ABIDEN_GELENLER/2026-12-03_hoca_yorumlari_tez_U_P/yorumlar_tez_U_P.pdf`
(2 sayfa, 5 içerik + 11 şekilsel madde). Yazar: Halime Hoca (proje sahibinin 03.12.2026 bildirimi, belgede ad yok). "Proje dosyası için hazırlanan
simülasyonlar", "proje drive dosyası", "Kemal Hoca'nın tezi" ve "kütüphane aboneliğimiz" ifadeleri,
yazarın aynı bölümden ve projeyi bilen biri olduğunu gösteriyor.

**Okunan sürüm:** 24.11.2026 jüriye gönderilen derleme (205 s., etiket `hocalara-gonderilen-2026-11-24`).
Sayfa eşlemesi: basılı sayfa = PDF sayfası − 32. "Sayfa 2 CEC" → PDF 34, "Şekil 3.7'nde" → basılı 37,
"Tablo 2.4'deki" → basılı 20, "çalışma kitabı" → basılı 116. Hepsi tuttu.

**Köken:** Maddelerin hiçbiri Avcı turunda (K-43–K-45) yaptığımız eklerden doğmuyor. Hepsi Kasım
sürümünde vardı. Avcı turu yalnız Ş1'i (başlıktaki üst simge) zaten kapattı. Bir maddede (Ş6, ek
uyumu) Avcı turunun eklediği yeni Şekil 2.2 riski büyütüyor, çünkü Bölüm 2'deki şekil numaraları kaydı.

## İçerik maddeleri

| # | Hoca ne diyor | Tutarlı mı | Durum ve kanıt | Kapanış yolu |
|---|---|---|---|---|
| İ1 | S1–S3 DA bara gerilimleri farklı (431,5 / 395,0 / 427,5 V). Okuyan ilk bunu görür ve "ölçüm belirsizliği" der. Açıklama sonda var, ilk görüldüğü yere alınmalı. | Evet | Değerler ilk kez Tablo 3.4'te (basılı s. 42) çıkıyor. Kesim 6.x (basılı s. 108) yalnız "kaydedilmiştir" diyor, nedenini söylemiyor. Karşılaştırmanın S1–S3 arasında yapıldığı (4 V fark) ancak Kesim 6.9'da ve Bölüm 8'de yazıyor. Her benzetim kendi deneyinin geriliminde koşulmuş. | Tablo 3.4'ün altına ve deney düzeneği kesimine bir paragraf: ortak hedef ~400 V, değerler her deneyde ölçülen değerler, benzetimler her deneyin kendi geriliminde, verim karşılaştırmasının ana çifti S1–S3 (fark %0,9). **Güçlü seçenek:** S2'yi 431,5 V'ta koşan bir duyarlılık benzetimi, DA bara farkının verime etkisini sayıyla verir (S1+S2 Normal modda ~2 saat). S2'nin neden 395 V'ta koşulduğu bilinmiyor, uydurulmaz. |
| İ2 | Şekil 6.18 ve sonrasındaki osiloskop görüntülerinde kanal etiketi yok, altyazı hangi izin hangi ölçüm olduğunu söylemeli. | Evet | Altyazılar "Klasik yöntemde L1 akımının osiloskop kaydı." gibi. Metinde "Kanal düzeni Şekil 6.18 ile aynıdır" deniyor ama Şekil 6.18'de kanal düzeni tanımlanmıyor. | Altyazıya kanal listesi (CH1 …, CH2 …, ölçek). Görüntülere kanal etiketi eklemek için özgün dosyalar gerekiyor. Kanal–ölçüm eşlemesi Ümit'in ekran görüntülerinden okunabiliyorsa K kararıyla yazılır, okunamıyorsa yalnız görünen izler adlandırılır. |
| İ3 | Benzetimi deneye benzetmek için bazı parametreler veri sayfasından uzaklaştırılmış (tr, tf). Diyot sıcaklığı 25 °C iken termal modelde 150 °C kullanılmış. | **Evet, iki noktada da haklı** | (a) S3–S4 (IXYN100N65C3H1): parametre dosyasında `S34_risetime = 100e-9; %38e-9`, `S34_falltime = 1000e-9; %66e-9`. Veri sayfası 38/66 ns, modelde 100/1000 ns. Tablo 3.4 satırı yalnız "PD, Tasarım" diyor, sapmayı ve gerekçesini vermiyor. S1–S2'nin 60/110 ns değerinin dayanağı var (Ümit'in `SKM100GB12T4_dusuk_akim_parametre_uygunlastirma.docx` belgesi, 2–3 A bölgesi). (b) Jonksiyon sıcaklığı 25 °C sabit (Tablo 3.4). Ama `D12_Vf = 1.58` ve `D12_Ron = 8.5e-3` parametre dosyasında açıkça "TJ = 150 C" değerleri. DS34 Qrr dayanağı da 150 °C. S1–S2 Eon/Eoff ara değerlemesi de 100 A / 150 °C veri sayfası noktasından türetilmiş. Tablo 3.4 D1–D2 satırını "Veri sayfası" diye sınıflıyor. 02_MODEL_DUZELTME_KAYDI'nda karşılığı yok. | Tablo 3.4'te türler düzeltilir: S3–S4 tr/tf "Kalibre (VS 38/66 ns)" olur, D1–D2 Vf/rF "VS, 150 °C" diye açık yazılır. Kesim 3.x'e kısa bir gerekçe: düşük akımda (2–3 A) anahtarlama süreleri veri sayfasının 100 A noktasından farklıdır, Ümit'in paketindeki *low current turn-on behavior* makalesi de var. D1–D2 evirici kipinde iletmiyorsa sıcaklık farkının sonuca etkisi küçüktür, ama bunu iddia etmeden önce benzetimde diyot akımına bakılmalı. İsteğe bağlı: 25 °C diyot değerleriyle ve VS tr/tf ile S3 koşusu (Accelerator ~27 dk), farkı sayıyla verir. D-xx kaydı açılır. |
| İ4 | Benzetimde t_dead = 1 µs. Deneyde de aynı mı? Proje simülasyonlarında 4 µs kullanılmıştı. | Soru yerinde, yanıtı var | Parametre dosyası: `deadtime = 1e-6; % PIC32: DTR=ALTDTR=120, PTPER=12000 @ 10 kHz`. PTPER = 12000 sayım 10 kHz verdiğine göre saat 120 MHz, 120 sayım da 1 µs eder. Tez bunu Tablo 3.4'te "PD (DTR = ALTDTR = 120)" diye veriyor. Bağımsız destek: Kesim 6.10'da S1 iç empedansı ölü zaman kestirimi 431 V·1 µs·10 kHz/2,6 A ≈ 1,7 Ω, ölçülen değerle aynı düzeyde. 4 µs ile kestirim 6,8 Ω olurdu. | Tablo 3.4 altına ya da Kesim 3.x'e bir cümle: ölü zaman deney yazılımının yazmaç değerinden alınmış (120 sayım, 120 MHz) ve S1 iç empedansıyla tutarlı. Proje simülasyonlarının 4 µs değeri bu tezin deney yazılımına ait değil. Tezde anılmaz. |
| İ5 | "Çalışma kipi" ne? Mod yerine mi kip kullanıldı, literatürde örneği var mı? | Kısmen | "Kip", TDK'nın "mod" karşılığı. Tez ikisini karışık kullanıyor: kaynaklarda 123 "kip…", 104 "mod…" geçişi var (ör. Şekil 6.20 "susturma modunda", kısaltmalarda "Sürekli iletim kipi"). Türkçe güç elektroniği yayınlarında "sürekli iletim modu (SİM)" daha yaygın (ör. SAÜ FBE Dergisi 2017 Zeta dönüştürücü makalesi). "Kip" ise çoğunlukla "kayan kip denetimi" bağlamında geçiyor. | Tek terime inilir. Öneri: **"mod"**. Hocanın kendi sözcüğü bu, literatürde de yaygın, terimin tanımını savunmak da gerekmez. "Kayan kip" yok. CCM/DCM kısaltma açılımları "sürekli/süreksiz iletim modu" olur. |

## Şekilsel maddeler

| # | Hoca ne diyor | Tutarlı mı | Durum | Kapanış yolu |
|---|---|---|---|---|
| Ş1 | Başlıktaki üst simge (Sin³) YÖK Tez ve SAÜ şablonuna uygun mu? | Evet | **Kapandı:** K-45 başlığında Sin³ yok. Bölüm 5 başlığında ve iki alt başlıkta hâlâ `Sin\textsuperscript{3}` var. Yer imlerinde "Sin3" çıkıyor, PDF metninde de üst simge düz "3" olarak okunuyor. | Tez başlığı için ek iş yok. İsteğe bağlı olarak bölüm başlığı "SİN-KÜP TABANLI …" ya da "ÜÇÜNCÜ HARMONİK İLERİ BESLEME …" yapılabilir. |
| Ş2 | Kaynak sırası: Giriş [5–7] ile başlıyor, sonra [8,9], sonra [1,2]. | **Evet, kılavuza aykırı** | Kılavuz 4.8.2.2: "Tezde ilk verilen kaynak [1] numara ile başlar ve veriliş sırasına göre numaralandırılır." Stil `unsrtnat`, sorun stilde değil. **Neden:** Bölüm 2'deki iki şekil altyazısında atıf var (Şekil 2.1 `Ramasamy2023, Lazard2024` → [1,2], Şekil 2.x `Daowd2011, Khan2024` → [3,4]). Şekiller Listesi Giriş'ten önce basıldığı için bu dört kaynak ilk numaraları alıyor. Mendeley gerekmiyor. | Bu iki `\caption`'a atıfsız kısa başlık verilir (`\caption[kısa]{uzun \citep{…}}`). Numaralar kendiliğinden Giriş'ten [1] ile başlar. |
| Ş3 | Sayfalar arasında bölünen tablolar (Tablo 2.5, 3.4) şablona uygun değil. | **Evet** | Kılavuz: ikinci sayfada "Tablo 1.1. (Devamı): Açıklama" biçimi. Bizde "Tablo 2.5. … sentezi (devamı)." yazıyor: sıra ve yazım farklı. Şablonda bunun için hazır `\devami` makrosu var (koyu "(Devamı):"). | İki tablonun (ve Tablo 8.1/8.2 gibi öteki `longtable`ların) devam başlığı `Tablo X. \devami Açıklama` biçimine çevrilir. |
| Ş4 | "Sistem Mimarisi, Model ve Metodoloji" → "Yöntem". | Evet | Bölüm 3 başlığı ve Kesim 3.7 "Benzetim ve Deneysel Doğrulama Metodolojisi". | "SİSTEM MİMARİSİ, MODEL VE YÖNTEM", "Benzetim ve Deneysel Doğrulama Yöntemi". Metindeki "metodoloji" geçişleri de taranır. |
| Ş5 | Şekil 3.9 (Simulink çizimi): etiketler blokların arkasında, bloklar Türkçe–İngilizce karışık. Şekil 5.1(e): renkler birbirine yakın. Deney şekillerinin çözünürlüğü düşük, yüksek çözünürlüklüleri proje Drive'ında var. | Evet | Şekil 3.9 Simulink ekran çıktısı ("Akım THD AC", "EMC Core Loss R2_2" gibi karışık adlar). 5.1(e) MATLAB çizimi, yeniden üretilebilir. Deney görüntüleri için proje Drive klasörüne erişim gerekiyor. | 3.9: model kopyasında blok adları Türkçeleştirilir ve yeniden dışa aktarılır, ya da şekil TikZ ile yeniden çizilir. 5.1(e): renk ve çizgi tipi ayrımı. Deney: Drive klasörünü proje sahibi gösterirse yüksek çözünürlüklü dosyalar alınır. |
| Ş6 | Yazım: "Şekil 3.7'nde" → "'de", "Tablo 2.4'deki" → "'teki". "%5 / 5 % / yüzde 5" karışık. THD açılımında "bozulma"/"bozunum". sin³θ ile sin(3θ) ayrımı. Verim/THD farkları "puan" yerine yüzde. | Büyük ölçüde evet | "'nde" ve "'deki" doğrulandı (03:245, 02:308). **Sistemik risk:** `\ref`'ten sonra elle yazılan ekler numara değişince bozuluyor. Avcı turunda Bölüm 2'ye yeni Şekil 2.2 eklendi, sonraki şekillerin numarası kaydı. "yüzde N" Özet'te ve birkaç yerde var. "5 %" yalnız İngilizce Summary'de, o doğru. "bozunum" tek yerde (Eş. 3.13 öncesi). "puan" 25 geçiş. | `\ref` sonrası bütün ekleri güncel `.aux` numaralarına göre denetleyen betik. "yüzde N" → "%N". "bozunum" → "bozulma". sin³θ/sin(3θ) taraması. **"Puan" konusu:** iki yüzdenin farkı bilimsel olarak "yüzde puan"dır. %92,5→%94,2 için "%1,7 artış" yazmak göreli artışla karışır (göreli artış %1,84). Öneri: çıplak "puan" yerine "yüzde puan" yazmak ya da yalnız iki değeri vermek. |
| Ş7 | Sayfa 2: CEC açılımı metinde verilmeli. | Evet | 01-giris:11 "Avrupa ve CEC ağırlıklı verim". Açılım yalnız kısaltmalar listesinde var. | "California Enerji Komisyonu (California Energy Commission, CEC)" ilk geçişte yazılır. |
| Ş8 | DA ve DC birlikte kullanılmış (DC matematikte, DA metinde). Biri seçilmeli. | Evet | Metinde "DA" 163 kez, alt simgelerde `\mathrm{dc}` 70 kez (V_dc, I_dc, P_dc). Summary'deki DC İngilizce, o doğru. | Karar gerekiyor. (a) Alt simgeler `\mathrm{DA}` olur: tam tutarlılık, ama denklemlere, tablolara ve şekillere (MATLAB eksen etiketleri) dokunur. (b) Simgeler listesine "dc alt simgesi: doğru akım (DA) büyüklüğü" notu eklenir. Hocanın isteği (a). |
| Ş9 | Sayfa 28 ve devamında L3'te yazı tipi farklı. | Denetlenmeli | Basılı s. 28 = PDF 60, Şekil 3.1 (TikZ genel mimari) ve çevresi. Büyük olasılıkla şekil ve metindeki matematik "L" yazı tipi gövde yazı tipinden farklı görünüyor. | PDF'te L1/L2/L3 yazımları karşılaştırılır. Gerekirse simge yazı tipi ve şekil yazı tipi eşitlenir. |
| Ş10 | Sayfa 116: "Deney özet tablosunun kaynağı olan çalışma kitabı" ne demek? | Evet | 06:488. "Çalışma kitabı" = Excel *workbook*, okur için kapalı bir ifade. | "Deney özet tablosu, Senaryo 1–3 deneylerinin özet değerlerini içeren Excel dosyasından alınmıştır." |
| Ş11 | Rapor türü kaynaklarda rapor numarası ya da bağlantı ve erişim tarihi verilmeli. | Kısmen | 9 `@techreport` var. Çoğunda rapor numarası var (NREL/TP-7A40-87303, SAND2015-4418R, IEA-PVPS T1-43:2024, JRC141263, IEC numaraları). **Lazard2024'te numara yok.** Erişim tarihi hiçbirinde yok. | Lazard2024'e URL ve erişim tarihi. SAÜ şablonunun çevrim içi kaynak biçimine göre numarasız raporlara erişim tarihi. `unsrtnat-tr.bst` `url`/`urldate` alanını basıyor mu, bakılır. |

## Proje sahibinin notu (03.12.2026)

| # | Not | Durum |
|---|---|---|
| N1 | Şablonda şekillerden ve tablolardan sonra boşluk kalıyor. Şekil/tablodan sonra yazı boşluksuz devam etmeli. | Not alındı, sonra incelenecek. Olası kaynaklar: `sauthesis.cls` bütün yüzer nesneleri `H` ile metin içine koyuyor (`\floatplacement{figure}{H}`). Sayfaya sığmayan şekil bir sonraki sayfaya iterken önceki sayfanın altı boş kalıyor. Altyazı ile sonraki paragraf arasındaki dikey aralık da (`\intextsep` 12 bp ve Word'den türetilen alt boşluk) ayrıca ölçülmeli. Düzeltme `sauthesis.cls`'e değil `tezpaketleri.sty`'ye yazılır. Kılavuzun şekil/tablo sonrası aralık kuralı (önce 6 nk, sonra 12 nk) korunur. |

## Öncelik önerisi

1. **Hızlı ve kesin (yarım gün, benzetim yok):** Ş2, Ş3, Ş4, Ş6 (ek denetim betiği dahil), Ş7, Ş10, Ş11, İ4 cümlesi, İ1 paragrafı, İ2 altyazıları.
2. **Karar gerektiren:** Ş8 (DA/DC), İ5 (kip/mod), Ş6 "puan" biçimi.
3. **Model ve kanıt işi:** İ3 (Tablo 3.4 tür düzeltmesi + D-xx, isteğe bağlı S3 duyarlılık koşusu), İ1 duyarlılık koşusu (S2 431,5 V'ta).
4. **Dış dosya gerektiren:** Ş5 deney görüntüleri (proje Drive'ı), Şekil 3.9 yeniden çizim.

Düzeltmeler `\hkduz{kod}{metin}` ile **açık mavi** yazılır, etiket "HH-kod" (Avcı turu yeşil `\eaduz`, "EA-n"). İki işaret `\eaisaretlerifalse` ile birlikte kapanır.

## Uygulama durumu (03.12.2026, K-46)

| Madde | Durum |
|---|---|
| Ş2 kaynak sırası | Yapıldı. Giriş [1–3], [4, 5], [6, 7] ile başlıyor |
| Ş3 devam başlıkları | Yapıldı (Tablo 2.5, 3.4, 3.x doğrulama, 8.1, 8.2) |
| Ş4 Yöntem | Yapıldı (Bölüm 3, Kesim 3.7) |
| Ş6 ekler, %N, bozulma | Yapıldı (4 ek, 21 yüzde, 1 bozunum). Ek denetim betiği: scratchpad `ek_denetim.py`. `\hkrenk{'ek}` içine alınan 4 ek betiğin dışında kalıyor |
| Ş7 CEC | Yapıldı |
| Ş10 çalışma kitabı | Yapıldı |
| İ1 DA bara | Yapıldı (Tablo 3.4 sonrası paragraf, Kesim 6.5'e iki cümle). Duyarlılık koşusu yapılmadı |
| İ2 osiloskop altyazıları | Yapıldı (kanal, renk, ölçek ekran görüntülerinden). Görüntüler 800×480, Ş5 kapsamında yüksek çözünürlüklüsü bekleniyor |
| İ4 ölü zaman | Yapıldı (Kesim 3.x, yazmaç değeri ve S1 iç empedans tutarlılığı) |
| Ş11 Lazard | Bekliyor: v17.0 (Haziran 2024) için doğrulanmış bağlantı yok. Lazard sitesindeki PDF Temmuz 2026 v19.0 |
| N1 boşluk | Yapıldı (yüzer yerleşim, ayrıntı K-46). 215 → 207 sayfa |
| İ3 | Yapıldı (04.12): Kalibre edilmiş, VS değeri yanında, gerekçe, D-16 |
| İ5 kip/mod | Yapıldı (04.12): 123 yer "mod" |
| "puan" | Yapıldı (04.12): 23 yer "yüzde puan" |
| Ş8 DA/DC | Yapıldı (04.12): simgeler listesine dc/ac alt simge satırları |
| Ş9 L3 | Yapıldı (04.12): `\texttt` şema etiketleri gövde yazı tipinde |
| Ş5 | Kısmen (04.12): Şekil 5.1(e) renkleri yapıldı. Deney görüntüleri Drive'da yok, Şekil 3.9 yeniden çizimi bekliyor |

**İ3 için ek bulgu:** Tablo 3.4 sonrasındaki metin "Faz gerilimi DA raylarını aşmadığından kararlı çalışmada D1–D2 iletime girmemektedir" diyor. D1–D2'nin 150 °C Vf/rF değerleri evirici kipindeki sonuçları etkilemiyor. Açık kalan asıl nokta S3–S4 tr/tf değerinin (100/1000 ns, VS 38/66 ns) gerekçesi.

**N1 örneği:** Şekil 6.18'den sonra sayfa 120'nin yarısı boş kalıyor (Şekil 6.19 sığmadığı için `H` ile bir sonraki sayfaya itiliyor).

**N1 uygulaması (03.12.2026):** N1 (proje sahibi, 03.12.2026: "metin akmaya devam etsin"): `tezpaketleri.sty` içinde `\ifyuzensekil` anahtarı. Şablonun `[H]` yerleşimi `[htbp]` gibi işleniyor, sığmayan şekil/tablo sonraki sayfanın başına geçiyor ve metin boşluğa akıyor (`textfloatsep`/`floatsep` 12bp, `flafter`). `\yuzensekilfalse` eski davranışa döner, `sauthesis.cls` değişmedi. Eski düzene göre elle konmuş üç sayfa sonu kaldırıldı (Tablo 2.5 içinde `\pagebreak`, Tablo 3.4 önünde `\newpage`, Tablo 3.4 içinde iki `\pagebreak`). Üç yatay şekil `\afterpage` ile erteleniyor, böylece dolu bir dikey sayfanın arkasından geliyorlar (Şekil 3.2–3.3 `\yataysayfa`, Tablo 3.1'in arkasında; S3 model çizimi, Tablo 3.x'in arkasında). Sonuç: 215 → 207 sayfa. Ana metinde 5 cm'den büyük boşluk bırakan sayfa yaklaşık 30'dan 0'a indi, kalanlar `openright` bölüm sonları. Denetim betikleri: scratchpad `bosluk.py` (sayfa altı boşluğu), `kayma.py` (nesnenin ilk anıldığı sayfadan uzaklığı). Kayma çoğunlukla 0–2 sayfa. Şekil 3.3–3.5'teki 3–5 sayfalık kayma, araya giren iki yatay sayfadan geliyor. Büyük değerler (Tablo 6.9, 6.11, 6.12) önceki bölümlerden yapılan ileri atıflar.

**Üçüncü tur (04.12.2026):** **Uygulanan (üçüncü tur, 04.12.2026; proje sahibi: "İ3 kalibre edilmiş diyelim, diğerlerine önerilerinle devam et"):** İ3 Tablo 3.4 S3–S4 süreleri "Kalibre edilmiş", VS 24/134/38/66 ns ve ölçüm koşulu (50 A, 400 V, RG 3 Ω) yanında. Tablo sonrası paragrafa gerekçe ve D1–D2 150 °C notu. "Kalibre edilmiş" tanımına "ya da verimine". Model düzeltme kaydı D-16. S3 duyarlılık koşusu yapılmadı. İ5 "kip" → "mod" (123 yer, ekleriyle: kipinde → modunda, kipleri → modları…, kısaltmalar ve Özet dahil). Ş6 "puan" → "yüzde puan" (23 yer, Kesim 6'daki "yüzde puan (p)" tanımıyla tutarlı). Ş8 alt simgeler dc/ac kaldı, simgeler listesine iki satır: "Doğru/Alternatif akım (DA/AA) büyüklüğünü gösteren alt simge". Ş9 Bölüm 3'teki 9 \texttt{L1–L3, \_L1–\_L3} şema etiketi gövde yazı tipine alındı (farklı görünen yazı tipi daktilo yazı tipiydi). Ş5 Şekil 5.1(e) renkleri: benzetim açık gri kalın, analitik model koyu turuncu (`results/bolum5_sekiller_20261204_hh/`, metrikler 20261117 koşusuyla birebir aynı). Yüksek çözünürlüklü deney görüntüleri Drive'da bulunamadı. Şekil 3.9 (Simulink) yeniden çizimi yapılmadı. Kalan: Ş5 deney görüntüleri ve Şekil 3.9, Ş11 Lazard bağlantısı, isteğe bağlı İ1 duyarlılık koşusu. 
