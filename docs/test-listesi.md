# Cihaz test listesi

İki hesapla test edin: **A** (e-posta/şifre) ve **B** (Google). Mümkünse iki
telefon kullanın; bildirimler ancak öyle görülür. ⭐ en kritik olanlar.
Sorun bulursanız: ekran adı, ne yaptınız, ne oldu, varsa ekran görüntüsü.

## ⏳ Sırada bekleyen testler (2 Aralık itibarıyla)

Bunlar yalnızca telefonda yapılabiliyor. Sırayı izlersen hesaplar arasında az gidip gelirsin: yeni bir test hesabı aç, testleri onunla yap, en sonda o hesabı sil, kendi hesabına dön.

**Hazırlık:** Gmail'de `+` takma adı kullan; e-postalar aynı gelen kutusuna düşer ama Firebase bunları farklı adres sayar. Ör. adresin `ornek@gmail.com` ise yeni hesap için `ornek+kayit1@gmail.com`, web onayında "arkadaş" için `ornek+web1@gmail.com`. Doğrulama e-postası **kod değil bağlantı** içerir; birkaç dakika sürebilir, Spam / Promosyonlar klasörüne bak (`pacta-76686` diye ara).

- [x] **A. Yeni hesapla kayıt** (2 Aralık): Profil > Çıkış yap > Kayıt ol > `+kayit1` adresi, 8+ karakter şifre, koşullar kutusu > e-postadaki bağlantı > Pacta'ya dön, kendiliğinden ana sayfa; koşullar ekranı tekrar çıkmıyor. Doğrulama e-postası geç geldi.
- [ ] **B. ⭐ Web onayı (gerçek e-postayla):**
  1. Kişiler > kişi ekle > "Uygulaması olmayan biri" > ad > Özel defter aç. (2 Aralık: tamam)
  2. Kayıt ekle > Borç verdim > 100 > açıklama "Web testi" > Kaydet.
  3. Defterde kaydı aç > **Karşı taraftan onay iste** > e-posta alanı boş > **Link oluştur ve paylaş** > WhatsApp'ta kendine gönder (ya da Kopyala).
  4. Linki bilgisayarda (tercihen gizli pencere) aç: yalnızca gönderenin adı görünür, tutar görünmez.
  5. `+web1` adresini yaz > bağlantı gönder > e-postadaki bağlantıya **aynı tarayıcıda** tıkla: tutar, tarih, açıklama görünür.
  6. İtiraz et > "Tutar yanlış", önerilen 80 > gönder: "İtirazınız iletildi".
  7. Telefonda: bildirim gelir; kayıtta mor "Karşı taraf itiraz etti" kartı (gerekçe, önerilen tutar, gizlenmiş e-posta).
  8. Ek: aynı linki tekrar aç ("yanıtlandı"), başka e-postayla aç ("başka adrese bağlı"), "Onay linkini yeniden gönder" sonrası eski link "yenilendi".
  - **Açık soru (2 Aralık):** "Karşı taraftan onay iste" düğmesi kayda Kişiler'den girince görünüp ana ekrandan girince görünmedi. Kodda iki yol aynı ekranı açıyor; düğme yalnızca kayıt web'de onaylandıysa ya da düzeltildiyse gizlenir. Ana ekrandan açılan kaydın ekran görüntüsüyle yeniden bakılacak.
