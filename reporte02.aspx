<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="reporte02.aspx.cs" Inherits="Sistema_Casos_de_Violencia.reporte02" %>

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
    <link href="assets/global/plugins/datatables/datatables.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/datatables/plugins/bootstrap/datatables.bootstrap.css" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/bootstrap-datepicker/css/bootstrap-datepicker3.min.css" rel="stylesheet" type="text/css" />

    <link href="assets/global/plugins/bootstrap-daterangepicker/daterangepicker.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/bootstrap-datepicker/css/bootstrap-datepicker3.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/bootstrap-timepicker/css/bootstrap-timepicker.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/bootstrap-datetimepicker/css/bootstrap-datetimepicker.min.css" rel="stylesheet" type="text/css" />
    <link href="assets/global/plugins/clockface/css/clockface.css" rel="stylesheet" type="text/css" />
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

        .table-hover > tbody > tr:hover, .table-hover > tbody > tr:hover > td {
            background: #eaeaea !important;
        }

        .noactive a {
            color: #ced5de !important;
            font-weight: 300 !important;
        }

        .portlet.light .dataTables_wrapper .dt-buttons {
            margin-top: -35px !important;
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
                                        <li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown">
                                            <a href="registro.aspx">Registro
                                               
                                                <span class="arrow"></span>
                                            </a>
                                        </li>

                                        <%--<li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown ">
                                            <a href="referidos.aspx">Referido
                                               
                                                <span class="arrow"></span>
                                            </a>
                                        </li>--%>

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
                                        <%--<li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown active">
                                            <a href="javascript:;">Reportes
                                               
                                                <span class="arrow"></span>
                                            </a>
                                            <ul class="dropdown-menu pull-left">
                                                <li aria-haspopup="true" class="noactive">
                                                    <a href="reporte01.aspx" class="nav-link  ">Reporte General
                                                    </a>
                                                </li>
                                                <li aria-haspopup="true" class="active">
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
                                    <div class="portlet light ">
                                        <div class="portlet-title">
                                            <div class="caption font-dark">
                                                <i class="icon-printer font-dark"></i>
                                                <span class="caption-subject bold uppercase">Caso Especifico</span>
                                            </div>

                                        </div>
                                        <div class="portlet-body">
                                            <div class="row">
                                                <div class="col-lg-4"></div>
                                                <div class="col-lg-6">
                                                    <div class="col-lg-7"></div>
                                                    <div class="col-lg-3">
                                                    </div>
                                                    <div class="col-lg-2">
                                                        <br />
                                                        <a href="reporte01.aspx" class="btn btn-default"><i class="fa fa-back"></i> Regresar</a>
                                                    </div>
                                                </div>
                                                <div class="col-lg-2">
                                                    <!--<div class="tools"></div>-->
                                                </div>
                                            </div>
                                            <div class="row">
                                                <div class="col-lg-2"></div>
                                                <div class="col-lg-8">
                                                    <table class="table table-striped table-bordered table-hover" id="sample_2">
                                                        <!--<asp:Literal ID="ltlTabla" runat="server"></asp:Literal>-->
                                                        
                                                        <tr id="Tr22" runat="server">
                                                            <th colspan="2" style="text-align: center;">DATOS DEL CASO</th>
                                                        </tr>
                                                        <tr id="Tr23" runat="server">
                                                            <td style="width: 30%;">CODIGO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea0" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr62" runat="server">
                                                            <td style="width: 30%;">TIPO DE CASO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal5" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr24" runat="server">
                                                            <td style="width: 30%;">FECHA</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea1" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr25" runat="server">
                                                            <td style="width: 30%;">NUMERO 911</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea2" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr63" runat="server">
                                                            <td style="width: 30%;">OPERADOR</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal6" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr64" runat="server">
                                                            <td style="width: 30%;">SUPERVISOR</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal7" runat="server"></asp:Literal></td>
                                                        </tr>

                                                        <tr id="fila00" runat="server">
                                                            <th colspan="2" style="text-align: center;">DATOS DEL DENUNCIANTE</th>
                                                        </tr>
                                                        <tr id="fila01" runat="server">
                                                            <td style="width: 30%;">NOMBRE</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea3" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr1" runat="server">
                                                            <td style="width: 30%;">TELEFONO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea4" runat="server"></asp:Literal></td>
                                                        </tr>


                                                        <tr id="Tr2" runat="server">
                                                            <th colspan="2" style="text-align: center;">DATOS DE LA VICTIMA</th>
                                                        </tr>
                                                        <tr id="Tr3" runat="server">
                                                            <td style="width: 30%;">NOMBRE</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea5" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr4" runat="server">
                                                            <td style="width: 30%;">NACIONALIDAD</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea6" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr5" runat="server">
                                                            <td style="width: 30%;">EDAD</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea7" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr6" runat="server">
                                                            <td style="width: 30%;">HIJOS</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea8" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr7" runat="server">
                                                            <td style="width: 30%;">EMBARAZO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea9" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr8" runat="server">
                                                            <td style="width: 30%;">DIRECCION</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea10" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr9" runat="server">
                                                            <td style="width: 30%;">MUNICIPIO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea11" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr10" runat="server">
                                                            <td style="width: 30%;">PROVINCIA</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea12" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr11" runat="server">
                                                            <td style="width: 30%;">REFERENCIA</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea13" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr12" runat="server">
                                                            <td style="width: 30%;">TELEFONO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea14" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr13" runat="server">
                                                            <td style="width: 30%;">CELULAR</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea15" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr14" runat="server">
                                                            <td style="width: 30%;">NOMBRE DE UN FAMILIAR</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea16" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr15" runat="server">
                                                            <td style="width: 30%;">TELEFONO DEL FAMILIAR</td>
                                                            <td style="width: 70%;"><asp:Literal ID="ltlLinea17" runat="server"></asp:Literal></td>
                                                        </tr>



                                                        <tr id="Tr16" runat="server">
                                                            <th colspan="2" style="text-align: center;">DATOS DEL HECHO</th>
                                                        </tr>
                                                        <tr id="Tr17" runat="server">
                                                            <td style="width: 30%;">LUGAR</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal15" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr18" runat="server">
                                                            <td style="width: 30%;">DIRECCION</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal16" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr19" runat="server">
                                                            <td style="width: 30%;">MUNICIPIO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal17" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr20" runat="server">
                                                            <td style="width: 30%;">PROVINCIA</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal18" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr21" runat="server">
                                                            <td style="width: 30%;">REFERENCIA</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal19" runat="server"></asp:Literal></td>
                                                        </tr>



                                                        <tr id="Tr26" runat="server">
                                                            <th colspan="2" style="text-align: center;">DATOS DEL AGRESOR</th>
                                                        </tr>
                                                        <tr id="Tr27" runat="server">
                                                            <td style="width: 30%;">NOMBRE</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal20" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr51" runat="server">
                                                            <td style="width: 30%;">ESTADO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal4" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        


                                                        <tr id="Tr28" runat="server">
                                                            <th colspan="2" style="text-align: center;">SITUACION Y MOTIVO</th>
                                                        </tr>
                                                        <tr id="Tr29" runat="server">
                                                            <td style="width: 30%;">TIPO DE VIOLENCIA</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal21" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr30" runat="server">
                                                            <td style="width: 30%;">OBJETO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal22" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr31" runat="server">
                                                            <td style="width: 30%;">MOTIVO DE LA LLAMADA</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal23" runat="server"></asp:Literal></td>
                                                        </tr>



                                                        <tr id="Tr32" runat="server">
                                                            <th colspan="2" style="text-align: center;">UNIDAD DE RESCATE</th>
                                                        </tr>
                                                        <tr id="Tr33" runat="server">
                                                            <td style="width: 30%;">ABOGADA / PSICOLOGA</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal24" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr34" runat="server">
                                                            <td style="width: 30%;">CHOFER</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal25" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr35" runat="server">
                                                            <td style="width: 30%;">VEHICULO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal26" runat="server"></asp:Literal></td>
                                                        </tr>


                                                        <tr id="Tr36" runat="server">
                                                            <th colspan="2" style="text-align: center;">DATOS DEL RESCATE</th>
                                                        </tr>
                                                        <tr id="Tr37" runat="server">
                                                            <td style="width: 30%;">UBICACION</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal27" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr38" runat="server">
                                                            <td style="width: 30%;">LUGAR</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal28" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr39" runat="server">
                                                            <td style="width: 30%;">PROCESO LEGAL</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal29" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr40" runat="server">
                                                            <td style="width: 30%;">TRASLADO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal30" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr41" runat="server">
                                                            <td style="width: 30%;">FISCALIA</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal31" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr42" runat="server">
                                                            <td style="width: 30%;">CONTACTO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal32" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr43" runat="server">
                                                            <td style="width: 30%;">DIRECCION</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal33" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr44" runat="server">
                                                            <td style="width: 30%;">PARENTESCO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal34" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr45" runat="server">
                                                            <td style="width: 30%;">NOMBRE</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal35" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr46" runat="server">
                                                            <td style="width: 30%;">TELEFONO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal36" runat="server"></asp:Literal></td>
                                                        </tr>



                                                        <tr id="Tr47" runat="server">
                                                            <th colspan="2" style="text-align: center;">PROCESO POLICIAL</th>
                                                        </tr>
                                                        <tr id="Tr48" runat="server">
                                                            <td style="width: 30%;">OFICIAL DE TURNO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal37" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr49" runat="server">
                                                            <td style="width: 30%;">TELEFONO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal38" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr50" runat="server">
                                                            <td style="width: 30%;">DESTACAMENTO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal39" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr52" runat="server">
                                                            <td style="width: 30%;">RESPUESTA DEL OFICIAL</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal40" runat="server"></asp:Literal></td>
                                                        </tr>



                                                        <tr id="Tr53" runat="server">
                                                            <th colspan="2" style="text-align: center;">DATOS DE REFERIMIENTO</th>
                                                        </tr>
                                                        <tr id="Tr54" runat="server">
                                                            <td style="width: 30%;">SEDE</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal41" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr55" runat="server">
                                                            <td style="width: 30%;">NOMBRE</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal42" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr56" runat="server">
                                                            <td style="width: 30%;">CARGO</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal43" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr57" runat="server">
                                                            <td style="width: 30%;">RESPUESTA</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal44" runat="server"></asp:Literal></td>
                                                        </tr>


                                                        <tr id="Tr58" runat="server">
                                                            <th colspan="2" style="text-align: center;">DATOS DE CIERRE</th>
                                                        </tr>
                                                        <tr id="Tr59" runat="server">
                                                            <td style="width: 30%;">RESULTADO DE LA LLAMADA</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal1" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr60" runat="server">
                                                            <td style="width: 30%;">FECHA DE CIERRE</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal2" runat="server"></asp:Literal></td>
                                                        </tr>
                                                        <tr id="Tr61" runat="server">
                                                            <td style="width: 30%;">COMENTARIO DE CIERRE</td>
                                                            <td style="width: 70%;"><asp:Literal ID="Literal3" runat="server"></asp:Literal></td>
                                                        </tr>
                                                    </table>


                                                </div>
                                                <div class="col-lg-2"></div>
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

            function cambio(tipo) {
                if (document.getElementById(tipo).value == '9') {
                    document.getElementById(tipo + 'txt').style.display = "block";
                    document.getElementById(tipo + 'ddl').style.display = "none";
                }
            }

            function cambio2(tipo) {
                document.getElementById(tipo + 'txt').style.display = "none";
                document.getElementById('OTRO' + tipo).value = "";
                document.getElementById(tipo + 'ddl').style.display = "block";
                document.getElementById(tipo).value = "1";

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
        <script src="assets/global/scripts/datatable.js" type="text/javascript"></script>
        <script src="assets/global/plugins/datatables/datatables.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/datatables/plugins/bootstrap/datatables.bootstrap.js" type="text/javascript"></script>
        <script src="assets/global/plugins/bootstrap-datepicker/js/bootstrap-datepicker.min.js" type="text/javascript"></script>

        <script src="assets/global/plugins/moment.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/bootstrap-daterangepicker/daterangepicker.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/bootstrap-datepicker/js/bootstrap-datepicker.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/bootstrap-timepicker/js/bootstrap-timepicker.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/bootstrap-datetimepicker/js/bootstrap-datetimepicker.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/clockface/js/clockface.js" type="text/javascript"></script>
        <script src="assets/global/plugins/bootbox/bootbox.min.js" type="text/javascript"></script>
        <script src="assets/global/plugins/bootstrap-toastr/toastr.min.js" type="text/javascript"></script>
        <!-- END PAGE LEVEL PLUGINS -->
        <!-- BEGIN THEME GLOBAL SCRIPTS -->
        <script src="assets/global/scripts/app.min.js" type="text/javascript"></script>
        <!-- END THEME GLOBAL SCRIPTS -->
        <!-- BEGIN PAGE LEVEL SCRIPTS -->
        <script src="assets/pages/scripts/form-input-mask.min.js" type="text/javascript"></script>
        <script src="assets/pages/scripts/table-datatables-buttons.min.js" type="text/javascript"></script>
        <script src="assets/pages/scripts/components-date-time-pickers.min.js" type="text/javascript"></script>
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
    </form>
</body>
</html>
