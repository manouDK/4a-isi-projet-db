
-- Projet : Pol-eat-heck
-- Description : Requêtes SQL de l'application

PRAGMA foreign_keys = ON;


-- =============================================
-- 1. AUTHENTIFICATION
-- =============================================

-- Rechercher un utilisateur par son identifiant

SELECT id_user, password, name
FROM user
WHERE id_user = :username;


-- Vérifier si l'utilisateur est standard et son état

SELECT id_user, state
FROM standard_user
WHERE id_user = :username;


-- Vérifier si l'utilisateur est administrateur

SELECT id_user
FROM administrator
WHERE id_user = :username;


-- =============================================
-- 2. GESTION DES COMPTES
-- =============================================

-- Vérifier si un identifiant existe déjà

SELECT id_user
FROM user
WHERE id_user = :username;


-- Créer un compte utilisateur standard

BEGIN TRANSACTION;

INSERT INTO user (id_user, password, name)
VALUES (:username, :password, :name);

INSERT INTO standard_user (id_user, password, name, state)
VALUES (:username, :password, :name, 0);

COMMIT;


-- Modifier le mot de passe d'un utilisateur standard

BEGIN TRANSACTION;

UPDATE user
SET password = :new_password
WHERE id_user = :username;

UPDATE standard_user
SET password = :new_password
WHERE id_user = :username;

COMMIT;


-- Modifier le mot de passe d'un administrateur

BEGIN TRANSACTION;

UPDATE user
SET password = :new_password
WHERE id_user = :username;

UPDATE administrator
SET password = :new_password
WHERE id_user = :username;

COMMIT;


-- =============================================
-- 3. GESTION DES PRODUITS
-- =============================================

-- Afficher tous les produits

SELECT id_product, name, price, stock, availability
FROM product;


-- Afficher les produits disponibles

SELECT id_product, name, price, stock, availability
FROM product
WHERE availability = 1
AND stock > 0;


-- Rechercher un produit par son identifiant

SELECT *
FROM product
WHERE id_product = :id_product;


-- Ajouter un produit

INSERT INTO product
    (id_product, name, price, stock, availability)
VALUES
    (:id_product, :name, :price, :stock, :availability);


-- Modifier un produit

UPDATE product
SET name = :name,
    price = :price,
    stock = :stock,
    availability = :availability
WHERE id_product = :id_product;


-- Modifier la disponibilité d'un produit

UPDATE product
SET availability = :availability
WHERE id_product = :id_product;


-- Vérifier si un produit est utilisé dans une commande

SELECT id_order
FROM customer_order
WHERE id_product = :id_product;


-- Vérifier si un produit appartient à un menu

SELECT id_menu
FROM menu_product
WHERE id_product = :id_product;


-- Supprimer un produit non référencé

DELETE FROM product
WHERE id_product = :id_product;


-- =============================================
-- 4. GESTION DES MENUS
-- =============================================

-- Afficher tous les menus

SELECT id_menu, name, price, availability,
       start_date, end_date
FROM menu;


-- Afficher les menus disponibles à une date donnée

SELECT *
FROM menu
WHERE availability = 1
AND (
    (start_date IS NULL AND end_date IS NULL)
    OR
    (:pickup_date BETWEEN start_date AND end_date)
);


-- Rechercher un menu

SELECT *
FROM menu
WHERE id_menu = :id_menu;


-- Afficher les produits composant un menu

SELECT product.id_product,
       product.name,
       menu_product.quantity
FROM product
JOIN menu_product
ON product.id_product = menu_product.id_product
WHERE menu_product.id_menu = :id_menu;


-- Créer un menu et sa composition
-- Répéter l'insertion dans menu_product pour chaque produit

BEGIN TRANSACTION;

INSERT INTO menu
    (id_menu, name, price, availability, start_date, end_date)
VALUES
    (:id_menu, :name, :price, :availability,
     :start_date, :end_date);

INSERT INTO menu_product
    (id_product, id_menu, quantity)
VALUES
    (:id_product, :id_menu, :quantity);

COMMIT;


-- Modifier les informations d'un menu

UPDATE menu
SET name = :name,
    price = :price,
    availability = :availability,
    start_date = :start_date,
    end_date = :end_date
WHERE id_menu = :id_menu;


-- Ajouter un produit à un menu

INSERT INTO menu_product
    (id_product, id_menu, quantity)
VALUES
    (:id_product, :id_menu, :quantity);


-- Modifier la quantité d'un produit dans un menu

UPDATE menu_product
SET quantity = :quantity
WHERE id_menu = :id_menu
AND id_product = :id_product;


-- Retirer un produit d'un menu

DELETE FROM menu_product
WHERE id_menu = :id_menu
AND id_product = :id_product;


-- Modifier la disponibilité d'un menu

UPDATE menu
SET availability = :availability
WHERE id_menu = :id_menu;


-- Vérifier si un menu est utilisé dans une commande

SELECT id_order
FROM customer_order
WHERE id_menu = :id_menu;


