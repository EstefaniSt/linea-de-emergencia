<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="registro.aspx.cs" Inherits="Sistema_Casos_de_Violencia.registro" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Linea de Emergencia</title>
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta content="width=device-width, initial-scale=1" name="viewport" />
    <meta content="Preview page of Metronic Admin Theme #3 for boxed bootstrap portlet samples" name="description" />
    <meta content="" name="author" />
    <!-- BEGIN GLOBAL MANDATORY STYLES -->
    <link href="http://fonts.googleapis.com/css?family=Open+Sans:400,300,600,700&subset=all" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/font-awesome/css/font-awesome.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/simple-line-icons/simple-line-icons.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/bootstrap/css/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/bootstrap-switch/css/bootstrap-switch.min.css" rel="stylesheet" type="text/css" />
    <!-- END GLOBAL MANDATORY STYLES -->
    <!-- BEGIN PAGE LEVEL PLUGINS -->
    <link href="assets/global/plugins/select2/css/select2.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/select2/css/select2-bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/bootstrap-multiselect/css/bootstrap-multiselect.css" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/bootstrap-toastr/toastr.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/bootstrap-switch/css/bootstrap-switch.min.css" rel="stylesheet" />
    <!-- END PAGE LEVEL PLUGINS -->
    <!-- BEGIN THEME GLOBAL STYLES -->
    <link href="assets/global/css/components.min.css" rel="stylesheet" id="style_components" type="text/css" />
    <link href="assets/global/css/plugins.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/page/css/multiple-select.css" rel="stylesheet" type="text/css" />
    <!-- END THEME GLOBAL STYLES -->
    <!-- BEGIN THEME LAYOUT STYLES -->
    <link href="assets/layouts/layout3/css/layout.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/layouts/layout3/css/themes/default.min.css" rel="stylesheet" type="text/css" id="style_color" />
    <link href="assets/layouts/layout3/css/custom.min.css" rel="stylesheet" type="text/css" />
    <!-- END THEME LAYOUT STYLES -->
    <link rel="shortcut icon" href="favicon.ico" />


    <style type="text/css">
        .portlet-body {
            padding: 3px 15px 10px 15px !important;
        }

        .portlet-title {
            background-color: #fb6900 !important;
            font-weight: 700 !important;
            margin-top: 0px !important;
            margin-bottom: 0px !important;
            padding-top: 0px !important;
            padding-bottom: 0px !important;
            min-height: 33px !important;
        }

        label {
            margin-bottom: 0px !important;
        }

        .caption {
            margin-top: 7px !important;
            margin-bottom: 0px !important;
            padding: 0px !important;
        }

        .opciones .btn-outline {
            margin: 5px 5px 0 0 !important;
            height: 60px !important;
            padding: 12px 5px 0 !important;
            min-width: 80px !important;
        }

        .btn.btn-outline.dark.active, .btn.btn-outline.dark:active, .btn.btn-outline.dark:active:focus, .btn.btn-outline.dark:active:hover, .btn.btn-outline.dark:focus, .btn.btn-outline.dark:hover {
            border-color: #2f353b;
            color: #FFF;
            background-color: #f76902;
        }

        .active {
            color: #fff !important;
            background: #707a87 !important;
        }

            .active a {
                font-weight: 900 !important;
                color: #ffb17a !important;
            }

        .cedula {
            padding-left: 5px;
            padding-right: 3px;
        }

        .dropdown-menu > li > a {
            padding: 3px 5px !important;
        }

        .control-label {
            padding-left: 0px;
            padding-right: 0px;
        }

        .bootstrap-switch .bootstrap-switch-handle-off.bootstrap-switch-primary, .bootstrap-switch .bootstrap-switch-handle-on.bootstrap-switch-primary {
            background: #ff9c55 !important;
        }

        .select2 {
            padding: 5px 0px 0px 0px;
        }

        .quick-nav {
            margin-top: -270px !important;
        }

        .tab-content > .active {
            background-color: #FFFFFF !important;
            color: #000000 !important;
        }

        .nav-tabs .active {
            background-color: #ffffff !important;
        }

            .nav-tabs .active a {
                color: #fb6900 !important;
            }

        .opciones {
            padding-left: 0px !important;
            padding-right: 0px !important;
            padding-top: 0px !important;
        }

        .nav-tabs li a {
            color: #ffffff !important;
        }

            .nav-tabs li a:hover {
                color: #fb6900 !important;
            }

        .btn.btn-outline.red {
            color: #e7505a !important;
        }

            .btn.btn-outline.red:hover {
                color: #ffffff !important;
            }

        .btn.btn-outline.green {
            color: #32c5d2 !important;
        }

            .btn.btn-outline.green:hover {
                color: #ffffff !important;
            }

        .btn.btn-outline.blue {
            color: #3598dc !important;
        }

            .btn.btn-outline.blue:hover {
                color: #ffffff !important;
            }

        .portlet > .portlet-title > .caption {
            font-size: 14px !important;
        }

        .select2 {
            padding-top: 0px !important;
        }

        .select2-container--bootstrap .select2-selection--single {
            height: 32px !important;
        }

        .multiselect {
            height: 32px !important;
        }

        .tabs-menu {
            height: 32px !important;
            padding-top: 5px !important;
        }
    </style>

