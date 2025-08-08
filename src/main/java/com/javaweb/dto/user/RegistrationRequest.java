package com.javaweb.dto.user;

import com.fasterxml.jackson.annotation.JsonIgnore;
import lombok.Getter;
import lombok.Setter;

import javax.validation.constraints.AssertTrue;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

@Getter @Setter
public class RegistrationRequest {
    @NotBlank(message = "First name cannot be blank")
    @Size(max = 50)
    private String firstName;

    @NotBlank(message = "Last name cannot be blank")
    @Size(max = 50)
    private String lastName;

    @NotNull(message = "Gender cannot be blank")
    private Gender gender;

    @NotBlank(message = "Username cannot be blank")
    @Size(min = 4, max = 50)
    private String username;

    @NotBlank(message = "Password cannot be blank")
    @Size(min = 8, max = 100, message = "Password ít nhất 8 ký tự")
    // @Pattern(regexp="^(?=.*[A-Z])(?=.*[a-z])(?=.*\\d).{8,}$",
    //          message="Password phải có chữ hoa, chữ thường và chữ số")
    private String password;

    @NotBlank(message = "Confirm password cannot be blank")
    private String confirmPassword;

    @AssertTrue(message = "You must agree term")
    private boolean termsAccepted;

    @AssertTrue(message = "Password mismatch")
    @JsonIgnore
    public boolean isPasswordMatched() {
        return password != null && password.equals(confirmPassword);
    }


}
