using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace CezaeviYonetimSistemi.Models;

[Table("MAHKUM")]
public class Mahkum
{
    [Key]
    [Column("mahkum_tc")]
    [StringLength(11)]
    public string MahkumTc { get; set; } = string.Empty;

    [Column("mahkum_ad")]
    [StringLength(50)]
    public string MahkumAd { get; set; } = string.Empty;

    [Column("mahkum_soyad")]
    [StringLength(50)]
    public string MahkumSoyad { get; set; } = string.Empty;

    [Column("dg_tarihi", TypeName = "date")]
    public DateTime? DogumTarihi { get; set; }

    [Column("kogus_no")]
    [StringLength(10)]
    public string? KogusNo { get; set; }

    [Column("giris_tarihi", TypeName = "date")]
    public DateTime GirisTarihi { get; set; } = DateTime.Today;

    [Column("cikis_tarihi", TypeName = "date")]
    public DateTime? CikisTarihi { get; set; }

    public Kogus? Kogus { get; set; }
    public ICollection<SucKaydi> SucKayitlari { get; set; } = new List<SucKaydi>();
    public ICollection<Ziyaret> Ziyaretler { get; set; } = new List<Ziyaret>();
}

