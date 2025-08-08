<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>

<html>
<head>
    <title>Title</title>
</head>
<body>

<div class="main-content" style="font-family: 'Times New Roman', Times, serif;">


    <div class="main-content-inner">
        <div class="breadcrumbs" id="breadcrumbs">
            <script type="text/javascript">
                try {
                    ace.settings.check('breadcrumbs', 'fixed')
                } catch (e) {
                }
            </script>

            <ul class="breadcrumb">
                <li>
                    <i class="ace-icon fa fa-home home-icon"></i>
                    <a href="#">Home</a>
                </li>
                <li class="active">Dashboard</li>
            </ul><!-- /.breadcrumb -->
        </div>

        <div class="page-content">
            <div class="ace-settings-container" id="ace-settings-container">

                <div class="ace-settings-box clearfix" id="ace-settings-box">
                    <div class="pull-left width-50">
                        <div class="ace-settings-item">
                            <div class="pull-left">
                                <select id="skin-colorpicker" class="hide">
                                    <option data-skin="no-skin" value="#438EB9">#438EB9</option>
                                    <option data-skin="skin-1" value="#222A2D">#222A2D</option>
                                    <option data-skin="skin-2" value="#C6487E">#C6487E</option>
                                    <option data-skin="skin-3" value="#D0D0D0">#D0D0D0</option>
                                </select>
                            </div>
                            <span>&nbsp; Choose Skin</span>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-navbar"/>
                            <label class="lbl" for="ace-settings-navbar"> Fixed Navbar</label>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-sidebar"/>
                            <label class="lbl" for="ace-settings-sidebar"> Fixed Sidebar</label>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-breadcrumbs"/>
                            <label class="lbl" for="ace-settings-breadcrumbs"> Fixed Breadcrumbs</label>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-rtl"/>
                            <label class="lbl" for="ace-settings-rtl"> Right To Left (rtl)</label>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-add-container"/>
                            <label class="lbl" for="ace-settings-add-container">
                                Inside
                                <b>.container</b>
                            </label>
                        </div>
                    </div><!-- /.pull-left -->

                    <div class="pull-left width-50">
                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-hover"/>
                            <label class="lbl" for="ace-settings-hover"> Submenu on Hover</label>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-compact"/>
                            <label class="lbl" for="ace-settings-compact"> Compact Sidebar</label>
                        </div>

                        <div class="ace-settings-item">
                            <input type="checkbox" class="ace ace-checkbox-2" id="ace-settings-highlight"/>
                            <label class="lbl" for="ace-settings-highlight"> Alt. Active Item</label>
                        </div>
                    </div><!-- /.pull-left -->
                </div><!-- /.ace-settings-box -->
            </div><!-- /.ace-settings-container -->

            <div class="page-header">
                <h1>
                    Building details
                </h1>
            </div><!-- /.page-header -->

        </div><!-- /.page-content -->


        <!-- code here -->
        <div class="row">
            <div class="col-xs-12">
                <form:form id="form-edit" method="GET" action="/admin/building-edit" modelAttribute="modelUpdate">
                    <form:hidden path="id"/>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">Building name</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="name"/>
                            <span class="error-message" style="color: red" id="nameError"></span>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">District</label>
                        <div class="col-xs-2">
                            <form:select path="districtId" class="form-control">
                                <form:option value="">--Select district--</form:option>
                                <form:options items="${districts}"/>
                            </form:select>
                        </div>
                        <span class="error-message" style="color: red" id="districtError"></span>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">Ward</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="ward"/>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">Street</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="street"/>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">Structure</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="structure"/>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">Number of basement</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="numberOfBasement"/>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">Direction</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="direction"/>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">Level</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="level"/>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">Floor area</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="floorArea"/>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">Rent area</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="rentAreas"/>
                            <span class="error-message" style="color: red" id="rentAreaError"></span>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">Rent price</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="rentPrice"/>
                            <span class="error-message" style="color: red" id="rentPriceError"></span>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">Rent price description</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="rentPriceDescription"/>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">Service fee</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="serviceFee"/>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">Car fee</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="carFee"/>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label">Motorbike fee</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="motorbikeFee"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">Overtime fee</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="overtimeFee"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">Electric fee</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="electricityFee"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">Water fee</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="waterFee"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">Deposit</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="deposit"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">payment</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="payment"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">Rent time</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="rentTime"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">Decoration time</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="decorationTime"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">Manager name</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="managerName"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">Manager phone number</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="managerPhoneNumber"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">Building type</label>
                        <div class="col-xs-9">
                            <form:checkboxes path="typeCodes" items="${typeCodes}"/>
                            <span class="error-message" style="color: red" id="typeCodeError"></span>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">Brokerage fee</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="brokerageFee"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">Note</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="note"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-xs-3 control-label">Image</label>
                        <div class="col-xs-9">
                            <form:input class="form-control" path="image"/>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-xs-3 control-label"></label>
                        <div class="col-xs-9">
                            <c:if test="${not empty modelUpdate.id}">
                                <button type="button" class="btn btn-warning" id="btnUpdateBuilding">
                                    Update building
                                </button>
                            </c:if>

                            <c:if test="${empty modelUpdate.id}">
                                <button type="button" class="btn btn-primary" id="btnAddBuilding">
                                    Create building
                                </button>
                            </c:if>

                            <a href="building-list">
                                <button type="button" class="btn btn-danger">
                                    Cancel
                                </button>
                            </a>

                        </div>
                    </div>

                </form:form>
            </div>
        </div>

    </div><!-- /.main-content -->

    <a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse">
        <i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
    </a>

