using CezaeviYonetimSistemi.Data;
using CezaeviYonetimSistemi.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace CezaeviYonetimSistemi.Controllers;

public class MahkumController : Controller
{
    private readonly CezaeviDbContext _context;

    public MahkumController(CezaeviDbContext context)
    {
        _context = context;
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Create(string mahkumTc, string mahkumAd, string mahkumSoyad, DateTime? dogumTarihi, string kogusNo, DateTime? cikisTarihi, string sucTuru, int cezaSuresi)
    {
        var mahkum = new Mahkum
        {
            MahkumTc = mahkumTc,
            MahkumAd = mahkumAd,
            MahkumSoyad = mahkumSoyad,
            DogumTarihi = dogumTarihi,
            KogusNo = kogusNo,
            GirisTarihi = DateTime.Today,
            CikisTarihi = cikisTarihi
        };

        var sonrakiDosyaNo = await _context.SucKayitlari.MaxAsync(x => (int?)x.DosyaNo) + 1 ?? 1001;
        var suc = new SucKaydi
        {
            DosyaNo = sonrakiDosyaNo,
            SucTuru = sucTuru,
            CezaSuresi = cezaSuresi,
            MahkumTc = mahkumTc
        };

        _context.Mahkumlar.Add(mahkum);
        _context.SucKayitlari.Add(suc);
        await _context.SaveChangesAsync();

        return RedirectToAction("Index", "Home", new { section = "mahkumlar" });
    }
}

