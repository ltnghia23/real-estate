package com.javaweb.repository.custom.impl;

import com.javaweb.dto.building.GetBuildingRequest;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.repository.custom.BuildingRepositoryCustom;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.Query;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Repository
public class BuildingRepositoryImpl implements BuildingRepositoryCustom {

    private final EntityManager entityManager;

    @Autowired
    public BuildingRepositoryImpl(EntityManager entityManager) {
        this.entityManager = entityManager;
    }

    @Override
    @SuppressWarnings("unchecked")
    public Page<BuildingEntity> findBuilding(GetBuildingRequest request, Pageable pageable) {
        StringBuilder selectQuery = new StringBuilder("SELECT DISTINCT b.* FROM building b ");
        StringBuilder countQuery = new StringBuilder("SELECT COUNT(DISTINCT b.id) FROM building b ");
        List<Object> params = new ArrayList<>();

        // JOIN
        createJoinQuery(selectQuery, request);
        createJoinQuery(countQuery, request);

        // WHERE
        selectQuery.append(" WHERE 1=1 ");
        countQuery.append(" WHERE 1=1 ");
        createWhereQuery(selectQuery, request, params);
        createWhereQuery(countQuery, request, new ArrayList<>(params)); // copy params

        // ORDER BY từ pageable
        if (pageable.getSort().isSorted()) {
            String sortClause = pageable.getSort().stream()
                    .map(order -> {
                        if ("createdDate".equalsIgnoreCase(order.getProperty())) {
                            // createdDate DESC, rồi modifiedDate DESC
                            return "b.createddate DESC, b.modifieddate DESC";
                        } else {
                            return "b." + order.getProperty() + " " + order.getDirection();
                        }
                    })
                    .collect(Collectors.joining(", "));
            selectQuery.append(" ORDER BY ").append(sortClause);
        } else {
            // Không truyền sort => mặc định ngày mới nhất lên đầu
            selectQuery.append(" ORDER BY b.createddate DESC, b.modifieddate DESC");
        }

        // Query lấy dữ liệu
        Query nativeQuery = entityManager.createNativeQuery(selectQuery.toString(), BuildingEntity.class);
        for (int i = 0; i < params.size(); i++) {
            nativeQuery.setParameter(i + 1, params.get(i));
        }
        nativeQuery.setFirstResult((int) pageable.getOffset());
        nativeQuery.setMaxResults(pageable.getPageSize());

        // Query đếm
        Query countNativeQuery = entityManager.createNativeQuery(countQuery.toString());
        for (int i = 0; i < params.size(); i++) {
            countNativeQuery.setParameter(i + 1, params.get(i));
        }
        long total = ((Number) countNativeQuery.getSingleResult()).longValue();

        return new PageImpl<>(nativeQuery.getResultList(), pageable, total);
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
