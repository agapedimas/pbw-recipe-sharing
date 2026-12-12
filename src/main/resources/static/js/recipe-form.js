(() => {
    const rows = document.getElementById("ingredientRows");
    const addButton = document.getElementById("addIngredient");
    if (!rows || !addButton) return;

    const updateRow = (row, index) => {
        const fields = [
            ["ingredient-name", "ingredientNames", "text", "Name", "e.g. Flour", "255"],
            ["ingredient-quantity", "quantities", "number", "Quantity", "e.g. 250", null],
            ["ingredient-unit", "units", "text", "Unit", "g, ml, tbsp", "50"],
            ["ingredient-notes", "notes", "text", "Notes", "Optional", "255"]
        ];
        fields.forEach(([idPrefix, name, type, labelText, placeholder, maxLength]) => {
            const input = row.querySelector(`[name="${name}"]`);
            const id = `${idPrefix}-${index}`;
            input.id = id;
            input.type = type;
            input.name = name;
            input.placeholder = placeholder;
            if (maxLength) input.maxLength = Number(maxLength);
            if (name === "quantities") {
                input.min = "0.01";
                input.max = "99999999.99";
                input.step = "0.01";
            }
            const label = input.previousElementSibling;
            label.htmlFor = id;
            label.textContent = labelText;
        });
    };

    const createRow = () => {
        const row = document.createElement("div");
        row.className = "ingredient-row";
        row.innerHTML = `
            <label>Name</label><input class="ingredient-name" name="ingredientNames" type="text" maxlength="255" placeholder="e.g. Flour">
            <label>Quantity</label><input name="quantities" type="number" min="0.01" max="99999999.99" step="0.01" placeholder="e.g. 250">
            <label>Unit</label><input name="units" type="text" maxlength="50" placeholder="g, ml, tbsp">
            <label>Notes</label><input name="notes" type="text" maxlength="255" placeholder="Optional">
            <button class="remove-ingredient" type="button" aria-label="Remove ingredient">−</button>`;
        return row;
    };

    const renumberRows = () => {
        rows.querySelectorAll(".ingredient-row").forEach(updateRow);
    };

    addButton.addEventListener("click", () => {
        rows.append(createRow());
        renumberRows();
        rows.lastElementChild.querySelector(".ingredient-name").focus();
    });

    rows.addEventListener("click", event => {
        const removeButton = event.target.closest(".remove-ingredient");
        if (!removeButton) return;
        const row = removeButton.closest(".ingredient-row");
        if (rows.querySelectorAll(".ingredient-row").length === 1) {
            row.querySelectorAll("input").forEach(input => input.value = "");
            return;
        }
        row.remove();
        renumberRows();
    });

    renumberRows();
})();
