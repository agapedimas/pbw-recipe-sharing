const currentPath = location.pathname.replace(/\/$/, "") || "/";
const navigationLinks = [
    ...document.querySelectorAll("#navigationMainList a")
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
