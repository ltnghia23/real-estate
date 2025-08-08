<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>

<html>
<head>
    <title>Building List</title>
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
                    Building List
                </h1>
            </div><!-- /.page-header -->

        </div><!-- /.page-content -->


        <div class="row">

            <div class="col-xs-12">
                <div class="widget-box">
                    <div class="widget-header">
                        <h4 class="widget-title">Search</h4>

                        <span class="widget-toolbar">

														<a href="#" data-action="reload">
															<i class="ace-icon fa fa-refresh"></i>
														</a>

														<a href="#" data-action="collapse">
															<i class="ace-icon fa fa-chevron-up"></i>
														</a>

														<a href="#" data-action="close">
															<i class="ace-icon fa fa-times"></i>
														</a>
													</span>
                    </div>

                    <div class="widget-body" style="display: block;">
                        <div class="widget-main">
                            <form:form id="listForm" method="GET" action="/admin/building-list"
                                       modelAttribute="modelSearch">
                                <div class="row">
                                    <div class="form-group">
                                        <div class="col-xs-12">
                                            <div class="col-xs-6">
                                                <label> Building name </label>
                                                <form:input path="name" class="form-control"/>
                                            </div>
                                            <div class="col-xs-6">
                                                <label> Floor area </label>
                                                <form:input path="floorArea" class="form-control"/>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <div class="col-xs-12">
                                            <div class="col-xs-2">
                                                <label> District </label>
                                                <form:select path="districtId" class="form-control">
                                                    <form:option value="">--Select district--</form:option>
                                                    <form:options items="${districts}"/>
                                                </form:select>
                                            </div>
                                            <div class="col-xs-5">
                                                <label> Ward </label>
                                                <form:input path="ward" class="form-control"/>
                                            </div>
                                            <div class="col-xs-5">
                                                <label> Street </label>
                                                <form:input path="street" class="form-control"/>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <div class="col-xs-12">
                                            <div class="col-xs-4">
                                                <label> Number of basement </label>
                                                <form:input path="numberOfBasement" class="form-control"/>
                                            </div>
                                            <div class="col-xs-4">
                                                <label> Direction </label>
                                                <form:input path="direction" class="form-control"/>
                                            </div>
                                            <div class="col-xs-4">
                                                <label> Rank </label>
                                                <form:input path="level" class="form-control"/>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <div class="col-xs-12">
                                            <div class="col-xs-3">
                                                <label> Rent area from </label>
                                                <form:input path="areaFrom" class="form-control"/>
                                            </div>
                                            <div class="col-xs-3">
                                                <label> Rent area to </label>
                                                <form:input path="areaTo" class="form-control"/>
                                            </div>
                                            <div class="col-xs-3">
                                                <label> Rent Price from </label>
                                                <form:input path="rentPriceFrom" class="form-control"/>
                                            </div>
                                            <div class="col-xs-3">
                                                <label> Rent price to </label>
                                                <form:input path="rentPriceTo" class="form-control"/>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <div class="col-xs-12">

                                            <div class="col-xs-5">
                                                <label> Manager name </label>
                                                <form:input path="managerName" class="form-control"/>
                                            </div>
                                            <div class="col-xs-5">
                                                <label> manager phone </label>
                                                <form:input path="managerPhoneNumber" class="form-control"/>
                                            </div>
                                            <div class="col-xs-2">
                                                <label> Staff </label>
                                                <form:select path="staffId" class="form-control">
                                                    <form:option value="">--Select staff--</form:option>
                                                    <form:options items="${staffs}"/>
                                                </form:select>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <div class="col-xs-12">
                                            <div class="col-xs-5">
                                                <form:checkboxes path="typeCode" items="${typeCodes}"/>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <div class="col-xs-12">
                                            <div class="col-xs-6">
                                                <button id="btnSearchBuilding" type="button"
                                                        class="btn btn-primary btn-sm">
                                                    <span class="ace-icon fa fa-search icon-on-right bigger-110"></span>
                                                    Search
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </form:form>

                        </div>
                    </div>

                </div>

                <div class="pull-right">
                    <a href="/admin/building-edit">
                        <button class="btn btn-app btn-success btn-xs" title="Add new building">
                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" fill="currentColor"
                                 class="bi bi-building-add" viewBox="0 0 16 16">
                                <path d="M12.5 16a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7m.5-5v1h1a.5.5 0 0 1 0 1h-1v1a.5.5 0 0 1-1 0v-1h-1a.5.5 0 0 1 0-1h1v-1a.5.5 0 0 1 1 0"/>
                                <path d="M2 1a1 1 0 0 1 1-1h10a1 1 0 0 1 1 1v6.5a.5.5 0 0 1-1 0V1H3v14h3v-2.5a.5.5 0 0 1 .5-.5H8v4H3a1 1 0 0 1-1-1z"/>
                                <path d="M4.5 2a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5z"/>
                            </svg>
                        </button>
                    </a>

                    <button class="btn btn-app btn-danger btn-xs" title="Delete selected building"
                            id="btnDeleteBuildings">
                        <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" fill="currentColor"
                             class="bi bi-building-dash" viewBox="0 0 16 16">
                            <path d="M12.5 16a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7M11 12h3a.5.5 0 0 1 0 1h-3a.5.5 0 0 1 0-1"/>
                            <path d="M2 1a1 1 0 0 1 1-1h10a1 1 0 0 1 1 1v6.5a.5.5 0 0 1-1 0V1H3v14h3v-2.5a.5.5 0 0 1 .5-.5H8v4H3a1 1 0 0 1-1-1z"/>
                            <path d="M4.5 2a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm-6 3a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5zm3 0a.5.5 0 0 0-.5.5v1a.5.5 0 0 0 .5.5h1a.5.5 0 0 0 .5-.5v-1a.5.5 0 0 0-.5-.5z"/>
                        </svg>
                    </button>
                </div>
            </div><!-- /.span -->

        </div>

        <div class="hr hr-double hr18"></div>
        <!-- This is Table -->
        <div class="row">
            <div class="col-xs-12">
                <%--                <table id="buildingList" class="table table-striped table-bordered table-hover">--%>
                <%--                    <thead>--%>
                <%--                    <tr>--%>
                <%--                        <th class="center">--%>
                <%--                            <label class="pos-rel">--%>
                <%--                                <input type="checkbox" class="ace">--%>
                <%--                                <span class="lbl"></span>--%>
                <%--                            </label>--%>
                <%--                        </th>--%>
                <%--                        <th>Building</th>--%>
                <%--                        <th>Address</th>--%>
                <%--                        <th>Number of basement</th>--%>
                <%--                        <th>Manager name</th>--%>
                <%--                        <th>Manager phone</th>--%>
                <%--                        <th>Floor area</th>--%>
                <%--                        <th>Rent area</th>--%>
                <%--                        <th>Empty area</th>--%>
                <%--                        <th>Rent price</th>--%>
                <%--                        <th>Service fee</th>--%>
                <%--                        <th>Brokerage fee</th>--%>
                <%--                        <th>Operation</th>--%>
                <%--                    </tr>--%>
                <%--                    </thead>--%>
                <%--                    <tbody>--%>
                <%--&lt;%&ndash;                    <c:forEach var="building" items="${buildings}">&ndash;%&gt;--%>
                <%--&lt;%&ndash;                        <tr>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            <td class="center">&ndash;%&gt;--%>
                <%--&lt;%&ndash;                                <label class="pos-rel">&ndash;%&gt;--%>
                <%--&lt;%&ndash;                                    <input type="checkbox" class="ace" id="ida" value="${building.id}">&ndash;%&gt;--%>
                <%--&lt;%&ndash;                                    <span class="lbl"></span>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                                </label>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            </td>&ndash;%&gt;--%>

                <%--&lt;%&ndash;                            <td>${building.name}</td>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            <td>${building.address}</td>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            <td>${building.numberOfBasement}</td>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            <td>${building.managerName}</td>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            <td>${building.managerPhoneNumber}</td>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            <td>${building.floorArea}</td>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            <td>${building.rentArea}</td>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            <td>${building.vacantArea}</td>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            <td>${building.rentPrice}</td>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            <td>${building.serviceFee}</td>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            <td>${building.brokerageFee}</td>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            <td>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                                <div class="hidden-sm hidden-xs btn-group">&ndash;%&gt;--%>
                <%--&lt;%&ndash;                                    <button class="btn btn-xs btn-success" onclick="assignBuilding(${building.id})">&ndash;%&gt;--%>
                <%--&lt;%&ndash;                                        <i class="ace-icon fa fa-users"></i>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                                    </button>&ndash;%&gt;--%>

                <%--&lt;%&ndash;                                    <button class="btn btn-xs btn-info btn-edit-building" data-id="${building.id}">&ndash;%&gt;--%>
                <%--&lt;%&ndash;                                        <i class="ace-icon fa fa-pencil bigger-120"></i>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                                    </button>&ndash;%&gt;--%>

                <%--&lt;%&ndash;                                    <button class="btn btn-xs btn-danger" onclick="deleteBuilding(${building.id})">&ndash;%&gt;--%>
                <%--&lt;%&ndash;                                        <i class="ace-icon fa fa-trash-o bigger-120"></i>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                                    </button>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                                </div>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                            </td>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                        </tr>&ndash;%&gt;--%>
                <%--&lt;%&ndash;                    </c:forEach>&ndash;%&gt;--%>

                <%--                    </tbody>--%>
                <%--                </table>--%>

                <display:table
                        name="${pageData.content}"
                        requestURI="/admin/building-list"
                        pagesize="${pageData.pageSize}"
                        partialList="true"
                        size="${pageData.totalElements}"
                        id="tableList"
                        sort="list"
                        defaultsort="1"
                        defaultorder="ascending"
                        class="table table-striped table-bordered table-hover">

                    <display:column title="<input type='checkbox' class='ace' onclick='toggleAll(this)'>" media="html">
                        <input type="checkbox" class="ace" value="${building.id}">
                    </display:column>
                    <display:column property="name" title="Building" sortable="true"/>
                    <display:column property="address" title="Address" sortable="true"/>
                    <display:column property="numberOfBasement" title="Basement" sortable="true"/>
                    <display:column property="managerName" title="Manager" sortable="true"/>
                    <display:column property="managerPhoneNumber" title="Manager phone" sortable="true"/>
                    <display:column property="floorArea" title="Floor area" sortable="true"/>
                    <display:column property="rentArea" title="Rent area"/>
                    <display:column property="vacantArea" title="Empty area"/>
                    <display:column property="rentPrice" title="Rent price"/>
                    <display:column property="serviceFee" title="Service fee"/>
                    <display:column property="brokerageFee" title="Brokerage fee"/>
                    <display:column title="Operation">
                        <div class="btn-group">
                            <button class="btn btn-xs btn-success" onclick="assignBuilding(${building.id})">
                                <i class="fa fa-users"></i>
                            </button>
                            <button class="btn btn-xs btn-info btn-edit-building" data-id="${building.id}">
                                <i class="fa fa-pencil"></i>
                            </button>
                            <button class="btn btn-xs btn-danger" onclick="deleteBuilding(${building.id})">
                                <i class="fa fa-trash"></i>
                            </button>
                        </div>
                    </display:column>
                </display:table>
            </div><!-- /.span -->
        </div>

    </div><!-- /.main-content -->


    <a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse">
        <i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
    </a>
