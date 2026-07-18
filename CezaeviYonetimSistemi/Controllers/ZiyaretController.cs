using CezaeviYonetimSistemi.Data;
using CezaeviYonetimSistemi.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace CezaeviYonetimSistemi.Controllers;

public class ZiyaretController : Controller
{
    private readonly CezaeviDbContext _context;

    public ZiyaretController(CezaeviDbContext context)
    {
        _context = context;
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Create(string mahkumTc, string ziyaretciTc, int sicilNo, DateTime gorusTarihi, string yakinlikDerecesi)
    {
        _context.Ziyaretler.Add(new Ziyaret
        {
            MahkumTc = mahkumTc,
            ZiyaretciTc = ziyaretciTc,
            SicilNo = sicilNo,
            GorusTarihi = gorusTarihi,
            YakinlikDerecesi = yakinlikDerecesi,
            Durum = ZiyaretDurumlari.Beklemede
        });

        await _context.SaveChangesAsync();
        return RedirectToAction("Index", "Home", new { section = "ziyaretler" });
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> DurumGuncelle(
        string mahkumTc,
        string ziyaretciTc,
        DateTime gorusTarihi,
        string durum)
    {
        if (!ZiyaretDurumlari.IslemYapilabilir(durum))
        {
            return BadRequest("Geçersiz ziyaret durumu.");
        }

        var ziyaret = await _context.Ziyaretler.SingleOrDefaultAsync(x =>
            x.MahkumTc == mahkumTc &&
            x.ZiyaretciTc == ziyaretciTc &&
            x.GorusTarihi == gorusTarihi.Date);

        if (ziyaret is null)
        {
            return NotFound();
        }

        ziyaret.Durum = durum;
        await _context.SaveChangesAsync();

        TempData["Bildirim"] = durum == ZiyaretDurumlari.Onaylandi
            ? "Ziyaret onaylandı."
            : "Ziyaret reddedildi.";

        return RedirectToAction("Index", "Home", new { section = "ziyaretler" });
    }
}

