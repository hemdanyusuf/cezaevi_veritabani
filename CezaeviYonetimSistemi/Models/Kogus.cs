using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace CezaeviYonetimSistemi.Models;

[Table("KOGUS")]
public class Kogus
{
    [Key]
    [Column("kogus_no")]
    [StringLength(10)]
    public string KogusNo { get; set; } = string.Empty;

    [Column("kogus_kapasite")]
    public int KogusKapasite { get; set; }

    [Column("gorus_gunu")]
    [StringLength(20)]
    public string? GorusGunu { get; set; }

    [Column("blok_no")]
    [StringLength(10)]
    public string? BlokNo { get; set; }

    public Blok? Blok { get; set; }
    public ICollection<Mahkum> Mahkumlar { get; set; } = new List<Mahkum>();
}

