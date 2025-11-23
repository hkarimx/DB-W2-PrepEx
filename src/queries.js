const { runQuery, close } = require("./db");

async function vegetarianWithPotatoes() {
    await runQuery(
        "Vegetarian recipes with potatoes",
        `
    SELECT DISTINCT r.title
    FROM recipes r
    JOIN recipe_labels rl ON rl.recipe_id = r.id
    JOIN labels l ON l.id = rl.label_id
    JOIN recipe_ingredients ri ON ri.recipe_id = r.id
    JOIN ingredients i ON i.id = ri.ingredient_id
    WHERE l.name = 'Vegetarian'
      AND LOWER(i.name) LIKE 'potato%';
    `
    );
}


async function cakesNoBake() {
    await runQuery(
        "Cakes that do NOT need baking",
        `
    SELECT r.title
    FROM recipes r
    JOIN recipe_labels rl ON rl.recipe_id = r.id
    JOIN labels l ON l.id = rl.label_id
    WHERE l.name IN ('Cake', 'No-Bake')
    GROUP BY r.id, r.title
    HAVING COUNT(DISTINCT l.name) = 2;
    `
    );
}


async function veganJapanese() {
    await runQuery(
        "Vegan AND Japanese recipes",
        `
    SELECT r.title
    FROM recipes r
    JOIN recipe_labels rl ON rl.recipe_id = r.id
    JOIN labels l ON l.id = rl.label_id
    WHERE l.name IN ('Vegan', 'Japanese')
    GROUP BY r.id, r.title
    HAVING COUNT(DISTINCT l.name) = 2;
    `
    );
}

async function main() {
    await vegetarianWithPotatoes();
    await cakesNoBake();
    await veganJapanese();
    await close();
}

main().catch((err) => {
    console.error("Unexpected error:", err);
    close();
});
