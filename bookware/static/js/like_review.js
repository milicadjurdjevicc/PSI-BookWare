function likeReview(reviewId, csrfToken) {
    fetch(`/like_review/${reviewId}/`, {
        method: "POST",
        headers: {
            "X-CSRFToken": csrfToken,
        },
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            location.reload(); // osvežavanje stranice da se vidi novi broj lajkova
        } else if (data.error) {
            alert(data.error);
        }
    })
    .catch(error => console.error("Error liking review:", error));
}