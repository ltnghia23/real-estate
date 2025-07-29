package com.javaweb.repository;

import com.javaweb.entity.RentTypeEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface RentTypeRepository extends JpaRepository<RentTypeEntity, Long> {
    List<RentTypeEntity> findByCodeIn(List<String> rentTypes);
}
