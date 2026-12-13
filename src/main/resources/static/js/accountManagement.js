async function deleteAccount(event) {
    event.preventDefault(); 

    const isOk = await showConfirmationAsync(
        "Are you sure you want to delete this account?",
        "Recipes they post will also be deleted."
    );

    if (isOk) {
        event.target.submit(); 
    }
}