# Emre Avcı (EA) jüri notlarının çözümlemesi — 02.12.2026

Girdi: `dosyalar/06_UMIT_ABIDEN_GELENLER/2026-12-02_emre_avci_juri_duzeltmeleri/`
(notlu PDF, `pekparlak_tez_onerileri_ea.docx`, `mail.txt`); düz metin
`35a_EMRE_AVCI_NOTLARI_METIN_2026-12-02.txt`. Bu rapor yalnız çözümleme ve öneridir;
tez metnine, modellere ve karar defterine dokunulmamıştır.

**Notlu PDF hangi sürüm?** PDF `CreationDate` = 2026-11-24 09:38:32Z (12:38 yerel), LuaTeX 1.24,
205 sayfa. Ondan önceki son bölüm commit'i **cfac66a** (24.11 12:31, "Ayakaleaf düzenlemeleri").
`git diff cfac66a 213c913 -- yeni_tez/bolumler` boştur: 24.11'den bu yana bölüm metni
**hiç değişmedi**; yalnız şablon (`sauthesis.cls`, `tezpaketleri.sty`, `tez.tex` jüri makroları)
güncellendi. Dolayısıyla notların hiçbiri sonradan karşılanmış değildir. Güncel PDF'te sayfa
numaraları şablon değişikliği nedeniyle birkaç sayfa kayabilir; aşağıdaki "PDF s." EA'nın
PDF'indeki fiziksel sayfadır.

**Karşılaştırma tabanlarının doğrulanması**
- İlk tez (sınav sürümü): `dosyalar/01_TAM_TEZ/tez_tumu_8.docx`, başlık "…T-tipi topoloji ile yeni
  nesil şarj-deşarj mimarisi ve **İleri Beslemeli Kontrol Stratejisi**"; 7 bölüm (Ç2 "Güneş enerji
  sistemlerinde düşük güç…", Ç3 "T-tipi eviricilerde düşük güç…", Ç4 "…yeni anahtarlama ve
  feedforward yaklaşımı", Ç5 gerçek zaman uygulamaları, Ç6 geliştirilmiş T-tipi).
- Ağustos hattı (`tez-latex/build_2026-08-28/main.pdf`, 191 s.): sınav sürümünün **yalnız aktarılmış
  hâli değil**, 8 bölümlük yeni omurgaya yeniden kurulmuş ve köken etiketli hâlidir. K-11 başlığı,
  "2.3 Fotovoltaik Çalışma Profili…", "2.4 Şebeke Akım Kontrolü ve İleri Besleme Yaklaşımları",
  "3.3 Düşük Güç Eşdeğeri ve Ters Akım Mekanizması", "3.6.1 … $L_2$ Seçimi", "4 Düşük Güç Analizi ve
  Yeni Anahtarlama Yöntemi" Ağustos'ta zaten vardır. İçerik sınav sürümünden, başlık ve sıra bizdendir.
- İlk jüri listesi (`jüri istekleri/Pekparlak_tez_önerileri.pdf`, 11 madde; PDF yazarı "PC",
  Word 2019, 10–12.07.2026).

