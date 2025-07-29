package com.javaweb.repository.custom.impl;

import com.javaweb.dto.building.GetBuildingRequest;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.repository.custom.BuildingRepositoryCustom;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.Query;
import java.util.ArrayList;
import java.util.List;

@Repository
public class BuildingRepositoryImpl implements BuildingRepositoryCustom {

    private final EntityManager entityManager;

    @Autowired
    public BuildingRepositoryImpl(EntityManager entityManager) {
        this.entityManager = entityManager;
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<BuildingEntity> findBuilding(GetBuildingRequest request) {
        StringBuilder query = new StringBuilder("SELECT DISTINCT b.* FROM building b ");
        List<Object> queryParams = new ArrayList<>();

        createJoinQuery(query, request);
        query.append(" WHERE 1=1 ");
        createWhereQuery(query, request, queryParams);
        String myRequest = query.toString();
        System.out.println(myRequest);
        System.out.println("Hello");

        Query nativeQuery = entityManager.createNativeQuery(query.toString(), BuildingEntity.class);

        for (int i = 0; i < queryParams.size(); i++) {
            nativeQuery.setParameter(i + 1, queryParams.get(i));
        }

        return nativeQuery.getResultList();
    }

    private void createJoinQuery(StringBuilder query, GetBuildingRequest request) {
        if (request.getAreaFrom() != null || request.getAreaTo() != null) {
            query.append(" JOIN rentarea ra ON b.id = ra.buildingid ");
        }
        if (request.getStaffId() != null) {
            query.append(" JOIN assignmentbuilding ab ON b.id = ab.buildingid ");
        }
        if (request.getTypeCode() != null && !request.getTypeCode().isEmpty()) {
            query.append(" JOIN buildingrenttype brt ON b.id = brt.buildingid ");
            query.append(" JOIN renttype rt ON brt.renttypeid = rt.id ");
        }
    }

    private void createWhereQuery(StringBuilder query, GetBuildingRequest request, List<Object> queryParams) {
        if (notBlank(request.getName())) {
            query.append(" AND b.name LIKE ? ");
            queryParams.add("%" + request.getName().trim() + "%");
        }

        if (request.getFloorArea() != null) {
            query.append(" AND b.floorarea = ? ");
            queryParams.add(request.getFloorArea());
        }

        if (request.getDistrictId() != null) {
            query.append(" AND b.districtid = ? ");
            queryParams.add(request.getDistrictId());
        }

        if (notBlank(request.getWard())) {
            query.append(" AND b.ward LIKE ? ");
            queryParams.add("%" + request.getWard().trim() + "%");
        }

        if (notBlank(request.getStreet())) {
            query.append(" AND b.street LIKE ? ");
            queryParams.add("%" + request.getStreet().trim() + "%");
        }

        if (request.getNumberOfBasement() != null) {
            query.append(" AND b.numberofbasement = ? ");
            queryParams.add(request.getNumberOfBasement());
        }

        if (notBlank(request.getManagerName())) {
            query.append(" AND b.managername LIKE ? ");
            queryParams.add("%" + request.getManagerName().trim() + "%");
        }

        if (notBlank(request.getManagerPhoneNumber())) {
            query.append(" AND b.managerphonenumber LIKE ? ");
            queryParams.add("%" + request.getManagerPhoneNumber().trim() + "%");
        }

        if (notBlank(request.getDirection())) {
            query.append(" AND b.direction = ? ");
            queryParams.add(request.getDirection().trim());
        }

        if (request.getLevel() != null) {
            query.append(" AND b.level = ? ");
            queryParams.add(request.getLevel());
        }

        if (request.getStaffId() != null) {
            query.append(" AND ab.staffid = ? ");
            queryParams.add(request.getStaffId());
        }

        if (request.getAreaFrom() != null) {
            query.append(" AND ra.value >= ? ");
            queryParams.add(request.getAreaFrom());
        }

        if (request.getAreaTo() != null) {
            query.append(" AND ra.value <= ? ");
            queryParams.add(request.getAreaTo());
        }

        if (request.getRentPriceFrom() != null) {
            query.append(" AND b.rentprice >= ? ");
            queryParams.add(request.getRentPriceFrom());
        }

        if (request.getRentPriceTo() != null) {
            query.append(" AND b.rentprice <= ? ");
            queryParams.add(request.getRentPriceTo());
        }

        if (request.getTypeCode() != null && !request.getTypeCode().isEmpty()) {
            query.append(" AND (");
            for (int i = 0; i < request.getTypeCode().size(); i++) {
                if (i > 0) query.append(" OR ");
                query.append(" rt.code LIKE ? ");
                queryParams.add("%" + request.getTypeCode().get(i) + "%");
            }
            query.append(")");
        }
    }

    private boolean notBlank(String s) {
        return s != null && !s.trim().isEmpty();
    }
}
