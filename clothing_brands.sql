
CREATE TABLE clothing_brands (
    id SERIAL PRIMARY KEY,
    brand_name VARCHAR,
    category VARCHAR,
    price_usd NUMERIC,
    rating_stars NUMERIC,
    headquarters_country VARCHAR
);

select * from clothing_brands;

INSERT INTO clothing_brands (brand_name, category, price_usd, rating_stars, headquarters_country) VALUES
('Nike', 'Sportswear / Athleisure', 50.00, 5.0, 'USA'),
('Zara', 'Fast Fashion / Retail', 15.00, 3.0, 'Spain'),
('Louis Vuitton', 'Luxury Fashion', 500.00, 5.0, 'France'),
('Adidas', 'Sportswear / Athleisure', 50.00, 4.5, 'Germany'),
('H&M', 'Fast Fashion / Retail', 15.00, 2.0, 'Sweden'),
('Chanel', 'Luxury Fashion / Haute Couture', 500.00, 5.0, 'France'),
('Gucci', 'Luxury Fashion', 500.00, 5.0, 'Italy'),
('Uniqlo', 'Casual Basics / Retail', 15.00, 3.5, 'Japan'),
('Hermès', 'Luxury Goods / Fashion', 500.00, 5.0, 'France'),
('Levi''s', 'Denim / Casual Wear', 50.00, 4.0, 'USA'),
('Ralph Lauren', 'Classic American / Premium', 150.00, 4.0, 'USA'),
('Puma', 'Sportswear / Athleisure', 50.00, 3.5, 'Germany'),
('The North Face', 'Outdoor / Lifestyle', 150.00, 4.5, 'USA'),
('Michael Kors', 'Accessible Luxury', 150.00, 3.5, 'USA'),
('Burberry', 'Luxury / Heritage', 500.00, 4.5, 'UK'),
('Calvin Klein', 'Premium Basics / Underwear', 50.00, 3.5, 'USA'),
('Tommy Hilfiger', 'Premium Casual / Preppy', 50.00, 3.0, 'USA'),
('Versace', 'Luxury Fashion', 500.00, 4.5, 'Italy'),
('Prada', 'Luxury Fashion', 500.00, 5.0, 'Italy'),
('Balenciaga', 'Luxury / Avant-Garde', 500.00, 4.5, 'France'),
('Mango', 'Fast Fashion / Contemporary', 15.00, 2.5, 'Spain'),
('COS', 'Minimalist / Mass Market Premium', 50.00, 3.0, 'Sweden'),
('Lululemon', 'Athleisure / Performance', 150.00, 5.0, 'Canada'),
('Vans', 'Skatewear / Streetwear', 15.00, 3.5, 'USA'),
('Patagonia', 'Outdoor / Sustainable', 150.00, 5.0, 'USA'),
('Reebok', 'Sportswear', 50.00, 3.0, 'USA'),
('Forever 21', 'Fast Fashion / Budget', 15.00, 2.0, 'USA'),
('Lacoste', 'Premium Casual / Sportswear', 150.00, 3.5, 'France'),
('Hugo Boss', 'Business / Modern Luxury', 150.00, 4.0, 'Germany'),
('Dior', 'Luxury Fashion / Couture', 500.00, 5.0, 'France'),
('Gap', 'Casual Basics / Retail', 15.00, 2.5, 'USA'),
('Old Navy', 'Casual Basics / Budget', 15.00, 2.0, 'USA'),
('Urban Outfitters', 'Lifestyle / Young Adult', 50.00, 2.5, 'USA'),
('Supreme', 'Streetwear / Hype', 150.00, 4.5, 'USA'),
('Coach', 'Accessible Luxury / Accessories', 150.00, 3.5, 'USA'),
('Moncler', 'Luxury Outerwear', 500.00, 5.0, 'Italy'),
('Aritzia', 'Contemporary Women''s', 150.00, 3.5, 'Canada'),
('American Eagle', 'Denim / Casual', 15.00, 2.5, 'USA'),
('Under Armour', 'Performance Sportswear', 50.00, 4.0, 'USA'),
('J.Crew', 'Classic American / Preppy', 50.00, 3.0, 'USA'),
('Madewell', 'Denim / Casual Women''s', 50.00, 3.5, 'USA'),
('Massimo Dutti', 'Mass Market Premium', 50.00, 3.0, 'Spain'),
('Ted Baker', 'Contemporary Designer', 150.00, 3.0, 'UK'),
('Stone Island', 'Luxury Techwear / Streetwear', 150.00, 4.5, 'Italy'),
('ASOS', 'E-tailer / Multi-brand', 15.00, 2.0, 'UK'),
('Macy''s (Store Brand)', 'Department Store Brand', 50.00, 2.5, 'USA'),
('Hollister', 'Teen / Casual', 15.00, 2.0, 'USA'),
('Ermenegildo Zegna', 'Luxury Menswear', 500.00, 5.0, 'Italy'),
('Bottega Veneta', 'Luxury Fashion', 500.00, 5.0, 'Italy'),
('Target (Store Brand)', 'Budget / Mass Market', 15.00, 2.0, 'USA');

select * from clothing_brands;

--1. ADD COLUMN: Add a new column to the table

ALTER TABLE clothing_brands ADD COLUMN website_url VARCHAR;
ALTER TABLE clothing_brands ADD COLUMN founded_year INTEGER;
ALTER TABLE clothing_brands ADD COLUMN parent_company VARCHAR;
ALTER TABLE clothing_brands ADD COLUMN avg_return_rate_pct NUMERIC;
ALTER TABLE clothing_brands ADD COLUMN ceo_name VARCHAR;

select * from clothing_brands;

-- 2. DROP COLUMN: Remove an existing column from the table

ALTER TABLE clothing_brands DROP COLUMN website_url;
ALTER TABLE clothing_brands DROP COLUMN parent_company;
ALTER TABLE clothing_brands DROP COLUMN founded_year;
ALTER TABLE clothing_brands DROP COLUMN ceo_name;
ALTER TABLE clothing_brands DROP COLUMN avg_return_rate_pct;

select * from clothing_brands;

-- 3. RENAME COLUMN: Rename an existing column

ALTER TABLE clothing_brands RENAME COLUMN rating_stars TO rating;
ALTER TABLE clothing_brands RENAME COLUMN brand_name TO name;
ALTER TABLE clothing_brands RENAME COLUMN category TO primary_segment;
ALTER TABLE clothing_brands RENAME COLUMN price_usd TO base_price_usd;
ALTER TABLE clothing_brands RENAME TO fashion_brands;

select * from fashion_brands;

ALTER TABLE fashion_brands RENAME TO clothing_brands;

--4. ADD CONSTRAINT & DROP CONSTRAINT 

ALTER TABLE clothing_brands ADD CONSTRAINT uq_brand_name UNIQUE (name);
ALTER TABLE clothing_brands ALTER COLUMN primary_segment SET NOT NULL;
ALTER TABLE clothing_brands ADD CONSTRAINT chk_price_positive CHECK (base_price_usd >= 0.00);
ALTER TABLE clothing_brands DROP CONSTRAINT uq_brand_name;
ALTER TABLE clothing_brands DROP CONSTRAINT chk_price_positive;

select * from clothing_brands;



