package com.javaweb.dto.building;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;
import java.util.List;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class UpdateBuildingRequest {
    private Long id;
    @NotBlank(message = "Building name is required")
    private String name;//
    @NotNull(message = "District id is required")
    private Long districtId;
    private String ward;//
    private String street;//
    private String structure;//
    private Integer numberOfBasement;//
    private Integer floorArea;//
    private String direction;//
    private Long level;//
    @NotNull(message = "RentPrice is required")
    private Integer rentPrice;//
    private String rentPriceDescription;//
    private Long serviceFee;
    private Long carFee;
    private Long motorbikeFee;
    private Long overtimeFee;
    private Long electricFee;
    private Long waterFee;
    private Long deposit;
    private String payment;
    private String rentTime;
    private String decorationTime;
    private String managerName;
    private String managerPhoneNumber;
    private Long brokerageFee;
    private String note;
    @Size(min = 1, message = "Required at least 1 rent type")
    private List<String> typeCodes;//
    @NotBlank(message = "Rent area is required")
    private String rentAreas;//
    private String image;
}