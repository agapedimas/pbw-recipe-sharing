function showDialog(title, content, primaryButton, secondaryButton) {
    const titleElement = document.createElement("h1");
    titleElement.classList.add("title");
    if (title instanceof HTMLElement)
        titleElement.innerText = title.innerText;
    else
        titleElement.innerText = title;

    const contentElement = document.createElement("div");
    contentElement.classList.add("content");
    contentElement.append(content);

    const buttonsContainer = document.createElement("div");
    buttonsContainer.classList.add("buttons");
    buttonsContainer.append(primaryButton, secondaryButton);

    const dialogContainer = document.createElement("div");
    dialogContainer.classList.add("dialog");
    dialogContainer.append(titleElement, contentElement, buttonsContainer);
    
    function onbuttonclick() {
        dialogContainer.classList.add("hidden");
        setTimeout(function() {
            dialogContainer.remove();
        }, 200);
    }

    if (primaryButton)
        primaryButton.addEventListener("click", onbuttonclick);

    if (secondaryButton)
        secondaryButton.addEventListener("click", onbuttonclick);

    document.body.append(dialogContainer);
}

function showConfirmationAsync(title, message) {
    return new Promise(async function(resolve){
        const okButton = document.createElement("button");
        okButton.classList.add("primary");
        okButton.innerText = "OK";
        okButton.onclick = function() {
            alertCallback(true);
        }

        const cancelButton = document.createElement("button");
        cancelButton.innerText = "Cancel";
        cancelButton.onclick = function() {
            alertCallback(false);
        }
    
        const alertCallback = function(isOk) {
            resolve(isOk);
        }

        showDialog(title, message, okButton, cancelButton);
    })
}