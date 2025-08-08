package com.javaweb.repository.custom;



import com.javaweb.dto.building.GetBuildingRequest;
import com.javaweb.entity.BuildingEntity;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;


public interface BuildingRepositoryCustom {
    Page<BuildingEntity> findBuilding(GetBuildingRequest request, Pageable pageable) throws IllegalAccessException;
}
