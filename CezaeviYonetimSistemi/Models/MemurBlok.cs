using System.ComponentModel.DataAnnotations.Schema;

namespace CezaeviYonetimSistemi.Models;

[Table("MEMUR_BLOK")]
public class MemurBlok
{
    [Column("sicil_no")]
    public int SicilNo { get; set; }

    [Column("blok_no")]
    public string BlokNo { get; set; } = string.Empty;

    public Memur? Memur { get; set; }
    public Blok? Blok { get; set; }
}

