-- Migration 031 : ajouter la colonne invoice_date sur invoices
-- Date de facture = date de génération de la facture (modifiable), distincte de
-- due_date (échéance) et de period_start/period_end (période de location facturée).
-- Les factures existantes gardent invoice_date NULL : l'affichage/PDF retombe alors sur
-- l'ancien comportement (échéance), sans modifier rétroactivement des factures déjà émises.
-- À exécuter dans le SQL Editor Supabase

ALTER TABLE invoices
  ADD COLUMN IF NOT EXISTS invoice_date DATE;
