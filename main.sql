SELECT p1.category, p1.name, p1.price
FROM products p1
INNER JOIN (
  SELECT category, MIN(price) as min_price
  FROM products
  GROUP BY category
) p2
ON p1.category = p2.category AND p1.price = p2.min_price
INNER JOIN categories c
ON p1.category = c.id
WHERE c.name IN (
  SELECT name
  FROM categories
  GROUP BY name
  HAVING COUNT(id) > 1
)
ORDER BY p1.category, p1.name, p1.price
LIMIT 100;

SELECT p1.category, p1.name, p1.price
FROM products p1
INNER JOIN (
  SELECT category, MIN(price) as min_price
  FROM products
  GROUP BY category
) p2
ON p1.category = p2.category AND p1.price = p2.min_price
INNER JOIN categories c
ON p1.category = c.id
WHERE c.name NOT IN (
  SELECT name
  FROM categories
  GROUP BY name
  HAVING COUNT(id) = 1
)
ORDER BY p1.category, p1.name, p1.price
LIMIT 100;

SELECT p1.category, p1.name, p1.price
FROM products p1
INNER JOIN (
  SELECT category, MIN(price) as min_price
  FROM products
  GROUP BY category
) p2
ON p1.category = p2.category AND p1.price = p2.min_price
INNER JOIN categories c
ON p1.category = c.id
WHERE p1.price < 1000
ORDER BY p1.category, p1.name, p1.price
LIMIT 100;

SELECT p1.category, p1.name, p1.price
FROM products p1
INNER JOIN (
  SELECT category, MIN(price) as min_price
  FROM products
  GROUP BY category
) p2
ON p1.category = p2.category AND p1.price = p2.min_price
INNER JOIN categories c
ON p1.category = c.id
WHERE p1.category IN (
  SELECT id
  FROM categories
  GROUP BY id
  HAVING COUNT(name) > 1
)
ORDER BY p1.category, p1.name, p1.price
LIMIT 100;

SELECT p1.category, p1.name, p1.price
FROM products p1
INNER JOIN (
  SELECT category, MIN(price) as min_price
  FROM products
  GROUP BY category
) p2
ON p1.category = p2.category AND p1.price = p2.min_price
INNER JOIN categories c
ON p1.category = c.id
WHERE p1.price > 500
ORDER BY p1.category, p1.name, p1.price
LIMIT 100;