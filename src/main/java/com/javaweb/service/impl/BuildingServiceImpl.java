package com.javaweb.service.impl;


import com.javaweb.converter.BuildingConverter;
import com.javaweb.dto.building.*;
import com.javaweb.dto.common.ApiResponse;
import com.javaweb.dto.common.PagingResponse;
import com.javaweb.dto.response.UserResponseDTO;
import com.javaweb.entity.*;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.DistrictRepository;
import com.javaweb.repository.RentTypeRepository;
import com.javaweb.repository.UserRepository;
import com.javaweb.service.BuildingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import javax.persistence.EntityNotFoundException;
import javax.transaction.Transactional;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
public class BuildingServiceImpl implements BuildingService {

    private final BuildingRepository buildingRepository;
    private final BuildingConverter buildingConverter;
    private final RentTypeRepository rentTypeRepository;
    private final DistrictRepository districtRepository;
    private final UserRepository userRepository;

    @Autowired
    public BuildingServiceImpl(BuildingRepository buildingRepository, BuildingConverter buildingConverter, DistrictRepository districtRepository, RentTypeRepository rentTypeRepository, UserRepository userRepository) {
        this.buildingRepository = buildingRepository;
        this.buildingConverter = buildingConverter;
        this.districtRepository = districtRepository;
        this.rentTypeRepository = rentTypeRepository;
        this.userRepository = userRepository;
    }

    @Override
    public ApiResponse<PagingResponse<BuildingResponse>> findBuildings(GetBuildingRequest request, Pageable pageable) throws IllegalAccessException {
        Page<BuildingEntity> buildingPage = buildingRepository.findBuilding(request, pageable);

        Page<BuildingResponse> dtoPage = buildingPage.map(buildingConverter::toBuildingResponse);

        return new ApiResponse<>(
                new PagingResponse<>(dtoPage),
                "Fetched all buildings successfully!",
                LocalDateTime.now()
        );
    }


    @Transactional
    @Override
    public ApiResponse<BuildingResponse> createBuilding(UpdateBuildingRequest request) {
        BuildingEntity buildingToCreate = buildingConverter.toBuildingEntity(request);

        DistrictEntity district = districtRepository.findById(request.getDistrictId()).orElseThrow(() -> new EntityNotFoundException("District not found with Id: " + request.getDistrictId()));
        buildingToCreate.setDistrict(district);


        List<RentAreaEntity> areas = Arrays.stream(request.getRentAreas().split(","))
                .map(String::trim)
                .map(Long::parseLong)
                .map(rentArea -> {
                    RentAreaEntity rentAreaEntity = new RentAreaEntity();
                    rentAreaEntity.setValue(rentArea);
                    rentAreaEntity.setBuilding(buildingToCreate);
                    return rentAreaEntity;
                })
                .collect(Collectors.toList());
        buildingToCreate.setRentAreas(areas);

        List<RentTypeEntity> rentTypes = rentTypeRepository.findByCodeIn(request.getTypeCodes());

        buildingToCreate.setRentTypes(rentTypes);
        buildingRepository.save(buildingToCreate);
        BuildingResponse buildingResponse = buildingConverter.toBuildingResponse(buildingToCreate);
        return new ApiResponse<>(buildingResponse, "Created " + buildingResponse.getName() + " successfully", LocalDateTime.now());
    }

    @Override
    public void deleteBuilding(List<Long> ids) {
//        List<BuildingEntity> buildings = buildingRepository.findAllById(ids);
//
//        for (BuildingEntity building : buildings) {
//            building.getRentTypes().forEach(rentType -> rentType.getBuildings().remove(building));
//            building.setRentTypes(new ArrayList<>());
//        }
//
//        buildingRepository.deleteAll(buildings);
        buildingRepository.deleteByIdIn(ids);
    }

