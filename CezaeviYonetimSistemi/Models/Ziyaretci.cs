using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace CezaeviYonetimSistemi.Models;

[Table("ZIYARETCI")]
public class Ziyaretci
{
    [Key]
    [Column("ziyaretci_tc")]
    [StringLength(11)]
    public string ZiyaretciTc { get; set; } = string.Empty;

    [Column("z_ad")]
    [StringLength(50)]
    public string Ad { get; set; } = string.Empty;

    [Column("z_soyad")]
    [StringLength(50)]
    public string Soyad { get; set; } = string.Empty;

    public ICollection<ZiyaretciTel> Telefonlar { get; set; } = new List<ZiyaretciTel>();
    public ICollection<Ziyaret> Ziyaretler { get; set; } = new List<Ziyaret>();
}

