package com.javaweb.converter;

import com.javaweb.dto.building.BuildingResponse;
import com.javaweb.dto.building.BuildingResponseView;
import com.javaweb.dto.building.UpdateBuildingRequest;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.RentAreaEntity;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.stream.Collectors;

@Component
public class BuildingConverter {

    private final ModelMapper modelMapper;

    public BuildingConverter(ModelMapper modelMapper) {
        this.modelMapper = modelMapper;
    }


    public BuildingResponse toBuildingResponse(BuildingEntity entity) {
        BuildingResponse res = modelMapper.map(entity, BuildingResponse.class);
        String districtName = entity.getDistrict().getName();
        String rentAreas = entity.getRentAreas().stream()
                .map(RentAreaEntity::getValue)

                .map(String::valueOf)
                .collect(Collectors.joining(","));

        res.setAddress(String.format("%s, %s, %s",entity.getStreet(), entity.getWard(), districtName));
        res.setRentArea(rentAreas);
        return res;
    }

    public BuildingEntity toBuildingEntity(UpdateBuildingRequest request) {
        BuildingEntity buildingEntity = modelMapper.map(request, BuildingEntity.class);
        buildingEntity.setId(null);
        buildingEntity.setDistrict(null);
        buildingEntity.setRentAreas(new ArrayList<>());
        buildingEntity.setRentTypes(new ArrayList<>());
        return buildingEntity;
    }

    public void toBuildingEntityToUpdate(UpdateBuildingRequest request, BuildingEntity entity) {
        entity.setName(request.getName());
        entity.setStreet(request.getStreet());
        entity.setWard(request.getWard());
        entity.setStructure(request.getStructure());
        entity.setNumberOfBasement(request.getNumberOfBasement());
        entity.setFloorArea(request.getFloorArea());
        entity.setDirection(request.getDirection());
        entity.setLevel(request.getLevel());
        entity.setRentPrice(request.getRentPrice());
        entity.setRentPriceDescription(request.getRentPriceDescription());
        entity.setPayment(request.getPayment());
    }

    public BuildingResponseView toBuildingResponseView(BuildingEntity building){
        return modelMapper.map(building, BuildingResponseView.class);
    }
}