- [ ] **C. QR ile kişi ekleme:** Claude'a "QR testi" de, test hesabı B'nin QR'ı bilgisayar ekranına gelsin > Kişiler > kişi ekle > QR okut > "Test Bora" görünür > Ekle.
- [ ] **D. Uygulama kilidi:** Profil > Uygulama kilidi aç (parmak izi / PIN ister) > uygulamayı kapatıp aç: içerik görünmeden kilit gelir > son uygulamalarda önizleme gizli, kilit açıkken ekran görüntüsü alınamaz > testten sonra kilidi kapat.
- [ ] **E. ⭐ Hesap silme (yalnızca test hesabıyla, en son):** Profil > Hesabı sil > şifreyle yeniden doğrula > sil > giriş ekranı > aynı bilgilerle giriş olmuyor. Claude'a "silme bitti" de: B tarafında "Silinmiş kullanıcı" ve kapalı defter kontrol edilir.
- [ ] **F. Kendi hesabına dönüş:** Google ile girişte **Gökhan** hesabını seç (telefonda "Gs Vsjs" test hesabı açık kalmıştı; bildirimlerin yeniden bu telefona gelmesi için).
- [ ] **G. Dönemli PDF'in görünümü** ve **Bildirimler > Tümünü sil** (13. bölümden kalan iki madde).

## 0. Hazırlık
- [ ] Yeni `app-release.apk` kuruldu (debug APK değil).
- [ ] Koşullar ekranı her hesapta bir kez çıkıyor; kabulden sonra bir daha çıkmıyor.

## 1. Kayıt, giriş, doğrulama
- [ ] Kayıt formu: boş alan, hatalı e-posta, 8 karakterden kısa şifre alanın altında uyarı veriyor; koşullar kutusu işaretlenmeden kayıt olmuyor.
- [ ] ⭐ Kayıt → doğrulama ekranı → e-postadaki bağlantı → uygulamaya dönünce kendiliğinden devam. E-postayla kayıtta koşullar ekranı tekrar çıkmıyor.
- [ ] "Bağlantıyı tekrar gönder" 60 sn sayacı.
- [ ] Yanlış şifre: formun içinde Türkçe hata.
- [ ] Google ile giriş; hesap seçme penceresini kapatınca hata çıkmıyor.
- [ ] "Şifremi unuttum" e-postası geliyor, yeni şifreyle giriş oluyor.
- [ ] Şifre yöneticisi e-posta/şifreyi dolduruyor; klavyede "ileri" sonraki alana geçiyor.

## 2. Profil
- [ ] Ad değiştir → karşı tarafta yeni ad.
- [ ] Şifre değiştir: yanlış mevcut şifre → "Mevcut şifre yanlış."; eşleşmeyen şifre uyarısı; başarılıysa yeni şifreyle giriş.
- [ ] Bildirim anahtarları; tema (Sistem/Açık/Koyu).
- [ ] Pacta kodum: QR, kopyala, paylaş.
- [ ] ⭐ Kodu yenile → eski kodla ekleme başarısız, yeni kodla başarılı.

## 3. Kişi ekleme
- [ ] E-postayla (kayıtsız ya da doğrulanmamış e-postada açıklayıcı mesaj).
- [ ] Pacta koduyla (önce ad gösteriliyor), QR ile, WhatsApp davet linkiyle (link uygulamayı açıyor).
- [ ] Kendi kodunuzu/e-postanızı girince hata; özel defter açma.

## 4. ⭐ Kayıtlar ve onay
- [ ] A, B'ye borç yazar → B'de "onay bekliyor", A'nın bakiyesi değişmiyor.
- [ ] B onaylar → iki tarafta aynı bakiye.
- [ ] İtiraz → A düzeltir → B yeni hâlini onaylar; reddet (bakiye değişmez); geri çek.
- [ ] A "ödeme aldım" (aleyhine) → onaysız işlenir, B'ye bilgi.
- [ ] Onaylı kayda düzeltme (ters kayıt) → onaylanınca bakiye düzelir.
- [ ] "12,5" → 12,50 ₺; dolar/altın ayrı bakiye; vadeli kayıt Vadeler ve Hareketler'de; ileri tarih reddediliyor.