-- Supprimer un menu non référencé par une commande

BEGIN TRANSACTION;

DELETE FROM menu_product
WHERE id_menu = :id_menu;

DELETE FROM menu
WHERE id_menu = :id_menu;

COMMIT;


-- =============================================
-- 5. GESTION DES FERMETURES
-- =============================================

-- Afficher les jours de fermeture

SELECT id_closure, closure_date, reason
FROM closure
ORDER BY closure_date;


-- Vérifier si une date correspond à un jour de fermeture

SELECT id_closure, reason
FROM closure
WHERE closure_date = :pickup_date;


-- Ajouter un jour de fermeture

INSERT INTO closure
    (id_closure, closure_date, reason)
VALUES
    (:id_closure, :closure_date, :reason);


-- Supprimer un jour de fermeture

DELETE FROM closure
WHERE id_closure = :id_closure;


-- =============================================
-- 6. GESTION DES STOCKS
-- =============================================

-- Vérifier le stock et la disponibilité d'un produit

SELECT stock, availability
FROM product
WHERE id_product = :id_product;


-- Vérifier le stock des produits composant un menu

SELECT product.id_product,
       product.name,
       product.stock,
       product.availability,
       menu_product.quantity
FROM product
JOIN menu_product
ON product.id_product = menu_product.id_product
WHERE menu_product.id_menu = :id_menu;


-- Rechercher les produits insuffisants ou indisponibles
-- dans un menu

SELECT product.id_product, product.name
FROM product
JOIN menu_product
ON product.id_product = menu_product.id_product
WHERE menu_product.id_menu = :id_menu
AND (
    product.stock < menu_product.quantity
    OR product.availability = 0
);


-- Décrémenter le stock d'un produit

UPDATE product
SET stock = stock - :quantity
WHERE id_product = :id_product
AND stock >= :quantity
AND availability = 1;


-- Restituer le stock d'un produit

UPDATE product
SET stock = stock + :quantity
WHERE id_product = :id_product;


-- =============================================
-- 7. GESTION DES COMMANDES
-- =============================================

-- Réserver un produit

INSERT INTO customer_order
    (order_date, pickup_date, unit_price, status,
     id_user, id_product, id_menu)
VALUES
    (:order_date, :pickup_date, :unit_price, 'RESERVED',
     :id_user, :id_product, NULL);


-- Réserver un menu

INSERT INTO customer_order
    (order_date, pickup_date, unit_price, status,
     id_user, id_product, id_menu)
VALUES
    (:order_date, :pickup_date, :unit_price, 'RESERVED',
     :id_user, NULL, :id_menu);


-- Consulter les commandes d'un utilisateur

SELECT customer_order.id_order,
       customer_order.order_date,
       customer_order.pickup_date,
       customer_order.unit_price,
       customer_order.status,
       customer_order.id_product,
       customer_order.id_menu,
       COALESCE(product.name, menu.name) AS name
FROM customer_order
LEFT JOIN product
ON customer_order.id_product = product.id_product
LEFT JOIN menu
ON customer_order.id_menu = menu.id_menu
WHERE customer_order.id_user = :id_user
ORDER BY customer_order.order_date DESC;


-- Rechercher une commande appartenant à un utilisateur

SELECT *
FROM customer_order
WHERE id_order = :id_order
AND id_user = :id_user;


-- Annuler une commande

UPDATE customer_order
SET status = 'CANCELLED'
WHERE id_order = :id_order
AND id_user = :id_user
AND status = 'RESERVED';


-- =============================================
-- 8. ADMINISTRATION
-- =============================================

-- Afficher les utilisateurs standards

SELECT id_user, name, state
FROM standard_user;


-- Bloquer un utilisateur

UPDATE standard_user
SET state = 1
WHERE id_user = :id_user;


-- Débloquer un utilisateur

UPDATE standard_user
SET state = 0
WHERE id_user = :id_user;


-- Afficher toutes les commandes

SELECT customer_order.id_order,
       customer_order.order_date,
       customer_order.pickup_date,
       customer_order.unit_price,
       customer_order.status,
       customer_order.id_user,
       user.name AS customer_name,
       customer_order.id_product,
       customer_order.id_menu,
       COALESCE(product.name, menu.name) AS name
FROM customer_order
JOIN user
ON customer_order.id_user = user.id_user
LEFT JOIN product
ON customer_order.id_product = product.id_product
LEFT JOIN menu
ON customer_order.id_menu = menu.id_menu
ORDER BY customer_order.pickup_date;


-- Afficher les commandes non honorées

SELECT *
FROM customer_order
WHERE status = 'NO_SHOW';


-- Marquer une commande comme récupérée

UPDATE customer_order
SET status = 'COLLECTED'
WHERE id_order = :id_order
AND status = 'RESERVED';


-- Marquer une commande comme non honorée

UPDATE customer_order
SET status = 'NO_SHOW'
WHERE id_order = :id_order
AND status = 'RESERVED';
