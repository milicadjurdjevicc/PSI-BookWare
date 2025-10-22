$(document).ready(function(){
    $("#edit-button").click(function(){
        let username = $("#username").val()
        let nickname = $("#nickname").val()
        let email = $("#email").val()

        let iconInput = $("#icon")[0];
        let iconFile = iconInput.files[0];

        let error = ""

        let formData = new FormData()
        formData.append("username", username)
        formData.append("nickname", nickname)
        formData.append("email", email)
        formData.append("icon", iconFile)
        formData.append("csrfmiddlewaretoken", getCookie("csrftoken"))

        $.ajax({
            url: '/update_user/',
            type: "POST",
            data: formData,
            processData: false,
            contentType: false,
            success: function(response) {
                //ovde posle skloni alert
                $("#edit-user-modal").modal("hide");
                location.reload();
            },
            error: function(xhr) {
                const response = xhr.responseJSON;
                error = response.error
                $("#edit-error-msg").text(error);
            }
        })
    })
    $("#password-button").click(function(){
        let current = $("#current-password").val();
        let new1 = $("#new-password1").val();
        let new2 = $("#new-password2").val();
        let error = ""
        $.ajax({
            url: '/change_password/',
            type: "POST",
            data:{
                current: current,
                new1: new1,
                new2: new2,
                csrfmiddlewaretoken: getCookie("csrftoken")
            },
            success: function(response) {
                //ovde posle skloni alert
                $("#passwordChange").modal("hide");
                console.log(new1);
                location.reload();
            },
            error: function(xhr) {
                const response = xhr.responseJSON;
                error = response.error //52
                $("#password-error-msg").text(error);
            }
        })
    })
    $("#vip-button").click(function(){
        let msg = $("#messageContent").val()
        console.log(msg)
        $.ajax({
            url: '/vip_request/',
            type: "POST",
            data:{
                message: msg,
                csrfmiddlewaretoken: getCookie("csrftoken")
            },
            success: function(response) {
                //ovde posle skloni alert
                $("#passwordChange").modal("hide");
                location.reload();
            },
        })
    })
})

function getCookie(name) {
    let cookieValue = null;
    if (document.cookie && document.cookie !== "") {
        const cookies = document.cookie.split(";");
        for (let cookie of cookies) {
            cookie = cookie.trim();
            if (cookie.startsWith(name + "=")) {
                cookieValue = decodeURIComponent(cookie.slice(name.length + 1));
                break;
            }
        }
    }
    return cookieValue;
}