# EA ekleri: terminoloji ve yazım denetimi (03.12.2026)

Görev türü: **incele**. Hiçbir .tex dosyası değiştirilmedi.
Kapsam: `\eaduz{...}{...}` içindeki bütün eklemeler (Bölüm 2, 3, 4, 5) ve `sekiller/b5_s_alani_blok.tex`
etiketleri. Ağırlık Alt Bölüm 5.7.1 (`sec:kararlilik-aktarim`) ve 5.7.4 (`sec:kararlilik-model`)
üzerindedir. Karşılaştırma için `onkisim/simgeler.tex`, `onkisim/ozet.tex`, Bölüm 3 eşitlikleri
(`eq:lcl-aktarim`, `eq:s4-denetim-yapisi`) ve tezin geri kalanı grep ile tarandı.

## 1. Özet

| Ölçüt (yalnız `\eaduz` metni) | Değer |
|---|---|
| Noktalı virgül | 0 |
| 30 kelimeyi aşan cümle | 0 (en uzun: 25 kelime, 05:658) |
| Yasak sözcük | 3 × "söz konusu" (04:6, 05:478, 05:664) |
| Kural 12 ihlali ("kalibre" çekimsiz sıfat) | 3 (05:658 iki kez, 05:672) |
| Kural 8/11 ihlali (gelecek çalışma duyurusu ve bölümler arası gönderme) | 1 (05:664 son cümle) |

En önemli bulgular:

1. **"doğru akım kazancı" (05:434) hatalı terim.** $G_0$ birimi A/V olan sıfır frekans kazancıdır. "Doğru akım kazancı" A/A boyutlu bir "DA akım kazancı" gibi okunmaktadır. Öneri: "sıfır frekans ($s=0$) kazancı".
2. **Simge çakışması: $V_g$ ve $I_{\mathrm{ref}}$.** Simgeler listesinde ikisi de RMS değerdir. Eşitlik `eq:sin3-kapali-cevrim-girisleri` ve blok şemasında $V_g(s)$, $I_{\mathrm{ref}}(s)$ anlık işaretlerin ($v_g$, $i_{\mathrm{ref}}$) Laplace dönüşümü olarak kullanılmaktadır. Laplace gösterimi bir cümleyle tanımlanmalıdır.
3. **$L$ için iki ad.** Simgeler listesi, özet ve Bölüm 5'teki 9 kullanım "çevrim kazancı" derken 05:424, 05:445 ve Şekil 05:536 "açık çevrim kazancı" demektedir. Tezde "açık çevrim" sözü S1–S3'ün geri beslemesiz deneyleri için de kullanıldığından ikinci ad karışıklık yaratmaktadır.
4. **$S$, $T$ için iki ad.** Metin "tamamlayıcı duyarlılık fonksiyonu" (3 kullanım), simgeler listesi "tümleyen duyarlılık fonksiyonu" yazmaktadır.
5. **Yasak sözcük ve kalibre kuralı:** "söz konusu" üç yerde, "kalibre değer" üç yerde geçmektedir.
6. **"çevrimsiz yol", "üçüncü harmonik izi", "doğrusal ayrım", "faz öndeliği", "güvenli taraftadır"** standart dışı ya da konuşma diline yakın karşılıklardır. Önerilen karşılıklar: "geri beslemesiz yol", "üçüncü harmonik bileşeni", "ileri besleme ile çevrimin ayrışması", "faz ilerlemesi", "kararlı kazanç aralığının içinde kalmaktadır".
7. **Teknik anlam, 05:664:** "zayıf şebekenin kararlılığı ve harmonikleri etkilediği" cümlesinde özne yanlış seçilmiştir. Etkileyen, anlık gerilim ileri besleme yoludur. Ayrıca "şebeke geriliminin RMS değerinden üretilmektedir" ifadesi, Bölüm 3'teki "ayrı bir normalizasyon olmadan" tanımıyla ve $V_g$ çarpanı içermeyen Eşitlik `eq:s4-denetim-yapisi` ile bağlanmamıştır (kontrol edilmeli).
8. **Savunmacı ifadeler, 05:664 ve 05:467:** "Gerçek donanımda" başlığı, "geçerliliği ... ele alınmaktadır" ve "PLL dinamiğinin ... gelecek çalışmalar arasında yer almaktadır" ifadeleri jüriyi soru sormaya davet etmektedir. Son cümle `08-sonuc.tex:130` "Gelecek Çalışmalar" kesiminde zaten yer almaktadır, Bölüm 5'ten silinebilir.
9. **"gerçekleme (A)"** Şekil 05:474 (yeni), 05:536 ve 05:583 başlıklarında geçmektedir, ancak metinde tanımlı değildir.
10. **"senkron alçaltıcı" ve "senkron-buck".** Yeni başlık (03:190) "Senkron Alçaltıcı Eşdeğeri" derken iki Değerlendirme cümlesi (03:654, 04:169) "senkron-buck eşdeğeri/benzeri" yazmaktadır.

---

## 2. Terminoloji bulguları

Biçim: **dosya:satır**, önem. Dosya yolları `yeni_tez/bolumler/` altındadır. Önerilen metin doğrudan .tex'e yapıştırılabilecek biçimdedir.

### T1. `05-sin3-kompanzasyon.tex:434`, "doğru akım kazancı" (önem: yüksek)
- **Mevcut:** `$G_0=1/R_\Sigma=\SI{16.67}{\ampere\per\volt}$ doğru akım kazancı,`
- **Sorun:** "Doğru akım kazancı", "DC current gain" (A/A) gibi okunmaktadır. "Doğru" sözcüğü "correct" anlamına da kayabilir. $G_0$, $v_g=0$ iken $s=0$'daki admitans boyutlu (A/V) kazançtır. Denetim literatüründe "DA kazancı", "sıfır frekans kazancı" ya da "statik kazanç" kullanılmaktadır. Tezde "DA" kısaltması bara için yerleşik olduğundan "DA kazancı" da "DA bara" ile karışabilir.
- **Önerilen:** `$G_0=1/R_\Sigma=\SI{16.67}{\ampere\per\volt}$ sıfır frekans ($s=0$) kazancı,`
- **Dayanak:** Tezde "doğru akım kazancı" yalnız burada geçmektedir. "Sıfır frekans kazancı" (DC gain) Türkçe denetim ders kitaplarında yerleşik karşılıktır.

### T2. `05:434`, "seri dalın kutbu" (önem: orta)
- **Mevcut:** `$\omega_p=R_\Sigma/L_\Sigma=\SI{37.3}{\radian\per\second}$ ise seri dalın kutbudur.`
- **Sorun:** Ağda tanımlanmış bir "seri dal" yoktur. Kastedilen, düşük frekansta kapasitörler etkisiz kaldığında ağın indirgendiği seri $R_\Sigma$–$L_\Sigma$ dalıdır. Okur hangi dalın kastedildiğini çıkaramamaktadır.
- **Önerilen:** `$\omega_p=R_\Sigma/L_\Sigma=\SI{37.3}{\radian\per\second}$ ise seri $R_\Sigma$--$L_\Sigma$ dalının kutbudur.`
- **Not:** Değer doğrudur: 0,060/1,608·10⁻³ = 37,3 rad/s, yani yaklaşık 5,9 Hz. Kutup, 10 Hz–10 kHz aralığının altında kalmaktadır.

