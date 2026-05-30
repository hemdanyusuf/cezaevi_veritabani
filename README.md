# Cezaevi Yönetim Sistemi

ASP.NET Core MVC ve Entity Framework Core ile hazırlanmış cezaevi yönetim paneli.

## Klasörler

- `CezaeviYonetimSistemi/`: MVC uygulaması, EF Core modelleri, controller'lar ve Razor view'lar.
- `Database/`: SQL Server için veritabanı kurulum scriptleri.

## Çalıştırma

1. SQL Server Management Studio'da `Database/01_Create_CezaeviDB.sql` scriptini çalıştır.
2. .NET 8 SDK kurulu makinede:

```powershell
cd CezaeviYonetimSistemi
dotnet restore
dotnet run
```

Uygulama `appsettings.json` içindeki `CezaeviDb` connection string'i ile SQL Server'a bağlanır.
