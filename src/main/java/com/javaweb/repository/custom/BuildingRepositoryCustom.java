package com.javaweb.repository.custom;



import com.javaweb.dto.building.GetBuildingRequest;
import com.javaweb.entity.BuildingEntity;

import java.util.List;

public interface BuildingRepositoryCustom {
    List<BuildingEntity> findBuilding(GetBuildingRequest request) throws IllegalAccessException;
}
