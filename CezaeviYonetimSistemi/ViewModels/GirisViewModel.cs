using System.ComponentModel.DataAnnotations;

namespace CezaeviYonetimSistemi.ViewModels;

public class GirisViewModel
{
    [Required(ErrorMessage = "Kullanici adi zorunludur.")]
    [Display(Name = "Kullanici adi")]
    public string KullaniciAdi { get; set; } = string.Empty;

    [Required(ErrorMessage = "Sifre zorunludur.")]
    [DataType(DataType.Password)]
    [Display(Name = "Sifre")]
    public string Sifre { get; set; } = string.Empty;
}
