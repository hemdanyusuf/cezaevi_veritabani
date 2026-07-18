using CezaeviYonetimSistemi.Models;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;

namespace CezaeviYonetimSistemi.Data;

public static class KullaniciSeeder
{
    public static async Task EnsureKullaniciTableAsync(this WebApplication app)
    {
        using var scope = app.Services.CreateScope();
        var context = scope.ServiceProvider.GetRequiredService<CezaeviDbContext>();
        var passwordHasher = scope.ServiceProvider.GetRequiredService<IPasswordHasher<Kullanici>>();

        await context.Database.ExecuteSqlRawAsync("""
            IF OBJECT_ID(N'dbo.KULLANICI', N'U') IS NULL
            BEGIN
                CREATE TABLE dbo.KULLANICI (
                    kullanici_id INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_kullanici PRIMARY KEY,
                    kullanici_adi VARCHAR(50) NOT NULL,
                    sifre VARCHAR(500) NOT NULL,
                    kayit_tarihi DATETIME2 NOT NULL CONSTRAINT df_kullanici_kayit_tarihi DEFAULT (SYSDATETIME()),
                    CONSTRAINT uq_kullanici_adi UNIQUE (kullanici_adi)
                );
            END
            ELSE IF COL_LENGTH('dbo.KULLANICI', 'sifre') < 500
            BEGIN
                ALTER TABLE dbo.KULLANICI ALTER COLUMN sifre VARCHAR(500) NOT NULL;
            END
            """);

        var eskiParolaliKullanicilar = await context.Kullanicilar
            .Where(x => !x.SifreHash.StartsWith("AQAAAA"))
            .ToListAsync();

        foreach (var kullanici in eskiParolaliKullanicilar)
        {
            kullanici.SifreHash = passwordHasher.HashPassword(kullanici, kullanici.SifreHash);
        }

        if (eskiParolaliKullanicilar.Count > 0)
        {
            await context.SaveChangesAsync();
        }
    }
}
