create table pharmacy_inventory (
    inventory_id int auto_increment primary key,
    drug_name varchar(255),
    batch_number varchar(50),
    expiry_date date,
    quantity int
);

create index idx_drug_name on pharmacy_inventory(drug_name);
create index idx_expiry_date on pharmacy_inventory(expiry_date);

create index idx_drug_expiry on pharmacy_inventory(drug_name, expiry_date);

explain select * from pharmacy_inventory 
where drug_name = 'paracetamol' and expiry_date < '2026-12-31';

-- tạo fulltext index để tìm kiếm từ khóa bất kỳ trong tên thuốc
create fulltext index ft_drug_name on pharmacy_inventory(drug_name);

-- truy vấn tìm kiếm nâng cao không gây treo máy
select * from pharmacy_inventory 
where match(drug_name) against('paracetamol' in natural language mode);