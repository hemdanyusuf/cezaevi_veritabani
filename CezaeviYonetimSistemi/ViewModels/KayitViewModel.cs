using System.ComponentModel.DataAnnotations;

namespace CezaeviYonetimSistemi.ViewModels;

public class KayitViewModel
{
    [Required(ErrorMessage = "Kullanici adi zorunludur.")]
    [StringLength(50, MinimumLength = 3, ErrorMessage = "Kullanici adi 3-50 karakter olmalidir.")]
    [Display(Name = "Kullanici adi")]
    public string KullaniciAdi { get; set; } = string.Empty;

    [Required(ErrorMessage = "Sifre zorunludur.")]
    [StringLength(100, MinimumLength = 5, ErrorMessage = "Sifre en az 5 karakter olmalidir.")]
    [DataType(DataType.Password)]
    [Display(Name = "Sifre")]
    public string Sifre { get; set; } = string.Empty;

    [Required(ErrorMessage = "Sifre tekrari zorunludur.")]
    [DataType(DataType.Password)]
    [Compare(nameof(Sifre), ErrorMessage = "Sifreler eslesmiyor.")]
    [Display(Name = "Sifre tekrar")]
    public string SifreTekrar { get; set; } = string.Empty;
}
