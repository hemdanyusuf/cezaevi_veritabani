using Microsoft.EntityFrameworkCore;

namespace CezaeviYonetimSistemi.Data;

public static class KullaniciSeeder
{
    public static async Task EnsureKullaniciTableAsync(this WebApplication app)
    {
        using var scope = app.Services.CreateScope();
        var context = scope.ServiceProvider.GetRequiredService<CezaeviDbContext>();

        await context.Database.ExecuteSqlRawAsync("""
            IF OBJECT_ID(N'dbo.KULLANICI', N'U') IS NULL
            BEGIN
                CREATE TABLE dbo.KULLANICI (
                    kullanici_id INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_kullanici PRIMARY KEY,
                    kullanici_adi VARCHAR(50) NOT NULL,
                    sifre VARCHAR(100) NOT NULL,
                    kayit_tarihi DATETIME2 NOT NULL CONSTRAINT df_kullanici_kayit_tarihi DEFAULT (SYSDATETIME()),
                    CONSTRAINT uq_kullanici_adi UNIQUE (kullanici_adi)
                );
            END

            IF NOT EXISTS (SELECT 1 FROM dbo.KULLANICI WHERE kullanici_adi = 'admin')
            BEGIN
                INSERT INTO dbo.KULLANICI (kullanici_adi, sifre)
                VALUES ('admin', '12345');
            END
            """);
    }
}