</head>
<body class="page-container-bg-solid">
    <form id="form1" runat="server">
        <div class="page-wrapper">
            <div class="page-wrapper-row">
                <div class="page-wrapper-top">
                    <!-- BEGIN HEADER -->
                    <div class="page-header" style="height: auto !important;">
                        <!-- BEGIN HEADER MENU -->
                        <div class="page-header-menu">
                            <div class="container">
                                <!-- BEGIN USER BOX -->
                                <div class="hor-menu" style="float: right;">
                                    <ul class="nav navbar-nav">
                                        <li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown ">
                                            <a href="javascript:;"><i class="fa fa-user"></i>
                                                <asp:Literal ID="ltlLogUser" runat="server"></asp:Literal>

                                                <span class="arrow"></span>
                                            </a>
                                            <ul class="dropdown-menu pull-left">
                                                <li aria-haspopup="true" class=" ">
                                                    <a href="password.aspx" class="nav-link  ">
                                                        <i class="fa fa-key"></i>Cambiar contrase&ntilde;a
                                                    </a>
                                                </li>
                                                <li aria-haspopup="true" class=" ">
                                                    <a id="cerrar" class="nav-link  ">
                                                        <i class="fa fa-power-off"></i>Cerrar Sesion
                                                    </a>
                                                </li>
                                            </ul>
                                        </li>
                                    </ul>
                                </div>
                                <!-- END USER BOX -->
                                <!-- BEGIN MEGA MENU -->
                                <!-- DOC: Apply "hor-menu-light" class after the "hor-menu" class below to have a horizontal menu with white background -->
                                <!-- DOC: Remove data-hover="dropdown" and data-close-others="true" attributes below to disable the dropdown opening on mouse hover -->
                                <div class="hor-menu  ">
                                    <ul class="nav navbar-nav">
                                        <li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown ">
                                            <a href="dashboard.aspx">Dashboard
                                               
                                                <span class="arrow"></span>
                                            </a>
                                        </li>
                                        <li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown active">
                                            <a href="registro.aspx">Registro
                                               
                                                <span class="arrow"></span>
                                            </a>
                                        </li>

                                        <!--<li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown ">
                                            <a href="referidos.aspx">Referido
                                               
                                                <span class="arrow"></span>
                                            </a>
                                        </li>-->

                                        <li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown ">
                                            <a href="consulta.aspx">Consulta
                                               
                                                <span class="arrow"></span>
                                            </a>
                                        </li>

                                        <li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown ">
                                            <a href="reporte01.aspx">Reportes
                                               
                                                <span class="arrow"></span>
                                            </a>
                                        </li>
                                        <%--<li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown ">
                                            <a href="javascript:;">Reportes
                                               
                                                <span class="arrow"></span>
                                            </a>
                                            <ul class="dropdown-menu pull-left">
                                                <li aria-haspopup="true" class="noactive">
                                                    <a href="reporte01.aspx" class="nav-link  ">Reporte General
                                                    </a>
                                                </li>
                                                <li aria-haspopup="true" class="noactive">
                                                    <a href="reporte02.aspx" class="nav-link  ">Caso Especifico
                                                    </a>
                                                </li>
                                                <li aria-haspopup="true" class="noactive">
                                                    <a href="reporte03.aspx" class="nav-link  ">Reporte Observatorio
                                                    </a>
                                                </li>
                                                <!--
                                                <li aria-haspopup="true" class="noactive">
                                                    <a href="reporte04.aspx" class="nav-link  ">Resumen Mensual
                                                    </a>
                                                </li>
                                                -->
                                            </ul>
                                        </li>--%>
                                    </ul>

                                </div>

                                <!-- END MEGA MENU -->
                            </div>
                        </div>
                        <!-- END HEADER MENU -->
                    </div>
                    <!-- END HEADER -->
                </div>
            </div>
            <div class="page-wrapper-row full-height">
                <div class="page-wrapper-middle">
                    <!-- BEGIN CONTAINER -->
                    <div class="page-container">
                        <!-- BEGIN CONTENT -->
                        <div class="page-content-wrapper">
                            <!-- BEGIN CONTENT BODY -->
                            <!-- BEGIN PAGE CONTENT BODY -->
                            <div class="page-content" style="padding-left: 15px; padding-right: 15px;">
                                <!-- BEGIN PAGE CONTENT INNER -->
                                <div class="page-content-inner">
                                    <div class="row">
                                        <!-- COLUMNA 1 -->
                                        <div class="col-md-4 ">
                                            <!-- BEGIN Portlet PORTLET-->
                                            <div class="portlet box red">
                                                <div class="portlet-title">
                                                    <div class="caption">
                                                        <i class="fa fa-bullhorn"></i>Denunciante
                                                    </div>
                                                </div>
                                                <div class="portlet-body">
                                                    <div data-always-visible="1" data-rail-visible="1" data-rail-color="blue" data-handle-color="red">
                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-6">
                                                                <div style="display: none;">
                                                                    <asp:TextBox ID="txtId" runat="server"></asp:TextBox>
                                                                </div>
                                                                <label class="col-md-12 control-label">Nombre</label>
                                                                <input id="txtNombreDen" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Apellido</label>
                                                                <input id="txtApellidoDen" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Apodo</label>
                                                                <input id="txtApodoDen" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Telefono</label>
                                                                <input id="txtTelefonoDen" class="form-control input-sm col-md-12 telefono" type="text" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label">Comentario</label>
                                                                <asp:TextBox ID="txtRespuesta" TextMode="MultiLine" Rows="4" CssClass="form-control input-sm col-md-12" runat="server"></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="portlet-title">
                                                    <div class="caption">
                                                        <i class="fa fa-pencil"></i>Datos del Hecho 
													
                                                    </div>
                                                </div>
                                                <div class="portlet-body">
                                                    <div data-always-visible="1" data-rail-visible="1" data-rail-color="blue" data-handle-color="red">
                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Lugar</label>
                                                                <asp:DropDownList ID="ddlLugarHecho" CssClass="form-control input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlLugarHecho_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                                <div class="input-group">
                                                                    <input id="txtLugarHecho" type="text" class="form-control input-sm" runat="server" />
                                                                    <span class="input-group-btn">
                                                                        <asp:LinkButton ID="lnkBack02" CssClass="btn yellow input-sm" runat="server" OnClick="lnkBack02_Click"><i class='fa fa-rotate-left'></i></asp:LinkButton>
                                                                    </span>
                                                                </div>
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Calle y No.</label>
                                                                <input id="txtDireccionHecho" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Sector</label>
                                                                <input id="txtSectorHecho" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Municipio / Provincia</label><br />
                                                                <asp:DropDownList ID="ddlMunicipioHecho" CssClass="form-control select2 input-sm col-md-12" runat="server"></asp:DropDownList>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label">Referencia </label>
                                                                <input id="txtReferenciaHecho" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>


                                            </div>
                                            <!-- END Portlet PORTLET-->
                                            <div class="row">
                                                <div class="col-md-6" style="border-right: 1px dashed #cacaca;">
                                                    <strong>
                                                        <asp:Label ID="Label1" runat="server" Text="Sede"></asp:Label></strong><br />
                                                    <asp:Literal ID="ltlDireccionSede" runat="server"></asp:Literal>
                                                </div>

                                                <div class="col-md-6" style="border-left: 1px dashed #cacaca;">
                                                    <strong>
                                                        <asp:Label ID="Label2" runat="server" Text="Unidad de Atencion"></asp:Label></strong><br />
                                                    <asp:Literal ID="ltlProcesoLegal" runat="server"></asp:Literal>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- COLUMNA 2 -->
                                        <div class="col-md-4 ">
                                            <!-- BEGIN Portlet PORTLET-->
                                            <div class="portlet box red">


                                                <div class="portlet-title">
                                                    <div class="row">
                                                        <div class="col-lg-8">
                                                            <div class="caption">
                                                                <i class="fa fa-female"></i>Victima
													
                                                            </div>
                                                        </div>

                                                        <div class="col-lg-4">
                                                            <img src="Images/embarazo.png" />
                                                            <%--<asp:CheckBox ID="chkEmbarazo" CssClass="make-switch" data-size="mini" runat="server" />--%>
                                                            <input id="embarazo" type="checkbox" class="make-switch" data-size="mini" runat="server" />
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="portlet-body">
                                                    <div data-always-visible="1" data-rail-visible="1" data-rail-color="blue" data-handle-color="red">
                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Nombre </label>
                                                                <input id="txtNombreVic" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Apellido </label>
                                                                <input id="txtApellidoVic" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Apodo </label>
                                                                <input id="txtApodoVic" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Nacionalidad </label>
                                                                <asp:DropDownList ID="ddlNacionalidadVic" CssClass="form-control input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlNacionalidadVic_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                                <div class="input-group">
                                                                    <input id="txtNacionalidadVic" type="text" class="form-control input-sm" runat="server" />
                                                                    <span class="input-group-btn">
                                                                        <asp:LinkButton ID="lnkBack01" CssClass="btn yellow input-sm" runat="server" OnClick="lnkBack01_Click"><i class='fa fa-rotate-left'></i></asp:LinkButton>
                                                                    </span>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-3">
                                                                <label class="col-md-12 control-label">Edad </label>
                                                                <input id="txtEdadVic" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-3">
                                                                <label class="col-md-12 control-label">Hijos </label>
                                                                <input id="txtHijosVic" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Calle y No. </label>
                                                                <input id="txtDireccionVic" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Sector </label>
                                                                <input id="txtSectorVic" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Municipio / Provincia </label>
                                                                <br />
                                                                <asp:DropDownList ID="ddlMunicipioVic" CssClass="form-control select2 input-sm col-md-12" runat="server"></asp:DropDownList>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label">Referencia </label>
                                                                <input id="txtReferenciaVic" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Telefono </label>
                                                                <input id="txtTelefonoVic" type="text" class="form-control input-sm col-md-12 telefono" runat="server" />
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Celular </label>
                                                                <input id="txtCelularVic" type="text" class="form-control input-sm col-md-12 telefono" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Nombre Familiar </label>
                                                                <input id="txtNombreFam" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Telefono Familiar </label>
                                                                <input id="txtTelefonoFam" type="text" class="form-control input-sm col-md-12 telefono" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Tipo de Violencia</label>
                                                                <asp:ListBox ID="lstTipoViolencia" runat="server" CssClass="mt-multiselect btn btn-default" multiple data-action-onchange='true' data-width='100%' SelectionMode="Multiple"></asp:ListBox>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Objeto</label>
                                                                <asp:DropDownList ID="ddlObjeto" CssClass="form-control input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlObjeto_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                                <div class="input-group">
                                                                    <input id="txtObjeto" type="text" class="form-control input-sm" runat="server" />
                                                                    <span class="input-group-btn">
                                                                        <asp:LinkButton ID="lnkBack03" CssClass="btn yellow input-sm" runat="server" OnClick="lnkBack03_Click"><i class='fa fa-rotate-left'></i></asp:LinkButton>
                                                                    </span>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label">Motivo Llamada</label>
                                                                <asp:TextBox ID="txtMotivo" TextMode="MultiLine" Rows="4" CssClass="form-control input-sm col-md-12" runat="server"></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>



                                                <!-- END Portlet PORTLET-->
                                            </div>
                                        </div>

                                        <!-- COLUMNA 3 -->
                                        <div class="col-md-4 ">
                                            <!-- BEGIN Portlet PORTLET-->
                                            <div class="portlet box red">



                                                <div class="portlet-title">
                                                    <div class="caption">
                                                        <i class="fa fa-male"></i>Agresor
													
                                                    </div>
                                                </div>
                                                <div class="portlet-body">
                                                    <div data-always-visible="1" data-rail-visible="1" data-rail-color="blue" data-handle-color="red">
                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Nombre</label>
                                                                <input id="txtNombreAgr" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Apellido</label>
                                                                <input id="txtApellidoAgr" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Apodo</label>
                                                                <input id="txtApodoAgr" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>
                                                        <div class="row" style="margin-bottom: 1px;">
                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Parentesco</label>
                                                                <asp:DropDownList ID="ddlParentesco2" CssClass="form-control input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlParentesco2_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                                <div class="input-group">
                                                                    <input id="txtParentesco2" type="text" class="form-control input-sm" runat="server" />
                                                                    <span class="input-group-btn">
                                                                        <asp:LinkButton ID="lnkBack04" CssClass="btn yellow input-sm" runat="server" OnClick="lnkBack04_Click"><i class='fa fa-rotate-left'></i></asp:LinkButton>
                                                                    </span>
                                                                </div>
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Edad</label>
                                                                <input id="txtEdadAgr" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Estado Agresor</label>
                                                                <asp:DropDownList ID="ddlEstado" CssClass="form-control input-sm col-md-12" runat="server"></asp:DropDownList>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>



                                                <div class="portlet-body opciones">

                                                    <ul class="nav nav-tabs" style="background-color: #fb6900; min-height: 33px; height: 33px; margin-bottom: 6px;">
                                                        <li id="bTab01" runat="server">
                                                            <asp:LinkButton ID="lnkTab04" CssClass="tabs-menu" runat="server" OnClick="lnkTab04_Click">Unidad rescate</asp:LinkButton>
                                                        </li>
                                                        <li id="bTab02" runat="server">
                                                            <asp:LinkButton ID="lnkTab05" CssClass="tabs-menu" runat="server" OnClick="lnkTab05_Click">Proc. policial 1</asp:LinkButton>
                                                        </li>
                                                        <li id="bTab03" runat="server">
                                                            <asp:LinkButton ID="lnkTab06" CssClass="tabs-menu" runat="server" OnClick="lnkTab06_Click">Proc. policial 2</asp:LinkButton>
                                                        </li>
                                                    </ul>

                                                    <div class="tab-content" style="padding-left: 15px; padding-right: 15px;">
                                                        <div id="tab_2_1" runat="server">
                                                            <div class="row" style="margin-bottom: 1px;">
                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Abogada/Psicologa</label>
                                                                    <input id="txtRepresentante" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                                </div>

                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Chofer</label>
                                                                    <input id="txtChofer" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                                </div>
                                                            </div>

                                                            <div class="row" style="margin-bottom: 1px;">
                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Vehiculo</label>
                                                                    <asp:DropDownList ID="ddlVehiculo" CssClass="form-control input-sm col-md-12" runat="server"></asp:DropDownList>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div id="tab_2_2" runat="server">
                                                            <div class="row" style="margin-bottom: 5px;">
                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Oficial de turno</label>
                                                                    <input id="txtNombreOfi" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                                </div>

                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Telefono</label>
                                                                    <input id="txtTelefonoOfi" type="text" class="form-control input-sm col-md-12 telefono" runat="server" />
                                                                </div>
                                                            </div>

                                                            <div class="row" style="margin-bottom: 8px;">
                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Destacamento</label>
                                                                    <input id="txtDestacamento" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div id="tab_2_3" runat="server">
                                                            <div class="row" style="margin-bottom: 5px;">
                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Oficial de turno</label>
                                                                    <input id="txtNombreOfi2" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                                </div>

                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Telefono</label>
                                                                    <input id="txtTelefonoOfi2" type="text" class="form-control input-sm col-md-12 telefono" runat="server" />
                                                                </div>
                                                            </div>

                                                            <div class="row" style="margin-bottom: 8px;">
                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Destacamento</label>
                                                                    <input id="txtDestacamento2" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>



                                                <div class="portlet-body opciones">

                                                    <ul class="nav nav-tabs" style="background-color: #fb6900; min-height: 33px; height: 33px; margin-bottom: 6px;">
                                                        <li id="aTab01" runat="server">
                                                            <asp:LinkButton ID="lnkTab01" CssClass="tabs-menu" runat="server" OnClick="lnkTab01_Click">Rescate</asp:LinkButton>
                                                            <%--<a href="#tab_1_1" data-toggle="tab" style="padding-top: 5px;">Proceso Policial </a>--%>
                                                        </li>
                                                        <li id="aTab02" runat="server">
                                                            <asp:LinkButton ID="lnkTab02" CssClass="tabs-menu" runat="server" OnClick="lnkTab02_Click">Referimiento</asp:LinkButton>
                                                            <%--<a href="#tab_1_2" data-toggle="tab" style="padding-top: 5px;">Referimiento </a>--%>
                                                        </li>
                                                        <li id="aTab03" runat="server">
                                                            <asp:LinkButton ID="lnkTab03" CssClass="tabs-menu" runat="server" OnClick="lnkTab03_Click">Opciones</asp:LinkButton>
                                                            <%--<a href="#tab_1_3" data-toggle="tab" style="padding-top: 5px;">Opciones </a>--%>
                                                        </li>
                                                    </ul>

                                                    <div class="tab-content" style="padding-left: 15px; padding-right: 15px;">
                                                        <div id="tab_1_1" runat="server">

                                                            <div class="row" style="margin-bottom: 3px;">
                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Ubicacion</label>
                                                                    <asp:DropDownList ID="ddlUbicacion" CssClass="form-control input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlUbicacion_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                                </div>

                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">
                                                                        <asp:Literal ID="ltlUbicacion" runat="server"></asp:Literal></label>
                                                                    <input id="txtUbicacion" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                                </div>
                                                            </div>

                                                            <div class="row" style="margin-bottom: 3px;">
                                                                <div class="col-md-12">
                                                                    <label class="col-md-12 control-label">Proceso Legal</label><br />
                                                                    <asp:DropDownList ID="ddlUnidades" CssClass="form-control select2 input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlUnidades_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                                </div>
                                                            </div>

                                                            <div class="row" style="margin-bottom: 0px;">
                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Traslado Seguro</label>
                                                                    <asp:DropDownList ID="ddlTraslado" CssClass="form-control input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlTraslado_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                                </div>

                                                                <div class="col-md-6">
                                                                    <label id="lblSitio" class="col-md-12 control-label" runat="server">
                                                                        <asp:Literal ID="ltlSitio" runat="server"></asp:Literal></label>
                                                                    <asp:TextBox ID="txtSitio" CssClass="form-control input-sm col-md-12" runat="server"></asp:TextBox>
                                                                    <asp:DropDownList ID="ddlSitio" CssClass="form-control input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlSitio_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                                </div>
                                                            </div>

                                                            <div class="row" style="margin-bottom: 3px;">
                                                                <div class="col-md-12">
                                                                    <label class="col-md-12 control-label">
                                                                        <small>
                                                                            <asp:Literal ID="ltlDireccionSitio" runat="server"></asp:Literal>
                                                                        </small>
                                                                    </label>
                                                                </div>
                                                            </div>

                                                            <div id="espacio" class="row" runat="server">
                                                                <br />
                                                                <br />
                                                                <br />
                                                            </div>

                                                            <div id="redfamiliar" class="row" style="margin-bottom: 3px;" runat="server">
                                                                <div class="col-md-4">
                                                                    <label id="lblParentesco" class="col-md-12 control-label" runat="server">Parentesco</label>
                                                                    <asp:DropDownList ID="ddlParentesco" CssClass="form-control input-sm col-md-12" runat="server"></asp:DropDownList>
                                                                </div>

                                                                <div class="col-md-4">
                                                                    <label id="lblTelefono" class="col-md-12 control-label" runat="server">Nombre</label>
                                                                    <asp:TextBox ID="txtNombre" CssClass="form-control input-sm col-md-12" runat="server"></asp:TextBox>
                                                                </div>

                                                                <div class="col-md-4">
                                                                    <label id="lblDireccion" class="col-md-12 control-label" runat="server">Telefono</label>
                                                                    <asp:TextBox ID="txtTelefono" CssClass="form-control input-sm col-md-12 telefono" runat="server"></asp:TextBox>
                                                                </div>
                                                            </div>

                                                        </div>
                                                        <div id="tab_1_2" runat="server">
                                                            <div class="row" style="margin-bottom: 0px;">
                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Sede</label><br />
                                                                    <asp:DropDownList ID="ddlSede" CssClass="form-control select2 input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlSede_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                                </div>
                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Proceso Legal</label><br />
                                                                    <asp:DropDownList ID="ddlLegal" CssClass="form-control select2 input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlLegal_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                                </div>
                                                            </div>

                                                            <div class="row" style="margin-bottom: 5px;">
                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Nombre</label>
                                                                    <input id="txtNombreRef" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                                </div>

                                                                <div class="col-md-6">
                                                                    <label class="col-md-12 control-label">Cargo</label>
                                                                    <asp:DropDownList ID="ddlCargo" CssClass="form-control input-sm col-md-12" runat="server"></asp:DropDownList>
                                                                </div>
                                                            </div>

                                                            <div class="row" style="margin-bottom: 1px;">
                                                                <div class="col-md-12">
                                                                    <label class="col-md-12 control-label">Respuesta</label>
                                                                    <asp:TextBox ID="txtRespuestaRef" TextMode="MultiLine" Rows="4" CssClass="form-control input-sm col-md-12" runat="server"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div id="tab_1_3" runat="server">
                                                            <div class="row opciones" style="margin-top: 15px; margin-bottom: 20px;">
                                                                <div class="col-md-12" style="text-align: center;">
                                                                    <asp:LinkButton ID="lnkCancelar" runat="server" CssClass="btn red btn-outline col-md-12" OnClick="lnkCancelar_Click">
                                                                    <i class="fa fa-2x fa-times"></i>
                                                                    <div>Cancelar </div>
                                                                    </asp:LinkButton>
                                                                </div>
                                                            </div>
                                                            <div class="row opciones" style="margin-top: 10px; margin-bottom: 20px;">
                                                                <div class="col-md-12" style="text-align: center;">
                                                                    <a id="btnCerrarLink2" href="#static" class="btn green btn-outline col-md-12" runat="server">
                                                                        <i class="fa fa-2x fa-lock"></i>
                                                                        <div>Cerrar caso </div>
                                                                    </a>
                                                                    <a id="btnCerrarLink1" href="#static" class="btn green btn-outline col-md-12" data-toggle="modal" onclick="setDate2();" runat="server">
                                                                        <i class="fa fa-2x fa-lock"></i>
                                                                        <div>Cerrar caso </div>
                                                                    </a>
                                                                </div>
                                                            </div>
                                                            <div class="row opciones" style="margin-top: 10px; margin-bottom: 15px;">
                                                                <div class="col-md-12" style="text-align: center;">
                                                                    <a href="#static2" class="btn blue btn-outline col-md-12" data-toggle="modal" onclick="setDate();">
                                                                        <i class="fa fa-2x fa-check"></i>
                                                                        <div>Guardar </div>
                                                                    </a>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- END Portlet PORTLET-->

                                        </div>

                                    </div>
                                </div>
                                <!-- END PAGE CONTENT INNER -->
                            </div>
                            <!-- END PAGE CONTENT BODY -->
                            <!-- END CONTENT BODY -->
                        </div>
                        <!-- END CONTENT -->

                    </div>
                    <!-- END CONTAINER -->
                </div>
            </div>
            <div class="page-wrapper-row">
                <div class="page-wrapper-bottom">
                    <!-- BEGIN FOOTER -->
                    <!-- BEGIN INNER FOOTER -->
                    <div class="page-footer">
                        <div class="container">
                            2018 &copy; Ministerio de la Mujer
                            &nbsp;|&nbsp;
                           
                            <a href="#" title="" target="_blank">Linea de Emergencia</a>
                        </div>
                    </div>
                    <div class="scroll-to-top">
                        <i class="icon-arrow-up"></i>
                    </div>
                    <!-- END INNER FOOTER -->
                    <!-- END FOOTER -->
                </div>
            </div>
        </div>


        <div id="static" class="modal fade" tabindex="-1" data-backdrop="static" data-keyboard="false">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true"></button>
                        <h4 class="modal-title"><i class="fa fa-lock"></i>Cerrar Caso</h4>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-4">
                                <label class="col-md-12 control-label">Tipo Caso</label>
                                <asp:DropDownList ID="ddlTipo" CssClass="form-control input-sm col-md-12" runat="server"></asp:DropDownList>
                            </div>
                            <div class="col-md-4">
                                <label class="col-md-12 control-label">Fecha</label>
                                <asp:TextBox ID="txtFecha2" CssClass="form-control input-sm col-md-12 fecha" runat="server"></asp:TextBox>
                            </div>
                            <div class="col-md-4">
                                <label class="col-md-12 control-label">Hora</label>
                                <asp:TextBox ID="txtHora2" CssClass="form-control input-sm col-md-12 hora" runat="server"></asp:TextBox>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-lg-12">
                                <div style="margin: 5px 0px;">Escriba una descripcion para el cierre del caso:</div>
                            </div>
                        </div>
                        <textarea id="comentarioCierre" class="form-control input-sm" rows="5" runat="server"></textarea>
                        <p><b>NOTA:</b> Al cerrar el caso no podra hacer modificaciones al mismo.</p>
                    </div>
                    <div class="modal-footer">
                        <button type="button" data-dismiss="modal" class="btn dark btn-outline">Cancelar</button>
                        <asp:Button ID="btnCerrar" runat="server" CssClass="btn green" Text="Cerrar caso" OnClick="btnCerrar_Click" />
                    </div>
                </div>
            </div>
        </div>


        <div id="static2" class="modal fade" tabindex="-1" data-backdrop="static" data-keyboard="false">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true"></button>
                        <h4 class="modal-title"><i class="fa fa-floppy"></i>Guardar Caso</h4>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-3">
                                <label class="col-md-12 control-label">Numero 911</label>
                                <asp:TextBox ID="txtNumero" CssClass="form-control input-sm col-md-12" runat="server"></asp:TextBox>
                            </div>



                            <div class="col-md-3">
                                <label class="col-md-12 control-label">Llamada</label>
                                <asp:DropDownList ID="ddlLlamada" CssClass="hola form-control input-sm col-md-12" runat="server"></asp:DropDownList>
                                <div class="input-group">
                                    <input id="txtLlamada" type="text" class="form-control input-sm" runat="server" />
                                    <span class="input-group-btn">
                                        <asp:LinkButton ID="lnkBack05" CssClass="btn yellow input-sm" runat="server" OnClick="lnkBack05_Click"><i class='fa fa-rotate-left'></i></asp:LinkButton>
                                    </span>
                                </div>
                            </div>


                            <div class="col-md-3">
                                <label class="col-md-12 control-label">Fecha</label>
                                <asp:TextBox ID="txtFecha" CssClass="form-control input-sm col-md-12 fecha" runat="server"></asp:TextBox>
                            </div>
                            <div class="col-md-3">
                                <label class="col-md-12 control-label">Hora</label>
                                <asp:TextBox ID="txtHora" CssClass="form-control input-sm col-md-12 hora" runat="server"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-12">
                                <label class="col-md-12 control-label">Resultado Llamada</label>
                                <asp:TextBox ID="txtResultado" TextMode="MultiLine" Rows="7" CssClass="form-control input-sm col-md-12" runat="server"></asp:TextBox>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" data-dismiss="modal" class="btn dark btn-outline">Cancelar</button>
                        <asp:Button ID="btnGuardar" runat="server" CssClass="btn blue" Text="Guardar caso" OnClick="lnkGuardar_Click" />
                    </div>
                </div>
            </div>
        </div>

        <script type="text/javascript">
            
            function setDate() {
                if (document.getElementById("txtFecha").value == "") {
                    var hoy = new Date();
                    var dia = String(hoy.getDate());
                    var mes = String(hoy.getMonth() + 1);
                    var ano = String(hoy.getFullYear());
                    var fecha = "";
                    var hor = hoy.getHours();
                    var hh = "";
                    var mm = String(hoy.getMinutes());
                    var xx = "";
                    var hora = "";

                    if (dia.length < 2) { fecha = fecha + "0" + dia; } else { fecha = fecha + dia; }
                    fecha = fecha + "/";
                    if (mes.length < 2) { fecha = fecha + "0" + mes; } else { fecha = fecha + mes; }
                    fecha = fecha + "/" + ano;

                    if (hor > 12) {
                        hor = hor - 12;
                        xx = "pm";
                    }
                    else {
                        if (hor == 12) {
                            xx = "pm";
                        }
                        else {
                            if (hor == 0) { hor = 12; }
                            xx = "am";
                        }
                    }
                    hh = String(hor);

                    if (hh.length < 2) { hh = "0" + hh; }
                    if (mm.length < 2) { mm = "0" + mm; }

                    hora = hh + ":" + mm + " " + xx;
                    document.getElementById("txtFecha").value = fecha;
                    document.getElementById("txtHora").value = hora;
                }
            }

            function setDate2() {
                var hoy = new Date();
                var dia = String(hoy.getDate());
                var mes = String(hoy.getMonth() + 1);
                var ano = String(hoy.getFullYear());
                var fecha = "";
                var hor = hoy.getHours();
                var hh = "";
                var mm = String(hoy.getMinutes());
                var xx = "";
                var hora = "";

                if (dia.length < 2) { fecha = fecha + "0" + dia; } else { fecha = fecha + dia; }
                fecha = fecha + "/";
                if (mes.length < 2) { fecha = fecha + "0" + mes; } else { fecha = fecha + mes; }
                fecha = fecha + "/" + ano;

                if (hor > 12) {
                    hor = hor - 12;
                    xx = "pm";
                }
                else {
                    if (hor == 12) {
                        xx = "pm";
                    }
                    else {
                        if (hor == 0) { hor = 12; }
                        xx = "am";
                    }
                }
                hh = String(hor);

                if (hh.length < 2) { hh = hh + "0" + hh; }
                if (mm.length < 2) { mm = mm + "0" + mm; }

                hora = hh + ":" + mm + " " + xx;

                document.getElementById("txtFecha2").value = fecha;
                document.getElementById("txtHora2").value = hora;
            }

            function esvictima() {
                if ($('#esVictima').is(':checked')) {
                    document.getElementById('cedula02').value = document.getElementById('cedula01').value;
                    document.getElementById('nombre02').value = document.getElementById('nombre01').value;
                    document.getElementById('apellido02').value = document.getElementById('apellido01').value;
                    document.getElementById('apodo02').value = document.getElementById('apodo01').value;
                    document.getElementById('telefono02').value = document.getElementById('telefono01').value;
                    document.getElementById('celular02').value = document.getElementById('celular01').value;

                    $('#cedula02').attr('readonly', true);
                    $('#nombre02').attr('readonly', true);
                    $('#apellido02').attr('readonly', true);
                    $('#apodo02').attr('readonly', true);
                    $('#telefono02').attr('readonly', true);
                    $('#celular02').attr('readonly', true);
                }
                else {
                    document.getElementById('cedula02').value = '';
                    document.getElementById('nombre02').value = '';
                    document.getElementById('apellido02').value = '';
                    document.getElementById('apodo02').value = '';
                    document.getElementById('telefono02').value = '';
                    document.getElementById('celular02').value = '';

                    $('#cedula02').attr('readonly', false);
                    $('#nombre02').attr('readonly', false);
                    $('#apellido02').attr('readonly', false);
                    $('#apodo02').attr('readonly', false);
                    $('#telefono02').attr('readonly', false);
                    $('#celular02').attr('readonly', false);
                }
            }

            function cambio(tipo) {
                if (document.getElementById(tipo).value == '115') {
                    document.getElementById(tipo + 'txt').style.display = "block";
                    document.getElementById(tipo + 'ddl').style.display = "none";
                }
            }

            function cambio2(tipo) {
                document.getElementById(tipo + 'txt').style.display = "none";
                document.getElementById('OTRO' + tipo).value = "";
                document.getElementById(tipo + 'ddl').style.display = "block";
            }

            function cedula(tipo) {
                document.getElementById('txt' + tipo).innerHTML = 'Cedula';
                $("#" + tipo).inputmask("999-9999999-9");
            }

            function pasaporte(tipo) {
                document.getElementById('txt' + tipo).innerHTML = 'Pasaporte';
                $("#" + tipo).inputmask('remove');
            }

            function show5() {
                if (!document.layers && !document.all && !document.getElementById)
                    return

                var Digital = new Date();
                var day = Digital.getDate();
                var month = Digital.getMonth();
                var year = Digital.getFullYear();
                var hours = Digital.getHours();
                var minutes = Digital.getMinutes();
                var seconds = Digital.getSeconds();

                var dn = "PM"
                if (hours < 12)
                    dn = "AM"
                if (hours > 12)
                    hours = hours - 12
                if (hours == 0)
                    hours = 12

                if (minutes <= 9)
                    minutes = "0" + minutes
                if (seconds <= 9)
                    seconds = "0" + seconds

                if (day < 10)
                    day = "0" + day
                if (month < 10)
                    month = "0" + month
                //change font size here to your desire
                myclock = "<label style='font-size: 14px; font-family: \"Open Sans\",sans-serif;' >" + day + "/" + month + "/" + year + " " + hours + ":" + minutes + ":"
                 + seconds + " " + dn + "</label>"
                if (document.layers) {
                    document.layers.liveclock.document.write(myclock)
                    document.layers.liveclock.document.close()
                }
                else if (document.all)
                    liveclock.innerHTML = myclock
                else if (document.getElementById)
                    document.getElementById("liveclock").innerHTML = myclock
                setTimeout("show5()", 1000)
            }


            window.onload = show5();
            //-->
     </script>

        <!--[if lt IE 9]>
