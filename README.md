# Elasoft E-İmza — Pardus / Debian paketi

Elasoft EBYS e-imza aracını ve TÜBİTAK e-imza (JNLP) uygulamasını Pardus'ta (ve Debian tabanlı dağıtımlarda) tek paketle kurup çalıştırmak için resmi olmayan bir `.deb` paketi.

> ⚠️ **Sorumluluk beyanı:** Kişisel deneyimle hazırlanmıştır, **resmi değildir**. Elasoft, Kamu SM, TÜBİTAK, herhangi bir üniversite veya Pardus ile bağlantısı yoktur. Olduğu gibi sunulur, garanti verilmez; kullanım sorumluluğu kullanıcıya aittir. Kurmadan önce betiği okuyun. PIN'inizi kimseyle paylaşmayın.

## Ne yapar?

- **Bağımlılıkları kurar:** Java, kart okuyucu servisi (`pcscd`, `libccid`, ACS okuyucular için `libacsccid1`) ve Pardus'ta AKİS kart sürücüsü `akia`.
- **Elasoft'u içermez.** İlk açılışta kurumunuzun EBYS sunucusundaki `eimza/check.json` dosyasından en son **resmi Linux sürümünü** bulur, indirir ve **sha256 ile doğrular**. Elasoft kullanıcının kendi klasörüne kurulur (`~/.local/share/elasoft-eimza`).
- **Güncellemeleri kendisi yapar.** Her açılışta yeni sürüm var mı diye bakar, varsa indirip doğrulayarak kurar. İnternet yoksa kurulu sürümle açılır.
- **"Alınan imza zaman damgası geçersiz" hatasını giderir.** Kamu SM zaman damgası sunucusu 2026'dan beri yeni **Kök Sertifika Sürüm 7**'ye bağlı. Bu sertifika Elasoft'un Linux paketinde yok, paket onu ekler.
- Menüye **Elasoft E-İmza** kısayolunu koyar ve aynı anda ikinci kopyanın açılmasını engeller.
- **TÜBİTAK e-imza'yı da çalıştırır.** `e-imza.tubitak.gov.tr` adresinden inen `.jnlp` dosyası çift tıklayınca açılır. Java Web Start aracı (IcedTea-Web, `icedtea-netx`) kurulu değilse kurulur, kuruluysa olduğu gibi kullanılır. `javaws`, AKİS kartın imza atabilmesi için gereken Java izniyle (`--add-exports …pkcs11.wrapper`) başlatılır. Paket kaldırılınca `javaws` eski hâline döner.

## Kurulum

[Releases](https://github.com/proffatih/elasoft-eimza-pardus/releases) sayfasından son `.deb` dosyasını indirin ve çift tıklayarak kurun. Ya da terminalden:

```bash
sudo apt install ./elasoft-eimza_*_all.deb
```

Ardından menüden **Elasoft E-İmza**'yı açın. İlk açılışta yaklaşık 32 MB indirilir. Program açıkken EBYS'de **İmzala**'ya basın.

### Başka bir kurum

Paket varsayılan olarak `ebys.erdogan.edu.tr` adresini kullanır. Elasoft EBYS kullanan başka bir kurumdaysanız adresi değiştirin:

```bash
# tüm kullanıcılar için
sudo nano /etc/elasoft-eimza.conf          # EBYS_HOST=ebys.kurumunuz.edu.tr
# yalnız kendiniz için
echo 'EBYS_HOST=ebys.kurumunuz.edu.tr' > ~/.config/elasoft-eimza.conf
```

Kurumunuzun sunucusunda `https://<adres>/eimza/check.json` dosyası açılıyorsa paket çalışır.

## Komutlar

| Komut | İşlevi |
|---|---|
| `elasoft-eimza` | Gerekirse kurar ya da günceller, sonra başlatır |
| `elasoft-eimza --guncelle` | Yalnızca kurar ya da günceller |
| `elasoft-eimza --surum` | Kurulu sürümü gösterir |

## Denenen donanım

Pardus 25 (Debian 13), OpenJDK 21, AKİS kart ve ACS ACR38U okuyucu, Elasoft 2.0.0.5.

## Kaldırma

```bash
sudo apt remove elasoft-eimza
rm -rf ~/.local/share/elasoft-eimza     # indirilen Elasoft dosyaları
```

## Paketi kendiniz derlemek

```bash
./derle.sh      # elasoft-eimza_<sürüm>_all.deb
```

`v*` etiketi gönderildiğinde GitHub Actions paketi derleyip Releases'e ekler.

## Lisans

Bu depodaki betikler MIT lisanslıdır. Elasoft E-İmza Elasoft'a aittir ve bu depoda bulunmaz. `kokshs.v7.crt` dosyası, TÜBİTAK BİLGEM Kamu SM'nin kamuya açık kök sertifikasıdır. Kaynağı: `depo.kamusm.gov.tr/depo/SertifikaDeposu.xml`, SHA-256 parmak izi `23:04:4F:85:98:44:C2:3A:2D:08:2E:51:86:27:FE:8D:69:F5:B2:1A:7F:7A:F3:0C:E2:04:43:4C:40:55:38:7D`.
