CREATE TABLE supplier (
    id_supplier VARCHAR(30) PRIMARY KEY,
    supplier_name VARCHAR(50) NOT NULL,
    contact_person VARCHAR(50) NOT NULL,
    telephone VARCHAR(30) UNIQUE,
    address TEXT NOT NULL,
    created_at DATE NOT NULL);

CREATE TABLE product (
    id_product VARCHAR(30) PRIMARY KEY,
    id_supplier VARCHAR(30),
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(30) NOT NULL,
    price INT NOT NULL,
    stock INT NOT NULL,
    updated_at DATE,
    created_at DATE NOT NULL,
    FOREIGN KEY (id_supplier) REFERENCES supplier(id_supplier));

CREATE TABLE customer (
    id_customer VARCHAR(30) PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    whatsapp_num VARCHAR(30) UNIQUE,
    updated_at DATE,
    created_at DATE NOT NULL);

CREATE TABLE staff (
    id_staff VARCHAR(30) PRIMARY KEY,
    staff_name VARCHAR(50) NOT NULL,
    alias VARCHAR(30) NOT NULL,
    updated_at DATE,
    created_at DATE NOT NULL);

CREATE TABLE transaction (
    id_transaction VARCHAR(30) PRIMARY KEY,
    id_staff VARCHAR(30),
    id_customer VARCHAR(30),
    total_price INT NOT NULL,
    paid_at DATE,
    created_at DATE NOT NULL,
    FOREIGN KEY (id_staff) REFERENCES staff(id_staff),
    FOREIGN KEY (id_customer) REFERENCES customer(id_customer));

CREATE TABLE transaction_detail (
    id_detail VARCHAR(30) PRIMARY KEY,
    id_transaction VARCHAR(30),
    id_product VARCHAR(30),
    quantity INT NOT NULL,
    subtotal INT NOT NULL,
    price_snapshot INT NOT NULL,
    created_at DATE NOT NULL,
    FOREIGN KEY (id_transaction) REFERENCES transaction(id_transaction),
    FOREIGN KEY (id_product) REFERENCES product(id_product));

INSERT INTO supplier (id_supplier, supplier_name, contact_person, telephone, address, created_at) VALUES
('SUP001', 'PT Sumber Makmur', 'Budi Santoso', '081234567001', 'Jl. Merdeka No. 10, Batam', '2024-01-05'),
('SUP002', 'CV Mitra Sejahtera', 'Siti Aminah', '081234567002', 'Jl. Diponegoro No. 22, Batam', '2024-01-10'),
('SUP003', 'PT Cahaya Abadi', 'Andi Wijaya', '081234567003', 'Jl. Sudirman No. 5, Batam', '2024-01-15'),
('SUP004', 'UD Sentosa Jaya', 'Dewi Lestari', '081234567004', 'Jl. Hang Tuah No. 8, Batam', '2024-02-01'),
('SUP005', 'PT Anugerah Pangan', 'Rudi Hartono', '081234567005', 'Jl. Imam Bonjol No. 17, Batam', '2024-02-10');


INSERT INTO product (id_product, id_supplier, product_name, category, price, stock, updated_at, created_at) VALUES
('PRD001', 'SUP001', 'Beras Premium 5kg', 'Sembako', 65000, 50, '2024-03-01', '2024-01-06'),
('PRD002', 'SUP002', 'Minyak Goreng 2L', 'Sembako', 32000, 80, '2024-03-02', '2024-01-11'),
('PRD003', 'SUP003', 'Mie Instan Goreng', 'Makanan Instan', 3000, 200, '2024-03-03', '2024-01-16'),
('PRD004', 'SUP004', 'Sabun Mandi Cair 250ml', 'Kebutuhan Rumah Tangga', 15000, 100, '2024-03-04', '2024-02-02'),
('PRD005', 'SUP005', 'Air Mineral 600ml', 'Minuman', 4000, 150, '2024-03-05', '2024-02-11');


