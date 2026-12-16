use Superstore;

-- Bulgu 5: Furniture'daki zarar Tables ve Bookcases'ten geliyor
select Sub_Category, sum(Profit) as toplam_kar
from satislar
group by Sub_Category
order by toplam_kar asc;

-- Bulgu 6: Tables ve Bookcases yüksek indirimle satılıyor
select Sub_Category, sum(Profit) as toplam_kar, avg(Discount) as ort_indirim
from satislar
group by Sub_Category
order by toplam_kar asc;

-- Pratik 2: %20 üstü indirimlerin toplam zararı
select count(*) as siparis_sayisi,
		round(sum(Profit),0) as toplam_zarar
from satislar
where Discount > 0.2;

--Pratik 3: Yıllara göre trend
select year(Order_Date) as yil, sum(Sales) as toplam_satis, sum(Profit) as toplam_kar
from satislar
group by year(Order_Date)
order by yil;

--Pratik 4: Satış şampiyonu, kâr kaybedeni
select top 10 City, sum(Sales) as toplam_satis, sum(Profit) as toplam_kar
from satislar
group by City
order by toplam_satis desc;

--Pratik 5: Yeni konu, CASE WHEN, Soru: Siparişleri indirim seviyesine göre 3 gruba ayır: "İndirimsiz", "Normal (%20'ye kadar)", "Yüksek (%20 üstü)". Her grubun sipariş sayısı ve toplam kârı ne?
select
	case
		when Discount = 0 then N'İndirimsiz'
		when Discount <= 0.2 then N'Normal'
		else N'Yüksek'
	end as indirim_grubu, 
	count(*) as siparis_sayisi,
	round(sum(Profit), 0) as toplam_kar
from satislar
group by 
	case
		when Discount = 0 then N'İndirimsiz'
		when Discount <= 0.2 then N'Normal'
		else N'Yüksek'
	end;

--Pratik 6: Son yeni konu, HAVING, Soru: Sadece zarar eden alt kategorileri göster.
--Pratik 6: Sadece zarar eden alt kategoriler (HAVING)
select Sub_Category, sum(Sales) as toplam_satis, sum(Profit) as toplam_kar
from satislar
group by Sub_Category
having sum(Sales) > 100000
order by toplam_kar asc;