</div>


<script>

    $('#btnAddBuilding').click(function () {
        var formData = $('#form-edit').serializeArray();
        var json = {};
        var typeCode = [];
        $.each(formData, function (i, it) {
            if (it.name !== 'typeCodes') {
                json[it.name] = it.value;
            } else {
                typeCode.push(it.value);
            }
        })
        json['typeCodes'] = typeCode;

        validateBuilding(json);

        if (!json['id']) {
            addBuilding(json);
        } else {
            updateBuilding(json);
        }
    });


    $('#btnUpdateBuilding').click(function (){
        var formData = $('#form-edit').serializeArray();
        var json = {};
        var typeCode = [];
        $.each(formData, function (i, it) {
            if (it.name !== 'typeCodes') {
                json[it.name] = it.value;
            } else {
                typeCode.push(it.value);
            }
        })
        json['typeCodes'] = typeCode;

        validateBuilding(json);
        updateBuilding(json);
    })

    function addBuilding(json) {
        $.ajax({
            type: "POST",
            url: "/api/buildings",
            data: JSON.stringify(json),
            dataType: "json", // Dữ liệu server trả về là JSON
            contentType: "application/json", // Gửi dữ liệu dạng JSON
            success: function (response) {
                alert(response.message);
                window.location.href="/admin/building-list";

            },
            error: function (response) {
                // alert(response.responseJSON.data.join('\n')); // Hiển thị lỗi nhiều dòng
                alert(response.message);
            }
        });
    }

    function updateBuilding(json) {
        $.ajax({
            type: "PUT",
            url: "/api/buildings",
            data: JSON.stringify(json),
            dataType: "json",
            contentType: "application/json",
            success: function (response) {
                alert(response.message);
            },
            error: function (response) {
                alert(response.message);
            }
        });
    }

    function validateBuilding(json) {
        $('.error-message').html('');
        if (json['name'] === '') {
            $('#nameError').after('<span style="color: red" class="error-message">Building name cannot be left blank.</span>');
        }
        if (json['district'] === '') {
            $('#districtError').after('<span style="color: red" class="error-message">District cannot be left blank.</span>');
        }
        if (json['rentAreas'] === '') {
            $('#rentAreaError').after('<span style="color: red" class="error-message">Rent area cannot be left blank.</span>');
        }
        if (json['rentPrice'] === '') {
            $('#rentPriceError').after('<span style="color: red" class="error-message">Rent price cannot be left blank.</span>');
        }
        if (json['typeCodes'].length === 0) {
            $('#typeCodeError').html('Type code cannot be left blank.');
        }
    }
</script>
</body>
</html>
