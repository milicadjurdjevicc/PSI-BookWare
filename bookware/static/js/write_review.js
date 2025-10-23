document.addEventListener("DOMContentLoaded", function() {
    const toggleBtn = document.getElementById("toggleReviewBtn");
    const formContainer = document.getElementById("reviewFormContainer");

    toggleBtn.addEventListener("click", function() {
    if (!formContainer.classList.contains("show")) {
        formContainer.classList.add("show");
        formContainer.style.display = "block";
        toggleBtn.textContent = "▲ Hide Review Form";
    } else {
        formContainer.classList.remove("show");
        setTimeout(() => formContainer.style.display = "none", 400);
        toggleBtn.textContent = "✍️ Write a Review";
    }
});
});