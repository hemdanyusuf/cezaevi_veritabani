using CezaeviYonetimSistemi.Data;
using CezaeviYonetimSistemi.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace CezaeviYonetimSistemi.Controllers;

public class MemurController : Controller
{
    private readonly CezaeviDbContext _context;

    public MemurController(CezaeviDbContext context)
    {
        _context = context;
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Create(string memurAd, string memurSoyad, string unvan, string blokNo)
    {
        var sicilNo = await _context.Memurlar.MaxAsync(x => (int?)x.SicilNo) + 1 ?? 1001;
        _context.Memurlar.Add(new Memur
        {
            SicilNo = sicilNo,
            MemurAd = memurAd,
            MemurSoyad = memurSoyad,
            Unvan = unvan
        });
        _context.MemurBloklari.Add(new MemurBlok { SicilNo = sicilNo, BlokNo = blokNo });
        _context.MemurVardiyalari.Add(new MemurVardiya { SicilNo = sicilNo, VardiyaGunu = "Pazartesi", VardiyaTipi = "Gunduz" });

        await _context.SaveChangesAsync();
        return RedirectToAction("Index", "Home", new { section = "personel" });
    }
}