## 5. Hatırlatma ve bildirimler
- [ ] Hatırlat → bildirim gelir, tutar yazmaz; ikinci hatırlatmada "bir sonraki" tarihi; 21:00–09:00 arası sabaha kalır; sessize alınan kişiden bildirim gelmez.
- [ ] ⭐ Bildirime dokununca ilgili kayıt açılır; zil listesi dolar.
- [ ] ⭐ Çıkış yapıp başka hesapla girince eski hesabın bildirimleri gelmez. **İnterneti kapatıp çıkış yapın**, sonra interneti açıp başka hesapla girin: yine gelmemeli.
- [ ] Aynı hesap iki telefonda açıkken bildirim ikisine de geliyor; birinden çıkınca diğerine gelmeye devam ediyor.
- [ ] Durum çubuğundaki bildirim simgesi beyaz kare değil (yuvarlak onay işareti).

## 5b. ⭐ Engelleme
- [ ] Ortak defter menüsü → "Engelle": onay soruyor; defterde "engellediniz" notu ve "Engeli kaldır".
- [ ] Engellenen kişinin telefonunda: defterde "kayıt gönderilemiyor" notu, Kayıt ekle / Hatırlat yok; bekleyen kaydını geri çekebiliyor.
- [ ] Engelleyen kayıt eklemeye devam edebiliyor; engel kalkınca her şey eski hâline dönüyor.

## 6. Kişiler ekranı
- [ ] Favori, listeden kaldır / geri getir, süzgeçler.
- [ ] "Liste | Tablo" seçicisi; tabloda toplamlar doğru.
- [ ] Sağ üst menü → "Özeti dışa aktar (PDF / CSV)"; bir süzgeçle (ör. "Vadesi geçen") yalnızca görünenler aktarılıyor.

## 7. ⭐ Özel defteri ortak deftere taşıma
- [ ] Vadeli + vadesiz kayıtlı özel defter → "Taşı" → B. Önizleme doğru; "Açıklamaları da gönder" kapalıyken notlar gitmiyor.
- [ ] B'ye tek bildirim; B onaylayınca bakiye ortak defterde.
- [ ] Eski özel defter listede görünmüyor, toplamda iki kez sayılmıyor; ortak defterdeki "Özel defterdeki eski kayıtlar" açılıyor.

## 7b. ⭐ Uygulamasız web onayı (sunucu ve hosting kurulduktan sonra)
- [ ] Özel defterde bir kayıt → "Karşı taraftan onay iste": açıklama anahtarı, paylaşım menüsü açılıyor; mesajda tutar, link ve son geçerlilik tarihi var.
- [ ] Linki uygulaması olmayan bir telefonda / bilgisayarda aç: doğrulamadan önce yalnızca gönderenin adı görünüyor.
- [ ] E-posta yaz → gelen bağlantıya aynı cihazda dokun → kayıt açılıyor (tutar, tarih, açıklama). Başka cihazda açınca e-posta yeniden soruluyor.
- [ ] Onayla / İtiraz et (önerilen tutarla) / Reddet: sayfada makbuz; uygulamada bildirim, kayıtta durum kartı ("Karşı taraf onayladı", gizlenmiş e-posta).
- [ ] Aynı linki başka bir e-postayla açınca "başka bir adrese bağlı" diyor; "Farklı adresle doğrula" ile doğru adres denenebiliyor.
- [ ] Link oluştururken karşı tarafın e-postası yazılınca: sayfa "a***@… adresi için oluşturuldu" diyor, başka adres kabul edilmiyor; kartta "Belirttiğiniz adresle doğrulandı".
- [ ] "Onay linkini yeniden gönder" sonrası eski link "Bu link yenilendi" diyor.
- [ ] Linki doğrulayan kişi sonra aynı e-postayla uygulamaya kaydolabiliyor ("kullanımda" hatası yok).

## 8. Dışa aktarma (kişi)
- [ ] Defter menüsü → "Ekstre (PDF)": Türkçe harfler, ₺, bakiye ve kayıtlar doğru.
- [ ] "Tablo (CSV)" Excel / Google E-Tablolar'da sütunlara ayrılmış açılıyor; WhatsApp/e-postayla gönderilebiliyor.

