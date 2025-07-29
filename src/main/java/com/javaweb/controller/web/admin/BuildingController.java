package com.javaweb.controller.web.admin;

import com.javaweb.dto.building.BuildingResponseView;
import com.javaweb.dto.building.GetBuildingRequest;
import com.javaweb.dto.common.ApiResponse;
import com.javaweb.service.BuildingService;
import com.javaweb.service.DistrictService;
import com.javaweb.service.RentTypeService;
import com.javaweb.service.impl.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

@Controller(value = "buildingControllerOfAdmin")
@RequiredArgsConstructor
public class BuildingController {

    private final BuildingService buildingService;
    private final DistrictService districtService;
    private final UserService userService;
    private final RentTypeService rentTypeService;

    @GetMapping("admin/building-list")
    public ModelAndView findBuilding(@ModelAttribute GetBuildingRequest getBuildingRequest) throws IllegalAccessException {
        ModelAndView mav = new ModelAndView("admin/building/list");
        ApiResponse<?> response = buildingService.findBuildings(getBuildingRequest);

        mav.addObject("modelSearch", getBuildingRequest);
        mav.addObject("buildings", response.getData());
        mav.addObject("districts", districtService.findAll().getData());
        mav.addObject("typeCodes", rentTypeService.getAllRentTypes().getData());
        return mav;
    }

    @GetMapping("/admin/building-edit")
    public ModelAndView editBuildingPage(@RequestParam(required = false) Long id) {
        ModelAndView mav = new ModelAndView("admin/building/edit");
        if (id != null) {
            ApiResponse<?> building = buildingService.findById(id);
            mav.addObject("modelUpdate", building.getData());
        } else {
            mav.addObject("modelUpdate", new BuildingResponseView());
        }
        mav.addObject("districts", districtService.findAll().getData());
        mav.addObject("staffs", userService.getAllStaffs().getData());
        mav.addObject("typeCodes", rentTypeService.getAllRentTypes().getData());
        return mav;
    }


}