**İlk listenin yazarı EA mı? — olası (güçlü dolaylı kanıt, kesin değil).**
(1) Yeni Word dosyasının adı ilk listenin adının aynısı + `_ea` eki
(`Pekparlak_tez_önerileri` → `pekparlak_tez_onerileri_ea`); docx 02.12.2026'da "emre avcı"
tarafından yeni oluşturulmuş (5 revizyon, 27 dk). (2) Kalıp sözcük birliği: ilk liste madde 7
"**Sin3 ile yapılan FF tekniği**nin stabilite analizi… closed-loop… bode", Word "**Sin³ ile yapılan FF
tekniği** için… open loop veya closed loop bodelerde". (3) Aynı İngilizce-Türkçe karışık terim
seçimi (closed-loop, bode, FF). (4) Ümit'in Temmuz yazışması (`jüri istekleri/ümit pekparlak
yorumları.txt`): Bode'u isteyen hocanın "madem ff kontrol yapıyorsunuz" dediği aktarılıyor; EA bugün
de aynı soruyu soruyor. Karşı kanıt yok, ama PDF meta verisi yazarı göstermiyor ve madde 10'daki
"(bunu yapamıyoruz)" eki sonradan (büyük olasılıkla tez sahibi) eklenmiş; liste birleştirilmiş bir
jüri listesi de olabilir. Hüküm: **en azından madde 3 ve 7 büyük olasılıkla EA'nındır.**

---

## 1. Kısa özet (A ve C sorularına doğrudan yanıt)

1. **EA tutarlı.** Yeni notların omurgası Temmuz listesinin aynı maddeleridir: başlık (m.1),
   T-tipi katkının öne çıkması (m.3), blok diyagram (m.4), Sin³ için kapalı çevrim ve Bode (m.7).
   Kendi içinde ya da ilk listeyle **çelişen istek yok**; istekler bizim yanıtımıza göre dönüşmüş.
2. **Başlık:** m.1'e yanıt olarak koyduğumuz K-11 başlığını beğenmiyor (uzun, "düşük güç"/"Sin³"
   belirsiz). Önerisi Sin³'ü başlıktan tümüyle çıkarıyor, "şebeke bağlantılı" ekliyor; m.3 ile
   tutarlı. Gerilim EA ile değil kanıtla: önerisi "yeni T-tipi dönüştürücü yapısını" (GT-tipi,
   Bölüm 7, K-12 gereği nitel) başa koyuyor, oysa tezin en güçlü kanıtı düşük güç kısmında.
3. **Bode (m.7 → Word):** Temmuz'da "herhangi bir kontrolcü için closed-loop Bode" istedi; biz L/S/T'yi
   K34 açık/kapalı **aynı** çıkacak biçimde verdik. EA şimdi "K14/K34'ün etkisi Bode'da neden yok,
   3. harmonik izi nerede, FF'li transfer fonksiyonu nerede?" diyor. Doğrusal ortalama model için bu
   bir yanlış anlamadır (FF karakteristik denklemi değiştirmez). Ama üç noktada haklı:
   (a) sunuş okunmuyor, kanıt (Eş. 5.18–5.20) iddianın bir sayfa sonrasında ve atıfsız;
   (b) FF'nin etkisini gösteren aktarım ($u_{\mathrm{ff}}\to i$, $T_{\mathrm{ff}}=K_{\mathrm{pwm}}G/(1+L)$)
   ayrı bir denklem ve Bode olarak yok; (c) doyum, süreksiz iletimde çalışma noktası ve gerçek
   donanımdaki PLL/Vrms bağlaşımı K34'ü dolaylı olarak çevrime sokabilir, tez bunları ya hiç ya da
   yalnız dağınık biçimde söylüyor. Ayrıca 2,3 A'de K34 açık/kapalı ölçüm yok (yalnız 25 A'de var).
4. **Köken (i) — ilk tezde de vardı, Temmuz'da istenmedi, şimdi isteniyor:** FV kapsamı (#3–4; ilk
   tezin tüm Ç2'si "Güneş enerji sistemleri…"), filtre kapasitörünün DA orta noktasına dönüşü ve
   dengeleme (#19), susturmanın güç aralığı/eşiği (#23), aktif sönümleme (#25; EA'nın anımsaması
   ilk tezdeki Şekil 4.17 [44] ve "kondansatör akımı (aktif damping kontrolü için)" cümlesinden).
5. **Köken (ii) — ilk listede istenmişti, yetersiz karşılandı:** başlık (#1–2), Sin³ kararlılık
   sunuşu (#26–27 ve Word).
6. **Köken (iii) — bizim sonradan eklediğimiz içerik/biçim:** nesnesiz başlıklar "Düşük Güç Eşdeğer
   Modeli" (e2fd45e, 29.10), "Şebeke tarafı endüktansı $L_2$" (09446dc, 29.10), "Şebeke Akım Kontrolü
   ve İleri Besleme Yaklaşımları" (Ağustos), Bölüm 4 başlığı (Ağustos); "kapı mantığı" terimi
   (Ağustos metni, başlıklarda 5bb609b, 17.11); İçindekiler'de **"evirici" sözcüğünün hiç geçmemesi**
   (doğrulandı: `tez.toc` içinde 0 eşleşme; ilk tezde bölüm başlıklarında vardı); "karakteristik
   denklemin dışında kaldığı gösterilmiştir" cümlesi (f892b25, 17.11); Şekil 5.5 yalnız $K_p$'li
   S4 şeması (K-39, 17.11); Tablo 2.1 dizgisi; Kesim 2.1'deki "geleneksel EDS" cümlesi (Ağustos).
7. **Yeni istek sayılabilecekler** az: klasik EDS güç elektroniği blok diyagramı + tezdeki indirgenmiş
   yapı (#15), susturmanın güç aralığı açıklaması (#23), FF'li transfer fonksiyonu/Bode ve K14/K34
   duyarlılığı (Word). Geri kalanı başlık adı, atıf, terim, dizgi düzeltmesidir.

---

## 2. Not-not tablo

Köken: (i) ilk tezde de vardı, Temmuz'da istenmedi · (ii) ilk listede istenmişti, yetersiz
karşılandı · (iii) bizim sonradan eklediğimiz içerik. "İlk" = `tez_tumu_8.docx`, "Ağu" =
`tez-latex/build_2026-08-28/main.pdf`.

| No | PDF s. | Not özeti | Ne demek istiyor | Haklı mı | Köken + kanıt | Önerilen eylem |
|---|---|---|---|---|---|---|
| 1–2 | 1 | Başlık uygun değil; "düşük güç bataryanın mı, Sin³ bataryada mı?"; şebeke bağlantılı mı, tüm EDS mi? Öneri: "Şebeke bağlantılı EDS için yüksek verimli yeni bir T-tipi dönüştürücü yapısı ve düşük güç performansının iyileştirilmesi" | Başlıkta çok ayrıntı ve belirsiz niteleme var; kapsam (şebeke bağlantılı) yazılmamış | **Haklı.** "Düşük Güç Performansını İyileştiren Anahtarlama ve Sin³ Tabanlı Kompanzasyon" dizisi neyin gücü olduğunu söylemiyor; S1–S4'ün hepsi şebeke bağlantılı evirici kipinde | (ii)→(iii): m.1 "başlık değiştirilmeli"; K-11 başlığını biz koyduk (Ağu kapakta zaten var). İlk başlık "…İleri Beslemeli Kontrol Stratejisi" | Yeni K-xx ile başlığı yeniden aç (K-11'in yeniden açılma koşulu jüri önerisiyle sağlandı). Önerilen iki seçenek Kesim 5'te. Sin³ başlıktan çıkabilir, özet/anahtar kelimede kalır |
| 3–4 | 11 (İçindekiler, 2.3) | "Konu fotovoltaik mi? Neden FV başlığı var? Sadece FV ile kısıtlamak mantıklı mı?" | Tez EDS diyor, ama literatür bölümünde ayrı FV başlığı var; uygulama alanı FV'ye daralmış gibi görünüyor | **Kısmen haklı.** FV profili, düşük güç bölgesinin zaman payını gösteren motivasyon örneğidir (Ç1 §1.1 ve Ç2 §2.3 öyle kullanıyor), uygulama kısıtı değildir. Başlık bunu söylemiyor | (i): İlk tezin **tüm Ç2'si** "Güneş Enerji Sistemlerinde Düşük Güç Çalışması, Verim ve Harmonik Bozulma Problemleri" (2.2–2.8, "Solar eviricilerde…"); Temmuz listesinde itiraz yok. Ümit'in 18.07 mailinde de "girişte batarya ve güneşlenme zamanları" geçiyor. Başlık Ağu 2.3'te var | Başlığı "Kısmi Yük Çalışma Profili, Verim ve Harmonik Bozulma" yap; FV'yi alt başlık ya da "örnek profil" olarak ver; kesimin ilk cümlesine "FV, EDS'nin yaygın eşlendiği bir kaynak olarak örnek profil sağlar; sonuçlar FV'ye özgü değildir" ekle |
| 5–6 | 11 (2.4) | "Evirici ifadesi hiç yok. Hangi şebeke akımı?" | Başlık, akımın hangi dönüştürücünün şebeke akımı olduğunu söylemiyor; daha genel olarak İçindekiler'de "evirici" sözcüğü yok | **Haklı.** `tez.toc`'ta "evirici/inverter" 0 kez; tezin bütün deneyleri şebeke bağlantılı evirici kipinde | (iii): başlık Ağu 2.4'te bizim; ilk tezde karşılığı "4.4 Klasik Bir Solar **Evirici** Kontrol Blok Diyagramının Anlaşılması" | "Şebeke Bağlantılı Eviricide Akım Denetimi ve İleri Besleme Yaklaşımları". Genel kural: bölüm/kesim başlıklarında ilgili yerlerde "evirici", "şebeke bağlantılı" geçsin |
| 7–8 | 11 (3.3) | "Düşük Güç Eşdeğer Modeli — neyin modeli?" | Başlık nesnesiz | **Haklı** | (iii): ilk tezde "3.5 T-Tipi Eviricinin Senkron Buck Dönüştürücü Eşdeğeri"; Ağu "3.3 Düşük Güç Eşdeğeri ve Ters Akım Mekanizması" + "4.2 Senkron Buck Eşdeğer Modeli"; bugünkü başlık e2fd45e (29.10, kesim birleştirme) ile geldi | "T-Tipi Faz Kolunun Düşük Güçte Senkron Alçaltıcı Eşdeğeri" |
| 9 | 11 (3.4.1) | "'$L_2$ endüktansının etkisi' gibi bir başlık olmalıydı; '$L_2$ endüktansı' tek başına anlamsız" | Başlık bir nesne adı, kesimin ne yaptığını söylemiyor | **Haklı** (kesim $L_2$'nin tanımını ve iki etkisini anlatıyor) | (iii): Ağu "3.6.1 Üç Endüktans Değerinin Ayrıştırılması ve $L_2$ Seçimi"; bugünkü başlık 09446dc (İP-8, 29.10). İlk tezde ayrı başlık yok | "Şebeke tarafı endüktansı $L_2$'nin tanımı ve etkisi" |
| 10–11 | 11 (3.5.1, 4.3.1) | "Kapı mantığı ne demek?" | Terim Türkçede anlaşılmıyor ("mantık kapısı" ile karışıyor) | **Haklı.** Terim metinde tanımlanmadan başlığa çıkmış; İngilizce karşılığı verilmemiş | (iii): ilk tezde 0 geçiş; Ağu metninde blok etiketi olarak 4 geçiş; başlıklar 5bb609b (17.11) | Başlıklarda "kapı işareti üretimi" ya da "anahtarlama (kapı işareti) mantığı"; ilk geçişte "(gate-signal logic)" ve tek cümlelik tanım: $u$'dan $g_{Q1}$–$g_{Q4}$ üreten Boole kuralı, Eş. `eq:kapi-mantigi` |
| 12–13 | 11 (Bölüm 4) | "Hangi güç düşük? Bataryadan çekilen mi, eviricinin şebeke bağlantılı çalışmasındaki mi? Evirici ve şebeke hiç kullanılmamış" | "Düşük güç" tanımsız; bölüm başlığında evirici/şebeke yok | **Haklı.** Tezde "düşük güç" nicel olarak tanımlanmıyor (Ç1, Ç3'te tanım cümlesi yok). Fiziksel ölçüt Ç3'te hazır: $|\bar i_L|<I_{\mathrm{B}}$ (Eş. `eq:sinir-akimi`) ama sayı verilmemiş | (iii): ilk tez Ç3 "T-Tipi **Eviricilerde** Düşük Güç Çalışma Koşullarının Analizi", Ç4 "…T-Tipi **Eviriciler** İçin…"; Ağu Ç4 "Düşük Güç Analizi ve Yeni Anahtarlama Yöntemi" (evirici düştü) | Başlık: "Şebeke Bağlantılı T-Tipi Eviricide Düşük Güç Analizi ve Nötr Anahtar Susturma Yöntemi". Ç1 ya da Ç3'e tanım: düşük güç = eviricinin şebekeye aktardığı aktif gücün anma değerine göre küçük olduğu, tepe faz akımının $I_{\mathrm{B}}$ civarında/altında kaldığı bölge. Bu raporda hesap: $V_h=V_{dc}/2\approx198$–216 V, $T_s=100$ µs, $L_1=600$ µH → $I_{\mathrm{B,max}}\approx4,1$–4,5 A; deney noktası 2,3 A RMS (3,25 A tepe) tümüyle bu sınırın altında (tezde yazılmadan önce review notuyla doğrulanmalı) |
| 14–15 | 42 (Kesim 2.1, Şekil 2.1 sonrası) | "Klasik şebeke bağlantılı EDS'nin güç elektroniği blok diyagramı olsa, sonra tezdeki durum sunulsa; tezin hangi devrelere gereksinim duymadığı açıkça ortaya çıkar" | Şekil 2.1 bilgi akışı şeması; güç katları (DA/DA, evirici/doğrultucu, dengeleme) karşılaştırmalı çizilmemiş | **Haklı, yeni istek.** Karşılaştırma şu an yalnız Bölüm 7 Tablo `tab:gt-mimari-karsilastirma`'da sözel | (iii) tetik + yeni: cümle Ağu'da bizim; ilk tezde Şekil 1.1 "Tipik bir EDS'nin temel bileşenleri" (güç elektroniği zinciri değil) ve Ç1.7 sözel "ilave dönüştürücüler…" listesi. Jüri m.4 (genel blok diyagram) ile akraba | İki panelli TikZ şekli: (a) klasik: batarya–çift yönlü DA/DA–DA bara–evirici/PFC–şebeke + ayrı dengeleme; (b) tez: aynı T-tipi kollar evirici/Vienna PFC, BYS transformatörü (GT-tipi). Kesim 2.1'e konur, Bölüm 7 tablosu buna atıf yapar |
| 16–17 | 43 | "Girinti kaymış" (Tablo 2.1) | Tablo 2.1 ve altındaki paragraf hizası | **Muhtemelen haklı, küçük.** Görselde tablo (`p{0.67\textwidth}`+`c`, ortalı) metin bloğundan dar; başlık ve kurallar paragraf sol kenarından ~14 pt içeride başlıyor. EA'nın tam neyi kastettiği doğrulanmadı | (iii): LaTeX dizgisi (Ağu'da tablo yoktu, ilk tezde Tablo 1.1 Word'de) | Tabloyu `tabularx`/`\textwidth` tam genişlik yap ya da diğer tablolarla aynı hizaya getir; derleyip s. 43'ü gözle denetle |
| 18–19 | 46 (Şekil 2.3) | "Gerçekte filtre kapasitörünün nötr noktası DA bara ortasına çekildi mi? Çekildiyse bara gerilimi dengelemesi için ekstra çaba gerekir" | Dört telli yapı ve orta nokta dengesi | **Haklı soru; yanıt tezde var ama dağınık.** Evet: Şekil 2.3'te C, NÖTR = DA orta noktasına dönüyor; prototip üç faz dört telli (Ç3 §3.1, Tablo 3.x "nötr hattı DA bara orta noktasına bağlı"); aktif dengeleme yok: 220 kΩ dengeleme dirençleri, kayma eşiğinde FAULT koruması (Ç6 §6.3), S4'te dengeleme döngüsü yok ve salınım 2×5,6 mF ile sınırlı (Ç5 §5.6.1). Ayrıca dört telli yapıda Sin³'ün $\sin3\theta$ bileşeni sıfır bileşen olduğundan nötr/orta nokta akımına toplanır (Ç5'te "orta noktada 150 Hz bileşeni" diye geçiyor) | (i): ilk tez §5.4 "T-tipi dört telli… nötr noktasında gerilim kayması… FAULT"; ilk tez Şekil 3.1 aynı yapı. Temmuz'da sorulmadı | Şekil 2.3 altına ya da Ç3 §3.1'e 3–4 cümle: dört telli bağlantı, dengeli üç fazda temel bileşen orta nokta akımlarının sönmesi, üçlü harmoniklerin (Sin³ dahil) kalması, donanımda pasif direnç + koruma, aktif dengelemenin kapsam dışı olduğu ve Ç5 §5.6.1'e atıf |
| 20–21 | 47 | "Nötr susturma anlatılmış. Güzel. (MY1)" | Olumlu. "(MY1)" büyük olasılıkla EA'nın kendi işaret kodu (anlamı doğrulanmadı) | — | (i)+(iii): senkron buck eşdeğeri ilk tez §3.5; literatür kaynakları [18–20] İP-12'de eklendi | Eylem yok |
| 22–23 | 93 (4.5 Değerlendirme) | "Susturma düşük güç için faydalı. Düşük güç dışındaki güçlerde de sürüyor mu, yoksa bir alt güç sınırına göre normal ve susturmalı arasında geçiş mi yapılıyor? Açıklama eklenebilir" | Yöntemin güç aralığı ve kip geçişi | **Haklı.** Yanıtın parçaları tezde var ama 4.5'te yok: Ç3 Eş. `eq:sinir-akimi` sonrası "sürekli iletimde klasik ve susturmalı anahtarlama aynı davranır"; Ç4 §4.3 "susturma senaryo boyunca sürekli etkindir"; S4'te susturma 10 ve 25 A'de de açık (THD ≈ %20 ve %8,5–9,2); Ç8 Gelecek Çalışmalar "akım düzeyine bağlı kip geçişi, etkinleşme eşiği, histerezis". Donanımın eşiği belgelenmemiş (K-22) | (i): ilk tez Ç4.3'te de eşik/güç aralığı yok; Temmuz'da istenmedi (m.8 "nominal güçte kapalı çevrim" yakın ama farklı) | 4.5'e bir paragraf: (1) $|\bar i_L|>I_{\mathrm{B}}$ bölgesinde iki yöntem eşdeğer, susturma kayıpsız sürebilir; (2) sınır bölgesinde sıfır geçişi çevresinde süreksiz iletim kalır, THD bedeli S4 tarama sonuçlarıyla (Tablo `tab:s4-tarama`); (3) incelenen deney ve benzetimlerde susturma sürekli açık, eşikli geçiş tasarımı Ç8'e atıf |
| 24–25 | 107 (Şekil 5.5) | "Kontrol tekniğinde active damping vardı galiba, capacitor current feedback'li. Bu şekilde o gözükmüyor?" | Şekilde aktif sönümleme yok, eksik mi çizilmiş? | **Yanlış anlama** (model ve tezde aktif sönümleme yok), **ama yanlış anlamaya yol açan anlatım var.** Kaynakları: (a) ilk tez Şekil 4.17 "Klasik bir solar evirici kontrol blok diyagramı [44]" (Zhang 2014, PR + LCL aktif sönümleme) ve ilk tez §5.6 "kondansatör akımı (aktif damping kontrolü için)"; (b) yeni tez Ç6 §6.3 "kondansatör akımının… ölçülmesini sağlamaktadır"; (c) Ç3 §3.4 "Ölçülen akımın $i_1$ veya $i_2$ olması… aktif sönümleme yolunu değiştirmektedir" ve Şekil 3.x'te $i_1$, $v_c$, $i_2$ algılayıcıları; (d) Ç2 §2.4 aktif sönümleme paragrafı. S4 modelinde (`build_s4_closed_loop_20261028.m`) yalnız $i_{L1}$ geri beslemesi, 5 kHz ölçüm süzgeci, P/PI/PIR var; D-xx kayıtlarında sönümleme yok. Analog eşdeğer sönümsüz de kararlı (PM 54°, rezonans kutupları 3,1 kHz, $\zeta\approx0,18$). K-19'daki "bir periyot gecikmeli sayısal gerçeklemede $i_{L1}$ geri beslemesi kararsız, etkin sönümleme gerekir" notu 00dac1f (21.11) ile tezden çıkarıldı (K-42 "ertelendi") | (i) anımsama ilk tezden; (iii) Şekil 5.5 yalnız $K_p$'li TikZ yeniden çizimi (K-39, 17.11), metin PI/PIR da diyor | Ç5 §5.6.1'e 2–3 cümle: "S4'te aktif sönümleme kullanılmamıştır; evirici tarafı akım geri beslemesi ve analog eşdeğerin küçük gecikmesi rezonansı kendiliğinden sönümlemektedir (Tablo marjlar, $\zeta$). Donanımdaki kondansatör akımı kanalı sayısal gerçeklemede aktif sönümleme için ayrılmıştır; bir periyot gecikmeli sayısal gerçeklemede gerekir (Ç8)." Şekil 5.5 altyazısına "$K_p$ yerine PI/PIR $C_i(s)$" ve "aktif sönümleme yok" |
| 26–27 | 114 (5.7 giriş) | "'Analitik incelemede Sin³ teriminin karakteristik denklemin dışında kaldığı gösterilmiştir.' Nerede gösterilmiştir? Denklem varsa atıf yapılabilir" | İddianın kanıtına atıf yok | **Haklı.** Kanıt bir sayfa sonra (EA PDF s. 115) Eş. (5.18)–(5.20)'de; giriş cümlesi geçmiş zamanla ve atıfsız iddia ediyor | (iii): cümle f892b25 (17.11, Bölüm 5 dil sadeleştirmesi); kanıt yapısı İP-6/İP-8 (Ekim). Ağu'da "karakteristik denklem" 0 kez | Cümleyi "…karakteristik denklemin dışında kaldığı Eşitlik~\eqref{eq:sin3-kapali-cevrim-girisleri} ile gösterilmektedir (Alt Bölüm~\ref{…})" yap. Ç3 §3.5 sonundaki benzer cümle de aynı denkleme atıf yapsın |

Not sayısı: 27 (14 metin notu + 13 vurgu); tabloda vurgu ile notu aynı satırda birleştirildi.

---

## 3. Word belgesinin çözümlemesi (D)

### 3.1 EA'nın üç sorusu

1. "K14 ve K34'ü ne yaparsam yapayım sistem stable ise stable mı kalır? Kalmazsa değişime göre Bode
   sunulmalı."
2. "Teknik 3. harmonik eklemek/çıkarmaksa açık ya da kapalı çevrim Bode'da 3. harmoniğe dair belirti
   olmalı değil mi?"
3. Sunuş: IEEE makalelerindeki sıra (model → açık/kapalı çevrim TF s-alanında → FF'li yeni TF → iki
   Bode, fayda). "5.7.1 karmaşık başlıyor, denklemler açık değil, çok dallanmış; bölümün sonuna kadar
   okuyamadım."

### 3.2 Tez Kesim 5.7.1 ve 5.8 neyi gösteriyor, neyi göstermiyor

Gösterilen (kaynak: `yeni_tez/bolumler/05-sin3-kompanzasyon.tex` 421–631;
`tez-matlab-simulink/review/2026-10-28_KARARLILIK_BODE.md`):
- $L(s)=C_iK_{\mathrm{pwm}}e^{-sT_d}GH_m$, $S$, $T$ ve kapalı çevrim $i_{L1}$ ifadesi (Eş. 5.18–5.20);
  $u_{\mathrm{ff}}$ payda dış giriş, $1+L=0$'da K34 yok.
- Ortalama modelde ve SCD doğrusallaştırmasında K34 açık/kapalı $L,S,T$ farkı **tam 0**
  (`k34_degismezlik.csv`).
- Anahtarlamalı modelde enjeksiyonla ölçülen $L$: 25 A'de K34 açık/kapalı fark 0,02–0,9 dB, 1–8°,
  birleşik belirsizlik içinde ya da sınırında; kritik PM ≈ 53±3° / 57±3° (analitik 54,2°).
- 3. harmonik izi **aslında var ama Bode olarak sunulmamış**: $|S(j2\pi150)|=0,234$; çevrim, 3. harmonik
  modülasyonun çevrimsiz üreteceği 9,53 A RMS 150 Hz akımını 2,23 A'ye indiriyor; $|S|$, $|T|$
  şeklinde 50/150 Hz işaretleri var (Şekil `fig:kararlilik-s-t`).
- Köprünün etkin kazancı taraması: $\lambda K_{\mathrm{pwm}}$, $\lambda=0,05$–50 kararlı, sınır ≈ 57
  (GM +35,2 dB ile tutarlı).
- 10→25 A basamakta K34 açık/kapalı geçici yanıt (Tablo `tab:kararlilik-basamak`).

Gösterilmeyen:
- **FF'nin etkisini taşıyan aktarım** ayrı yazılmamış: $I_{L1}=T_{\mathrm{ref}}I_{\mathrm{ref}}+T_{\mathrm{ff}}U_{\mathrm{ff}}+Y_gV_g$,
  $T_{\mathrm{ff}}=K_{\mathrm{pwm}}e^{-sT_d}G/(1+L)$. EA'nın "FF'li yeni transfer fonksiyonu" dediği budur;
  Bode'u ($|K_{\mathrm{pwm}}G|$ açık çevrim ve $|T_{\mathrm{ff}}|$ kapalı çevrim, 50/150 Hz noktaları
  işaretli) çizilmemiş. Eş. 5.20 zaman işaretlerini ($u_{\mathrm{ff}}$, $\theta$) s-alanı ifadesiyle
  karıştırıyor; EA'nın "dil garip" dediği yerlerden biri büyük olasılıkla bu.
- $G(s)$ sayısal olarak açık yazılmamış: Ç3 Eş. `eq:lcl-aktarim` ideal LCL'dir; 5.7.1'deki tam model
  (EMC, $R_p$, X kapasitörü) yalnız sözel tanımlı. EA'nın "denklemler açık değil" yakınması haklı.
- **2,3 A'de K34 açık/kapalı** anahtarlamalı ölçüm yok (Tablo `tab:kararlilik-olcum` 2,3 A sütunu yalnız
  K34 açık). Sin³ tam da bu noktada önemli ve köprü kazancı orada 0,14–0,71 kat.
- Doyumun K34 ile ilişkisi açık yazılmamış (aşağıda).
- Gerçek donanımdaki PLL/Vrms yolu yalnız Ç8'de "PLL dinamiği modele katılmalı" cümlesiyle geçiyor.

### 3.3 K14/K34 gerçekten karakteristik denklemin dışında mı?

**Benzetim modelinde: evet, kesin.** S3 modelinde $\theta$, `Sine Wave3` bloğundan (genlik
`pwm_ref_amp` = 1, frekans `2*pi*f_grid`, faz `phase_deg3`) gelen zamanın saf işlevidir; K13/K33 sabit
kazançtır (`review/2026-10-27_TOPOLOJI_DENETIMI.md` §4). S4'te `build_s4_closed_loop_20261028.m` bu
toplamı "dokunulmaz" bırakır; akım referansı için ayrı bir `S4 Sebeke Faz Referansi` Sine Wave bloğu
ekler. Hiçbir ölçülen büyüklük (akım, $v_C$, Vrms) $u_{\mathrm{ff}}$'ye girmez. Şekil 5.5 de
$\sin(\theta+\varphi_4)$ bloğundan başlar; PLL ya da Vrms çizilmemiştir. `Vac4_rms` yalnız AA kaynağının
genliğidir, FF'yi ölçeklemez. Dolayısıyla doğrusal ortalama modelde K14/K34 yalnız dış girişin
genliğidir ve $L,S,T$ değişmez. EA'nın "K14/K34'ün sisteme etkisi olması lazım" sezgisi, **kararlılık**
için doğrusal bölgede yanlış, **akım yanıtı** için doğrudur (etki $T_{\mathrm{ff}}U_{\mathrm{ff}}$ yoluyla).

**K14/K34'ün çevrime dolaylı girebildiği üç yol** (tez bunları birlikte ve açık söylemiyor):
1. **Doyum / modülasyon sınırı.** $u=\mathrm{sat}_{\pm1}(u_{\mathrm{ff}}+u_{\mathrm{fb}})$; S4'te
   $K_{14}+K_{34}=0,443+0,384=0,827$ ($\theta=90°$ tepe), geri beslemeye kalan pay ≈ 0,17. Kararlı durumda
   $|u|_{\max}\leq0,93$ (doyum yok), ama 10→25 A basamakta doyum öncesi toplam 1,49 ve zamanın %0,8'i
   doyumda (Tablo `tab:s4-basamak`). Doyumda çevrimin etkin kazancı düşer (tanımlayıcı işlev $N<1$, yani
   $\lambda<1$); $\lambda=0,05$–50 taraması bu yönde kararlılığın korunduğunu gösterir, bedel izleme
   hatası ve integratör sarmasıdır (geri hesaplamalı anti-windup var). K34 büyüdükçe pay azalır, doyuma
   daha erken girilir. $K_{14}+K_{34}>1$ ise kararlı durumda da her tepede çevrim açılır; bu bir
   kararlılık değil aşırı modülasyon/bozulma sorunudur. Tezde bu ilişki tek paragrafla yazılmalı.
2. **Süreksiz iletimde çalışma noktası.** Düşük akımda köprü doğrusal değil; etkin küçük işaret
   kazancı $K_{\mathrm{ef}}$ çalışma noktasına bağlı (2,3 A'de 0,14–0,71·$K_{\mathrm{pwm}}$, +56…+84°).
   K34 görev oranı profilini, dolayısıyla süreksiz iletim aralığını değiştirir; yani yerel çevrim
   kazancını değiştirebilir. Değişimin olası aralığı $\lambda$ taramasının (0,05–50) içinde kaldığından
   kararlılık hükmü değişmez, ama bu çıkarımdır; 2,3 A'de K34 açık/kapalı ölçümle doğrulanmamıştır.
   Ayrıca Sin³'ün asıl işlevi (süreksiz iletim bozulmasını karşılamak) bir harmonik bağlaşım
   olayıdır: temel bileşen modülasyonu süreksiz iletimde 3. harmonik akım üretir ($Y_{31}$), Sin³ ise
   $u_3$ ile bunu karşılar ($i_3=Y_{31}u_1+Y_{33}u_3\approx0$). Bu, doğrusal zamanla değişmeyen Bode'da
   görünmez; HTF/harmonik alan gösterimi gerektirir. İlk tez bu yolu denemişti (ilk tez §4.5, Eş.
   4.4–4.7, "3. harmonik transfer fonksiyonu"); yeni tez Ç5 §5.2–5.3 parçalı DCM modeliyle aynı şeyi
   sayısal tarama olarak yapıyor ama denklem çifti olarak göstermiyor. **EA'nın "Bode'da 3. harmonik
   belirtisi" beklentisinin doğru karşılığı budur.**
3. **Gerçek donanımda PLL ve Vrms.** Tez sahibinin Temmuz yorumu: "sinküp FF… sadece şebeke Vrms değeri
   etkiliyor". Donanımda $\theta$ PLL'den, genlik ölçülen Vrms'den geliyorsa ve ölçüm noktası şebeke
   empedansının evirici tarafındaysa (C noktası, $L_2$ öncesi), $i\to Z_g\to v_{\mathrm{PCC}}\to$
   PLL/Vrms $\to u_{\mathrm{ff}}\to i$ biçiminde yavaş bir ikinci çevrim oluşur. Bant genişliği PLL ve
   RMS ortalamasıyla sınırlıdır (anlık dalga biçimi ileri beslemesine göre çok dar), ama sıfır değildir.
   Modelde ideal PLL olduğundan bu yol yoktur; tez Ç8'de "PLL dinamiği modele katılmalı" diyor, Ç5'te
   ise söylemiyor. Ç2 §2.4 son paragrafında "ölçülen şebeke işaretinden üretilen" ifadesi modeldeki
   zaman tabanlı $\theta$ ile çelişir görünmektedir; EA'nın "PLL ile açı elde ediliyor" okuması büyük
   olasılıkla buradan ve Ç3 Şekil `fig:denetim-modulasyon-blok`'taki "Faz bilgisi θ" bloğundan geliyor.
   Ç8'deki "Sin³ genliğinin akımla ayarlanması" önerisi de, ölçülen akıma bağlanırsa K34'ü çevrime sokar.

### 3.4 Önerilen makale

- Künye (web araması ile, IEEE Xplore sayfası 418 döndürdüğü için tam metin okunamadı): J. Xu, S. Xie,
  Q. Qian, B. Zhang, "Adaptive Feedforward Algorithm Without Grid Impedance Estimation for Inverters to
  Suppress Grid Current Instabilities and Harmonics Due to Grid Impedance and Grid Voltage Distortion",
  *IEEE Trans. Ind. Electron.*, 64(9), 2017, DOI 10.1109/TIE.2017.2711523, IEEE Xplore belge 7938376.
  Başlangıç sayfası 7574; bitiş sayfası kaynaklarda 7578 ve 7586 olarak farklı geçiyor — **doğrulanmadı**.
- İçerik (yalnız özetten doğrulandı): ortak bağlantı noktası (PCC) geriliminin ileri beslemesi
  harmonikleri bastırır; şebeke empedansı varken aynı ileri besleme harmonik ya da kararsızlık
  üretebilir; yazarlar harmonik frekanslarında bant geçiren süzgeçlerle empedans değişimini algılayan,
  empedans kestirimi ve ek harmonik enjeksiyonu gerektirmeyen uyarlamalı bir ileri besleme öneriyor.
  Denklem sunuş biçimi tam metin okunmadığı için **doğrulanmadı**.
- `yeni_tez/references.bib`'de **yok**. Aynı konudaki mevcut kaynaklar: `Lu2016` (APEC 2016,
  grid-voltage-feedforward active damping) ve `Wang2024` (Energies 17(13) 3288, zayıf şebekede ileri
  besleme). Ç2 §2.4 bu ikisiyle aynı uyarıyı zaten yazıyor.
- **Fark:** makaledeki ileri besleme işareti ölçülen anlık PCC gerilimidir; $Z_g\neq0$ olunca akıma
  bağlıdır, yani çevrimin içine girer ve TF'yi değiştirir. Sert şebekede ($Z_g=0$) aynı makalenin
  ileri beslemesi de karakteristik denklemi değiştirmez. Sin³ yalnız $\theta$'nın (ve donanımda Vrms'in)
  işlevidir. Makalenin "FF'nin etkisi gösterilebiliyor" sonucu bu yüzden Sin³'e doğrudan taşınamaz;
  ama sunuş biçimi ve zayıf şebeke uyarısı için kaynak olarak eklenmesi yerinde olur (künye tam metinle
  doğrulandıktan sonra, K-26 kuralı).

### 3.5 Sunuş biçimi için öneri (Kesim 5.7.1'in yeniden kurgusu)

EA'nın önerdiği dört adımlık sıra, Sin³ için şöyle uyarlanabilir (yeni sayı gerekmez, mevcut
review notu yeter):
1. Denetlenen sistem $G(s)$: tam ağın sayısal pay/payda polinomu ya da kutup–sıfır listesi
   (rezonans 2815 Hz, $\zeta=0,0041$; antirezonans 1720 Hz) ve s-alanı blok şeması (u_ff dış giriş).
2. Açık/kapalı çevrim: $L(s)$, $T(s)=L/(1+L)$ açık yazılır; marj tablosu.
3. FF eklenince: $I_{L1}(s)=T_{\mathrm{ref}}(s)I_{\mathrm{ref}}(s)+T_{\mathrm{ff}}(s)U_{\mathrm{ff}}(s)+Y_g(s)V_g(s)$;
   "$T_{\mathrm{ref}}$ ve $1+L$ K34'ten bağımsız, yalnız $T_{\mathrm{ff}}U_{\mathrm{ff}}$ terimi eklenir".
4. Bode: $L$ (K34 açık/kapalı üst üste, aynı) + **yeni** $|T_{\mathrm{ff}}|$ ve açık çevrim
   $|K_{\mathrm{pwm}}G|$ eğrisi, 50 ve 150 Hz'de $U_{\mathrm{ff}}$ çizgi genlikleri
   ($K_{14}+3K_{34}/4=0,7317$; $K_{34}/4=0,0961$) işaretli. "3. harmonik izi" burada görünür.
5. Ayrı kısa alt kesim: doğrusal ayrımın sınırları (doyum payı, süreksiz iletim/$K_{\mathrm{ef}}$,
   PLL/Vrms ve zayıf şebeke), her biri için tezdeki kanıt ya da sınırlılık.

---

## 4. İlk listeyle tutarlılık (A, ayrıntı)

| İlk liste maddesi (Temmuz) | Yeni not | İlişki |
|---|---|---|
| 1 Başlık daha anlaşılır olmalı | #1–2 | Aynı istek; bizim başlığımızı yetersiz buluyor. Önerisi m.3 ile uyumlu. Çelişki yok |
| 2 Genelden özele akış | — (dolaylı #23: "Değerlendirme bölümleri açıklayıcı olmuş") | Karşılanmış sayılıyor, olumlu |
| 3 Odak Sin³ FF gibi duruyor, T-tipi katkı öne çıkmalı | #1 önerisi (Sin³ başlıktan çıkıyor), #15 (klasik/yeni yapı karşılaştırması) | Tutarlı ve güçlenmiş. Word belgesinin tümüyle FF'ye ayrılması çelişki değil: FF'nin doğru sunulmasını istiyor |
| 4 Genel blok diyagram, ekstra blok diyagramlar | #15 | Uzantı: şimdi güç elektroniği düzeyinde klasik–tez karşılaştırması istiyor |
| 5 Şekil çözünürlüğü | — | İtiraz yok |
| 6 Çalışma modları anlaşılmıyor | #21 olumlu | Karşılanmış |
| 7 Sin³ FF için kapalı çevrim modeli ve Bode (herhangi bir kontrolcü) | #26–27, Word | **Dönüşüm:** istediğini aldı (L/S/T, Nyquist, marj), ama "K34 açık/kapalı aynı" sonucunu bir kanıt olarak görmüyor; FF'nin etkisinin TF/Bode'da görünmesini bekliyor. Kavramsal beklentisi (FF = çevrimi değiştiren denetim) ile tezin savı (FF = dış giriş) arasındaki ayrım Temmuz'dan beri sürüyor; tez sahibinin Temmuz'daki "ff kontrol yapmıyoruz" itirazının aynısı |
| 8 Nominal güçte kapalı çevrim | — | İtiraz yok (S4 25 A) |
| 9 Parametre tablosu | — | İtiraz yok |
| 10 Deneysel test | — | İtiraz yok |
| 11 Akademik temel, doktora tezleri | Word "literatüre göre çok farklı, yazım dili garip" | Kısmen sürüyor: sunuş IEEE kalıbına uymuyor |

**Kendi içinde:** Word'deki "FF olduğundan frekans domeninde etkisi yok denmiş" yorumu ile #27
"nerede gösterilmiştir?" sorusu birbirini tamamlıyor; EA'nın şüphesinin bir kısmı bölümü sonuna kadar
okuyamamasından (kendi ifadesi) ve K34 açık/kapalı ölçümlerin 5.7.3'te kalmasından geliyor. Çelişen iki
not bulunmadı.

---

## 5. Eylem önceliği (E) — öneri, uygulanmadı

Sınıf: **K** küçük düzeltme (başlık, atıf, terim, dizgi) · **İ** içerik işi (yeni paragraf/şekil,
sayı gerekmez ya da mevcut review notundan) · **Y** gerçekten yeni istek (yeni koşu ya da yeni analiz).

| Öncelik | Not | Sınıf | Önerilen yanıt/eylem (tek satır) |
|---|---|---|---|
| 1 | Word, #26–27 | İ | 5.7.1'i Kesim 3.5'teki beş adımla yeniden kur; $T_{\mathrm{ff}}$ denklemi ve Bode'u ekle (mevcut ortalama modelden betikle, yeni koşu gerekmez); giriş cümlesine Eş. 5.20 atfı. |
| 2 | Word (K14/K34 etkisi) | İ | "Doğrusal ayrımın sınırları" alt kesimi: doyum payı ($K_{14}+K_{34}=0,827$, basamakta %0,8 doyum), $K_{\mathrm{ef}}$/$\lambda$ taraması, PLL/Vrms ve zayıf şebeke; Xu 2017'yi künye doğrulanınca ekle. |
| 3 | Word (Bode–K34 duyarlılığı) | Y | 2,3 A'de K34 açık/kapalı anahtarlamalı enjeksiyon koşusu (2 × ~30 dk Accelerator, mevcut `run_enjeksiyon_kararlilik_20261028.m`); istenirse K34 = 0/0,5/1/1,5× taraması ile $|u|_{\max}$ ve kestirilen PM. Review notu → tez. |
| 4 | Word (3. harmonik izi) | İ | Ç5 §5.2–5.3'e harmonik alan denklem çifti ($i_3=Y_{31}u_1+Y_{33}u_3$) ve Sin³'ün $u_3$ seçimi; Bode'da neden görünmediğinin tek cümlelik açıklaması. |
| 5 | #1–2 | K (karar) | Yeni K-xx ile başlık; seçenekler: (a) "Şebeke Bağlantılı Enerji Depolama Sistemleri İçin T-Tipi Evirici Tabanlı Yeniden Yapılandırılabilir Mimari ve Düşük Güç Performansının İyileştirilmesi"; (b) EA'nın önerisi "…yüksek verimli yeni bir T-tipi dönüştürücü yapısı…" — "yüksek verimli" ve "yeni yapı" iddiası GT-tipinin nitel kanıtıyla (K-12) dengelenmeli. Danışmanla. |
| 6 | #12–13 | K+İ | Bölüm 4 başlığına "Şebeke Bağlantılı T-Tipi Eviricide"; Ç1/Ç3'e nicel "düşük güç" tanımı ($I_{\mathrm{B}}$ hesabı review notuyla). |
| 7 | #23 | İ | 4.5'e güç aralığı paragrafı (CCM'de eşdeğerlik, S4 10/25 A THD, eşikli geçiş Ç8'e). |
| 8 | #25 | İ | 5.6.1'e "aktif sönümleme yok, neden kararlı, sayısal gerçeklemede gerekir" paragrafı; Şekil 5.5 altyazısı. K-19 not 1'in tezden çıkarılması kararı (K-42) bu nedenle yeniden değerlendirilmeli. |
| 9 | #19 | İ | Şekil 2.3 ya da Ç3 §3.1'e dört telli orta nokta bağlantısı ve dengeleme yaklaşımı (3–4 cümle, mevcut bilgilerle). |
| 10 | #15 | Y | Klasik EDS ↔ tez yapısı iki panelli TikZ blok diyagramı (Kesim 2.1). |
| 11 | #3–4 | K | 2.3 başlığı "Kısmi Yük Çalışma Profili, Verim ve Harmonik Bozulma"; FV'nin örnek profil olduğu cümlesi. |
| 12 | #5–6 | K | 2.4 başlığı "Şebeke Bağlantılı Eviricide Akım Denetimi ve İleri Besleme Yaklaşımları"; İçindekiler'de "evirici" taraması. |
| 13 | #7–8 | K | 3.3 başlığı "T-Tipi Faz Kolunun Düşük Güçte Senkron Alçaltıcı Eşdeğeri". |
| 14 | #9 | K | 3.4.1 başlığı "Şebeke tarafı endüktansı $L_2$'nin tanımı ve etkisi". |
| 15 | #10–11 | K | "kapı mantığı" → "kapı işareti üretimi"/"anahtarlama mantığı", ilk geçişte İngilizce karşılık ve tanım. |
| 16 | #16–17 | K | Tablo 2.1 genişliği/hizası; derleyip gözle denetle. |
| — | #20–21 | — | Olumlu not, eylem yok. |

**Önerilen yeni K-xx kayıtları (ana oturum karar verecek; deftere yazılmadı):**
- **K-43 Başlık (K-11'in yeniden açılması).** Dayanak: EA #1–2, m.1, m.3. Değer: Kesim 5 öncelik 5'teki
  (a) varsayılan, danışman onayına bağlı. Tezde: kapak, onay, özet, Summary, `tez.tex` üç makro.
- **K-44 Başlık adlandırma ilkesi.** Kesim/bölüm başlığı nesnesini içerir; deşarj yönü konularında
  "şebeke bağlantılı evirici" geçer; tanımsız terim başlığa çıkmaz (#5–13).
- **K-45 Sin³ kararlılık sunuşu.** 5.7.1 dört adımlı kalıp + $T_{\mathrm{ff}}$ Bode + doğrusal ayrımın
  sınırları alt kesimi; 2,3 A K34 açık/kapalı koşusu yapılır ya da yapılmazsa açık sınırlılık olarak
  yazılır; Xu 2017 künye doğrulanırsa kaynakçaya girer (K-26).
- **K-46 Aktif sönümleme ifadesi.** S4'te aktif sönümleme yoktur; tezde gerekçesi ve sayısal gerçekleme
  notu (K-19 not 1) Ç5/Ç8'de yer alır.

**Yeni D-xx:** yok. Modelde tez tanımına aykırı bir durum bulunmadı. Tek tutarsızlık metindedir
(Ç2 §2.4 "ölçülen şebeke işaretinden" ↔ model: zaman tabanlı $\theta$, ideal PLL).

**Doğrulanmayanlar:** ilk listenin yazarı (olası); "(MY1)" anlamı; #17'de EA'nın tam olarak hangi
hizayı kastettiği; Xu 2017 bitiş sayfası ve tam metin içeriği; $I_{\mathrm{B}}$ sayısal değeri (bu
raporda elle hesaplandı, review notu yok); 2,3 A'de K34'ün $K_{\mathrm{ef}}$'ye etkisi (ölçülmedi).
