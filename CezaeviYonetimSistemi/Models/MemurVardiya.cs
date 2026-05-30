using System.ComponentModel.DataAnnotations.Schema;

namespace CezaeviYonetimSistemi.Models;

[Table("MEMUR_VARDIYA")]
public class MemurVardiya
{
    [Column("sicil_no")]
    public int SicilNo { get; set; }

    [Column("vardiya_gunu")]
    public string VardiyaGunu { get; set; } = string.Empty;

    [Column("vardiya_tipi")]
    public string VardiyaTipi { get; set; } = string.Empty;

    public Memur? Memur { get; set; }
}

