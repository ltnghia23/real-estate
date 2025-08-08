package com.javaweb.dto.user;


import com.fasterxml.jackson.annotation.JsonCreator;
import lombok.Getter;

import java.util.LinkedHashMap;
import java.util.Map;

@Getter
public enum Gender {
    MALE("Male"), FEMALE("Female"), OTHER("Other");

    private final String label;
    Gender(String label) { this.label = label; }

    public static Map<String, String> options() {
        Map<String, String> map = new LinkedHashMap<>();
        for (Gender g : values()) map.put(g.name(), g.getLabel());
        return map;
    }

    @JsonCreator
    public static Gender fromValue(String value) {
        return Gender.valueOf(value.toUpperCase());
    }
}
