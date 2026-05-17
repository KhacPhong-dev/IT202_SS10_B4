-- Giải pháp 1: tạo 2 index riêng
-- drug_name
-- expiry_date

-- Giải pháp 2: tạo 1 composite index cho cả 2 cột
-- So sánh:
-- 2 single index: đọc tốt, ghi chậm hơn
-- composite index: đọc nhanh hơn khi lọc 2 cột cùng lúc
-- Chọn: composite index
create index idx_drug_expiry
on pharmacy_inventory(drug_name, expiry_date);

-- kiểm tra tối ưu
explain
select *
from pharmacy_inventory
where drug_name = 'Paracetamol'
and expiry_date <= '2026-12-31';

-- sau khi tạo index:
-- key = idx_drug_expiry
-- type không còn ALL
-- LIKE sai (không dùng được index)
select *
from pharmacy_inventory
where drug_name like '%Paracetamol%';

-- LIKE đúng (dùng được index)
select *
from pharmacy_inventory
where drug_name like 'Paracetamol%';

-- vì '%Paracetamol%' có % ở đầu nên database phải quét toàn bảng