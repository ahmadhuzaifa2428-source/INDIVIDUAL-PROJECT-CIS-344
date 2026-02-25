DROP DATABASE IF EXISTS mydb;
CREATE DATABASE mydb;
USE mydb;

CREATE TABLE Users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(200) NOT NULL UNIQUE,
  email VARCHAR(200) NOT NULL UNIQUE
);

CREATE TABLE recipes (
  recipe_id INT AUTO_INCREMENT PRIMARY KEY,
  author_user_id INT NOT NULL,
  title VARCHAR(200) NOT NULL,
  instructions TEXT NOT NULL,
  FOREIGN KEY (author_user_id)
    REFERENCES Users(user_id)
);

CREATE TABLE recipe_ingredients (
  ingredient_line_id INT AUTO_INCREMENT PRIMARY KEY,
  recipe_id INT NOT NULL,
  ingredient_text VARCHAR(300) NOT NULL,
  FOREIGN KEY (recipe_id)
    REFERENCES recipes(recipe_id)
);

CREATE TABLE recipe_tags (
  recipe_id INT NOT NULL,
  tag_name VARCHAR(100) NOT NULL,
  PRIMARY KEY (recipe_id, tag_name),
  FOREIGN KEY (recipe_id)
    REFERENCES recipes(recipe_id)
);

CREATE TABLE comments (
  comment_id INT AUTO_INCREMENT PRIMARY KEY,
  recipe_id INT NOT NULL,
  user_id INT NOT NULL,
  comment_text TEXT NOT NULL,
  FOREIGN KEY (recipe_id)
    REFERENCES recipes(recipe_id),
  FOREIGN KEY (user_id)
    REFERENCES Users(user_id)
);

CREATE TABLE ratings (
  rating_id INT AUTO_INCREMENT PRIMARY KEY,
  recipe_id INT NOT NULL,
  user_id INT NOT NULL,
  rating_value INT NOT NULL,
  FOREIGN KEY (recipe_id)
    REFERENCES recipes(recipe_id),
  FOREIGN KEY (user_id)
    REFERENCES Users(user_id),
  UNIQUE (recipe_id, user_id)
);

INSERT INTO Users (username, email) VALUES
('mike1','mike@email.com'),
('sara2','sara@email.com'),
('alex3','alex@email.com'),
('emma4','emma@email.com'),
('noah5','noah@email.com');

INSERT INTO recipes (author_user_id, title, instructions) VALUES
(1,'Chicken Alfredo','Boil pasta, cook chicken, mix with sauce, serve.'),
(2,'Pancakes','Mix ingredients, heat pan, pour batter, flip, serve.'),
(3,'Spaghetti Bolognese','Cook beef, add tomato sauce, simmer, serve over pasta.'),
(4,'Caesar Salad','Chop lettuce, add dressing, croutons, parmesan, toss.'),
(5,'Grilled Cheese','Butter bread, add cheese, grill until golden brown.');

INSERT INTO recipe_ingredients (recipe_id, ingredient_text) VALUES
(1,'2 chicken breasts'),
(1,'250g pasta'),
(1,'1 cup alfredo sauce'),
(2,'2 cups flour'),
(2,'1 cup milk'),
(2,'2 eggs'),
(3,'200g ground beef'),
(3,'1 cup tomato sauce'),
(3,'Spaghetti'),
(4,'Romaine lettuce'),
(4,'Caesar dressing'),
(4,'Croutons'),
(5,'2 slices bread'),
(5,'2 slices cheese'),
(5,'Butter');

INSERT INTO recipe_tags (recipe_id, tag_name) VALUES
(1,'Dinner'),
(1,'Italian'),
(2,'Breakfast'),
(3,'Dinner'),
(3,'Italian'),
(4,'Healthy'),
(4,'Lunch'),
(5,'Snack');

INSERT INTO comments (recipe_id, user_id, comment_text) VALUES
(1,2,'This was really good!'),
(2,1,'Easy and quick recipe.'),
(3,4,'Loved the flavor!'),
(4,5,'Very fresh and light.'),
(5,3,'Simple but delicious.');

INSERT INTO ratings (recipe_id, user_id, rating_value) VALUES
(1,2,5),
(2,1,4),
(3,4,5),
(4,5,4),
(5,3,5);

-- View all users
SELECT * FROM Users;

-- View all recipes
SELECT * FROM recipes;

-- View all ingredients
SELECT * FROM recipe_ingredients;

-- View all tags
SELECT * FROM recipe_tags;

-- View all comments
SELECT * FROM comments;

-- View all ratings
SELECT * FROM ratings;
