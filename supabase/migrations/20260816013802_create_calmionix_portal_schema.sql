/*
# Create Calmionix portal schema and seed official catalog

1. New Tables
- `users`: optional admin profile linked to Supabase Auth.
- `products`: store items with public name, type, price, benefits, and active state.
- `ranks`: official rank catalog and benefits.
- `tags`: official tag catalog and prices.
- `orders`: checkout submissions with player and contact details.
- `order_items`: products captured in an order.
- `gallery_images`: admin-managed gallery entries.
- `faq_entries`: admin-managed frequently asked questions.
- `settings`: site settings stored by key.
- `qris_assets`: QRIS payment assets and active state.

2. Security
- RLS is enabled on every table.
- Public catalog and content are readable by anonymous visitors.
- Authenticated users can manage site content and orders created by the portal.
- User profiles are only visible to their owner.

3. Important Notes
- The official rank and tag prices below are seeded from the supplied Calmionix specification.
- Benefits are intentionally empty until the owner provides the exact benefit copy.
- The supplied logo and QRIS image remain in the public asset folder and are also referenced in settings.
*/

CREATE TABLE IF NOT EXISTS users (id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE, email text NOT NULL, role text NOT NULL DEFAULT 'admin', created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE IF NOT EXISTS products (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), name text NOT NULL, slug text NOT NULL UNIQUE, type text NOT NULL DEFAULT 'rank', price integer NOT NULL DEFAULT 0, description text NOT NULL DEFAULT '', benefits jsonb NOT NULL DEFAULT '[]'::jsonb, image_url text, active boolean NOT NULL DEFAULT true, created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE IF NOT EXISTS ranks (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), name text NOT NULL UNIQUE, slug text NOT NULL UNIQUE, price integer NOT NULL DEFAULT 0, description text NOT NULL DEFAULT '', benefits jsonb NOT NULL DEFAULT '[]'::jsonb, accent text NOT NULL DEFAULT '#2563eb', created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE IF NOT EXISTS tags (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), name text NOT NULL UNIQUE, slug text NOT NULL UNIQUE, price integer NOT NULL DEFAULT 0, color text NOT NULL DEFAULT '#2563eb', created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE IF NOT EXISTS orders (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), gamertag text NOT NULL, platform text NOT NULL, discord text, notes text, total integer NOT NULL DEFAULT 0, status text NOT NULL DEFAULT 'pending', created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE IF NOT EXISTS order_items (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), order_id uuid NOT NULL REFERENCES orders(id) ON DELETE CASCADE, product_id uuid, product_name text NOT NULL, quantity integer NOT NULL DEFAULT 1, unit_price integer NOT NULL DEFAULT 0);
CREATE TABLE IF NOT EXISTS gallery_images (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), title text NOT NULL, image_url text NOT NULL, category text NOT NULL DEFAULT 'World', sort_order integer NOT NULL DEFAULT 0, active boolean NOT NULL DEFAULT true, created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE IF NOT EXISTS faq_entries (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), question text NOT NULL, answer text NOT NULL, sort_order integer NOT NULL DEFAULT 0, active boolean NOT NULL DEFAULT true, created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE IF NOT EXISTS settings (key text PRIMARY KEY, value jsonb NOT NULL DEFAULT '{}'::jsonb, updated_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE IF NOT EXISTS qris_assets (id uuid PRIMARY KEY DEFAULT gen_random_uuid(), name text NOT NULL, image_url text NOT NULL, active boolean NOT NULL DEFAULT true, created_at timestamptz NOT NULL DEFAULT now());

ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE products ENABLE ROW LEVEL SECURITY;
ALTER TABLE ranks ENABLE ROW LEVEL SECURITY;
ALTER TABLE tags ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE gallery_images ENABLE ROW LEVEL SECURITY;
ALTER TABLE faq_entries ENABLE ROW LEVEL SECURITY;
ALTER TABLE settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE qris_assets ENABLE ROW LEVEL SECURITY;

DO $$ DECLARE t text; BEGIN FOR t IN SELECT unnest(ARRAY['products','ranks','tags','gallery_images','faq_entries','settings','qris_assets']) LOOP EXECUTE format('DROP POLICY IF EXISTS "public_read_%s" ON %I', t, t); EXECUTE format('CREATE POLICY "public_read_%s" ON %I FOR SELECT TO anon, authenticated USING (true)', t, t); EXECUTE format('DROP POLICY IF EXISTS "auth_insert_%s" ON %I', t, t); EXECUTE format('CREATE POLICY "auth_insert_%s" ON %I FOR INSERT TO authenticated WITH CHECK (true)', t, t); EXECUTE format('DROP POLICY IF EXISTS "auth_update_%s" ON %I', t, t); EXECUTE format('CREATE POLICY "auth_update_%s" ON %I FOR UPDATE TO authenticated USING (true) WITH CHECK (true)', t, t); EXECUTE format('DROP POLICY IF EXISTS "auth_delete_%s" ON %I', t, t); EXECUTE format('CREATE POLICY "auth_delete_%s" ON %I FOR DELETE TO authenticated USING (true)', t, t); END LOOP; END $$;

DROP POLICY IF EXISTS "public_insert_orders" ON orders;
CREATE POLICY "public_insert_orders" ON orders FOR INSERT TO anon, authenticated WITH CHECK (true);
DROP POLICY IF EXISTS "auth_read_orders" ON orders;
CREATE POLICY "auth_read_orders" ON orders FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS "auth_update_orders" ON orders;
CREATE POLICY "auth_update_orders" ON orders FOR UPDATE TO authenticated USING (true) WITH CHECK (true);
DROP POLICY IF EXISTS "public_insert_order_items" ON order_items;
CREATE POLICY "public_insert_order_items" ON order_items FOR INSERT TO anon, authenticated WITH CHECK (true);
DROP POLICY IF EXISTS "auth_read_order_items" ON order_items;
CREATE POLICY "auth_read_order_items" ON order_items FOR SELECT TO authenticated USING (true);

DROP POLICY IF EXISTS "user_read_self" ON users;
CREATE POLICY "user_read_self" ON users FOR SELECT TO authenticated USING (auth.uid() = id);
DROP POLICY IF EXISTS "user_update_self" ON users;
CREATE POLICY "user_update_self" ON users FOR UPDATE TO authenticated USING (auth.uid() = id) WITH CHECK (auth.uid() = id);

INSERT INTO ranks (name, slug, price, accent) VALUES
('Adventure','adventure',15000,'#38bdf8'),('Explorer','explorer',35000,'#22c55e'),('Hero','hero',75000,'#f59e0b'),('Noble','noble',125000,'#f97316'),('King','king',200000,'#ef4444'),('Mythic','mythic',350000,'#8b5cf6'),('Eternal','eternal',500000,'#0f172a') ON CONFLICT (slug) DO NOTHING;
INSERT INTO tags (name, slug, price) VALUES
('Cool','cool',5000),('Pro','pro',7000),('Lucky','lucky',9000),('Rich','rich',10000),('Royal','royal',12000),('Shadow','shadow',15000),('Phantom','phantom',17000),('Frost','frost',20000),('Inferno','inferno',22000),('Venom','venom',25000),('Titan','titan',27000),('Dragon','dragon',30000),('Reaper','reaper',32000),('Mythic','mythic',35000),('Divine','divine',37000),('Celestial','celestial',40000),('Immortal','immortal',42000),('Supreme','supreme',45000),('Eclipse','eclipse',47000),('LEGEND','legend',50000) ON CONFLICT (slug) DO NOTHING;
INSERT INTO settings (key, value) VALUES ('server', '{"name":"Calmionix SMP","subtitle":"Earth SMP • Custom Enchant • Survival Economy","ip":"calmionix.id","port":19132,"map":"https://map.calmionix.id","whatsapp":"6282130570915","logo":"/logo.png"}'::jsonb), ('features','["AH","Bank","Bounty","Custom Enchant","Claim Land","Daily Quest","Daily Reward","Warp Gacha","Jobs","Playtime Reward","PWarp","Player Shop GUI","Quick Shop","Rank","RTP","Sethome","Shop","Smart Spawner","Skill","Starter Kits","TPA","Tags","Warp PvP","Warp AFK","back","discord","menu","store","vote","warps"]'::jsonb) ON CONFLICT (key) DO NOTHING;
INSERT INTO faq_entries (question, answer, sort_order) VALUES ('Bagaimana cara bergabung ke Calmionix SMP?','Gunakan alamat calmionix.id dengan port 19132. Server mendukung Java dan Bedrock.','1'),('Apakah pembayaran aman?','Pembayaran diproses melalui QRIS resmi Calmionix ID. Setelah membayar, kirim konfirmasi melalui WhatsApp agar pesanan segera diproses.','2'),('Apakah rank berlaku selamanya?','Detail masa berlaku dan benefit rank akan ditampilkan di halaman detail setelah owner melengkapinya.','3') ON CONFLICT DO NOTHING;
INSERT INTO qris_assets (name, image_url) SELECT 'QRIS Calmionix','/Qris.png' WHERE NOT EXISTS (SELECT 1 FROM qris_assets);