    @Override
    public ApiResponse<BuildingResponse> updateBuilding(UpdateBuildingRequest request) {
        BuildingEntity buildingToUpdate = buildingRepository.findById(request.getId())
                .orElseThrow(() -> new EntityNotFoundException("Building with id: " + request.getId() + " not found!"));

        buildingConverter.toBuildingEntityToUpdate(request, buildingToUpdate);

        if (request.getDistrictId() != null) {
            DistrictEntity district = districtRepository.findById(request.getDistrictId())
                    .orElseThrow(() -> new EntityNotFoundException("District not found with Id: " + request.getDistrictId()));
            buildingToUpdate.setDistrict(district);
        }

        buildingToUpdate.getRentAreas().clear();
        List<RentAreaEntity> areas = Arrays.stream(request.getRentAreas().split(","))
                .map(String::trim)
                .map(Long::parseLong)
                .map(area -> {
                    RentAreaEntity rentAreaEntity = new RentAreaEntity();
                    rentAreaEntity.setValue(area);
                    rentAreaEntity.setBuilding(buildingToUpdate);
                    return rentAreaEntity;
                })
                .collect(Collectors.toList());
        buildingToUpdate.getRentAreas().addAll(areas);

        buildingToUpdate.getRentTypes().forEach(rentType -> rentType.getBuildings().remove(buildingToUpdate));

        List<RentTypeEntity> rentTypes = rentTypeRepository.findByCodeIn(request.getTypeCodes());
        rentTypes.forEach(rt -> rt.getBuildings().add(buildingToUpdate));
        buildingToUpdate.setRentTypes(new ArrayList<>(rentTypes));

        buildingRepository.save(buildingToUpdate);

        return new ApiResponse<>(null, buildingToUpdate.getName() + " updated successfully", LocalDateTime.now());
    }

    @Override
    public ApiResponse<?> findById(Long id) {
        BuildingEntity building = buildingRepository.findById(id).orElseThrow(()
                -> new EntityNotFoundException("Building with id: " + id + " not found"));

        BuildingResponseView response = buildingConverter.toBuildingResponseView(building);
        response.setDistrictId(building.getDistrict().getId());
        String rentAreas = building.getRentAreas().stream()
                .map(RentAreaEntity::getValue)
                .map(String::valueOf)
                .collect(Collectors.joining(","));
        response.setRentAreas(rentAreas);
        response.setTypeCodes(building.getRentTypes().stream().map(RentTypeEntity::getCode).collect(Collectors.toList()));
        return new ApiResponse<>(response, "Fetched building Success", LocalDateTime.now());
    }

    @Override
    public ApiResponse<List<UserResponseDTO>> getStaffsAssigned(Long id) {
//        BuildingEntity building = buildingRepository.findById(id)
//                .orElseThrow(() -> new EntityNotFoundException("Building with id: " + id + " not found!"));

        List<UserEntity> staffs = userRepository.findAllByRoles_CodeAndStatus("staff", 1);
        List<UserResponseDTO> userResponseDTOS = new ArrayList<>();

        for (UserEntity staff : staffs) {
            UserResponseDTO dto = new UserResponseDTO();
            dto.setId(staff.getId());
            dto.setName(staff.getUserName());

            boolean assigned = staff.getAssignmentBuilding().stream()
                    .anyMatch(ab -> ab.getBuilding().getId().equals(id));

            dto.setChecked(assigned ? "checked" : "");
            userResponseDTOS.add(dto);
        }
        return new ApiResponse<>(userResponseDTOS, "All staff fetched successfully", LocalDateTime.now());
    }

    @Override
    public ApiResponse<?> assignBuilding(Long buildingId, AssignBuildingRequest request) {
        BuildingEntity building = buildingRepository.findById(buildingId)
                .orElseThrow(() -> new EntityNotFoundException("Building with id: " + buildingId + " not found!"));

        building.getAssignmentBuildingEntities().clear();

        List<AssignmentBuildingEntity> assignments = request.getStaffIds().stream()
                .map(si -> {
                    UserEntity user = userRepository.findById(si).orElseThrow(() -> new EntityNotFoundException("user not found"));
                    AssignmentBuildingEntity assignmentBuilding = new AssignmentBuildingEntity();
                    assignmentBuilding.setBuilding(building);
                    assignmentBuilding.setUser(user);
                    return assignmentBuilding;
                }).collect(Collectors.toList());
        building.getAssignmentBuildingEntities().addAll(assignments);
        buildingRepository.save(building);

        return new ApiResponse<>(null, "Assigned " + building.getName() + " successfully", LocalDateTime.now());
    }
}
