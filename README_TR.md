# Beyaz zambak animasyonu

Bu proje, gönderdiğin Pygame/NumPy örneğindeki sahne ve render düzenini korur:

- 1080 × 1920 portre kompozisyonu ve 30 FPS zaman çizgisi
- Altı parçalı açan zambak taç yaprakları, damar yüzeyleri ve erkek organları
- Tomurcuk, saplar, yapraklar, ışık, duman ve parıltı katmanları
- Karakter rampalarıyla ASCII render
- MP4 dışa aktarma

## Windows'ta MP4 oluşturma

1. Python 3 kurulu olmalı.
2. `Videoyu_Olustur.bat` dosyasına çift tıkla.
3. Video `video/white_lily.mp4` dosyasına kaydedilir.

İlk çalıştırmada gerekli Python paketleri `requirements.txt` içinden yüklenir.

## Elle çalıştırma

```powershell
py -3 -m pip install -r requirements.txt
py -3 white_lily.py --export social
```

Önizleme penceresi için `py -3 white_lily.py` çalıştır. Pencerede `Space` animasyonu duraklatır, `R` başa alır, `S` MP4 dışa aktarır; `Shift+S` kayıpsız çıktı seçer.

## Performans ve kalite

Varsayılan ölçek `1.0` olarak ayarlandı. Bu, kaynak örnekteki `4/3` ölçeğe göre render edilecek karakter hücrelerini yaklaşık %44 azaltır; kompozisyon yine 1080 × 1920 portredir. Daha ayrıntılı çıktı için:

```powershell
py -3 white_lily.py --scale 1.333 --export social
```

Düşük donanımda daha hızlı çıktı için `--scale 0.75` kullanılabilir. Ölçek küçüldükçe video daha hızlı üretilir ve dosya boyutu da genellikle düşer.
