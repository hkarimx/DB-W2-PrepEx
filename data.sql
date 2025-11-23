INSERT INTO labels (name) VALUES
    ('Cake'),
    ('No-Bake'),
    ('Vegetarian'),
    ('Vegan'),
    ('Gluten-Free'),
    ('Japanese')
ON CONFLICT (name) DO NOTHING;


INSERT INTO recipes (title, description) VALUES
    ('No-Bake Cheesecake', 'Cheesecake without baking.'),
    ('Roasted Brussels Sprouts', 'Brussels sprouts with lemon and sesame.'),
    ('Mac & Cheese', 'Classic macaroni and cheese.'),
    ('Tamagoyaki Japanese Omelette', 'Japanese-style rolled omelette.'),
    ('Vegetarian Japanese Potato Salad', 'Potato salad that is vegetarian, vegan and Japanese.');


INSERT INTO recipe_labels (recipe_id, label_id)
SELECT r.id, l.id
FROM recipes r, labels l
WHERE r.title = 'No-Bake Cheesecake'
  AND l.name IN ('Cake', 'No-Bake', 'Vegetarian');


INSERT INTO recipe_labels (recipe_id, label_id)
SELECT r.id, l.id
FROM recipes r, labels l
WHERE r.title = 'Roasted Brussels Sprouts'
  AND l.name IN ('Vegan', 'Gluten-Free');


INSERT INTO recipe_labels (recipe_id, label_id)
SELECT r.id, l.id
FROM recipes r, labels l
WHERE r.title = 'Mac & Cheese'
  AND l.name = 'Vegetarian';


INSERT INTO recipe_labels (recipe_id, label_id)
SELECT r.id, l.id
FROM recipes r, labels l
WHERE r.title = 'Tamagoyaki Japanese Omelette'
  AND l.name IN ('Vegetarian', 'Japanese');


INSERT INTO recipe_labels (recipe_id, label_id)
SELECT r.id, l.id
FROM recipes r, labels l
WHERE r.title = 'Vegetarian Japanese Potato Salad'
  AND l.name IN ('Vegetarian', 'Vegan', 'Japanese');


INSERT INTO ingredients (name) VALUES
    ('Condensed milk'),
    ('Cream Cheese'),
    ('Lemon Juice'),
    ('Pie Crust'),
    ('Cherry Jam'),
    ('Brussels Sprouts'),
    ('Sesame seeds'),
    ('Pepper'),
    ('Salt'),
    ('Olive oil'),
    ('Macaroni'),
    ('Butter'),
    ('Flour'),
    ('Milk'),
    ('Shredded Cheddar cheese'),
    ('Eggs'),
    ('Soy sauce'),
    ('Sugar'),
    ('Potato'),
    ('Vinegar')
ON CONFLICT (name) DO NOTHING;


INSERT INTO recipe_ingredients (recipe_id, ingredient_id, measurement)
SELECT r.id, i.id, NULL
FROM recipes r, ingredients i
WHERE r.title = 'No-Bake Cheesecake'
  AND i.name IN ('Condensed milk', 'Cream Cheese', 'Lemon Juice', 'Pie Crust', 'Cherry Jam');


INSERT INTO recipe_ingredients (recipe_id, ingredient_id, measurement)
SELECT r.id, i.id, NULL
FROM recipes r, ingredients i
WHERE r.title = 'Roasted Brussels Sprouts'
  AND i.name IN ('Brussels Sprouts', 'Lemon Juice', 'Sesame seeds', 'Pepper', 'Salt', 'Olive oil');


INSERT INTO recipe_ingredients (recipe_id, ingredient_id, measurement)
SELECT r.id, i.id, NULL
FROM recipes r, ingredients i
WHERE r.title = 'Mac & Cheese'
  AND i.name IN ('Macaroni', 'Butter', 'Flour', 'Salt', 'Pepper', 'Milk', 'Shredded Cheddar cheese');


INSERT INTO recipe_ingredients (recipe_id, ingredient_id, measurement)
SELECT r.id, i.id, NULL
FROM recipes r, ingredients i
WHERE r.title = 'Tamagoyaki Japanese Omelette'
  AND i.name IN ('Eggs', 'Soy sauce', 'Sugar', 'Salt', 'Olive oil');


INSERT INTO recipe_ingredients (recipe_id, ingredient_id, measurement)
SELECT r.id, i.id, NULL
FROM recipes r, ingredients i
WHERE r.title = 'Vegetarian Japanese Potato Salad'
  AND i.name IN ('Potato', 'Salt', 'Pepper', 'Olive oil', 'Vinegar');



INSERT INTO steps (recipe_id, step_order, instruction) VALUES
    ((SELECT id FROM recipes WHERE title = 'No-Bake Cheesecake'), 1, 'Beat cream cheese.'),
    ((SELECT id FROM recipes WHERE title = 'No-Bake Cheesecake'), 2, 'Add condensed milk and lemon juice.'),
    ((SELECT id FROM recipes WHERE title = 'No-Bake Cheesecake'), 3, 'Pour into crust and top with jam.');


INSERT INTO steps (recipe_id, step_order, instruction) VALUES
    ((SELECT id FROM recipes WHERE title = 'Roasted Brussels Sprouts'), 1, 'Preheat oven.'),
    ((SELECT id FROM recipes WHERE title = 'Roasted Brussels Sprouts'), 2, 'Mix ingredients.'),
    ((SELECT id FROM recipes WHERE title = 'Roasted Brussels Sprouts'), 3, 'Bake on tray.');


INSERT INTO steps (recipe_id, step_order, instruction) VALUES
    ((SELECT id FROM recipes WHERE title = 'Mac & Cheese'), 1, 'Cook macaroni.'),
    ((SELECT id FROM recipes WHERE title = 'Mac & Cheese'), 2, 'Make cheese sauce.'),
    ((SELECT id FROM recipes WHERE title = 'Mac & Cheese'), 3, 'Combine and serve.');


INSERT INTO steps (recipe_id, step_order, instruction) VALUES
    ((SELECT id FROM recipes WHERE title = 'Tamagoyaki Japanese Omelette'), 1, 'Beat eggs with soy sauce and sugar.'),
    ((SELECT id FROM recipes WHERE title = 'Tamagoyaki Japanese Omelette'), 2, 'Cook in layers and roll.');


INSERT INTO steps (recipe_id, step_order, instruction) VALUES
    ((SELECT id FROM recipes WHERE title = 'Vegetarian Japanese Potato Salad'), 1, 'Boil potatoes.'),
    ((SELECT id FROM recipes WHERE title = 'Vegetarian Japanese Potato Salad'), 2, 'Mix with dressing.');
