package com.javaweb.service.impl;

import com.javaweb.dto.common.ApiResponse;
import com.javaweb.entity.DistrictEntity;
import com.javaweb.repository.DistrictRepository;
import com.javaweb.service.DistrictService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class DistrictServiceImpl implements DistrictService {

    private final DistrictRepository districtRepository;

    @Override
    public ApiResponse<?> findAll() {
        List<DistrictEntity> districts = districtRepository.findAll();
        Map<Long, String> response = new HashMap<>();
        districts.forEach(district -> response.put(district.getId(), district.getName()));
        return new ApiResponse<>(response, "Fetched district successfully", LocalDateTime.now());
    }

}
