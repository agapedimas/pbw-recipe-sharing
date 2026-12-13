const canvas = document.getElementById("categoryChart");

if (canvas) {
    const ctx = canvas.getContext("2d");
    const data = window.categoryStatistics || [];

    const width = canvas.width;

    // Spacing
    const rowHeight = 45;
    const paddingTop = 25;
    const paddingBottom = 35;
    const paddingLeft = 170;
    const paddingRight = 40;

    canvas.height = paddingTop + paddingBottom
        + data.length * rowHeight;

    const height = canvas.height;
    const chartWidth = width - paddingLeft - paddingRight;

    if (data.length === 0) {
        ctx.font = "16px";
        ctx.textAlign = "center";
        ctx.fillText("No category data available", width / 2, height / 2);
    } else {
        const counts = data.map(item => Number(item.recipe_count) || 0);
        const highestCount = Math.max(...counts, 1);
        const axisMax = Math.ceil(highestCount / 5) * 5;

        // Garis vertikal + label
        ctx.font = "12px";
        ctx.textAlign = "center";
        ctx.textBaseline = "middle";

        for (let i = 0; i <= 5; i++) {
            const value = (axisMax / 5) * i;
            const x = paddingLeft + (chartWidth / 5) * i;

            ctx.beginPath();
            ctx.moveTo(x, paddingTop);
            ctx.lineTo(x, height - paddingBottom);
            ctx.strokeStyle = "#dddddd";
            ctx.stroke();

            ctx.fillStyle = "#333333";
            ctx.fillText(value, x, height - paddingBottom + 18);
        }

        // bar chart horizontal setiap kategori
        data.forEach((item, index) => {
            const count = counts[index];
            const barHeight = 24;
            const barWidth = (count / axisMax) * chartWidth;

            const x = paddingLeft;
            const y = paddingTop + index * rowHeight
                + (rowHeight - barHeight) / 2;

            // Nama kategorinya
            ctx.fillStyle = "#333333";
            ctx.textAlign = "right";
            ctx.fillText(item.name, paddingLeft - 10, y + barHeight / 2);

            // Gambar bar nya
            ctx.fillStyle = "#4F46E5";
            ctx.fillRect(x, y, barWidth, barHeight);

            // recipe count
            ctx.fillStyle = "#222222";
            ctx.textAlign = "left";
            ctx.fillText(count, x + barWidth + 8, y + barHeight / 2);
        });
    }
}

async function deleteCategory(event) {
    event.preventDefault(); 

    const isOk = await showConfirmationAsync(
        "Are you sure you want to delete this category?",
        "Recipes using this category will not be deleted."
    );

    if (isOk) {
        event.target.submit(); 
    }
}