<script src="assets/global/plugins/respond.min.js"></script>
<script src="assets/global/plugins/excanvas.min.js"></script> 
<script src="assets/global/plugins/ie8.fix.min.js"></script> 
<![endif]-->
        <!-- BEGIN CORE PLUGINS -->
        <script src="assets/global/plugins/jquery.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/bootstrap/js/bootstrap.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/js.cookie.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/jquery-slimscroll/jquery.slimscroll.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/jquery.blockui.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/bootstrap-switch/js/bootstrap-switch.min.js" type="text/javascript"></script>
        <!-- END CORE PLUGINS -->
        <!-- BEGIN PAGE LEVEL PLUGINS -->
        <script src="assets/global/plugins/jquery-inputmask/jquery.inputmask.bundle.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/jquery.input-ip-address-control-1.0.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/select2/js/select2.full.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/bootstrap-multiselect/js/bootstrap-multiselect.js" type="text/javascript"></script>
        <script src="assets/global/plugins/bootbox/bootbox.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/bootstrap-toastr/toastr.min.js" type="text/javascript"></script>
        <!-- END PAGE LEVEL PLUGINS -->
        <!-- BEGIN THEME GLOBAL SCRIPTS -->
        <script src="assets/global/scripts/app.min.js" type="text/javascript"></script>
        <!-- END THEME GLOBAL SCRIPTS -->
        <!-- BEGIN PAGE LEVEL SCRIPTS -->
        <script src="assets/pages/scripts/form-input-mask.min.js" type="text/javascript"></script>
        <script src="assets/pages/scripts/components-select2.min.js" type="text/javascript"></script>
        <script src="assets/pages/scripts/multiple-select.js" type="text/javascript"></script>
        <script src="assets/pages/scripts/components-bootstrap-multiselect.min.js" type="text/javascript"></script>
        <script src="assets/pages/scripts/ui-bootbox.min.js" type="text/javascript"></script>
        <!-- END PAGE LEVEL SCRIPTS -->
        <!-- BEGIN THEME LAYOUT SCRIPTS -->
        <script src="assets/layouts/layout3/scripts/layout.min.js" type="text/javascript"></script>
        <script src="assets/layouts/layout3/scripts/demo.min.js" type="text/javascript"></script>
        <script src="assets/layouts/global/scripts/quick-sidebar.min.js" type="text/javascript"></script>
        <script src="assets/layouts/global/scripts/quick-nav.min.js" type="text/javascript"></script>
        <!-- END THEME LAYOUT SCRIPTS -->

        <asp:Literal ID="ltlScript" runat="server"></asp:Literal>

        <script>
            $('#cerrar').click(function () {
                bootbox.confirm("Desea finalizar la sesion?", function (result) {
                    if (result) {
                        $(location).attr('href', 'login.aspx');
                    };
                });
            });
        </script>

        <asp:Literal ID="ltlScriptMensaje" runat="server"></asp:Literal>
    </form>
</body>
</html>
