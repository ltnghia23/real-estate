package com.javaweb.service.impl;

import com.javaweb.dto.common.ApiResponse;
import com.javaweb.entity.RentTypeEntity;
import com.javaweb.repository.RentTypeRepository;
import com.javaweb.service.RentTypeService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class RentTypeServiceImpl implements RentTypeService {
    private final RentTypeRepository rentTypeRepository;

    @Override
    public ApiResponse<?> getAllRentTypes() {
        List<RentTypeEntity> rentTypes = rentTypeRepository.findAll();
        Map<String, String> responses = new HashMap<>();
        rentTypes.forEach(rentType -> responses.put(rentType.getCode(), rentType.getName()));
        return new ApiResponse<>(responses, "Fetched all rent types successfully", LocalDateTime.now());
    }
}
