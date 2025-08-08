package com.javaweb.controller.web.admin;

import com.javaweb.dto.building.BuildingResponseView;
import com.javaweb.dto.building.GetBuildingRequest;
import com.javaweb.dto.common.ApiResponse;
import com.javaweb.service.BuildingService;
import com.javaweb.service.DistrictService;
import com.javaweb.service.RentTypeService;
import com.javaweb.service.impl.UserService;
import com.javaweb.utils.PaginationUtils;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import static com.javaweb.constant.SystemConstant.*;

@Controller(value = "buildingControllerOfAdmin")
@RequiredArgsConstructor
public class BuildingController {

    private final BuildingService buildingService;
    private final DistrictService districtService;
    private final UserService userService;
    private final RentTypeService rentTypeService;

    @GetMapping("admin/building-list")
    public ModelAndView findBuilding(
            @ModelAttribute GetBuildingRequest getBuildingRequest,
            @RequestParam(name = "tableList_p", defaultValue = 1 + "", required = false) Integer pageDisplayTag,
            @RequestParam(name = "pageSize", defaultValue = DEFAULT_SIZE + "", required = false) Integer size,
            @RequestParam(name = "sortBy", defaultValue = DEFAULT_SORT_BY, required = false) String sortBy,
            @RequestParam(name = "sortOrder", defaultValue = "desc", required = false) String sortDir

    ) throws IllegalAccessException {
        ModelAndView mav = new ModelAndView("admin/building/list");
        int page = Math.max(0, pageDisplayTag - 1);

        Pageable pageable = PageRequest.of(page, size,
                Sort.by(Sort.Order.desc("createdDate"), Sort.Order.desc("modifiedDate")));

        ApiResponse<?> response = buildingService.findBuildings(getBuildingRequest, pageable);

        mav.addObject("modelSearch", getBuildingRequest);
        mav.addObject("pageData", response.getData());
        mav.addObject("districts", districtService.findAll().getData());
        mav.addObject("typeCodes", rentTypeService.getAllRentTypes().getData());
        mav.addObject("staffs", userService.getAllStaffs().getData());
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
