package com.javaweb.dto.user;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class BaseDto {
    private Long id;
    private String createdDate;
    private String modifiedDate;
    private String createdBy;
    private String modifiedBy;
}
