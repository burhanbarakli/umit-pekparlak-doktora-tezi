# yeni_tez: SAÜ FBE şablonuyla tez

Kuruluş: 15 Kasım 2026. Tezin güncel metni (`tez-latex-v2`, 586ae82) SAÜ FBE LaTeX
şablonuna taşındı:
[burhanbarakli/sau-fbe-doktora-latex-sablonu](https://github.com/burhanbarakli/sau-fbe-doktora-latex-sablonu)
(kullanılan sürüm `SABLON_SURUMU.txt`). Ana metin artık burada ilerler; `tez-latex-v2`
15.11.2026 hâlinde kalır.

## Derleme

Şablon yalnız **LuaLaTeX** ile derlenir (Tectonic/XeLaTeX kullanılamaz). MiKTeX
`%LOCALAPPDATA%\Programs\MiKTeX` altında kuruludur; betik yolu kendisi ekler.

```bat
cd yeni_tez
.\derle.cmd          :: tez.pdf       (teslim sürümü)
.\derle.cmd notlu    :: tez_notlu.pdf (ÜMİT ABİ İÇİN NOT kutuları açık)
```

Süre yaklaşık 1 dakika, yaklaşık 231 sayfa. Betik sonunda `Output written` satırını,
`!` hatalarını ve `undefined` uyarılarını basar; son ikisi boş dönmelidir.

## Dosyalar

| Dosya | İçerik |
|---|---|
| `tez.tex` | Tez bilgileri (başlıklar, yazar, öğrenci no, danışman, jüri, tarihler) ve bölüm sırası |
| `sauthesis.cls`, `sauwordline.lua` | Şablondan **aynen** alındı; değiştirilmez. Şablon güncellenirse yalnız bu ikisi değişir. |
| `tezpaketleri.sty` | Tezin ek paketleri (siunitx, booktabs, tabularx, subcaption, TikZ, natbib), `\umitnot`, `\eksikistek` ve natbib kaynakça biçimi. Kapaklar, onay sayfası, jüri ve beyanname şablonun kendi `sauthesis.cls` dosyasından gelir (25.11.2026'dan beri 7ae7a3d sürümü) |
| `onkisim/` | Teşekkür, kısaltmalar, simgeler, özet, summary |
| `bolumler/` | Bölüm 1–8, kaynaklar, ekler, özgeçmiş |
| `sekiller/t_tipi_vektor_cizimler.tex` | T-tipi TikZ çizim tabanı (Bölüm 3) |
| `references.bib` | Kaynakça veritabanı (unsrtnat, numaralı) |

Şekiller çoğaltılmaz: `\graphicspath` önce `../tez-latex-v2/figures/`, sonra
`../tez-latex/figures/` deposunu okur; MATLAB sonuçları `../tez-matlab-simulink/...`
göreli yoluyla gelir. Klasör proje köküyle birlikte taşınmalıdır.

## Mac'te Ayakaleaf (yerel Overleaf) ile yazım

Mac'te tez, yerel Overleaf sunucusu Ayakaleaf'te (http://localhost:8080, OrbStack) "Ümit Pekparlak
Doktora Tezi" projesinde yazılır; derleme orada yapılır (LuaLaTeX, ana belge `tez.tex`, ilk tam
derleme ~3 dk; kullanıcının derleme zaman sınırı 600 sn'ye çıkarıldı). Depo ile proje arasında
`ayakaleaf_esitle.sh` (depo kökünde) taşır:

```bash
./ayakaleaf_esitle.sh gonder          # GitHub'dan pull + depo -> Ayakaleaf
./ayakaleaf_esitle.sh al "mesaj"      # Ayakaleaf -> yeni_tez/ (yerel commit)
./ayakaleaf_esitle.sh github "mesaj"  # al + GitHub'a push
./ayakaleaf_esitle.sh durum
```

- Projede `.tex` dosyaları depoyla birebir aynıdır. Komşu klasörlerdeki şekiller proje içinde
  `depo/` altına aynalanır; `tezpaketleri.sty` `\graphicspath`'i bunları da okur (depoda bu
  klasörler yoktur, Windows derlemesi etkilenmez). Ayakaleaf'te yeni şekil eklenirse `yeni_tez/`
  içine (ör. `sekiller/`) koyun; `al` onu depoya taşır.
- Times New Roman ve Cambria Math proje içindeki `fonts/` klasöründen yüklenir (yalnız Ayakaleaf'te,
  git'e girmez). Derleme kabı salt okunurdur; `latexmkrc` imajdaki hazır yazı tipi veritabanını
  `/tmp`'ye kopyalar, `luaotfload.conf` da eksik yazı tipi adı yüzünden 57 bin dosyalık yeniden
  taramayı kapatır. İkisi de Windows'taki `derle.cmd` derlemesini etkilemez.
- Proje kimliği depo kökündeki `.ayakaleaf.local` dosyasındadır (git'e girmez); klon depo yanında
  `../ayakaleaf-tez/`. Betik iki tarafın da değiştiğini görürse durur; o zaman elle birleştirin.
- Windows'ta çalışmaya geçmeden önce `github` ile gönderin; dönüşte önce `gonder` çalıştırın.

## tez-latex-v2'den farklar (K-33)

- Biçim şablondan gelir: Word satır modeli (heceleme yok), başlık aralıkları, sayfa
  numarası alttan 1,5 cm, kapaklar, onay sayfası yuvaları, İçindekiler/listeler.
- Şekil ve tablolar şablondaki gibi metin içinde (`[H]`). Tam sayfa döndürülmüş üç şekil
  (3.2, 3.3, 4.4) şablonun yatay sayfasında; sayfa numarası okuma yönünde.
- Ekler şablon biçiminde: "EK A. …", Şekil A.1; metinde "EK-A" yerine "EK A".
- Beyanname şablonun resmî metniyle; etik kurul onayı gerektirmeyen çalışma olduğu
  için `tez.tex`'teki `\etikonayyok` ile "etik kurul onay belgesi aldığımı" cümlesi çıkar.
- Onay sayfası: jüri `tez.tex` içinde şablonun komutlarıyla verilir: `\juribaskani{…}{…}`,
  `\juridanisman{…}{…}` ve en fazla üç kez `\juriuyesi{…}{…}` (K-31, K-36).
- Özgeçmiş şablon başlıklarıyla: patentler "Tezden türetilen yayınlar", makaleler
  "Diğer eserler". Mezuniyet yılları ve mesleki deneyim belgelenmediği için yok.

## Açık noktalar

- Tez başlığı kapakta 4 satıra yayılıyor; şablon notu "üç satıra sığdırınız" diyor.
  Başlık değiştirilmedi.
- Kapak tarihi ARALIK 2026, savunma tarihi 30.12.2026 (29.12.2026). İnceleme işaretleri
  `tezpaketleri.sty` içinde kapalı (`\eaisaretlerifalse`, `\emcisaretlerifalse`).
