-- Small sales database: accounts, contacts, orders, products, subscriptions.
CREATE OR REPLACE TABLE accounts (account_id INTEGER PRIMARY KEY, account_name VARCHAR, crm_status VARCHAR, created_at DATE);
INSERT INTO accounts VALUES
 (1,'Brightline Dental','active','2025-03-02'),(2,'Cedar & Pine Cafe','active','2025-05-19'),
 (3,'Delta Freight','active','2024-11-08'),(4,'Evergreen Clinic','inactive','2025-01-27'),
 (5,'Foxglove Studio','active','2025-08-14'),(6,'Granite Gym','active','2025-02-03'),
 (7,'Harbor Books','prospect','2026-10-05'),(8,'Iris Labs','active','2024-09-30'),
 (9,'Juniper Vet','active','2025-06-11'),(10,'Kestrel Bikes','churned','2024-12-16'),
 (11,'Lumen Print','active','2025-10-21'),(12,'Maple Tutors','active','2025-04-09');

CREATE OR REPLACE TABLE contacts (contact_id INTEGER PRIMARY KEY, account_id INTEGER, full_name VARCHAR, email VARCHAR);
INSERT INTO contacts VALUES
 (101,1,'Ana Ruiz','ana@brightline.example'),(102,1,'Ben Okafor','ben@brightline.example'),
 (103,2,'Cara Lin','cara@cedarpine.example'),(104,3,'Dev Patel','dev@deltafreight.example'),
 (105,4,'Eli Brooks','eli@evergreen.example'),(106,5,'Fay Moreno','fay@foxglove.example'),
 (107,6,'Gus Hale','gus@granitegym.example'),(108,7,'Hana Sato','hana@harborbooks.example'),
 (109,8,'Ivan Cole','ivan@irislabs.example'),(110,9,'Jo Nguyen','jo@junipervet.example'),
 (111,9,'Kai Mercer','kai@junipervet.example'),(112,10,'Lea Fischer','lea@kestrel.example'),
 (113,11,'Max Duarte','max@lumenprint.example'),(114,12,'Nia Grant','nia@mapletutors.example');

CREATE OR REPLACE TABLE products (product_id INTEGER PRIMARY KEY, product_name VARCHAR, category VARCHAR, unit_price DECIMAL(10,2));
INSERT INTO products VALUES
 (1,'Starter Kit','hardware',149.00),(2,'Label Printer','hardware',329.00),
 (3,'Paper Rolls (12)','supplies',39.00),(4,'Setup Service','service',99.00),(5,'Extended Warranty','service',59.00);

CREATE OR REPLACE TABLE orders (order_id INTEGER PRIMARY KEY, contact_id INTEGER, order_date DATE, status VARCHAR);
INSERT INTO orders VALUES
 (5001,101,'2026-11-04','completed'),(5002,102,'2026-11-18','completed'),
 (5003,103,'2026-10-12','completed'),(5004,104,'2026-06-22','completed'),
 (5005,105,'2026-09-15','completed'),(5006,106,'2026-11-09','refunded'),
 (5007,107,'2026-10-27','cancelled'),(5008,109,'2026-08-15','completed'),
 (5009,110,'2026-10-03','completed'),(5010,111,'2026-11-25','completed'),
 (5011,112,'2026-11-20','completed'),(5012,113,'2026-12-02','completed'),
 (5013,114,'2026-09-03','completed'),(5014,104,'2026-03-14','completed'),
 (5015,103,'2026-05-30','completed'),(5016,109,'2026-02-11','completed'),
 (5017,107,'2026-04-02','completed'),(5018,101,'2026-06-07','completed');

CREATE OR REPLACE TABLE order_items (order_id INTEGER, product_id INTEGER, quantity INTEGER);
INSERT INTO order_items VALUES
 (5001,3,4),(5002,5,1),(5003,3,2),(5004,1,1),(5005,2,1),(5005,4,1),(5006,2,1),(5007,1,1),
 (5008,3,6),(5009,1,1),(5010,3,3),(5011,2,1),(5012,3,5),(5013,1,1),(5014,1,2),(5015,3,4),
 (5016,2,1),(5017,1,1),(5018,4,1);

CREATE OR REPLACE TABLE subscriptions (subscription_id INTEGER PRIMARY KEY, account_id INTEGER, plan VARCHAR, status VARCHAR, started_at DATE, canceled_at DATE);
INSERT INTO subscriptions VALUES
 (901,1,'supplies-monthly','active','2025-04-01',NULL),(902,2,'supplies-monthly','active','2025-06-01',NULL),
 (903,3,'supplies-monthly','active','2025-01-01',NULL),(904,4,'supplies-monthly','canceled','2025-02-01','2026-03-31'),
 (905,5,'warranty-plus','active','2025-09-01',NULL),(906,7,'supplies-monthly','active','2026-11-01',NULL),
 (907,9,'warranty-plus','active','2025-07-01',NULL),(908,10,'supplies-monthly','canceled','2025-01-01','2026-01-31'),
 (909,11,'supplies-monthly','active','2025-11-01',NULL);