### T3. `05:424`, `05:445`, Şekil başlığı `05:536`, "açık çevrim kazancı" (önem: yüksek, tutarlılık)
- **Mevcut (424):** `S4 akım çevriminin açık çevrim kazancı $L$ (loop gain),`
- **Mevcut (445):** `Çevrimin açık çevrim kazancı`
- **Mevcut (536, `\eaduz` dışında):** `S4 akım çevriminin açık çevrim kazancı $L(j\omega)$, ...`
- **Sorun:** "Loop gain" karşılığı "çevrim kazancı"dır. Simgeler listesi (`$L(s)$: Çevrim kazancı`), özet ve Bölüm 5'teki 9 kullanım bu biçimdedir. "Açık çevrim" sözü tezde S1–S3'ün geri beslemesiz deneyleri için de kullanılmaktadır (03:346 "açık çevrim modülasyon referansıyla"). 445'teki "Çevrimin açık çevrim kazancı" ayrıca söz tekrarı içermektedir.
- **Önerilen (424):** `S4 akım çevriminin çevrim kazancı $L$ (loop gain),`
- **Önerilen (445):** `Çevrim kazancı`
- **Önerilen (536):** `S4 akım çevriminin çevrim kazancı $L(j\omega)$, P, PI ve PIR denetleyicileri, gerçekleme (A), \SI{25}{\ampere}.`
- **Dayanak:** Baskın kullanım "çevrim kazancı"dır (10'a 3).

### T4. `05:424` ile `onkisim/simgeler.tex`, "tamamlayıcı / tümleyen duyarlılık" (önem: orta)
- **Mevcut:** Metinde "tamamlayıcı duyarlılık fonksiyonu" (05:424, 05:543, 3 kullanım), simgeler listesinde `\simge{$S(s)$, $T(s)$}{Duyarlılık ve tümleyen duyarlılık fonksiyonu}`.
- **Sorun:** Aynı kavrama iki ad verilmektedir. İki karşılık da literatürde geçmektedir. Tezde "tamamlayıcı" sözcüğü 21, "tümleyen" sözcüğü 12 kez geçmektedir ("tamamlayıcı anahtarlama" baskındır).
- **Önerilen (simgeler):** `\simge{$S(s)$, $T(s)$}{Duyarlılık ve tamamlayıcı duyarlılık fonksiyonu}`
- **Dayanak:** Metin içi baskın kullanım budur. Simgeler listesi metne uydurulmalıdır.

### T5. `05:469` (iki kez), `05:474` (başlık), `05:478`, "çevrimsiz yol" (önem: orta)
- **Mevcut:** `çevrimsiz yol $K_{\mathrm{pwm}}e^{-sT_d}G$ ... Çevrimsiz yol, S1--S3 deneylerindeki gibi ...`, `Çevrimsiz yolun \SI{150}{\hertz}'teki kazancı`
- **Sorun:** "Çevrimsiz" denetim terminolojisinde yerleşik değildir. "Açık çevrim aktarımı" doğal karşılıktır, ancak T3 nedeniyle karışabilir. "Geri beslemesiz yol" hem açık hem de S1–S3 ile örtüşmektedir.
- **Önerilen (469):** `Şekil~\ref{fig:kararlilik-tff}, geri beslemesiz yol $K_{\mathrm{pwm}}e^{-sT_d}G$ ile üç denetleyicinin $T_{\mathrm{ff}}$ eğrilerini vermektedir. Geri beslemesiz yol, S1--S3 deneylerindeki gibi akım geri beslemesi olmadan ileri besleme teriminden akıma uzanan aktarımdır.`
- **Önerilen (474 başlık):** `... aktarım: geri beslemesiz yol $K_{\mathrm{pwm}}e^{-sT_d}G$ ile P, PI ve PIR ...`
- **Önerilen (478):** `Geri beslemesiz yolun \SI{150}{\hertz}'teki kazancı \SI{42.9}{\decibel}, ...`
- **Not:** 469'daki `$u_{\mathrm{ff}}$ teriminden` ifadesi zaman alanı simgesini s-alanı aktarımı içinde kullanmaktadır (bkz. S3). Öneride simge yerine "ileri besleme teriminden" yazılmıştır.

### T6. `05:436`, `05:457`, `05:467`, "dış giriş" (önem: orta)
- **Mevcut (467, `\eaduz` dışında, ancak ekleme sonrasında belirsizleşmiştir):** `$K_{34}$ yalnız dış girişin genliğini değiştirmektedir.`
- **Sorun:** "Dış giriş" (exogenous input) terimi doğrudur. Ancak 457'de "üç dış giriş" tanımlandıktan sonra 467'deki tekil "dış giriş" hangisini kastettiğini söylememektedir. Bölüm 2 (02:323) aynı kavram için "dışsal ileri besleme terimi" demektedir.
- **Önerilen (467):** `$K_{34}$ yalnız ileri besleme girişinin genliğini değiştirmektedir.`
- **Öneri, zorunlu değil:** Bölüm 2'deki "dışsal" sözcüğü "dış" ile eşitlenebilir.

### T7. `05:467` ve `05:658`, "doğrusal ayrım" (önem: orta)
- **Mevcut (467):** `Doğrusal ayrımın doyum, süreksiz iletim ve gerçek donanım koşullarındaki geçerliliği Alt Bölüm~\ref{sec:kararlilik-model} içinde ele alınmaktadır.`
- **Mevcut (658):** `Doğrusal ayrım, toplam modülasyon komutunun doyum sınırının altında kalmasına dayanmaktadır.`
- **Sorun:** "Doğrusal ayrım" tanımlanmamış ve yerleşik olmayan bir terimdir. Kastedilen, doğrusal modelde ileri besleme girişinin karakteristik denklemden ayrışmasıdır. 467'deki "geçerliliği" ve "gerçek donanım" sözleri ayrıca jüriyi "geçerli değil mi?" sorusuna davet etmektedir (bkz. E2).
- **Önerilen (467):** `Doyum, süreksiz iletim ve donanım koşullarında ileri besleme ile çevrimin ayrışması Alt Bölüm~\ref{sec:kararlilik-model} içinde incelenmektedir.`
- **Önerilen (658):** `İleri besleme ile çevrimin ayrışması, toplam modülasyon komutunun doyum sınırının altında kalmasına dayanmaktadır.`
- **Dayanak:** 02:323'te geçen "ideal ayrım" ifadesi de aynı kavramdır. Tutarlılık için orada da "ayrışma" kullanılabilir (öneri, zorunlu değil).

### T8. `05:662`, "fazını öne almaktadır", "faz öndeliği" (önem: orta, öneri, zorunlu değil)
- **Mevcut:** `köprünün etkin küçük işaret kazancını düşürmekte ve fazını öne almaktadır.` ve `Aynı noktada ölçülen faz öndeliği de marjları artırmaktadır`
- **Sorun:** "Phase lead" için Türkçe denetim literatüründe yerleşik karşılık "faz ilerlemesi"dir (faz ilerletici ve faz geciktirici kompanzatör). "Öndelik" sözcüğü yaygın değildir. Tezde "faz öndeliği" 4 kez geçmektedir (05:614 iki kez, 05:623, 05:662). Değişiklik yapılacaksa dört yerde birlikte yapılmalıdır.
- **Önerilen:** `... kazancını düşürmekte ve fazını ilerletmektedir.` / `Aynı noktada ölçülen faz ilerlemesi de faz marjını artırmaktadır` ("marjları" yerine "faz marjını" önerisinin gerekçesi K4'tedir).

### T9. `05:662`, "harmonik bağlaşım" (önem: düşük)
- **Mevcut:** `... karşılanması ise bir harmonik bağlaşım olayıdır.`
- **Sorun:** Bir önceki paragraf (05:660) ve 08-sonuc:134 "harmonikler arası bağlaşım" kullanmaktadır (3 kullanım). Tek fark karışıklık yaratmaktadır.
- **Önerilen:** bkz. Y8 (cümle yeniden kurulmuştur).

### T10. `05:662`, "oturmaktadır" (önem: düşük)
- **Mevcut:** `P ve PI kapalı çevrim benzetimleri, Sin\textsuperscript{3} terimi etkinken oturmaktadır`
- **Sorun:** "Settle" için tezde "yerleşme süresi" kullanılmaktadır (8 kullanım). "Oturmak" konuşma diline yakındır. Aynı sözcük 05:547 ve 05:623'te de geçmektedir.
- **Önerilen:** `P ve PI kapalı çevrim benzetimleri, Sin\textsuperscript{3} terimi etkinken kararlı duruma yerleşmektedir`

### T11. `05:429`, "birbirini götürmekte" (önem: orta)
- **Mevcut:** `yaklaşık \SI{116}{\kilo\hertz}'lik kutup ve sıfır çiftleri birbirini götürmekte,`
- **Sorun:** "Götürmek" günlük aritmetik dilidir. Teknik olarak kutup ve sıfır tam örtüşmemekte, birbirine çok yakın olduğu için neredeyse sadeleşmektedir. "Götürmek" sözü tam sadeleşme iddiası gibi okunmaktadır.
- **Önerilen:** `yaklaşık \SI{116}{\kilo\hertz}'lik kutup ve sıfır çiftleri birbirine çok yakın olduğundan neredeyse sadeleşmekte,`
- **Not:** 05:297'deki ("orta nokta akımları birbirini götürmekte") kullanım fiziksel toplamdır ve doğrudur.

### T12. `05:429` ve `05:434`, "kayıplı karşılığı", "indirgenmiş biçim" (önem: düşük, öneri, zorunlu değil)
- **Mevcut:** `ideal LCL aktarımının kayıplı karşılığı olan` ve `İndirgenmiş biçim, tam ağın genliğini \%0,03 ve fazını $1{,}5^{\circ}$ içinde vermektedir.`
- **Önerilen:** `ideal LCL aktarımına kayıpların eklendiği` ve `İndirgenmiş mertebeli biçim, tam ağı en çok \%0,03 genlik ve $1{,}5^{\circ}$ faz farkıyla vermektedir.`
- **Dayanak:** "Reduced-order model" karşılığı "indirgenmiş mertebeli model"dir. Değerler tutarlıdır: \SI{398}{\kilo\hertz} sıfırının \SI{10}{\kilo\hertz}'teki faz katkısı $\arctan(10/398)\approx1{,}44^{\circ}$, genlik katkısı $\approx(10/398)^2/2\approx\%0{,}03$'tür.

### T13. `05:478`, "üçüncü harmonik izi" (iki kez) (önem: orta)
- **Mevcut:** `Terimin üçüncü harmonik izi $T_{\mathrm{ff}}$ eğrisinin \SI{150}{\hertz} noktasındadır.` ve `Üçüncü harmonik izi $L$, $S$ ve $T$ eğrilerinde görünmemektedir, çünkü $K_{34}$ söz konusu fonksiyonların hiçbirinde yer almamaktadır`
- **Sorun:** "İz" (trace, footprint) teknik bir karşılık değildir. İkinci cümlede yasak "söz konusu" da geçmektedir.
- **Önerilen:** `Terimin üçüncü harmonik bileşeninin akıma aktarımı $T_{\mathrm{ff}}$ eğrisinin \SI{150}{\hertz} noktasından okunmaktadır.` ve `Üçüncü harmonik bileşeni $L$, $S$ ve $T$ eğrilerinde görünmemektedir, çünkü $K_{34}$ üç fonksiyonun hiçbirinde yer almamaktadır (Şekil~\ref{fig:kararlilik-s-t}).`

### T14. `05:474` başlık, "İşaretler" (önem: orta)
- **Mevcut:** `İşaretler \SI{50}{\hertz} ve \SI{150}{\hertz} değerlerini göstermektedir.`
- **Sorun:** Denetim bölümünde "işaret" sözcüğü "signal" anlamında kullanılmaktadır (giriş işareti, küçük işaret). Başlıkta ise eğri üzerindeki imler (markers) kastedilmektedir.
- **Önerilen:** `Eğrilerdeki noktalar \SI{50}{\hertz} ve \SI{150}{\hertz} frekanslarını göstermektedir.`

### T15. `05:658`, "güvenli taraftadır" (önem: orta, teknik)
- **Mevcut:** `Çevrim, kazancın 0,05 katına indiği durumda da kararlı kaldığından doyum kararlılık bakımından güvenli taraftadır (Alt Bölüm~\ref{sec:kararlilik-marjlar}).`
- **Sorun:** "Güvenli taraf" mühendislik konuşma dilidir. Teknik olarak gerekçe bir tanımlama fonksiyonu (describing function) yorumudur: doyumun etkin kazancı $0<N\le1$ aralığına düşürmesi, $\lambda=0{,}05$–50 kararlı kazanç aralığının içinde kalmaktadır. Her sabit kazançta kararlılık, doğrusal olmayan doyumlu çevrimin mutlak kararlılığını kesin olarak kanıtlamaz (Aizerman sanısı genelde geçersizdir). Kesin kanıt için daire ya da Popov ölçütü gerekir. Jüride "mutlak kararlılık" sorusunu davet etmemek için iddia, yapılan işi söyleyecek biçimde kurulmalıdır.
- **Önerilen:** `Doyum, çevrimin etkin kazancını azaltmaktadır. Çevrim kazancın 0,05 katına indiği durumda da kararlı kaldığından, doyumun yol açtığı kazanç azalması kararlı kazanç aralığının içinde kalmaktadır (Alt Bölüm~\ref{sec:kararlilik-marjlar}).`

### T16. `05:658`, "fazlayı karşılamakta" (önem: orta, anlam)
- **Mevcut:** `İleri besleme terimi tek başına birim genliği aştığında da geri besleme terimi fazlayı karşılamakta ve toplam komut, şebeke gerilimi ile endüktans düşümünün gerektirdiği düzeyde kalmaktadır.`
- **Sorun:** "Fazlayı karşılamak" sözü "fazlayı sağlamak" gibi, yani anlamın tersine okunabilmektedir. Geri besleme fazlalığı çıkarmakta, yani dengelemektedir. Cümle ayrıca bölümdeki en uzun cümledir (25 kelime).
- **Önerilen:** `İleri besleme terimi tek başına birim genliği aştığında geri besleme terimi fazlalığı dengelemektedir. Toplam komut, şebeke gerilimi ile endüktans düşümünün gerektirdiği düzeyde kalmaktadır.`

### T17. `05:658`, "kararlı durumda kararlılığı" (önem: düşük)
- **Mevcut:** `Kazanç seçimi kararlı durumda kararlılığı ve doyumu değil, temel bileşen genlik hatasını ve üçüncü harmonik akımını etkilemektedir.`
- **Sorun:** "Kararlı durum" (steady state) ile "kararlılık" (stability) yan yana gelince okur takılmaktadır.
- **Önerilen:** `Kazanç seçimi, çevrimin kararlılığını ve kararlı durumdaki doyumu değil, temel bileşen genlik hatasını ve üçüncü harmonik akımını etkilemektedir.`

### T18. `05:436` ve başlık `05:441`, "Sin³ terimi $U_{\mathrm{ff}}$" (önem: düşük)
- **Sorun:** $u_{\mathrm{ff}}=K_{14}\sin(\cdot)+K_{34}\sin^3(\cdot)$ yalnız küp terimini değil, temel bileşen terimini de içermektedir. Blok şemasındaki blok da iki terimi birlikte göstermektedir. Bölüm 3 (03:421) aynı büyüklüğü "Sin³ ileri besleme terimi $u_{\mathrm{ff}}$" olarak adlandırmaktadır.
- **Önerilen (436):** `Şemada Sin\textsuperscript{3} ileri besleme terimi $U_{\mathrm{ff}}(s)$, $\theta$ açısından üretilen ve denetleyici çıkışına eklenen bir dış giriştir.`
- **Önerilen (441):** `S4 akım çevriminin doğrusal bölgedeki s-alanı blok şeması. Sin\textsuperscript{3} ileri besleme terimi $U_{\mathrm{ff}}$, ideal PLL açısı $\theta$'dan üretilen ve çevrimin dışından eklenen bir giriştir.`

### T19. `05:436` ve `05:441`, "Doyum dışında" (önem: düşük)
- **Mevcut:** `Doyum dışında Eşitlik~\eqref{eq:s4-denetim-yapisi} çevriminin s-alanı blok şeması`
- **Sorun:** "Doyum dışında" sözü "doyum hariç" ya da "doyumun dışındaki bölge" anlamlarına çekilebilmektedir.
- **Önerilen:** `Doyumun oluşmadığı doğrusal bölgede Eşitlik~\eqref{eq:s4-denetim-yapisi} çevriminin s-alanı blok şeması Şekil~\ref{fig:s4-s-alani-blok} üzerinde verilmiştir.`

### T20. `03-sistem-model-metodoloji.tex:5`, "kapı mantığı (gate logic)" (önem: orta)
- **Mevcut:** `Bölümün sonunda benzetim modeli, devre şemasına ve modülasyon komutundan $Q_1$--$Q_4$ anahtarlarının kapı işaretlerini üreten kurallara, yani kapı mantığına (gate logic) göre doğrulanmaktadır.`
- **Sorun 1 (terim, öneri, zorunlu değil):** "Kapı mantığı" tezde 20 kez geçmekte ve etiketlerle (`eq:kapi-mantigi`, `sec:model-kapi-mantigi`) bağlıdır. Terim korunmalıdır. Tanım cümlesi yerindedir. Sayısal elektronikteki "mantık kapısı" ile karışmaması için tanımın ilk geçişte verilmesi yeterlidir.
- **Sorun 2 (bağ):** Cümle, doğrulamanın Bölüm 3'ün sonunda yapıldığını söylemektedir. Kapı mantığının senaryolarla blok blok karşılaştırılması ise Bölüm 4'teki `sec:model-kapi-mantigi` alt bölümündedir ("Kapı işareti üretim kurallarının benzetim modelinde doğrulanması"). Bölüm 3'ün sonundaki `sec:model-dogrulama-duzeltme` kesimi de IGBT/diyot rollerini ve kapı etiketlerini denetlemektedir. Okur, kapı mantığı doğrulamasının hangi bölümde yapıldığını tam çıkaramamaktadır.
- **Önerilen:** `Bölümün sonunda benzetim modeli, devre şemasıyla ve kapı mantığıyla karşılaştırılarak doğrulanmaktadır. Kapı mantığı, modülasyon komutundan $Q_1$--$Q_4$ anahtarlarının kapı işaretlerini üreten kurallardır (gate logic).` Bölüm 4 başlığındaki "doğrulanması" sözcüğü de "senaryolarla karşılaştırılması" olarak yumuşatılabilir (öneri, zorunlu değil).

### T21. `03:654` ve `04:169`, "senkron-buck" ve "senkron alçaltıcı" (önem: orta, tutarlılık)
- **Mevcut:** Yeni başlık 03:190 `Senkron Alçaltıcı Eşdeğeri`. 03:654 `senkron-buck eşdeğeriyle`, 04:169 `senkron-buck benzeri davranış`.
- **Sorun:** Tezde baskın terim "senkron alçaltıcı"dır (16 kullanım, özet dahil). Değerlendirme kesimlerinde İngilizce karışık biçim kalmıştır.
- **Önerilen:** `senkron alçaltıcı eşdeğeriyle` ve `senkron alçaltıcı benzeri davranış`. Etiket adlarına (`fig:senkron-buck-esdeger`, `eq:buck-akim-dalgalanmasi`) dokunulmamalıdır.

### T22. `02-literatur.tex:307`, Bölüm 2.4 başlığı ve gövdesi (önem: orta)
- **Mevcut:** `Evirici Şebeke Akımı Denetimi ve İleri Besleme Yaklaşımları`
- **Sorun:** "Evirici şebeke akımı denetimi" ad tamlaması zinciri eksiktir ("eviricinin" ya da "eviricide" gerekmektedir). 2.3 başlığı ("Eviricinin Kısmi Yük ...") ile koşut da değildir. Ayrıca kesim gövdesi (02:309) "durağan eksen PI kontrolü ve oransal-rezonans (Proportional-Resonant, PR) kontrolü" demektedir. Başlık "denetim" derken gövdede "kontrol" kullanılmaktadır.
- **Önerilen (başlık):** `Eviricide Şebeke Akımı Denetimi ve İleri Besleme Yaklaşımları`
- **Önerilen (02:309):** `... senkron referans çerçevesi, durağan eksen PI denetimi ve oransal-rezonans (Proportional-Resonant, PR) denetimi yaygın seçenekler arasındadır.`
- **Dayanak:** Tezde "denetim" 101, "kontrol" 30 kez geçmektedir. "Kontrol" kullanımlarının çoğu Bölüm 6'daki donanım adlarıdır (kontrol kartı).

### T23. `02:204`, Bölüm 2.3 başlığı (önem: düşük, öneri, zorunlu değil)
- **Mevcut:** `Eviricinin Kısmi Yük Çalışma Profili, Verim ve Harmonik Bozulma`
- **Değerlendirme:** Başlık doğrudur. "Kısmi yük" Bölüm 1–2'de, "düşük güç" tezin bütününde baskındır. Bölüm 2'de iki terimin birlikte kullanımı kabul edilebilir.

### T24. `04:1`, Bölüm 4 başlığı (önem: düşük, öneri, zorunlu değil)
- **Mevcut:** `ŞEBEKE BAĞLANTILI T-TİPİ EVİRİCİDE DÜŞÜK GÜÇ ANALİZİ VE NÖTR ANAHTAR SUSTURMA YÖNTEMİ`
- **Sorun:** "Düşük güç analizi" ifadesi "analizin kendisi düşük güçlü" gibi okunabilmektedir.
- **Önerilen:** `ŞEBEKE BAĞLANTILI T-TİPİ EVİRİCİDE DÜŞÜK GÜÇTE ÇALIŞMANIN ANALİZİ VE NÖTR ANAHTAR SUSTURMA YÖNTEMİ` ya da daha kısa `ŞEBEKE BAĞLANTILI T-TİPİ EVİRİCİDE DÜŞÜK GÜÇTE TERS AKIM VE NÖTR ANAHTAR SUSTURMA YÖNTEMİ`

### T25. `04:6`, Bölüm 4 ikinci paragrafının ilk iki cümlesi (önem: yüksek, yasak sözcük)
- **Mevcut:** `Düşük güç, şebeke bağlantılı eviricinin şebekeye aktardığı aktif gücün anma değerinin küçük bir kesrinde kaldığı çalışma bölgesidir. Söz konusu bölgede ortalama endüktör akımı, ...`
- **Sorun:** "Söz konusu" yasak listededir. "Düşük güç ... bölgesidir" yüklemi de mantıksal olarak uyumsuzdur (güç bir bölge değildir). "Şebeke bağlantılı ... şebekeye" sözleri tekrar etmektedir.
- **Önerilen:** `Düşük güç bölgesi, eviricinin şebekeye aktardığı aktif gücün anma değerinin küçük bir kesriyle sınırlı kaldığı çalışma aralığıdır. Düşük güç bölgesinde ortalama endüktör akımı, temel periyodun önemli bir bölümünde Eşitlik~\eqref{eq:sinir-akimi} ile tanımlanan $I_{\mathrm{B}}$ sınır akımının altında kalmaktadır.`

---

## 3. Simge ve gösterim bulguları

### S1. $V_g$ simgesi iki anlamda kullanılmaktadır (önem: yüksek)
- **Yer:** `05:457` (`$Y_g(s)\,V_g(s)$`), blok şeması (`$V_g(s)$`). Simgeler listesi: `\simge{$V_g$}{Deney şebeke gerilimi (RMS)}`.
- **Sorun:** Bölüm 3, Laplace dönüşümlerini yalnız $I_{L1}(s)$, $I_2(s)$, $V_{\mathrm{inv}}(s)$ için tanımlamaktadır (03:313). $V_g(s)$ hem simgeler listesindeki RMS değerle çakışmakta hem de tanımsız kalmaktadır.
- **Önerilen:** 05:436 paragrafının sonuna bir tanım cümlesi eklenmelidir: `Şemada $i_{\mathrm{ref}}$, $u_{\mathrm{ff}}$ ve $v_g$ işaretlerinin Laplace dönüşümleri sırasıyla $I_{\mathrm{ref}}(s)$, $U_{\mathrm{ff}}(s)$ ve $V_g(s)$ ile gösterilmektedir.` Simgeler listesinin başına da bir not eklenebilir: "Bağımsız değişkeni $(s)$ olan büyük harfli simge, ilgili anlık işaretin Laplace dönüşümüdür."

### S2. $I_{\mathrm{ref}}$ simgesi iki anlamda kullanılmaktadır (önem: yüksek)
- **Yer:** `05:457`, blok şeması (`$I_{\mathrm{ref}}(s)$`). Simgeler listesi ve 05:284: $I_{\mathrm{ref}}$ RMS akım referansıdır, $i_{\mathrm{ref}}=\sqrt2\,I_{\mathrm{ref}}\sin\theta$.
- **Sorun:** $I_{\mathrm{ref}}(s)$ sembolü $\mathcal{L}\{i_{\mathrm{ref}}\}$ anlamındadır, RMS değer değildir. Aynı paragraf grubunda iki anlam yan yana gelmektedir.
- **Önerilen:** S1'deki tanım cümlesi iki çakışmayı birlikte gidermektedir. Daha kesin bir çözüm isteniyorsa şema ve eşitlikte $I^{\ast}(s)$ kullanılabilir (öneri, zorunlu değil, şeklin yeniden derlenmesini gerektirir).

### S3. $u_{\mathrm{ff}}$ ve $U_{\mathrm{ff}}$ karışımı (önem: düşük)
- **Yer:** `05:469`: `akım geri beslemesi olmadan $u_{\mathrm{ff}}$ teriminden akıma uzanan aktarımdır.`
- **Sorun:** Aktarım fonksiyonu s-alanında tanımlıdır. 436 ve 457'de $U_{\mathrm{ff}}(s)$ kullanılmıştır. 658'deki `$u_{\mathrm{ff}}$ teriminin tepe değeri` ise zaman alanı büyüklüğüdür ve doğrudur.
- **Önerilen:** T5'teki "ileri besleme teriminden" önerisi ya da `$U_{\mathrm{ff}}(s)$ girişinden akıma uzanan aktarımdır`.

### S4. Blok şeması etiketleri (`sekiller/b5_s_alani_blok.tex`) (önem: düşük)
- `$I_{\mathrm{ref}}(s)$`, `$E(s)$`, `$I_{L1}(s)$`, `$V_g(s)$`, `$U_{\mathrm{ff}}(s)$` etiketleri $(s)$ taşımaktadır. `$U_{\mathrm{fb}}$`, `$U$`, `$V_{\mathrm{inv}}$` etiketleri ise taşımamaktadır. Etiketler birlikte $(s)$'li yazılmalıdır: `$U_{\mathrm{fb}}(s)$`, `$U(s)$`, `$V_{\mathrm{inv}}(s)$`.
- `$E(s)$` metinde tanımlı değildir. Şemaya özgü kalabilir, ancak S1'deki tanım cümlesine "$E(s)$ akım hatası" eklenebilir.
- İleri besleme bloğunun içinde zaman alanı ifadesi (`K_{14}\sin(\theta+\varphi_4)+K_{34}\sin^3(\theta+\varphi_4)`) yer almakta, bloğun çıkışı ise $U_{\mathrm{ff}}(s)$ olarak etiketlenmektedir. Blok bir işaret üreteci olduğundan gösterim kabul edilebilir. Bloğun altındaki "çevrim dışı giriş" yazısı yerindedir.
- Şemada eski tez ya da önceki sürüm göndermesi yoktur (kural 10 temiz).
- **Not:** Şekil kodu bu görevde düzenlenmemiştir. Etiket değişikliğini ana oturum yapmalıdır.

### S5. $T_{\mathrm{ref}}$, $T_{\mathrm{ff}}$, $Y_g$ sözlü olarak adlandırılmamıştır (önem: orta)
- **Yer:** `05:457–465`. Üç aktarım yalnız eşitlik içinde tanımlanmaktadır. Sonraki metin $T_{\mathrm{ff}}$'yi 469, 474, 478 ve 672'de kullanmaktadır.
- **Önerilen (eşitlikten sonraki ilk cümlenin önüne):** `Eşitlikte $T_{\mathrm{ref}}$ referans aktarımı, $T_{\mathrm{ff}}$ ileri besleme aktarımı, $Y_g$ ise kapalı çevrim şebeke admitansıdır.`
- **Simgeler listesi:** $T_{\mathrm{ff}}(s)$ birden çok yerde kullanıldığından listeye girmelidir: `\simge{$T_{\mathrm{ff}}(s)$}{İleri besleme girişinden $L_1$ akımına kapalı çevrim aktarımı}`. $T_{\mathrm{ref}}(s)$ ve $Y_g(s)$ için de `\simge{$T_{\mathrm{ref}}(s)$, $Y_g(s)$}{Referanstan ve şebeke geriliminden $L_1$ akımına kapalı çevrim aktarımı}` eklenebilir (öneri). $G_0$, $R_\Sigma$, $L_\Sigma$, $\omega_p$ yalnız Eşitlik `eq:g-indirgenmis`'de yerel olarak tanımlıdır. Listenin kuralına göre (yerel yardımcı değişkenler alınmaz) dışarıda kalabilirler.

### S6. $\zeta_r$, $\zeta_{\mathrm{ar}}$ (önem: düşük)
- Simgeler listesinde yalnız `$\zeta$: Sönüm oranı` vardır. Listeye `\simge{$\zeta_r$, $\zeta_{\mathrm{ar}}$}{Rezonans ve antirezonans sönüm oranı}` eklenebilir (öneri, zorunlu değil).

### S7. $T$ ile $T_{\mathrm{ref}}$ arasındaki ilişki (önem: düşük, bilgi)
- $T=L/(1+L)$ ölçüm süzgecini içermektedir, $T_{\mathrm{ref}}=C_iK_{\mathrm{pwm}}e^{-sT_d}G/(1+L)=T/H_m$ ise içermemektedir. Eşitlik doğrudur. Jüri iki simgeyi karıştırırsa açıklama hazırdır, metin değişikliği gerekmemektedir.

### S8. $G_g$ işareti (önem: düşük, öneri, zorunlu değil)
- Şemada $V_g$ toplama noktasına "+" ile girmektedir. Fiziksel olarak $v_g$ artışı $i_{L1}$'i azalttığından $G_g(s)$ eksi işareti kendi içinde taşımaktadır. Metin ("şebeke geriliminden akıma aktarım $G_g(s)$") işareti açık bırakmaktadır. Gerekirse "$G_g$, işaretiyle birlikte tanımlanmıştır" eklenebilir.

### S9. "kutup" sözcüğünün iki anlamı (önem: düşük, öneri, zorunlu değil)
- 05:429–434 paragrafında "kutup gerilimi" (pole voltage) ile "beş kutup", "seri dalın kutbu" (aktarım fonksiyonu kutbu) yan yana gelmektedir. "Kutup gerilimi" tezde 19 kez geçmekte ve simgeler listesinde de yer almaktadır, korunmalıdır. Karışıklık yalnız bu paragrafta belirgindir. İsteğe bağlı olarak 429'daki ilk geçiş `evirici kutup (faz çıkış) geriliminden` biçiminde yazılabilir.

### S10. "gerçekleme (A)" tanımsızdır (önem: orta)
- **Yer:** `05:474` (yeni başlık), `05:536`, `05:583` başlıkları.
- **Sorun:** Bölüm 5 metninde "(A)" gerçeklemesi tanımlanmamıştır. 05:284 yalnız "aynı alt sistemde kazanç seçimiyle gerçeklenmiştir" demektedir. Okur "(A)"nın neyi gösterdiğini bulamamaktadır.
- **Önerilen:** "(A)" tanımı metne eklenmeli ya da üç başlıktan çıkarılmalıdır. Kaynağı kontrol edilmeli.

---

## 4. Teknik anlam notları

### K1. `05:664`, "şebeke geriliminin RMS değerinden üretilmektedir" (önem: orta, kontrol edilmeli)
- Eşitlik `eq:s4-denetim-yapisi` ve 03:357 ("ayrı bir normalizasyon olmadan görev oranı toplamına eklenmektedir") Sin³ teriminde gerilim genliği çarpanı içermemektedir. 05:664 ise donanımda terimin RMS gerilimden üretildiğini söylemektedir. Kaynak tez sahibinin Temmuz yorumudur (`35_EMRE_AVCI_NOTLARI_ANALIZI`, s. 182). İki ifade arasındaki bağ metinde kurulmamıştır. Benzetimde RMS değerin anma değerinde sabit tutulduğunu söyleyen bir bağ cümlesi gerekebilir. Ancak yeni teknik bilgi olacağından ana oturum karar vermelidir.

### K2. `05:664`, zayıf şebeke cümlesinin öznesi (önem: orta-yüksek)
- **Mevcut:** `Ölçülen anlık şebeke geriliminin doğrudan ileri beslendiği yapılarda zayıf şebekenin kararlılığı ve harmonikleri etkilediği bildirilmiştir \citep{Lu2016,Xu2017,Wang2024}.`
- **Sorun:** Cümle, kararlılığı ve harmonikleri zayıf şebekenin etkilediğini söylemektedir. Kaynakların bulgusu ise anlık gerilim ileri besleme yolunun zayıf şebekede kararlılığı ve harmonikleri etkilemesidir (Bölüm 2, 02:313 ile de uyumlu).
- **Önerilen:** `Ölçülen anlık şebeke geriliminin doğrudan ileri beslendiği yapılarda, ileri besleme yolunun zayıf şebekede kararlılığı ve akım harmoniklerini etkilediği bildirilmiştir \citep{Lu2016,Xu2017,Wang2024}.`

### K3. `05:664`, "söz konusu etkileşim yolu da oluşmamaktadır" (önem: orta)
- **Sorun:** Cümlede yasak "söz konusu" geçmektedir. Ayrıca PLL açısı ve RMS ölçümü de şebeke geriliminden türetilmektedir. Bu iki büyüklük düşük bant genişlikli bir etkileşim yolu oluşturur. "Etkileşim yolu oluşmamaktadır" ifadesi, yalnız anlık gerilim yolu ile sınırlandırıldığında doğrudur.
- **Önerilen:** `Sin\textsuperscript{3} teriminde anlık gerilim yolu bulunmadığından, anlık gerilim ileri beslemesine özgü etkileşim yolu da oluşmamaktadır.`

### K4. `05:662`, "faz öndeliği de marjları artırmaktadır" (önem: orta, kontrol edilmeli)
- 05:623'e göre faz ilerlemesi 212–\SI{1037}{\hertz} aralığında ölçülmüştür. \SI{2025}{\hertz}'te ölçülen faz analitik değerin gerisindedir (orada çevrim kazancı ≤ −10 dB'dir). Dolayısıyla genel "marjları artırmaktadır" ifadesi kazanç marjını da kapsıyormuş gibi okunmaktadır. 05:614 de tekil "marjı" demektedir.
- **Önerilen:** `Aynı noktada ölçülen faz ilerlemesi de faz marjını artırmaktadır (Alt Bölüm~\ref{sec:kararlilik-zaman}).`

### K5. `05:658`, $K_{14}+K_{34}=0{,}827$ (önem: düşük, kontrol edilmeli)
- 05:478'deki eşdeğer biçimden ($0{,}7317\sin-0{,}0961\sin3$) hesaplanan tepe değeri $0{,}7317+0{,}0961=0{,}8278\approx0{,}828$'dir. Metindeki 0,827 değeri büyük olasılıkla yuvarlanmamış katsayılardan gelmektedir. Tablo~`tab:sistem-parametreleri` değerleriyle karşılaştırılmalıdır. Sayı bu raporda değiştirilmemiştir.

### K6. `05:662`, "aynı frekansta karşı bir bileşen" (önem: düşük)
- **Mevcut:** `Temel bileşen modülasyonu süreksiz iletimde üçüncü harmonik akım üretmekte, Sin\textsuperscript{3} terimi de aynı frekansta karşı bir bileşen eklemektedir.`
- **Sorun:** Sin³ terimi akıma değil, modülasyon komutuna bileşen eklemektedir. "Karşı" sözcüğü de belirsizdir.
- **Önerilen:** `Temel bileşen modülasyonu süreksiz iletimde üçüncü harmonik akım üretmekte, Sin\textsuperscript{3} terimi ise modülasyon komutuna aynı frekansta zıt fazlı bir bileşen eklemektedir.`

### K7. `02:206`, "kaynağın ... güç talebine göre" (önem: orta)
- **Mevcut:** `Şebeke bağlantılı bir evirici, bağlı olduğu kaynağın ya da depolama biriminin güç talebine göre anma gücünün altında uzun süreler çalışabilmektedir.`
- **Sorun:** Kaynak (FV dizisi) güç talep etmez, güç üretir. "Talep" sözcüğü yalnız depolama birimi ya da yük için uygundur.
- **Önerilen:** `Şebeke bağlantılı bir evirici, bağlı olduğu kaynağın ürettiği ya da depolama biriminin istediği güce göre anma gücünün altında uzun süreler çalışabilmektedir.`

### K8. Doğrulanan noktalar (değişiklik gerekmez)
- $T_{\mathrm{ref}}$, $T_{\mathrm{ff}}=SK_{\mathrm{pwm}}e^{-sT_d}G$ ve $Y_g=G_g/(1+L)$ şemadan doğru türetilmiştir.
- 42,9 dB − 30,3 dB = 12,6 dB = $-20\log_{10}0{,}234$ ile tutarlıdır. $10^{42{,}9/20}\cdot0{,}0961/\sqrt2\approx\SI{9.5}{\ampere}$ değeri, metindeki \SI{9.53}{\ampere} RMS ile tutarlıdır.
- PIR rezonans teriminin $|S(j\omega_0)|$ değerini düşürerek $T_{\mathrm{ff}}$'de \SI{50}{\hertz} çentiği oluşturması fiziksel olarak doğrudur. "Çentik" (notch) standart karşılıktır.
- Beş kutup ve beş sıfır sayımı tutarlıdır: 116 kHz çiftleri, 398 kHz gerçel sıfırı, $\omega_p$, rezonans çifti ve antirezonans çifti.
- "Etkin küçük işaret kazancı" 05:614 ile tutarlıdır.
- "Antirezonans" Bölüm 3 ile aynı yazılmıştır.
- Kararlı durum $|u|_{\max}\le0{,}93$ değeri Tablo `tab:s4-tarama` ile, %0,8 doyum, %0,17 aşım ve \SI{0.43}{\milli\second} değerleri Tablo `tab:s4-basamak` ile tutarlıdır.

---

## 5. Yazım kuralları, TDK ve anlatım

### Y1. `05:434`, parantezin ekten sonra gelmesi (önem: orta)
- **Mevcut:** `antirezonansı (anti-resonance) \SI{1720}{\hertz}'tir\eaduz{W}{ ($\zeta_{\mathrm{ar}}=0{,}0018$)}.`
- **Sorun:** Ekleme, parantezi yüklem ekinden ("'tir") sonraya yerleştirmiştir.
- **Önerilen:** `Ortalama modeldeki denetlenen sistemin rezonansı \SI{2815}{\hertz} ($\zeta_r=0{,}0041$), antirezonansı (anti-resonance) ise \SI{1720}{\hertz} ($\zeta_{\mathrm{ar}}=0{,}0018$) değerindedir.`

### Y2. Kural 12 ("kalibre") (önem: yüksek)
- `05:658`: `Kalibre değerlerde` → `Kalibre edilmiş değerlerde`; `kalibre değerinin 0--3 katı` → `kalibre edilmiş değerinin 0--3 katı`
- `05:672`: `kalibre değerin üç katına kadar` → `kalibre edilmiş değerin üç katına kadar`

### Y3. Yasak sözcük "söz konusu" (önem: yüksek)
- `04:6` → T25; `05:478` → T13; `05:664` → K3.

### Y4. `05:664`, gelecek çalışma cümlesi (önem: yüksek, kural 8 ve 11)
- **Mevcut:** `PLL dinamiğinin modele katılarak marjların sayısal donanım üzerinde doğrulanması gelecek çalışmalar arasında yer almaktadır (Bölüm~\ref{chap:sonuc}).`
- **Sorun:** Yapılmamış iş yalnız "Gelecek Çalışmalar" kesiminde yer alabilir. Aynı öneri `08-sonuc.tex:130`'da zaten vardır. Cümle bölümler arası gönderme de içermektedir. "Katılarak" ortacı da anlatımı bozmaktadır.
- **Önerilen:** Cümlenin silinmesi. `chap:sonuc` etiketi başka yerlerde de kullanıldığından etiket sorunu doğmaz.

### Y5. `05:664`, kalın başlık "Gerçek donanımda faz ve genlik bilgisi" (önem: orta)
- **Sorun:** "Gerçek" sıfatı, benzetimin gerçek olmadığı izlenimini vermektedir.
- **Önerilen:** `\textbf{Donanımda faz ve genlik bilgisi.}`

### Y6. `02:206`, Bölüm 2.3'ün ilk paragrafı (`\eaduz` dışı, aynı paragraf) (önem: orta, kural 8)
- `Aylık ışınım dizisi ise belirli bir konum için hesaplanmamış temsilî değerlerden oluşmaktadır.` → `Aylık ışınım dizisi ise temsilî değerlerden oluşmaktadır.` ("hesaplanmamış" kendi aleyhine bir ifadedir. Hemen ardından gelen "nitel olarak göstermek amacıyla" cümlesi koşulu zaten olumlu söylemektedir.)
- `normalize bir üretim profilidir` → `normalize edilmiş bir üretim profilidir` (kural 12 ile aynı ilke: çekimsiz yabancı sıfat).
- **Ortaç zinciri (`\eaduz`):** `Kısmi yük çalışmasının yaygınlığı, güç değişimi iyi tanımlanmış ve enerji depolama sistemleriyle sık birlikte kullanılan fotovoltaik üretim örneği üzerinden ele alınmaktadır.` → `Kısmi yük çalışmasının yaygınlığı, fotovoltaik üretim örneği üzerinden ele alınmaktadır. Fotovoltaik üretimin güç değişimi iyi tanımlanmıştır ve fotovoltaik sistemler enerji depolama sistemleriyle sık birlikte kullanılmaktadır.` Öneri, zorunlu değil. Sonraki cümle de "Fotovoltaik üretimin" diye başladığından, uygulanırsa o cümle "Işınım ve sıcaklığa bağlı değişim, ..." biçimine çevrilebilir.
- `pratik önemi` → `uygulamadaki önemi` (öneri, zorunlu değil).

### Y7. `02:309`, Bölüm 2.4'ün ilk cümlesi (`\eaduz` dışı) (önem: düşük, kural 9)
- `Düşük güç mekanizması tek başına devre düzeyinde çözülemez, çünkü ...` → `Düşük güçteki ters akım sorunu yalnız devre düzeyinde çözülememektedir, çünkü ...` Geniş zaman olumsuzu kural 9'a aykırıdır. "Düşük güç mekanizması" ifadesi de belirsizdir.

### Y8. `05:662`, ortaç zinciri (önem: orta)
- **Mevcut:** `Sin\textsuperscript{3} teriminin düşük akımdaki işlevi olan süreksiz iletim bozulmasının karşılanması ise bir harmonik bağlaşım olayıdır.`
- **Önerilen:** `Sin\textsuperscript{3} teriminin düşük akımdaki işlevi, süreksiz iletim bozulmasının kompanzasyonudur. Kompanzasyon, harmonikler arası bağlaşıma dayanmaktadır.`

### Y9. `05:658`, sayıdan sonra ek eksikliği (önem: düşük)
- `Ortalama modelde \SI{25}{\ampere} kararlı durumda $K_{34}$,` → `Ortalama modelde \SI{25}{\ampere}'deki kararlı durumda $K_{34}$,`

### Y10. `05:658`, "görülebilmektedir" (önem: düşük)
- `Referans basamağı gibi geçici durumlarda kısa süreli doyum görülebilmektedir.` → `Referans basamağı gibi geçici durumlarda kısa süreli doyum oluşmaktadır.` Tablo `tab:s4-basamak` %0,8 doyum süresi verdiğinden olasılık kipi gereksizdir. Olumlu yazım (kural 8) ile de uyumludur.

### Y11. `05:429`, "Akım denetiminin ilgilendiği" (önem: düşük, öneri)
- → `Akım denetimi için belirleyici olan \SI{10}{\hertz}--\SI{10}{\kilo\hertz} aralığında`

### Y12. `05:662`, "tek frekanslı Bode eğrileri" (önem: düşük, öneri)
- → `giriş ve çıkış frekansını aynı kabul eden Bode eğrileri yerine`

### Y13. Bölüm 2'de HTF karşılığı (`\eaduz` dışı, düşük)
- 02:323 `harmonik transfer fonksiyonları (Harmonic Transfer Function, HTF)` ifadesi, kısaltmalar listesi ve Bölüm 5'teki "harmonik aktarım fonksiyonu" ile tutarsızdır. Tezde baskın olan "aktarım fonksiyonu"dur.

---

## 6. Savunmacı ya da soru davet eden ifadeler (özet)

| Yer | İfade | Öneri |
|---|---|---|
| 05:467 | "Doğrusal ayrımın ... gerçek donanım koşullarındaki geçerliliği ... ele alınmaktadır" | T7: "... incelenmektedir", "geçerlilik" ve "gerçek" sözcükleri çıkarılsın |
| 05:658 | "güvenli taraftadır" | T15 |
| 05:658 | "kısa süreli doyum görülebilmektedir" | Y10 |
| 05:662 | "P ve PI kapalı çevrim benzetimleri ... oturmaktadır" (PIR yoktur) | Tablo `tab:s4-tarama` ile tutarlıdır. Jüri PIR'ı sorabilir. 05:547'deki yanıt (uzun zaman sabiti) hazırdır, metin değişikliği gerekmemektedir |
| 05:664 | "Gerçek donanımda" (başlık) | Y5 |
| 05:664 | "PLL dinamiğinin ... gelecek çalışmalar arasında yer almaktadır" | Y4: silinsin |
| 02:206 | "hesaplanmamış temsilî değerler" | Y6 |

---

## 7. Baskın terimler (grep, bölümler ve ön kısım)

| Kavram | Baskın kullanım | Azınlık kullanım | Öneri |
|---|---|---|---|
| Loop gain $L$ | çevrim kazancı (10, simgeler ve özet dahil) | açık çevrim kazancı (3) | "çevrim kazancı" |
| Complementary sensitivity $T$ | tamamlayıcı duyarlılık (metin 3) | tümleyen duyarlılık (simgeler 1) | simgeler listesi "tamamlayıcı" yapılsın |
| Settle | yerleşme (8) | oturma (3) | "yerleşme" |
| Phase lead | faz öndeliği (4) | — | "faz ilerlemesi" (öneri) |
| Harmonik bağlaşım | harmonikler arası bağlaşım (3) | harmonik bağlaşım (1) | "harmonikler arası bağlaşım" |
| Synchronous buck | senkron alçaltıcı (16) | senkron-buck (2 metin içi) | "senkron alçaltıcı" |
| Control | denetim (101) | kontrol (30, çoğu Bölüm 6 donanımı) | Bölüm 2.4 gövdesinde "denetim" |
| Transfer function | aktarım fonksiyonu | transfer fonksiyonu (1, 02:323) | "aktarım fonksiyonu" |
| Pole voltage | kutup gerilimi (19) | — | korunmalı |
| Gate logic | kapı mantığı (20) | — | korunmalı |
| Antiresonance | antirezonans | — | tutarlı |

---

## 8. Öneriler uygulandığında beklenen sayılar (`\eaduz` metni)

| Ölçüt | Şimdi | Sonra |
|---|---|---|
| Noktalı virgül | 0 | 0 |
| 30 kelimeyi aşan cümle | 0 | 0 (en uzun 25 kelimelik cümle T16 ile ikiye bölünmektedir) |
| Yasak sözcük | 3 | 0 |
| "kalibre" çekimsiz sıfat | 3 | 0 |
| Bölümler arası gönderme ve gelecek çalışma duyurusu | 1 | 0 |
| `\cite`, `\ref`, `\label` | — | değişmez (Y4 yalnız bir `\ref{chap:sonuc}` siler, etiket başka yerlerde kullanılmaktadır) |
