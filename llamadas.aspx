<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="llamadas.aspx.cs" Inherits="Sistema_Casos_de_Violencia.llamadas" %>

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
            padding: 7px 15px 10px 15px !important;
        }

        .portlet-title {
            background-color: #fb6900 !important;
            font-weight: 900;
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
                                            <a href="llamadas.aspx">Llamada
                                               
                                                <span class="arrow"></span>
                                            </a>
                                        </li>
                                        <li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown ">
                                            <a href="referidos.aspx">Referido
                                               
                                                <span class="arrow"></span>
                                            </a>
                                        </li>
                                        <li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown ">
                                            <a href="consulta.aspx">Consulta
                                               
                                                <span class="arrow"></span>
                                            </a>
                                        </li>
                                        <li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown ">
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
                                        </li>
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
                                                        <i class="fa fa-thumb-tack"></i>¿Quien llama? 
													
                                                    </div>
                                                    <!--
														<div class="tools">
															<a href="javascript:;" class="collapse"> </a>
															<a href="" class="fullscreen"> </a>
														</div>
														-->
                                                </div>
                                                <div class="portlet-body">
                                                    <div data-always-visible="1" data-rail-visible="1" data-rail-color="blue" data-handle-color="red">
                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-4">

                                                                <div style="display: none;">
                                                                    <asp:TextBox ID="txtId" runat="server"></asp:TextBox>
                                                                </div>

                                                                <label id="txtcedula01" class="col-md-12 control-label">Cedula</label>
                                                                <div class="input-group">
                                                                    <input id="cedula01" type="text" class="form-control input-sm col-md-12 cedula" runat="server" />
                                                                    <div class="input-group-btn">
                                                                        <button type="button" class="btn dropdown-toggle btn-sm" data-toggle="dropdown" style="padding-left: 1px; padding-right: 1px;">
                                                                            <i class="fa fa-angle-down"></i>
                                                                        </button>
                                                                        <ul class="dropdown-menu pull-left">
                                                                            <li>
                                                                                <a href="#" onclick="cedula('cedula01');">Cedula </a>
                                                                            </li>
                                                                            <li>
                                                                                <a href="#" onclick="pasaporte('cedula01');">Pasaporte </a>
                                                                            </li>
                                                                        </ul>
                                                                    </div>
                                                                    <!-- /btn-group -->
                                                                </div>




                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Nombre</label>
                                                                <input id="nombre01" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Apellido</label>
                                                                <input id="apellido01" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 20px;">
                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Apodo</label>
                                                                <input id="apodo01" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Telefono</label>
                                                                <input id="telefono01" class="form-control input-sm col-md-12 telefono" type="text" runat="server" />
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Celular</label>
                                                                <input id="celular01" class="form-control input-sm col-md-12 telefono" type="text" runat="server" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="portlet-title">
                                                    <div class="caption">
                                                        <i class="fa fa-thumb-tack"></i>Datos de llamada 
													
                                                    </div>
                                                </div>
                                                <div class="portlet-body">
                                                    <div data-always-visible="1" data-rail-visible="1" data-rail-color="blue" data-handle-color="red">
                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Tipo </label>
                                                                <select id="tipoLlamada" class="form-control input-sm col-md-12" runat="server">
                                                                </select>
                                                            </div>

                                                            <div class="col-md-6" style="text-align: right;">
                                                                <label class="col-md-12 control-label">Es la victima?</label>
                                                                <input id="esVictima" type="checkbox" class="make-switch" data-size="normal" runat="server" onchange="esvictima();" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label">Motivo de la llamada</label>
                                                                <textarea id="motivoLlamada" class="form-control input-sm col-md-12" placeholder="Default Input" rows="5" runat="server"> </textarea>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label">Resultados de la llamada</label>
                                                                <textarea id="resultadoLlamada" class="form-control input-sm col-md-12" placeholder="Default Input" rows="5" runat="server"> </textarea>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                            </div>
                                            <!-- END Portlet PORTLET-->

                                        </div>

                                        <!-- COLUMNA 2 -->
                                        <div class="col-md-4 ">
                                            <!-- BEGIN Portlet PORTLET-->
                                            <div class="portlet box red">
                                                <div class="portlet-title">
                                                    <div class="caption">
                                                        <i class="fa fa-thumb-tack"></i>Victima 
													
                                                    </div>
                                                </div>
                                                <div class="portlet-body">
                                                    <div data-always-visible="1" data-rail-visible="1" data-rail-color="blue" data-handle-color="red">
                                                        <div class="row" style="margin-bottom: 5px;">
                                                            <div class="col-md-4">
                                                                <label id="txtcedula02" class="col-md-12 control-label">Cedula</label>
                                                                <div class="input-group">
                                                                    <input id="cedula02" type="text" class="form-control input-sm col-md-12 cedula" runat="server" />
                                                                    <div class="input-group-btn">
                                                                        <button type="button" class="btn dropdown-toggle btn-sm" data-toggle="dropdown" style="padding-left: 1px; padding-right: 1px;">
                                                                            <i class="fa fa-angle-down"></i>
                                                                        </button>
                                                                        <ul class="dropdown-menu pull-left">
                                                                            <li>
                                                                                <a href="#" onclick="cedula('cedula02');">Cedula </a>
                                                                            </li>
                                                                            <li>
                                                                                <a href="#" onclick="pasaporte('cedula02');">Pasaporte </a>
                                                                            </li>
                                                                        </ul>
                                                                    </div>
                                                                </div>
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Nombre</label>
                                                                <input id="nombre02" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Apellido</label>
                                                                <input id="apellido02" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 5px;">
                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Apodo</label>
                                                                <input id="apodo02" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Telefono</label>
                                                                <input id="telefono02" type="text" class="form-control input-sm col-md-12 telefono" runat="server" />
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Celular</label>
                                                                <input id="celular02" type="text" class="form-control input-sm col-md-12 telefono" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 5px;">
                                                            <div class="col-md-3">
                                                                <label class="col-md-12 control-label">Edad</label>
                                                                <input id="edad01" type="text" class="form-control input-sm col-md-12 edad" runat="server" />
                                                            </div>

                                                            <div class="col-md-3">
                                                                <label class="col-md-12 control-label">Hijos</label>
                                                                <input id="hijos" type="text" class="form-control input-sm col-md-12 edad" runat="server" />
                                                            </div>

                                                            <div id="nacionalidad01ddl" class="col-md-6" style="display: block;">
                                                                <label class="col-md-12 control-label">Nacionalidad</label>
                                                                <select id="nacionalidad01" class="form-control input-sm col-md-12" onchange="cambio('nacionalidad01');" runat="server">
                                                                </select>
                                                            </div>

                                                            <div id="nacionalidad01txt" class="col-md-6" style="display: none; margin-left: 0px; margin-right: 0px;">
                                                                <div class="col-md-10" style="margin: 0px; padding: 0px;">
                                                                    <label class="col-md-12 control-label">Nacionalidad</label>
                                                                    <input id="OTROnacionalidad01" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                                </div>
                                                                <div class="col-md-2" style="margin: 0px; padding: 32px 0px 0px 3px;">
                                                                    <a href="#" onclick="cambio2('nacionalidad01')"><i class="fa fa-2x fa-times" style="color: #ff8484;"></i></a>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 5px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Embarazada</label>
                                                                <input id="embarazada" type="checkbox" class="make-switch" data-size="normal" runat="server" />
                                                            </div>

                                                            <div id="lugar01ddl" class="col-md-6" style="display: block;">
                                                                <label class="col-md-12 control-label">Lugar del hecho</label>
                                                                <select id="lugar01" class="form-control input-sm col-md-12" onchange="cambio('lugar01')" runat="server">
                                                                    <option value="1">Domicilio o residencia fija</option>
                                                                    <option value="2">En la calle</option>
                                                                    <option value="3">En el lugar de trabajo</option>
                                                                    <option value="4">En la casa de un familiar</option>
                                                                    <option value="9">Otro</option>
                                                                </select>
                                                            </div>

                                                            <div id="lugar01txt" class="col-md-6" style="display: none; margin-left: 0px; margin-right: 0px;">
                                                                <div class="col-md-10" style="margin: 0px; padding: 0px;">
                                                                    <label class="col-md-12 control-label">Lugar del hecho</label>
                                                                    <input id="OTROlugar01" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                                </div>
                                                                <div class="col-md-2" style="margin: 0px; padding: 32px 0px 0px 3px;">
                                                                    <a href="#" onclick="cambio2('lugar01')"><i class="fa fa-2x fa-times" style="color: #ff8484;"></i></a>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 5px;">
                                                            <div class="col-md-6">
                                                                <div class="form-group">
                                                                    <label class="col-md-12 control-label">Tipo de violencia</label>
                                                                    <asp:DropDownList ID="ddlTipoViolencia" CssClass="mt-multiselect btn btn-default" multiple data-action-onchange='true' data-width='100%' runat="server"></asp:DropDownList>
                                                                </div>
                                                            </div>

                                                            <div id="objeto01ddl" class="col-md-6" style="display: block;">
                                                                <label class="col-md-12 control-label">Objeto</label>
                                                                <select id="objeto01" class="form-control input-sm col-md-12" onchange="cambio('objeto01')" runat="server">
                                                                    <option value="1">N/A</option>
                                                                    <option value="2">Puños, manos, etc</option>
                                                                    <option value="3">Arma blanca</option>
                                                                    <option value="4">Arma de fuego</option>
                                                                    <option value="9">Otro</option>
                                                                </select>
                                                            </div>

                                                            <div id="objeto01txt" class="col-md-6" style="display: none; margin-left: 0px; margin-right: 0px;">
                                                                <div class="col-md-10" style="margin: 0px; padding: 0px;">
                                                                    <label class="col-md-12 control-label">Objeto</label>
                                                                    <input id="OTROobjeto01" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                                </div>
                                                                <div class="col-md-2" style="margin: 0px; padding: 32px 0px 0px 3px;">
                                                                    <a href="#" onclick="cambio2('objeto01')"><i class="fa fa-2x fa-times" style="color: #ff8484;"></i></a>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 0px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label" style="text-align: center;">- - - - - UBICACION ACTUAL - - - - -</label>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 5px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Provincia</label><br />
                                                                <asp:DropDownList ID="ddlProvincia" CssClass="form-control select2 input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlProvincia_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Municipio</label><br />
                                                                <asp:DropDownList ID="ddlMunicipio" CssClass="form-control select2 input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlMunicipio_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 5px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Sector</label><br />
                                                                <asp:DropDownList ID="ddlSector" CssClass="form-control select2 input-sm col-md-12" runat="server"></asp:DropDownList>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Calle y No</label>
                                                                <input id="calle01" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 5px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label">Referencia</label>
                                                                <input id="referencia01" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- END Portlet PORTLET-->
                                        </div>

                                        <!-- COLUMNA 3 -->
                                        <div class="col-md-4 ">
                                            <!-- BEGIN Portlet PORTLET-->
                                            <div class="portlet box red">
                                                <div class="portlet-title">
                                                    <div class="caption">
                                                        <i class="fa fa-thumb-tack"></i>Otro contacto
													
                                                    </div>
                                                </div>
                                                <div class="portlet-body">
                                                    <div data-always-visible="1" data-rail-visible="1" data-rail-color="blue" data-handle-color="red">
                                                        <div class="row" style="margin-bottom: 12px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Parentesco</label>
                                                                <select id="parentesco01" class="form-control input-sm col-md-12" runat="server">
                                                                    <option value="1">N/A</option>
                                                                    <option value="1">Familiar</option>
                                                                    <option value="2">Amigos</option>
                                                                </select>
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Nombre</label>
                                                                <input id="nombre03" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 12px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Telefono</label>
                                                                <input id="telefono03" type="text" class="form-control input-sm col-md-12 telefono" runat="server" />
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Celular</label>
                                                                <input id="celular03" type="text" class="form-control input-sm col-md-12 telefono" runat="server" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="portlet-title">
                                                    <div class="caption">
                                                        <i class="fa fa-thumb-tack"></i>Agresor 
													
                                                    </div>
                                                </div>
                                                <div class="portlet-body">
                                                    <div data-always-visible="1" data-rail-visible="1" data-rail-color="blue" data-handle-color="red">
                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-4">
                                                                <label id="txtcedula03" class="col-md-12 control-label">Cedula</label>
                                                                <div class="input-group">
                                                                    <input id="cedula03" type="text" class="form-control input-sm col-md-12 cedula" runat="server" />
                                                                    <div class="input-group-btn">
                                                                        <button type="button" class="btn dropdown-toggle btn-sm" data-toggle="dropdown" style="padding-left: 1px; padding-right: 1px;">
                                                                            <i class="fa fa-angle-down"></i>
                                                                        </button>
                                                                        <ul class="dropdown-menu pull-left">
                                                                            <li>
                                                                                <a href="#" onclick="cedula('cedula03');">Cedula </a>
                                                                            </li>
                                                                            <li>
                                                                                <a href="#" onclick="pasaporte('cedula03');">Pasaporte </a>
                                                                            </li>
                                                                        </ul>
                                                                    </div>
                                                                </div>
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Nombre</label>
                                                                <input id="nombre04" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Apellido</label>
                                                                <input id="apellido03" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Apodo</label>
                                                                <input id="apodo03" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Telefono</label>
                                                                <input id="telefono04" type="text" class="form-control input-sm col-md-12 telefono" runat="server" />
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Celular</label>
                                                                <input id="celular04" type="text" class="form-control input-sm col-md-12 telefono" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 30px;">
                                                            <div class="col-md-3">
                                                                <label class="col-md-12 control-label">Edad</label>
                                                                <input id="edad02" type="text" class="form-control input-sm col-md-12 edad" runat="server" />
                                                            </div>

                                                            <div id="parentesco02ddl" class="col-md-4" style="display: block;">
                                                                <label class="col-md-12 control-label">Parentesco</label>
                                                                <select id="parentesco02" class="form-control input-sm col-md-12" onchange="cambio('parentesco02')" runat="server">
                                                                    <option value="1">Marido</option>
                                                                    <option value="2">Ex-marido</option>
                                                                    <option value="3">Son pareja</option>
                                                                    <option value="4">Ex-pareja</option>
                                                                    <option value="5">Novio</option>
                                                                    <option value="6">Ex-novio</option>
                                                                    <option value="9">Otro</option>
                                                                </select>
                                                            </div>

                                                            <div id="parentesco02txt" class="col-md-4" style="display: none; margin-left: 0px; margin-right: 0px;">
                                                                <div class="col-md-10" style="margin: 0px; padding: 0px;">
                                                                    <label class="col-md-12 control-label">Parentesco</label>
                                                                    <input id="OTROparentesco02" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                                </div>
                                                                <div class="col-md-2" style="margin: 0px; padding: 32px 0px 0px 3px;">
                                                                    <a href="#" onclick="cambio2('parentesco02')"><i class="fa fa-2x fa-times" style="color: #ff8484;"></i></a>
                                                                </div>
                                                            </div>

                                                            <div id="nacionalidad02ddl" class="col-md-5" style="display: block;">
                                                                <label class="col-md-12 control-label">Nacionalidad</label>
                                                                <select id="nacionalidad02" class="form-control input-sm col-md-12" onchange="cambio('nacionalidad02')" runat="server">
                                                                    <option value="1">Republica Dominicana</option>
                                                                    <option value="2">Haiti</option>
                                                                    <option value="3">Venezuela</option>
                                                                    <option value="4">Cuba</option>
                                                                    <option value="5">Estados Unidos</option>
                                                                    <option value="9">Otro</option>
                                                                </select>
                                                            </div>

                                                            <div id="nacionalidad02txt" class="col-md-5" style="display: none; margin-left: 0px; margin-right: 0px;">
                                                                <div class="col-md-10" style="margin: 0px; padding: 0px;">
                                                                    <label class="col-md-12 control-label">Nacionalidad</label>
                                                                    <input id="OTROnacionalidad02" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                                </div>
                                                                <div class="col-md-2" style="margin: 0px; padding: 32px 0px 0px 3px;">
                                                                    <a href="#" onclick="cambio2('nacionalidad02')"><i class="fa fa-2x fa-times" style="color: #ff8484;"></i></a>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="portlet-title">
                                                    <div class="caption col-md-12">
                                                        <i class="fa fa-thumb-tack"></i>Opciones  <span id="liveclock" style="left: 0; top: 0; float: right;"></span>
                                                    </div>
                                                </div>
                                                <div class="portlet-body">
                                                    <div data-always-visible="1" data-rail-visible="1" data-rail-color="blue" data-handle-color="red">
                                                        <div class="row opciones" style="margin-bottom: 0px;">
                                                            <div class="col-md-4" style="text-align: center;">
                                                                <asp:LinkButton ID="lnkCancelar" runat="server" CssClass="btn red btn-outline" OnClick="lnkCancelar_Click">
                                                                    <i class="fa fa-2x fa-times"></i>
                                                                    <div>Cancelar </div>
                                                                </asp:LinkButton>
                                                            </div>

                                                            <div class="col-md-4" style="text-align: center;">
                                                                <asp:LinkButton ID="lnkSeguimiento" runat="server" CssClass="btn green btn-outline" OnClick="lnkSeguimiento_Click">
                                                                    <i class="fa fa-2x fa-mail-forward"></i>
                                                                    <div>Seguimiento </div>
                                                                </asp:LinkButton>
                                                            </div>

                                                            <div class="col-md-4" style="text-align: center;">
                                                                <asp:LinkButton ID="lnkGuardar" runat="server" CssClass="btn blue btn-outline" OnClick="lnkGuardar_Click">
                                                                    <i class="fa fa-2x fa-check"></i>
                                                                    <div>Guardar </div>
                                                                </asp:LinkButton>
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

        <script type="text/javascript">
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
                //document.getElementById(tipo).value = "0";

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

            $("#tipoLlamada").change(function () {
                if (document.getElementById("tipoLlamada").value == '22') {
                    document.getElementById("lugar01").disabled = false;
                    document.getElementById("objeto01").disabled = false;
                    document.getElementById("parentesco01").disabled = false;
                    document.getElementById("nombre03").disabled = false;
                    document.getElementById("telefono03").disabled = false;
                    document.getElementById("celular03").disabled = false;
                    document.getElementById("cedula03").disabled = false;
                    document.getElementById("nombre04").disabled = false;
                    document.getElementById("apellido03").disabled = false;
                    document.getElementById("apodo03").disabled = false;
                    document.getElementById("telefono04").disabled = false;
                    document.getElementById("celular04").disabled = false;
                    document.getElementById("parentesco01").disabled = false;
                    document.getElementById("edad02").disabled = false;
                    document.getElementById("parentesco02").disabled = false;
                    document.getElementById("nacionalidad02").disabled = false;
                }
                else {
                    document.getElementById("lugar01").disabled = true;
                    document.getElementById("objeto01").disabled = true;
                    document.getElementById("parentesco01").disabled = true;
                    document.getElementById("nombre03").disabled = true;
                    document.getElementById("telefono03").disabled = true;
                    document.getElementById("celular03").disabled = true;
                    document.getElementById("cedula03").disabled = true;
                    document.getElementById("nombre04").disabled = true;
                    document.getElementById("apellido03").disabled = true;
                    document.getElementById("apodo03").disabled = true;
                    document.getElementById("telefono04").disabled = true;
                    document.getElementById("celular04").disabled = true;
                    document.getElementById("parentesco01").disabled = true;
                    document.getElementById("edad02").disabled = true;
                    document.getElementById("parentesco02").disabled = true;
                    document.getElementById("nacionalidad02").disabled = true;
                }
            });
        </script>

        <asp:Literal ID="ltlScriptMensaje" runat="server"></asp:Literal>
    </form>
</body>
</html>
