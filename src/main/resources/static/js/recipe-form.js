(() => {
    const rows = document.getElementById("ingredientList");
    const addButton = document.getElementById("addIngredientButton");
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
        const row = document.createElement("li");
        row.innerHTML = `
            <div>
                <label>Name</label>
                <input class="ingredient-name" name="ingredientNames" type="text" maxlength="255" placeholder="e.g. Flour">
            </div>
            <div>
                <label>Quantity</label>
                <input name="quantities" type="number" min="0.01" max="99999999.99" step="0.01" placeholder="e.g. 250">
            </div>
            <div>
                <label>Unit</label>
                <input name="units" type="text" maxlength="50" placeholder="g, ml, tbsp">
            </div>
            <div>
                <label>Notes</label>
                <input name="notes" type="text" maxlength="255" placeholder="Optional">
            </div>
            <button class="remove-ingredient icon" type="button">&#xe738;</button>`;
        return row;
    };

    const renumberRows = () => {
        rows.querySelectorAll("li").forEach(updateRow);
    };

    addButton.addEventListener("click", () => {
        rows.append(createRow());
        renumberRows();
        rows.lastElementChild.querySelector(".ingredient-name").focus();
    });

    rows.addEventListener("click", event => {
        const removeButton = event.target.closest(".remove-ingredient");
        if (!removeButton) return;
        const row = removeButton.closest("li");
        if (rows.querySelectorAll("li").length === 1) {
            row.querySelectorAll("input").forEach(input => input.value = "");
            return;
        }
        row.remove();
        renumberRows();
    });

    renumberRows();
})();
