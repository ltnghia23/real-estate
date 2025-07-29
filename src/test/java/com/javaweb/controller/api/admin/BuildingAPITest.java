package com.javaweb.controller.api.admin;

import com.javaweb.SpringBootWebApplication;
import org.junit.jupiter.api.BeforeEach;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.transaction.annotation.Transactional;

@Transactional
@SpringBootTest(classes = SpringBootWebApplication.class)
@ActiveProfiles("test")
class BuildingAPITest {

    @BeforeEach
    void setUp() {
    }
}