# Cezaevi Yönetim Sistemi

[![.NET](https://img.shields.io/badge/.NET-8.0-512BD4?logo=dotnet)](https://dotnet.microsoft.com/)
[![SQL Server](https://img.shields.io/badge/SQL%20Server-EF%20Core-CC2927?logo=microsoftsqlserver)](https://learn.microsoft.com/ef/core/)
[![CI](https://github.com/hemdanyusuf/cezaevi_veritabani/actions/workflows/dotnet-ci.yml/badge.svg)](https://github.com/hemdanyusuf/cezaevi_veritabani/actions/workflows/dotnet-ci.yml)

ASP.NET Core MVC, Entity Framework Core ve SQL Server ile geliştirilmiş cezaevi operasyon ve veri yönetimi uygulaması.

> **English summary:** A prison operations dashboard built with ASP.NET Core MVC, EF Core and SQL Server. It demonstrates relational data modelling, cookie authentication, secure password hashing and a visit approval workflow.

## Ekran görüntüleri

| Güvenli giriş | Yeni kullanıcı kaydı |
| --- | --- |
| ![SENTINEL giriş ekranı](docs/screenshots/login.png) | ![SENTINEL kayıt ekranı](docs/screenshots/register.png) |

## Öne çıkan özellikler

- Blok ve koğuş kapasite takibi
- Mahkum ve suç dosyası yönetimi
- Personel, vardiya ve blok görevlendirmeleri
- Ziyaretçi ve telefon bilgilerinin ilişkisel yönetimi
- Ziyaret oluşturma, onaylama ve reddetme iş akışı
- SQL Server verilerinden oluşturulan operasyon özeti
- Cookie tabanlı kimlik doğrulama
- ASP.NET Core `PasswordHasher` ile güvenli parola saklama
- CSRF koruması ve temel HTTP güvenlik başlıkları
- GitHub Actions üzerinde otomatik restore ve build kontrolü

## Teknoloji yığını

| Katman | Teknoloji |
| --- | --- |
| Web | ASP.NET Core MVC / Razor Views (.NET 8) |
| Veri erişimi | Entity Framework Core 8 |
| Veritabanı | Microsoft SQL Server |
| Kimlik doğrulama | ASP.NET Core Cookie Authentication |
| Arayüz | HTML, CSS, Razor |
| CI | GitHub Actions |

## Proje yapısı

```text
.
├── CezaeviYonetimSistemi/
│   ├── Controllers/       # HTTP istekleri ve iş akışları
│   ├── Data/              # EF Core DbContext ve kullanıcı veri geçişi
│   ├── Models/            # Veritabanı varlıkları ve ilişkiler
│   ├── ViewModels/        # Ekrana özel veri modelleri
│   ├── Views/             # Razor arayüzleri
│   └── wwwroot/           # CSS ve statik dosyalar
├── Database/
│   ├── 01_Create_CezaeviDB.sql
│   └── 02_Create_SQLAgentJob_Optional.sql
└── .github/workflows/     # CI yapılandırması
```

## Yerel kurulum

Gereksinimler:

- .NET 8 SDK
- SQL Server veya SQL Server Express
- İsteğe bağlı: SQL Server Management Studio

1. Depoyu klonlayın:

   ```powershell
   git clone https://github.com/hemdanyusuf/cezaevi_veritabani.git
   cd cezaevi_veritabani
   ```

2. `Database/01_Create_CezaeviDB.sql` dosyasını SQL Server üzerinde çalıştırın. Script şemayı ve yalnızca örnek amaçlı sentetik verileri oluşturur.

3. Gerekirse bağlantı bilgisini ortam değişkeniyle değiştirin:

   ```powershell
   $env:ConnectionStrings__CezaeviDb='Server=localhost;Database=CezaeviDB;Trusted_Connection=True;TrustServerCertificate=True;'
   ```

4. Uygulamayı başlatın:

   ```powershell
   dotnet restore CezaeviYonetimSistemi/CezaeviYonetimSistemi.csproj
   dotnet run --project CezaeviYonetimSistemi/CezaeviYonetimSistemi.csproj
   ```

5. İlk hesabı `/Account/Kayit` sayfasından oluşturun. Depoda varsayılan kullanıcı adı veya parola bulunmaz.

## Veritabanı modeli

Uygulama 11 ilişkili tablo kullanır: `KULLANICI`, `BLOK`, `KOGUS`, `MAHKUM`, `SUC_KAYDI`, `MEMUR`, `MEMUR_VARDIYA`, `MEMUR_BLOK`, `ZIYARETCI`, `ZIYARETCI_TEL` ve `ZIYARET`.

SQL dosyasındaki adlar, kimlik numaraları ve diğer kayıtlar tamamen sentetiktir; gerçek kişilere ait veri içermez.

## Güvenlik notları

- Parolalar düz metin olarak saklanmaz. Eski geliştirme veritabanındaki düz metin kayıtlar uygulama ilk açıldığında tek yönlü parola özetlerine dönüştürülür.
- Form işlemleri antiforgery token ile korunur.
- Oturum çerezi `HttpOnly` ve `SameSite=Strict` olarak ayarlanmıştır.
- Bağlantı parolaları repoya eklenmemelidir; üretim ortamında secret manager veya ortam değişkeni kullanılmalıdır.

## Geliştirme yol haritası

- Rol bazlı yetkilendirme (`Müdür`, `Başgardiyan`, `Gardiyan`, `Katip`)
- Controller ve servis katmanı için otomatik testler
- Sayfalama, filtreleme ve doğrulama geliştirmeleri
- Docker ile tekrarlanabilir geliştirme ortamı
- Audit log ve işlem geçmişi

## Proje geçmişi

Bu çalışma, ekip olarak oluşturulan ilişkisel SQL veri modeli üzerine geliştirilen ASP.NET Core MVC uygulamasıdır. Git geçmişi veri modeli ve ilk prototipteki ekip katkılarını korur; MVC arayüzü, kimlik doğrulama ve portföy iyileştirmeleri bu repoda sürdürülmektedir.
