sidebarSearchInput.addEventListener("keydown", function(event) {
    if (event.key === "Enter") {
        location.href = "/search?query=" + encodeURIComponent(this.value);
    }
});

const currentPath = location.pathname.replace(/\/$/, "") || "/";
const navigationLinks = [
    ...document.querySelectorAll("#sidebarMainList a"),
    ...document.querySelectorAll("#sidebarCategoryList a"),
    ...document.querySelectorAll("#sidebarAdminList a"),
    ...document.querySelectorAll("#sidebarFooterList a")
];

for (const link of navigationLinks) {
    const linkPath = new URL(link.href).pathname.replace(/\/$/, "") || "/";
    const matches = linkPath === "/"
        ? currentPath === "/"
        : currentPath === linkPath || currentPath.startsWith(linkPath + "/");
    if (matches) {
        link.classList.add("active");
    }
}
