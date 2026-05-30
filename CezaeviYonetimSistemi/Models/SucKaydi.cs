using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace CezaeviYonetimSistemi.Models;

[Table("SUC_KAYDI")]
public class SucKaydi
{
    [Key]
    [Column("dosya_no")]
    public int DosyaNo { get; set; }

    [Column("suc_turu")]
    [StringLength(200)]
    public string SucTuru { get; set; } = string.Empty;

    [Column("ceza_suresi")]
    public int? CezaSuresi { get; set; }

    [Column("mahkum_tc")]
    [StringLength(11)]
    public string? MahkumTc { get; set; }

    public Mahkum? Mahkum { get; set; }
}

