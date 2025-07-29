package com.javaweb.controller.api.admin;

import com.javaweb.dto.building.AssignBuildingRequest;
import com.javaweb.dto.building.BuildingResponse;
import com.javaweb.dto.building.UpdateBuildingRequest;
import com.javaweb.dto.common.ApiResponse;
import com.javaweb.service.BuildingService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import javax.validation.Valid;
import java.time.LocalDateTime;
import java.util.List;

@RestController
@RequestMapping("/api/buildings")
@RequiredArgsConstructor
public class BuildingAPI {

    private final BuildingService buildingService;

    @PostMapping
    public ApiResponse<BuildingResponse> createBuilding(
            @Valid @RequestBody UpdateBuildingRequest request
    ) {
        return buildingService.createBuilding(request);
    }

    @PutMapping
    public ResponseEntity<ApiResponse<BuildingResponse>> updateBuilding(
            @Valid @RequestBody UpdateBuildingRequest request
    ) {
        ApiResponse<BuildingResponse> response = buildingService.updateBuilding(request);
        return ResponseEntity.ok(response);
    }

    @DeleteMapping("/{ids}")
    public ApiResponse<BuildingResponse> deleteBuilding(
            @PathVariable List<Long> ids
    ) {
        buildingService.deleteBuilding(ids);
        return new ApiResponse<>(null, "Delete building successfully", LocalDateTime.now());
    }

    @GetMapping("/{id}/staffs")
    public ApiResponse<?> getStaffs(@PathVariable Long id) {
        return buildingService.getStaffsAssigned(id);
    }

    @PutMapping("/{id}")
    public ApiResponse<?> assignBuildingToStaff(
            @PathVariable Long id,
            @RequestBody AssignBuildingRequest request
    ) {
        return buildingService.assignBuilding(id, request);
    }
}
