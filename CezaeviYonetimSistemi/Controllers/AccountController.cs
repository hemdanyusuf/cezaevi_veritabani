using System.Security.Claims;
using CezaeviYonetimSistemi.Data;
using CezaeviYonetimSistemi.Models;
using CezaeviYonetimSistemi.ViewModels;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace CezaeviYonetimSistemi.Controllers;

public class AccountController : Controller
{
    private readonly CezaeviDbContext _context;
    private readonly IPasswordHasher<Kullanici> _passwordHasher;

    public AccountController(CezaeviDbContext context, IPasswordHasher<Kullanici> passwordHasher)
    {
        _context = context;
        _passwordHasher = passwordHasher;
    }

    [HttpGet]
    [AllowAnonymous]
    public IActionResult Giris(string? returnUrl = null)
    {
        if (User.Identity?.IsAuthenticated == true)
        {
            return RedirectToLocal(returnUrl);
        }

        ViewData["ReturnUrl"] = returnUrl;
        return View(new GirisViewModel());
    }

    [HttpPost]
    [AllowAnonymous]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Giris(GirisViewModel model, string? returnUrl = null)
    {
        ViewData["ReturnUrl"] = returnUrl;

        if (!ModelState.IsValid)
        {
            return View(model);
        }

        var kullaniciAdi = model.KullaniciAdi.Trim();
        var kullanici = await _context.Kullanicilar
            .FirstOrDefaultAsync(x => x.KullaniciAdi == kullaniciAdi);

        if (kullanici is null ||
            _passwordHasher.VerifyHashedPassword(kullanici, kullanici.SifreHash, model.Sifre) == PasswordVerificationResult.Failed)
        {
            ModelState.AddModelError(string.Empty, "Kullanıcı adı veya şifre hatalı.");
            return View(model);
        }

        await SignInAsync(kullanici);
        return RedirectToLocal(returnUrl);
    }

    [HttpGet]
    [AllowAnonymous]
    public IActionResult Kayit()
    {
        if (User.Identity?.IsAuthenticated == true)
        {
            return RedirectToAction("Index", "Home");
        }

        return View(new KayitViewModel());
    }

    [HttpPost]
    [AllowAnonymous]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Kayit(KayitViewModel model)
    {
        if (!ModelState.IsValid)
        {
            return View(model);
        }

        var kullaniciAdi = model.KullaniciAdi.Trim();
        var exists = await _context.Kullanicilar.AnyAsync(x => x.KullaniciAdi == kullaniciAdi);

        if (exists)
        {
            ModelState.AddModelError(nameof(model.KullaniciAdi), "Bu kullanıcı adı zaten kayıtlı.");
            return View(model);
        }

        var kullanici = new Kullanici
        {
            KullaniciAdi = kullaniciAdi,
            KayitTarihi = DateTime.Now
        };
        kullanici.SifreHash = _passwordHasher.HashPassword(kullanici, model.Sifre);

        _context.Kullanicilar.Add(kullanici);
        await _context.SaveChangesAsync();
        await SignInAsync(kullanici);

        return RedirectToAction("Index", "Home");
    }

    [Authorize]
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Cikis()
    {
        await HttpContext.SignOutAsync(CookieAuthenticationDefaults.AuthenticationScheme);
        return RedirectToAction(nameof(Giris));
    }

    private async Task SignInAsync(Kullanici kullanici)
    {
        var claims = new List<Claim>
        {
            new(ClaimTypes.NameIdentifier, kullanici.KullaniciId.ToString()),
            new(ClaimTypes.Name, kullanici.KullaniciAdi)
        };

        var identity = new ClaimsIdentity(claims, CookieAuthenticationDefaults.AuthenticationScheme);
        var principal = new ClaimsPrincipal(identity);

        await HttpContext.SignInAsync(CookieAuthenticationDefaults.AuthenticationScheme, principal);
    }

    private IActionResult RedirectToLocal(string? returnUrl)
    {
        if (!string.IsNullOrWhiteSpace(returnUrl) && Url.IsLocalUrl(returnUrl))
        {
            return Redirect(returnUrl);
        }

        return RedirectToAction("Index", "Home");
    }
}
