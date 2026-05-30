using CezaeviYonetimSistemi.Data;
using CezaeviYonetimSistemi.Models;
using Microsoft.AspNetCore.Mvc;

namespace CezaeviYonetimSistemi.Controllers;

public class KogusController : Controller
{
    private readonly CezaeviDbContext _context;

    public KogusController(CezaeviDbContext context)
    {
        _context = context;
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Create(string kogusNo, int kogusKapasite, string gorusGunu, string blokNo)
    {
        _context.Koguslar.Add(new Kogus
        {
            KogusNo = kogusNo.ToUpperInvariant(),
            KogusKapasite = kogusKapasite,
            GorusGunu = gorusGunu,
            BlokNo = blokNo
        });

        await _context.SaveChangesAsync();
        return RedirectToAction("Index", "Home", new { section = "bloklar" });
    }
}

