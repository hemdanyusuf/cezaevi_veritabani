using CezaeviYonetimSistemi.Models;
using Microsoft.EntityFrameworkCore;

namespace CezaeviYonetimSistemi.Data;

public class CezaeviDbContext : DbContext
{
    public CezaeviDbContext(DbContextOptions<CezaeviDbContext> options) : base(options)
    {
    }

    public DbSet<Blok> Bloklar => Set<Blok>();
    public DbSet<Kogus> Koguslar => Set<Kogus>();
    public DbSet<Mahkum> Mahkumlar => Set<Mahkum>();
    public DbSet<SucKaydi> SucKayitlari => Set<SucKaydi>();
    public DbSet<Memur> Memurlar => Set<Memur>();
    public DbSet<MemurVardiya> MemurVardiyalari => Set<MemurVardiya>();
    public DbSet<MemurBlok> MemurBloklari => Set<MemurBlok>();
    public DbSet<Ziyaretci> Ziyaretciler => Set<Ziyaretci>();
    public DbSet<ZiyaretciTel> ZiyaretciTelefonlari => Set<ZiyaretciTel>();
    public DbSet<Ziyaret> Ziyaretler => Set<Ziyaret>();
    public DbSet<Kullanici> Kullanicilar => Set<Kullanici>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Kullanici>()
            .HasIndex(x => x.KullaniciAdi)
            .IsUnique();

        modelBuilder.Entity<MemurVardiya>()
            .HasKey(x => new { x.SicilNo, x.VardiyaGunu });

        modelBuilder.Entity<MemurBlok>()
            .HasKey(x => new { x.SicilNo, x.BlokNo });

        modelBuilder.Entity<ZiyaretciTel>()
            .HasKey(x => new { x.ZiyaretciTc, x.TelNo });

        modelBuilder.Entity<Ziyaret>()
            .HasKey(x => new { x.MahkumTc, x.ZiyaretciTc, x.GorusTarihi });

        modelBuilder.Entity<Kogus>()
            .HasOne(x => x.Blok)
            .WithMany(x => x.Koguslar)
            .HasForeignKey(x => x.BlokNo)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<Mahkum>()
            .HasOne(x => x.Kogus)
            .WithMany(x => x.Mahkumlar)
            .HasForeignKey(x => x.KogusNo)
            .OnDelete(DeleteBehavior.SetNull);

        modelBuilder.Entity<SucKaydi>()
            .HasOne(x => x.Mahkum)
            .WithMany(x => x.SucKayitlari)
            .HasForeignKey(x => x.MahkumTc)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<MemurVardiya>()
            .HasOne(x => x.Memur)
            .WithMany(x => x.Vardiyalar)
            .HasForeignKey(x => x.SicilNo)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<MemurBlok>()
            .HasOne(x => x.Memur)
            .WithMany(x => x.Bloklar)
            .HasForeignKey(x => x.SicilNo)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<MemurBlok>()
            .HasOne(x => x.Blok)
            .WithMany(x => x.MemurBloklari)
            .HasForeignKey(x => x.BlokNo)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<ZiyaretciTel>()
            .HasOne(x => x.Ziyaretci)
            .WithMany(x => x.Telefonlar)
            .HasForeignKey(x => x.ZiyaretciTc)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<Ziyaret>()
            .HasOne(x => x.Mahkum)
            .WithMany(x => x.Ziyaretler)
            .HasForeignKey(x => x.MahkumTc)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<Ziyaret>()
            .HasOne(x => x.Ziyaretci)
            .WithMany(x => x.Ziyaretler)
            .HasForeignKey(x => x.ZiyaretciTc)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<Ziyaret>()
            .HasOne(x => x.Memur)
            .WithMany(x => x.Ziyaretler)
            .HasForeignKey(x => x.SicilNo)
            .OnDelete(DeleteBehavior.SetNull);
    }
}

