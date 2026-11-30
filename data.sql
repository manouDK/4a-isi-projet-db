
-- Projet : Pol-eat-heck
-- Description : Insertion des données fictives de test

PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;


-- Insertion des utilisateurs

INSERT INTO user (id_user, password, name)
VALUES
    ('U1', '001', 'Miguel'),
    ('U2', '002', 'Ahmad'),
    ('U3', '003', 'Kagou'),
    ('U4', '004', 'Merveille'),
    ('U5', '005', 'Manuella');


-- Insertion des utilisateurs standards
-- 0 : compte non bloqué
-- 1 : compte bloqué

INSERT INTO standard_user (id_user, password, name, state)
VALUES
    ('U1', '001', 'Miguel', 0),
    ('U2', '002', 'Ahmad', 0),
    ('U3', '003', 'Kagou', 0),
    ('U4', '004', 'Merveille', 1);


-- Insertion de l'administrateur

INSERT INTO administrator (id_user, password, name)
VALUES
    ('U5', '005', 'Manuella');


-- Insertion des produits
-- Les prix sont exprimés en centimes d'euros

INSERT INTO product
    (id_product, price, name, stock, availability)
VALUES
    ('P1', 350, 'Tender poulet', 30, 1),
    ('P2', 300, 'Swing poulet', 25, 1),
    ('P3', 450, 'Poulet roti', 20, 1),
    ('P4', 150, 'Poulet braise', 40, 1),
    ('P5', 100, 'Poulet mayo', 50, 1),
    ('P6', 180, 'Nugget poulet', 35, 1),
    ('P7', 200, 'Muffin chocolat', 20, 1),
    ('P8', 150, 'Cookie', 25, 1),
    ('P9', 400, 'Orangina', 15, 1),
    ('P10', 250, 'Tiramisu', 0, 0);


-- Insertion des menus

INSERT INTO menu
    (id_menu, price, name, availability, start_date, end_date)
VALUES
    ('M1', 550, 'Menu nugget poulet', 1, NULL, NULL),
    ('M2', 650, 'Menu poulet roti', 1, NULL, NULL),
    ('M3', 600, 'Menu de la semaine', 1,
     '2026-12-07', '2026-12-11'),
    ('M4', 500, 'Menu special vendredi', 1,
     '2026-12-04', '2026-12-04');





-- Insertion des jours de fermeture

INSERT INTO closure (id_closure, closure_date, reason)
VALUES
    ('F1', '2026-12-25', 'Noel'),
    ('F2', '2027-01-01', 'Nouvel an');


-- Composition du menu nugget poulet

INSERT INTO menu_product (id_product, id_menu, quantity)
VALUES
    ('P6', 'M1', 2),
    ('P8', 'M1', 1);


-- Composition du menu poulet roti

INSERT INTO menu_product (id_product, id_menu, quantity)
VALUES
    ('P3', 'M2', 1),
    ('P9', 'M2', 1);












-- Composition du menu de la semaine

INSERT INTO menu_product (id_product, id_menu, quantity)
VALUES
    ('P1', 'M3', 1),
    ('P4', 'M3', 1),
    ('P7', 'M3', 1);


-- Composition du menu special vendredi

INSERT INTO menu_product (id_product, id_menu, quantity)
VALUES
    ('P2', 'M4', 1),
    ('P5', 'M4', 1),
    ('P8', 'M4', 2);


-- Insertion des commandes fictives

-- Insertion des commandes fictives

INSERT INTO customer_order
    (order_date, pickup_date, unit_price, status,
     id_user, id_product, id_menu)
VALUES
    ('2026-11-30', '2026-12-04', 350,
     'RESERVED', 'U1', 'P1', NULL),

    ('2026-11-30', '2026-12-03', 550,
     'RESERVED', 'U2', NULL, 'M1'),

    ('2026-11-23', '2026-11-24', 450,
     'COLLECTED', 'U3', 'P3', NULL),

    ('2026-11-20', '2026-11-21', 650,
     'NO_SHOW', 'U4', NULL, 'M2'),

    ('2026-11-28', '2026-12-12', 150,
     'CANCELLED', 'U1', 'P4', NULL),

    ('2026-11-30', '2026-12-04', 500,
     'RESERVED', 'U3', NULL, 'M4');

COMMIT;