</div><!-- /.main-container -->

<!-- Modal -->
<div class="modal fade" id="assignmentBuildingModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
     aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="exampleModalLabel">Staff List</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <input type="hidden" id="buildingId"/>
                <table id="staffList" class="table table-striped table-bordered table-hover">
                    <thead>
                    <tr>
                        <th class="center">
                            <label class="pos-rel">
                                Select
                                <span class="lbl"></span>
                            </label>
                        </th>
                        <th class="center">Staff name</th>

                    </tr>
                    </thead>

                    <tbody>
                    <tr>
                        <td class="center">
                            <label class="pos-rel">
                                <input type="checkbox" class="ace" id="idBuildinga" value="1">
                                <span class="lbl"></span>
                            </label>
                        </td>

                        <td class="center">Nghia</td>
                    </tr>
                    <tr>
                        <td class="center">
                            <label class="pos-rel">
                                <input type="checkbox" class="ace" id="idBuilding" value="2">
                                <span class="lbl"></span>
                            </label>
                        </td>

                        <td class="center">Trieu</td>
                    </tr>
                    </tbody>
                </table>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-primary" id="btnAssign">Assign</button>
            </div>
        </div>
    </div>
</div>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    $(document).ready(function () {
        $('#btnSearchBuilding').click(function (e) {
            e.preventDefault();
            $('#listForm').submit();
        });
    });

    $(document).ready(function () {
        $('.btn-edit-building').click(function () {
            const buildingId = $(this).data('id');
            window.location.href = '/admin/building-edit?id=' + buildingId;
        });
    });

    function assignBuilding(buildingId) {
        console.log(buildingId);
        $('#assignmentBuildingModal').modal('show');
        $('#buildingId').val(buildingId);
        loadStaff(buildingId)
    }

    function loadStaff(buildingId) {
        $.ajax({
            type: "GET",
            url: '/api/buildings/' + buildingId + '/staffs',
            dataType: "json", // Expected data response
            success: function (response) {
                var row = '';
                $.each(response.data, function (index, item) {
                    row += '<tr>';
                    row += '<td class="center"><input type="checkbox" value="' + item.id +
                        '" id="checkbox_' + item.id + '" class="center" ' + item.checked + '></td>';
                    row += '<td class="center">' + item.name + '</td>';
                    row += '</tr>';
                });
                $('#staffList tbody').html(row);
            },
            error: function (response) {
                console.log('Failed');
            }
        });
    }

    $('#btnAssign').click(function (e) {
        e.preventDefault();
        var jsonData = {};
        jsonData['buildingId'] = $('#buildingId').val();
        jsonData['staffIds'] = $('#staffList').find('tbody input[type="checkbox"]:checked').map(function () {
            return $(this).val();
        }).get();
        if (jsonData['buildingId'] == null || jsonData['buildingId'] === undefined || jsonData['buildingId'] === '') {
            alert('Building ID is not valid');
            return;
        } else {
            assignBuildings(jsonData);
            $('#assignmentBuildingModal').modal('hide');
        }
    })

    function assignBuildings(json) {
        $.ajax({
            url: '/api/buildings/' + json['buildingId'],
            type: 'PUT',
            data: JSON.stringify(json),
            contentType: 'application/json',
            dataType: 'json',
            success: function (response) {
                window.location.href = 'building-list';
                // alert('Building assigned successfully');
                alert(response.message)
            },
            error: function (error) {
                // alert('Error when assign building');
                alert(error.message)
            }
        });

    }

    $('#btnDeleteBuildings').click(function (e) {
        e.preventDefault();
        var buildingIds = $('#buildingList').find('tbody input[type="checkbox"]:checked').map(function () {
            return $(this).val();
        }).get();
        console.log(buildingIds);
        if (buildingIds.length > 0) {
            if (confirm("Are you sure you want to delete the selected buildings?")) {
                deleteBuildings(buildingIds);
                alert("Buildings with IDs: " + buildingIds.join(", ") + " have been deleted.");
            }
        } else {
            alert("Please select at least one building to delete.");
        }
    });

    function deleteBuilding(id) {
        if (id == null || id === '') {
            alert('Building ID is not valid');
            return;
        }
        if (confirm("Are you sure you want to delete this building?")) {
            deleteBuildings([id]);
        }
    }

    function deleteBuildings(ids) {
        $.ajax({
            url: '/api/buildings/' + ids.join(','),
            type: 'DELETE',
            dataType: 'json',
            success: function (response) {
                alert(response.message);
                window.location.href = 'building-list';
            },
            error: function (error) {
                alert(error.message);
            }
        });

    }
</script>
</body>

</html>



