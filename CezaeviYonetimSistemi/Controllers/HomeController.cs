using System.Diagnostics;
using CezaeviYonetimSistemi.Data;
using CezaeviYonetimSistemi.Models;
using CezaeviYonetimSistemi.ViewModels;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace CezaeviYonetimSistemi.Controllers;

public class HomeController : Controller
{
    private readonly CezaeviDbContext _context;

    public HomeController(CezaeviDbContext context)
    {
        _context = context;
    }

    public async Task<IActionResult> Index()
    {
        var model = new DashboardViewModel
        {
            Bloklar = await _context.Bloklar.AsNoTracking().OrderBy(x => x.BlokNo).ToListAsync(),
            Koguslar = await _context.Koguslar.AsNoTracking().Include(x => x.Mahkumlar).OrderBy(x => x.KogusNo).ToListAsync(),
            Mahkumlar = await _context.Mahkumlar.AsNoTracking()
                .Include(x => x.Kogus)
                .Include(x => x.SucKayitlari)
                .OrderBy(x => x.MahkumTc)
                .ToListAsync(),
            SucKayitlari = await _context.SucKayitlari.AsNoTracking()
                .Include(x => x.Mahkum)
                .OrderBy(x => x.DosyaNo)
                .ToListAsync(),
            Memurlar = await _context.Memurlar.AsNoTracking()
                .Include(x => x.Bloklar)
                .Include(x => x.Vardiyalar)
                .OrderBy(x => x.SicilNo)
                .ToListAsync(),
            MemurVardiyalari = await _context.MemurVardiyalari.AsNoTracking().ToListAsync(),
            MemurBloklari = await _context.MemurBloklari.AsNoTracking().ToListAsync(),
            Ziyaretciler = await _context.Ziyaretciler.AsNoTracking()
                .Include(x => x.Telefonlar)
                .OrderBy(x => x.ZiyaretciTc)
                .ToListAsync(),
            ZiyaretciTelefonlari = await _context.ZiyaretciTelefonlari.AsNoTracking().ToListAsync(),
            Ziyaretler = await _context.Ziyaretler.AsNoTracking()
                .Include(x => x.Mahkum)
                .Include(x => x.Ziyaretci)
                .Include(x => x.Memur)
                .OrderByDescending(x => x.GorusTarihi)
                .ToListAsync()
        };

        return View(model);
    }

    [ResponseCache(Duration = 0, Location = ResponseCacheLocation.None, NoStore = true)]
    public IActionResult Error()
    {
        return View(new ErrorViewModel { RequestId = Activity.Current?.Id ?? HttpContext.TraceIdentifier });
    }
}

