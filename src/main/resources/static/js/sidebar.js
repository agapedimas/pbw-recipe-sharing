function setActiveState(navigationItems) {
    const currentPath = location.pathname.replace(/\/$/, "") || "/";

    // Urutan dari akhir ke awal, karena dicari match terakhir yang benar
    for (let i = navigationItems.length - 1; i >= 0; i--) {
        const item = navigationItems[i];
        if (!item.href)
            continue;

        const itemPath = new URL(item.href).pathname.replace(/\/$/, "") || "/";
        const matches = 
            itemPath === "/"
                ? currentPath === "/"
                : currentPath === itemPath
                || currentPath.startsWith(itemPath + "/");

        if (matches) {
            item.classList.add("active");
            break;
        }
    }
}

function searchKeyDown(event) {
    if (event.key === "Enter")
        location.href = "/search?query=" + encodeURIComponent(this.value);
}

const navigationItems = [
    ...document.querySelectorAll("#sidebarMainList a"),
    ...document.querySelectorAll("#sidebarCategoryList a"),
    ...document.querySelectorAll("#sidebarFooterList a")
];

setActiveState(navigationItems);