<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>

<html>
<head>
    <title>Register</title>
</head>
<body>

<section class="gradient-custom form-register py-2" style="background-color: #2c7659;">
    <div class="container">
        <div class="row d-flex justify-content-center align-items-center h-100">
            <div class="col-12 col-md-8 col-lg-6 col-xl-5">
                <form:form id="form-register" modelAttribute="registrationRequest">
                    <div class="card text-white" style="border-radius: 1rem; background-color: #35bf76;">
                        <div class="card-body p-2 px-5 text-center">
                            <div class="md-5 md-4 mt-4 pb-2">
                                <h2 class="fw-bold mb-2 text-uppercase">Create an account</h2>
                                <p class="text-white-50 mb-2">Please enter your Information</p>

                                <div class="row">
                                    <div class="col-md-6 mb-2">
                                        <div class="form-outline">
                                            <label class="form-label">First name</label>
                                            <form:input path="firstName" class="form-control"/>
                                        </div>
                                        <span id="firstNameError" class="error-message" style="color:red"></span>
                                    </div>
                                    <div class="col-md-6 mb-2">
                                        <div class="form-outline">
                                            <label class="form-label">Last name</label>
                                            <form:input path="lastName" class="form-control"/>
                                            <span id="lastNameError" class="error-message" style="color:red"></span>
                                        </div>

                                    </div>
                                </div>

                                <div class="d-md-flex flex-md-column justify-content-start mb-4 py-2">
                                    <h6 class="mb-2">Gender</h6>
                                    <div>
                                        <form:select path="gender" id="gender" class="form-select">
                                            <form:option value="">--Select gender--</form:option>
                                            <form:options items="${genderOptions}"/>
                                        </form:select>
                                        <span id="genderError" class="error-message" style="color:red"></span>
                                    </div>
                                </div>

                                <div class="form-outline form-white mb-2">
                                    <label class="form-label">Username</label>
                                    <form:input path="username" class="form-control"/>
                                    <span id="usernameError" class="error-message" style="color:red"></span>
                                </div>

                                <div class="form-outline form-white mb-2">
                                    <label class="form-label">Password</label>
                                    <form:password path="password" class="form-control"/>
                                    <span id="passwordError" class="error-message" style="color:red"></span>
                                </div>

                                <div class="form-outline form-white mb-2">
                                    <label class="form-label">Confirm Password</label>
                                    <form:password path="confirmPassword" class="form-control"/>
                                    <span id="confirmPasswordError" class="error-message" style="color:red"></span>
                                </div>

                                <div class="d-flex justify-content-center mb-2">
                                    <div class="form-check">
                                        <input
                                                class="form-check-input me-2"
                                                type="checkbox"
                                                id="termsAccepted"
                                                name="termsAccepted"
                                                value="yes"
                                                required
                                        />
                                        <label class="form-check-label" for="termsAccepted">
                                            I agree to all statements in
                                            <a href="/terms" class="text-white text-decoration-underline">Terms of Service</a>
                                        </label>
                                        <span id="termsError" class="error-message" style="color:red"></span>
                                    </div>
                                </div>



                                <button id="btnRegister" class="btn btn-outline-light btn-lg px-5" type="button">Register</button>

                                <div class="d-flex justify-content-center text-center mt-2 pt-1">
                                    <a href="#!" class="login-extension text-white"><i
                                            class="fab fa-facebook-f fa-lg"></i></a>
                                    <a href="#!" class="login-extension text-white"><i
                                            class="fab fa-twitter fa-lg mx-4 px-2"></i></a>
                                    <a href="#!" class="login-extension text-white"><i
                                            class="fab fa-google fa-lg"></i></a>
                                </div>

                                <p class="text-center text-muted mt-2 mb-0">Have already an account? <a href="/login"
                                                                                                        class="fw-bold text-body"><u
                                        style="color: white ;">Login here</u></a></p>

                            </div>
                        </div>
                    </div>
                </form:form>
            </div>
        </div>
    </div>
</section>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"
        integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo="
        crossorigin="anonymous"></script>
<script>

    $('#btnRegister').on('click', function () {
        const formData = $('#form-register').serializeArray();
        const json = {};
        $.each(formData, function (i, it) { json[it.name] = it.value; });
        json['termsAccepted'] = $('#termsAccepted').is(':checked');

        $('.error-message').html('')
        let hasErr = false;
        if (!json['firstName']) {
            $('#firstNameError').html('First name cannot be blank.');
            hasErr = true;
        }
        if (!json['lastName']) {
            $('#lastNameError').html('Last name cannot be blank.');
            hasErr = true;
        }
        if (!json['gender']) {
            $('#genderError').html('Please select gender.');
            hasErr = true;
        }
        if (!json['username']) {
            $('#usernameError').html('Username cannot be blank.');
            hasErr = true;
        }
        if (!json['password']) {
            $('#passwordError').html('Password cannot be blank.');
            hasErr = true;
        } else if (json['password'].length < 8) {
            $('#passwordError').html('Password must be at least 8 characters.');
            hasErr = true;
        }
        if (!json['confirmPassword']) {
            $('#confirmPasswordError').html('Please re-enter password.');
            hasErr = true;
        }
        if (json['password'] && json['confirmPassword'] && json['password'] !== json['confirmPassword']) {
            $('#confirmPasswordError').html('Passwords do not match.');
            hasErr = true;
        }
        if (!json['termsAccepted']) {
            $('#termsError').html('You must accept the Terms of Service.');
            hasErr = true;
        }
        if (hasErr) return;

        $.ajax({
            type: 'POST',
            url: '/api/user/register',
            data: JSON.stringify(json),
            dataType: 'json',
            contentType: 'application/json',
            success: function (res) {
                alert(res.message);
                window.location.href = '/login';
            },
            error: function () { alert('Create account failed'); }
        });
    });
</script>
</body>
</html>
