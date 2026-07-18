using System.ComponentModel.DataAnnotations.Schema;

namespace CezaeviYonetimSistemi.Models;

[Table("ZIYARET")]
public class Ziyaret
{
    [Column("mahkum_tc")]
    public string MahkumTc { get; set; } = string.Empty;

    [Column("ziyaretci_tc")]
    public string ZiyaretciTc { get; set; } = string.Empty;

    [Column("sicil_no")]
    public int? SicilNo { get; set; }

    [Column("gorus_tarihi", TypeName = "date")]
    public DateTime GorusTarihi { get; set; } = DateTime.Today;

    [Column("yakinlik_derecesi")]
    public string? YakinlikDerecesi { get; set; }

    [Column("durum")]
    public string Durum { get; set; } = ZiyaretDurumlari.Onaylandi;

    public Mahkum? Mahkum { get; set; }
    public Ziyaretci? Ziyaretci { get; set; }
    public Memur? Memur { get; set; }
}

