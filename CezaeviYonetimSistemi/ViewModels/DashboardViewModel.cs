using CezaeviYonetimSistemi.Models;

namespace CezaeviYonetimSistemi.ViewModels;

public class DashboardViewModel
{
    public IReadOnlyList<Blok> Bloklar { get; set; } = [];
    public IReadOnlyList<Kogus> Koguslar { get; set; } = [];
    public IReadOnlyList<Mahkum> Mahkumlar { get; set; } = [];
    public IReadOnlyList<SucKaydi> SucKayitlari { get; set; } = [];
    public IReadOnlyList<Memur> Memurlar { get; set; } = [];
    public IReadOnlyList<MemurVardiya> MemurVardiyalari { get; set; } = [];
    public IReadOnlyList<MemurBlok> MemurBloklari { get; set; } = [];
    public IReadOnlyList<Ziyaretci> Ziyaretciler { get; set; } = [];
    public IReadOnlyList<ZiyaretciTel> ZiyaretciTelefonlari { get; set; } = [];
    public IReadOnlyList<Ziyaret> Ziyaretler { get; set; } = [];

    public int ToplamKapasite => Koguslar.Sum(x => x.KogusKapasite);
    public int DoluYatak => Mahkumlar.Count(x => !string.IsNullOrWhiteSpace(x.KogusNo));
    public int ToplamSatir => Bloklar.Count + Koguslar.Count + Mahkumlar.Count + SucKayitlari.Count +
                              Memurlar.Count + MemurVardiyalari.Count + MemurBloklari.Count +
                              Ziyaretciler.Count + ZiyaretciTelefonlari.Count + Ziyaretler.Count;
    public int BekleyenZiyaret => Ziyaretler.Count(x => x.Durum == ZiyaretDurumlari.Beklemede);
    public int TahliyeGecmis => Mahkumlar.Count(x => x.CikisTarihi.HasValue && x.CikisTarihi.Value.Date < DateTime.Today);
    public int BlokSorumlusuSayisi => MemurBloklari.Select(x => x.SicilNo).Distinct().Count();
}

