using CezaeviYonetimSistemi.Data;
using CezaeviYonetimSistemi.Models;
using Microsoft.AspNetCore.Mvc;

namespace CezaeviYonetimSistemi.Controllers;

public class ZiyaretciController : Controller
{
    private readonly CezaeviDbContext _context;

    public ZiyaretciController(CezaeviDbContext context)
    {
        _context = context;
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Create(string ziyaretciTc, string ad, string soyad, string telNo)
    {
        _context.Ziyaretciler.Add(new Ziyaretci
        {
            ZiyaretciTc = ziyaretciTc,
            Ad = ad,
            Soyad = soyad
        });
        _context.ZiyaretciTelefonlari.Add(new ZiyaretciTel
        {
            ZiyaretciTc = ziyaretciTc,
            TelNo = telNo
        });

        await _context.SaveChangesAsync();
        return RedirectToAction("Index", "Home", new { section = "ziyaretciler" });
    }
}

