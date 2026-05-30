using System.ComponentModel.DataAnnotations.Schema;

namespace CezaeviYonetimSistemi.Models;

[Table("ZIYARETCI_TEL")]
public class ZiyaretciTel
{
    [Column("ziyaretci_tc")]
    public string ZiyaretciTc { get; set; } = string.Empty;

    [Column("tel_no")]
    public string TelNo { get; set; } = string.Empty;

    public Ziyaretci? Ziyaretci { get; set; }
}

