using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace CezaeviYonetimSistemi.Models;

[Table("MEMUR")]
public class Memur
{
    [Key]
    [Column("sicil_no")]
    public int SicilNo { get; set; }

    [Column("memur_ad")]
    [StringLength(50)]
    public string MemurAd { get; set; } = string.Empty;

    [Column("memur_soyad")]
    [StringLength(50)]
    public string MemurSoyad { get; set; } = string.Empty;

    [Column("unvan")]
    [StringLength(50)]
    public string? Unvan { get; set; }

    public ICollection<MemurVardiya> Vardiyalar { get; set; } = new List<MemurVardiya>();
    public ICollection<MemurBlok> Bloklar { get; set; } = new List<MemurBlok>();
    public ICollection<Ziyaret> Ziyaretler { get; set; } = new List<Ziyaret>();
}

