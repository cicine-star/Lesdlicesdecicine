-- Table des commandes saisonnières
CREATE TABLE IF NOT EXISTS seasonal_orders (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  client_name TEXT NOT NULL,
  client_phone TEXT NOT NULL,
  offer_id TEXT NOT NULL,
  offer_name TEXT NOT NULL,
  size_label TEXT,
  price NUMERIC(10,2),
  note TEXT,
  status TEXT DEFAULT 'en attente'
);

ALTER TABLE seasonal_orders ENABLE ROW LEVEL SECURITY;

-- Clients peuvent insérer des commandes
CREATE POLICY "allow_insert" ON seasonal_orders FOR INSERT WITH CHECK (true);
-- Tout le monde peut lire (l'admin vérifie son mot de passe dans l'appli)
CREATE POLICY "allow_select" ON seasonal_orders FOR SELECT USING (true);
-- Mise à jour du statut
CREATE POLICY "allow_update" ON seasonal_orders FOR UPDATE USING (true);
