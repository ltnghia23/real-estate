package com.javaweb.service;

import com.javaweb.dto.building.AssignBuildingRequest;
import com.javaweb.dto.building.BuildingResponse;
import com.javaweb.dto.building.GetBuildingRequest;
import com.javaweb.dto.building.UpdateBuildingRequest;
import com.javaweb.dto.common.ApiResponse;
import com.javaweb.dto.response.UserResponseDTO;
import com.javaweb.entity.BuildingEntity;
import org.springframework.data.domain.Pageable;

import java.util.List;

public interface BuildingService {
    ApiResponse<?> findBuildings(GetBuildingRequest request, Pageable pageable) throws IllegalAccessException;

    ApiResponse<BuildingResponse> createBuilding(UpdateBuildingRequest request);

    void deleteBuilding(List<Long> ids);

    ApiResponse<BuildingResponse> updateBuilding(UpdateBuildingRequest request);

    ApiResponse<?> findById(Long id);

    ApiResponse<List<UserResponseDTO>> getStaffsAssigned(Long id);

    ApiResponse<?> assignBuilding(Long buildingId, AssignBuildingRequest request);
}
