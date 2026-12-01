sidebarSearchInput.addEventListener("keydown", function(event) {
    if (event.key == "Enter") {
        location.href = "/search?query=" + encodeURIComponent(this.value);
    }
})

// items = [a, a, a, ...]
const items = [...sidebarMainList.children, ...sidebarFooterList.children]

for (let i = items.length - 1; i >= 0; i--) {
    const item = items[i];
    const itemUrl = new URL(item.href);
    const itemPath = itemUrl.pathname;
    const currentPath = location.pathname;
    
    if (currentPath.startsWith(itemPath)) {
        item.classList.add("active");
        break;
    }
}