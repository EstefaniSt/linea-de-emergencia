<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="seguimiento.aspx.cs" Inherits="Sistema_Casos_de_Violencia.seguimiento" %>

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
    <!-- END THEME GLOBAL STYLES -->
    <!-- BEGIN THEME LAYOUT STYLES -->
    <link href="assets/layouts/layout3/css/layout.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/layouts/layout3/css/themes/default.min.css" rel="stylesheet" type="text/css" id="style_color" />
    <link href="assets/layouts/layout3/css/custom.min.css" rel="stylesheet" type="text/css" />
    <!-- END THEME LAYOUT STYLES -->
    <link rel="shortcut icon" href="favicon.ico" />

    <style>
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

        .pregunta {
            margin-bottom: 0px;
            padding-left: 0px;
        }

        .respuesta {
            font-weight: 900;
            margin-top: 0px;
            border-bottom: 1px solid #cacaca;
            font-size: 12px;
            padding-left: 5px;
        }

        .active {
            color: #fff !important;
            background: #707a87 !important;
        }

            .active a {
                font-weight: 900 !important;
                color: #ffb17a !important;
            }

        .control-label {
            padding-left: 0px;
            padding-right: 0px;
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
                                        <li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown ">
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
                                                        <i class="fa fa-thumb-tack"></i>Unidad de Rescate 
													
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

                                                            <div style="display: none;">
                                                                <asp:TextBox ID="txtId" runat="server"></asp:TextBox>
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Vehiculo</label><br />
                                                                <select id="vehiculo" class="form-control select2 input-sm col-md-12" runat="server">
                                                                </select>
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Chofer</label><br />
                                                                <asp:DropDownList ID="ddlChofer" CssClass="form-control select2 input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlChofer_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Abogada</label><br />
                                                                <select id="abogada" class="form-control select2 input-sm col-md-12" runat="server">
                                                                </select>
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Psicologa</label><br />
                                                                <select id="psicologa" class="form-control select2 input-sm col-md-12" runat="server">
                                                                </select>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="portlet-title">
                                                    <div class="caption">
                                                        <i class="fa fa-thumb-tack"></i>Proceso Policial 
													
                                                    </div>
                                                </div>
                                                <div class="portlet-body">
                                                    <div data-always-visible="1" data-rail-visible="1" data-rail-color="blue" data-handle-color="red">
                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Nombre</label>
                                                                <input id="nombre01" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Apellido</label>
                                                                <input id="apellido01" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Rango</label>
                                                                <select id="rango" class="form-control input-sm col-md-12" runat="server">
                                                                </select>
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Telefono</label>
                                                                <input id="telefono" type="text" class="form-control input-sm col-md-12 telefono" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label">Destacamento</label>
                                                                <input id="destacamento" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label">Respuesta de la Policia</label>
                                                                <textarea id="respuestaPolicia" class="form-control input-sm col-md-12" rows="6" runat="server"> </textarea>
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
                                                        <div class="row" style="margin-bottom: 2px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label pregunta">Nombre</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlNombreVictima" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>

                                                            <div class="col-md-3">
                                                                <label class="col-md-12 control-label pregunta">Edad</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlEdadVictima" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>

                                                            <div class="col-md-3">
                                                                <label class="col-md-12 control-label pregunta">Hijos</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlHijosVictima" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 2px;">
                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label pregunta">Telefono</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlTelefnoVictima" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label pregunta">Celular</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlCelularVictima" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label pregunta">Nacionalidad</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlNacionalidadVictima" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 2px;">
                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label pregunta">Embarazada</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlEmbarazoVictima" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>

                                                            <div class="col-md-8">
                                                                <label class="col-md-12 control-label pregunta">Lugar del hecho</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlLugarVictima" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 2px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label pregunta">Ubicacion de la victima</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlUbicacionVictima" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 2px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label pregunta">Referencia</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlReferenciaVictima" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 0px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label" style="text-align: center;">- - - - - DONDE VIVE - - - - -</label>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Provincia</label><br />
                                                                <asp:DropDownList ID="ddlProvincia" CssClass="form-control select2 input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlProvincia_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Municipio</label><br />
                                                                <asp:DropDownList ID="ddlMunicipio" CssClass="form-control select2 input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlMunicipio_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Sector</label><br />
                                                                <asp:DropDownList ID="ddlSector" CssClass="form-control select2 input-sm col-md-12" runat="server"></asp:DropDownList>
                                                            </div>
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Calle y No.</label>
                                                                <input id="calle" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label">Referencia</label>
                                                                <input id="referencia" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label">Traslado</label>
                                                                <select id="traslado" class="form-control input-sm col-md-12" runat="server">
                                                                    <option value="1">opcion 1</option>
                                                                    <option value="2">opcion 2</option>
                                                                    <option value="3">opcion 3</option>
                                                                </select>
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
                                                        <i class="fa fa-thumb-tack"></i>Agresor 
													
                                                    </div>
                                                </div>
                                                <div class="portlet-body">
                                                    <div data-always-visible="1" data-rail-visible="1" data-rail-color="blue" data-handle-color="red">
                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label pregunta">Nombre</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlNombreAgresor" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label pregunta">Parentesco</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlParentescoAgresor" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label pregunta">Telefono</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlTelfonoAgresor" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label pregunta">Celular</label>
                                                                <label class="col-md-12 control-label respuesta">
                                                                    <asp:Literal ID="ltlCelularAgresor" runat="server"></asp:Literal>
                                                                </label>
                                                            </div>

                                                            <div class="col-md-4">
                                                                <label class="col-md-12 control-label">Estado</label>
                                                                <select id="estado" class="form-control input-sm col-md-12" runat="server">
                                                                    <option>Option 1</option>
                                                                    <option>Option 2</option>
                                                                </select>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>


                                                <div class="portlet-title">
                                                    <div class="caption">
                                                        <i class="fa fa-thumb-tack"></i>Referido a 
													
                                                    </div>
                                                </div>
                                                <div class="portlet-body">
                                                    <div data-always-visible="1" data-rail-visible="1" data-rail-color="blue" data-handle-color="red">
                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Tipo</label>
                                                                <asp:DropDownList ID="ddlTipo" CssClass="form-control input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlTipo_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Sede</label><br />
                                                                <asp:DropDownList ID="ddlSede" CssClass="form-control select2 input-sm col-md-12" runat="server"></asp:DropDownList>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Nombre</label>
                                                                <input id="nombre02" type="text" class="form-control input-sm col-md-12" runat="server" />
                                                            </div>

                                                            <div class="col-md-6">
                                                                <label class="col-md-12 control-label">Cargo</label>
                                                                <select id="cargo" class="form-control input-sm col-md-12" runat="server">
                                                                    <option value="1">opcion 1</option>
                                                                    <option value="2">opcion 2</option>
                                                                    <option value="3">opcion 3</option>
                                                                </select>
                                                            </div>
                                                        </div>

                                                        <div class="row" style="margin-bottom: 7px;">
                                                            <div class="col-md-12">
                                                                <label class="col-md-12 control-label">Respuesta</label>
                                                                <textarea id="respuestaReferido" class="form-control input-sm col-md-12" rows="3" runat="server"></textarea>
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
                                                                <a href="#static" class="btn green btn-outline" data-toggle="modal">
                                                                    <i class="fa fa-2x fa-lock"></i>
                                                                    <div>Cerrar caso </div>
                                                                </a>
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

        <div id="static" class="modal fade" tabindex="-1" data-backdrop="static" data-keyboard="false">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true"></button>
                        <h4 class="modal-title"><i class="fa fa-lock"></i>Cerrar Caso</h4>
                    </div>
                    <div class="modal-body">
                        <p>Escriba una descripcion para el cierre del caso:</p>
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

        <script type="text/javascript">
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


            window.onload = show5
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
        <script src="assets/global/plugins/jquery-ui/jquery-ui.min.js" type="text/javascript"></script>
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
        <script src="assets/pages/scripts/ui-modals.min.js" type="text/javascript"></script>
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
