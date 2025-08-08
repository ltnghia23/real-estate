package com.javaweb.dto.user;

import com.fasterxml.jackson.annotation.JsonIgnore;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UserResponse extends BaseDto {
    private String username;
    @JsonIgnore
    private String password;
    private String phone;
    private String email;
    private Integer status;
}
