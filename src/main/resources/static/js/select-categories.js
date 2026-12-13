const categorySelect = document.getElementById("categorySelect");
const categoryLabel = document.getElementById("categorySelectLabel");
const categoryCheckboxes = document.getElementById("categoryCheckboxes");

function updateCategoryLabel() {
    const selectedCount = categoryCheckboxes.querySelectorAll(
        "input[name='categoryIds']:checked"
    ).length;

    categoryLabel.textContent = selectedCount > 0
        ? `Categories (${selectedCount})`
        : "Categories";
}

categorySelect.onclick = function() {
    const dialogContent = document.createElement("div");
    dialogContent.classList.add("categories");
    dialogContent.innerHTML = categoryCheckboxes.innerHTML;

    const confirmButton = document.createElement("button");
    confirmButton.classList.add("primary");
    confirmButton.innerText = "Done";

    confirmButton.onclick = function() {
        const selectedIds = Array.from(
            dialogContent.querySelectorAll("input[name='categoryIds']:checked")
        ).map(input => input.value);

        categoryCheckboxes.querySelectorAll("input[name='categoryIds']").forEach(input => {
            input.checked = selectedIds.includes(input.value);
        });

        updateCategoryLabel();
    };

    const cancelButton = document.createElement("button");
    cancelButton.innerText = "Cancel";

    showDialog(
        "Filter Categories",
        dialogContent,
        confirmButton,
        cancelButton
    );
};

updateCategoryLabel();