## 9. Uygulama kilidi
- [ ] Açarken parmak izi/PIN istiyor; uygulamayı kapatıp açınca içerik görünmeden kilit geliyor.
- [ ] 1 dk'dan kısa arka plan sormuyor, uzun soruyor; PIN ile açılıyor; kilit ekranından çıkış; kapatırken de doğrulama istiyor.
- [ ] ⭐ Bir kişinin defteri açıkken kilit gelsin → "Çıkış yap": giriş ekranı açılıyor, geri tuşuyla eski defter görünmüyor.
- [ ] Kilit açıkken son uygulamalar ekranında Pacta önizlemesi boş/gizli; ekran görüntüsü alınamıyor (kilit kapalıyken alınabiliyor).
- [ ] Telefonun ekran kilidini kaldırınca Pacta kilitli kalmıyor (kilit kendiliğinden kapanıyor).

## 10. Yeni kullanıcı
- [ ] Kişisi olmayan hesapta ana sayfada "Başlarken" 3 adımı ve düğmeleri.

## 11. ⭐ Hesap silme (yalnızca test hesabıyla — geri alınamaz)
- [ ] Profil > Hesabı sil yeniden giriş istiyor; silince giriş ekranı.
- [ ] Karşı tarafta "Silinmiş kullanıcı", defter kapalı, yeni kayıt yok, bir bildirim.
- [ ] Silinen hesapla giriş yapılamıyor; doğrulama ekranındaki "Hesabı sil" çalışıyor.

## 12. Genel
- [ ] Tüm ekranlar koyu temada okunaklı.
- [ ] İnternetsiz açılış takılmıyor.
- [ ] Telefonda büyük yazı boyutunda taşan/kesilen metin yok.

## 13. 24-25 Kasım'da eklenenler
[x] olanlar 24 Kasım'da telefonda (adb ile) denendi; kalanlar senin.
- [x] Onaylı borcun detayında "Bu borç için ödeme aldım / Bu borca ödeme yap": tür ve birim sabit, tutar açık kalan kısımla hazır; kısmi ödemeden sonra kalan doğru öneriliyor, vade güncelleniyor.
- [x] Defter sayfasında arama (üstteki büyüteç): tutar, açıklama, durum; geri tuşu önce aramayı kapatıyor.
- [x] Uçak modunda ana ekranda "Çevrimdışısınız" şeridi birkaç saniyede çıkıyor, bağlantı gelince kalkıyor.
- [x] Ekstre / Tablo dışa aktarırken dönem soruluyor; dosya adında dönem var.
- [ ] Dönemli PDF'in görünümü: "Dönem özeti" tablosu, devreden bakiye satırları, Türkçe harfler.
- [x] Bildirimi yana kaydırınca siliniyor, "Geri al" çalışıyor.
- [ ] Bildirimler > "Tümünü sil": onay soruyor, liste boşalıyor.
- [x] Kayıt eklerken klavye açıkken gönder düğmesi klavyenin üstünde.
- [x] Uygulama açıkken gelen bildirime dokununca doğru kayıt açılıyor.
- [ ] Profil > Verilerimi indir: açıklama, ilerleme, paylaşılan JSON dosyası (gece eklendi, yeni APK gerekir).
- [ ] Profil > Görünüm satırı büyük yazıda taşmıyor, seçici alta iniyor (gece eklendi).
- [ ] Hatırlatma gönderirken bağlantı kopup tekrar basınca "yakın zamanda gönderdiniz" hatası yerine "gönderildi" (gece eklendi; sunucu kurulumundan sonra).
- [ ] (Yalnız `oneri-toplu-onay` dalı alınırsa) Hareketler > "Toplu onayla": başta hiçbiri seçili değil, etki birim birim yazıyor, onaylananlar listeden düşüyor.

## Beklenen, hata sayılmaz
- Gizlilik / Koşullar bağlantıları şimdilik "Sayfa bulunamadı" açar (yasal sayfalar hukukçu onayından sonra yayınlanacak).
- https://pacta-76686.web.app ana adresi artık yalnızca kısa bir tanıtım sayfası (web uygulaması yayında değil).
- iPhone test edilmiyor.