INSERT INTO customer (id_customer, customer_name, whatsapp_num, updated_at, created_at) VALUES
('CUS001', 'Ahmad Fauzi', '081298765001', '2024-03-01', '2024-01-08'),
('CUS002', 'Maria Ulfa', '081298765002', '2024-03-02', '2024-01-12'),
('CUS003', 'Joko Prasetyo', '081298765003', '2024-03-03', '2024-01-20'),
('CUS004', 'Lina Marlina', '081298765004', '2024-03-04', '2024-02-05'),
('CUS005', 'Hendra Gunawan', '081298765005', '2024-03-05', '2024-02-15');


INSERT INTO staff (id_staff, staff_name, alias, updated_at, created_at) VALUES
('STF001', 'Putri Ayu', 'Putri', '2024-03-01', '2024-01-02'),
('STF002', 'Bambang Setiawan', 'Bambang', '2024-03-02', '2024-01-03'),
('STF003', 'Yusuf Maulana', 'Yusuf', '2024-03-03', '2024-01-04'),
('STF004', 'Rina Susanti', 'Rina', '2024-03-04', '2024-01-05'),
('STF005', 'Dedi Kurniawan', 'Dedi', '2024-03-05', '2024-01-06');

INSERT INTO transaction_detail (id_detail, id_transaction, id_product, quantity, subtotal, price_snapshot, created_at) VALUES
('DTL001', 'TRX001', 'PRD001', 2, 130000, 65000, '2024-03-10'),
('DTL002', 'TRX002', 'PRD002', 2, 64000, 32000, '2024-03-11'),
('DTL003', 'TRX003', 'PRD004', 1, 15000, 15000, '2024-03-12'),
('DTL004', 'TRX004', 'PRD002', 1, 32000, 32000, '2024-03-13'),
('DTL005', 'TRX005', 'PRD005', 3, 12000, 4000, '2024-03-14');

# RELATIONS
1. supplier -> product,	One-to-Many
2. staff ->	transaction, One-to-Many
3. customer -> transaction,	One-to-Many
4. transaction -> transaction-detail, One-to-Many
5. product -> transaction-detail, One-to-Many


# VIEWS
CREATE VIEW display_list_product AS 
SELECT * FROM products;

CREATE VIEW display_transaction_summary AS
SELECT t.id_transaction, s.staff_name, c.customer_name, t.total_price, t.paid_at
FROM transaction t
JOIN staff s ON t.id_staff = s.id_staff
JOIN customer c ON t.id_customer = c.id_customer;

CREATE VIEW display_customer_transactions AS
SELECT c.customer_name, t.id_transaction, t.total_price, t.paid_at
FROM customer c
JOIN transaction t ON c.id_customer = t.id_customer
WHERE c.id_customer = 'CUS001';


# SEQUENCE
- CREATE SEQUENCE transaction_id_seq 
    START WITH 1 
    INCREMENT BY 1
    MAX VALUE 100000;

INSERT INTO transaction (id_transaction, id_staff, id_customer, total_price, paid_at, created_at) VALUES
('TRX-' || LPAD(transaction_id_seq.NEXTVAL, 3, '0'), 'STF001', 'CUS001', 130000, '2024-03-10', '2024-03-10');

INSERT INTO transaction (id_transaction, id_staff, id_customer, total_price, paid_at, created_at) VALUES
('TRX-' || LPAD(transaction_id_seq.NEXTVAL, 3, '0'), 'STF002', 'CUS002', 64000, '2024-03-11', '2024-03-11');

INSERT INTO transaction (id_transaction, id_staff, id_customer, total_price, paid_at, created_at) VALUES
('TRX-' || LPAD(transaction_id_seq.NEXTVAL, 3, '0'), 'STF003', 'CUS003', 15000, '2024-03-12', '2024-03-12');

INSERT INTO transaction (id_transaction, id_staff, id_customer, total_price, paid_at, created_at) VALUES
('TRX-' || LPAD(transaction_id_seq.NEXTVAL, 3, '0'), 'STF004', 'CUS004', 32000, '2024-03-13', '2024-03-13');

INSERT INTO transaction (id_transaction, id_staff, id_customer, total_price, paid_at, created_at) VALUES
('TRX-' || LPAD(transaction_id_seq.NEXTVAL, 3, '0'), 'STF005', 'CUS005', 12000, '2024-03-14', '2024-03-14');