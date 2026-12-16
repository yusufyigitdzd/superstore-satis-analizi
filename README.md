# Superstore Satış ve Kârlılık Analizi

**SQL Server · Power BI · DAX · Veri Temizleme**

Bir perakende şirketinin 2014-2017 satış verisini inceleyerek kârlılığı düşüren faktörleri belirlediğim uçtan uca bir veri analizi projesi.

![Genel Bakış](images/genel_bakis.png)
![İndirim Analizi](images/indirim_analizi.png)

---

## Proje Özeti

| | |
|---|---|
| **Veri** | [Kaggle Superstore Dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final), 9.994 satır, 21 sütun |
| **Araçlar** | SQL Server (SSMS), Power BI Desktop |
| **Teknikler** | Veri temizleme, SQL ile keşif analizi (JOIN, GROUP BY, HAVING, CASE WHEN), DAX ölçüleri, koşullu biçimlendirme, etkileşimli filtreler |

## Ana Bulgu

> **%20'nin üzerindeki her indirim seviyesinde siparişler zarar ediyor.**
> Bu siparişler toplamın yalnızca %14'ü, ancak şirkete **135 bin dolar** zarar ettirdi.

## Bulgular

1. **Büyüme:** Satışlar 4 yılda %51 (484 bin → 733 bin $), kâr %89 arttı. Genel kâr marjı %12,5.
2. **İndirim:** %20 üzeri indirimli siparişler sistematik olarak zarar ediyor (toplam -135 bin $).
3. **Kategori:** Furniture'ın kâr marjı %2,5 (diğer kategoriler ~%17). Zararın kaynağı Tables (-17,7 bin $) ve Bookcases (-3,5 bin $).
4. **Bölge:** Central en düşük marjlı bölge (%8). Ortalama indirim oranı %24, en kârlı bölge West'in (%11) iki katından fazla.
5. **Şehir:** En çok satan 10 şehrin 4'ü zararda (Philadelphia, Houston, Chicago, Jacksonville). Hepsinde ortalama indirim %28'in üzerinde.

## Öneriler

1. İndirimlere **%20 üst sınır** konulması.
2. Tables ve Bookcases'te fiyatlama ve indirim politikasının gözden geçirilmesi.
3. Central bölgesi ve zarar eden şehirlerdeki indirim kararlarının incelenmesi.

## Süreç

1. **Veri yükleme:** CSV, SQL Server'a aktarıldı.
2. **Veri temizleme:** Aktarımda Türkçe bölge ayarı nedeniyle ondalık ayırıcının silindiği tespit edildi (ör. 261.96 → 26196). Sayısal sütunlar metin olarak yeniden yüklenip SQL'de doğru tiplere dönüştürüldü. Toplamlar kaynak veriyle doğrulandı.
3. **Keşif analizi (SQL):** Kategori, bölge, şehir, alt kategori ve indirim seviyesi bazında kârlılık incelendi. Tüm sorgular açıklamalarıyla [`superstore_analiz.sql`](superstore_analiz.sql) dosyasında.
4. **Görselleştirme (Power BI):** 2 sayfalık etkileşimli dashboard. Yıl ve bölge filtreleri, zarar eden değerler için koşullu renklendirme.

## Sınırlılıklar

Veri setinde ürün maliyeti ve nakliye bilgisi bulunmuyor. Zararın bir kısmı indirim dışı faktörlerden kaynaklanıyor olabilir (ör. Binders %37 ortalama indirimle bile kârlı). Ayrıca indirimler kaldırıldığında satış adedinin nasıl değişeceği bu veriyle ölçülemez.

## Dosyalar

| Dosya | Açıklama |
|---|---|
| `superstore_analiz.sql` | Tüm SQL sorguları, açıklamalarıyla |
| `superstore_dashboard.pbix` | Power BI dashboard dosyası |
| `superstore_dashboard.pdf` | Dashboard'un PDF çıktısı |
| `images/` | Dashboard ekran görüntüleri |

---

**Hazırlayan:** Yusuf Yiğit Düzdiker · Endüstri Mühendisi
