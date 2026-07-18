namespace CezaeviYonetimSistemi.Models;

public static class ZiyaretDurumlari
{
    public const string Beklemede = "Beklemede";
    public const string Onaylandi = "Onaylandi";
    public const string Reddedildi = "Reddedildi";

    public static bool IslemYapilabilir(string durum) =>
        durum is Onaylandi or Reddedildi;
}
