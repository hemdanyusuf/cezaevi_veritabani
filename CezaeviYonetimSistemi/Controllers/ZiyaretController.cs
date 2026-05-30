using CezaeviYonetimSistemi.Data;
using CezaeviYonetimSistemi.Models;
using Microsoft.AspNetCore.Mvc;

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
            Durum = "Beklemede"
        });

        await _context.SaveChangesAsync();
        return RedirectToAction("Index", "Home", new { section = "ziyaretler" });
    }
}

