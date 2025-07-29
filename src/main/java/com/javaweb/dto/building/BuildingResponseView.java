package com.javaweb.dto.building;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.ArrayList;
import java.util.List;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
public class BuildingResponseView {
    private Long id;
    private String name;
    private String street;
    private String ward;
    private String structure;
    private Integer numberOfBasement;
    private Integer floorArea;
    private String direction;
    private Long level;
    private Integer rentPrice;
    private String rentPriceDescription;
    private String serviceFee;
    private String carFee;
    private String motorbikeFee;
    private String overtimeFee;
    private String waterFee;
    private String electricityFee;
    private String deposit;
    private String payment;
    private String rentTime;
    private String decorationTime;
    private Double brokerageFee;
    private String note;
    private String linkOfBuilding;
    private String map;
    private String image;
    private String managerName;
    private String managerPhoneNumber;

    private Long districtId;
    private String rentAreas;
    private List<String> typeCodes = new ArrayList<>();
}
