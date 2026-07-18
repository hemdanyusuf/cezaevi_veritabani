using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace CezaeviYonetimSistemi.Models;

[Table("KULLANICI")]
public class Kullanici
{
    [Key]
    [Column("kullanici_id")]
    public int KullaniciId { get; set; }

    [Column("kullanici_adi")]
    [StringLength(50)]
    public string KullaniciAdi { get; set; } = string.Empty;

    [Column("sifre")]
    [StringLength(500)]
    public string SifreHash { get; set; } = string.Empty;

    [Column("kayit_tarihi")]
    public DateTime KayitTarihi { get; set; } = DateTime.Now;
}
