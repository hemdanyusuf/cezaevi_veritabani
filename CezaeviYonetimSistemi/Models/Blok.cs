using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace CezaeviYonetimSistemi.Models;

[Table("BLOK")]
public class Blok
{
    [Key]
    [Column("blok_no")]
    [StringLength(10)]
    public string BlokNo { get; set; } = string.Empty;

    [Column("blok_kapasite")]
    public int BlokKapasite { get; set; }

    public ICollection<Kogus> Koguslar { get; set; } = new List<Kogus>();
    public ICollection<MemurBlok> MemurBloklari { get; set; } = new List<MemurBlok>();
}

