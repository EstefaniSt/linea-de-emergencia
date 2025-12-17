<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="reporte03.aspx.cs" Inherits="Sistema_Casos_de_Violencia.reporte03" %>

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

        td {
            vertical-align: bottom !important;
            text-align: center !important;
            white-space: nowrap !important;
            border: 1px solid #000000 !important;
            padding: 10px;
        }

        table {
            border: 1px solid #000000 !important;
            border-collapse: collapse !important;
            width: 100% !important;
            padding: 10px;
        }

        th {
            border: 1px solid #000000 !important;
            padding: 10px;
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
                                        <li aria-haspopup="true" class="menu-dropdown classic-menu-dropdown active">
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
                                                <li aria-haspopup="true" class="active">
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
                                    <div class="portlet light ">
                                        <div class="portlet-title">
                                            <div class="caption font-dark">
                                                <i class="icon-printer font-dark"></i>
                                                <span class="caption-subject bold uppercase">Reporte Observatorio</span>
                                            </div>

                                        </div>
                                        <div class="portlet-body">
                                            <div class="row">

                                                <div class="col-lg-1"></div>
                                                <div class="col-lg-10">
                                                    <div class="col-lg-6"></div>
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label1" runat="server" Text="A&ntilde;o:"></asp:Label><br />
                                                        <asp:DropDownList ID="ddlAno" CssClass="form-control input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlAno_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                    </div>
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label2" runat="server" Text="Mes:"></asp:Label><br />
                                                        <asp:DropDownList ID="ddlMes" CssClass="form-control input-sm col-md-12" runat="server" OnSelectedIndexChanged="ddlMes_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                    </div>
                                                    <div class="col-lg-2">
                                                        <br />
                                                        <a class="btn btn-info col-lg-12" onclick="saveAsExcel('sample_2', 'Observatorio.xls')"><i class="fa fa-file-excel-o"></i> Exportar</a>
                                                        <!--<input type="button" value="Exportar" onclick="saveAsExcel('sample_2', 'Observatorio.xls')" class="btn btn-info col-lg-12" />-->
                                                    </div>
                                                </div>
                                                <div class="col-lg-1"></div>
                                            </div>
                                            <br />
                                        </div>
                                        <div class="row">
                                            <div class="col-lg-1"></div>
                                            <div class="col-lg-10" style="overflow-x: auto;">

                                                <h2 id="texto" runat="server">NO HAY DATOS DISPONIBLES</h2>
                                                <div id="tabla" runat="server">

                                                    <table class="" id="sample_2">
                                                        <!--<asp:Literal ID="ltlTabla" runat="server"></asp:Literal>-->
                                                        <thead>
                                                            <tr>
                                                                <th colspan="6" style="text-align: center;">DATOS GENERALES DEL DENUNCIANTE</th>
                                                                <th colspan="18" style="text-align: center;">DATOS DE LA VICTIMA</th>
                                                                <th colspan="14" style="text-align: center;">DATOS DEL AGRESOR</th>
                                                            </tr>
                                                        </thead>
                                                        <tr>
                                                            <td rowspan="2">ES VICTIMA</td>
                                                            <td rowspan="2">NOMBRE</td>
                                                            <td rowspan="2">APELLIDO</td>
                                                            <td rowspan="2">APODO</td>
                                                            <td rowspan="2">TELEFONO</td>
                                                            <td rowspan="2">CELULAR</td>
                                                            <td rowspan="2">NOMBRE</td>
                                                            <td rowspan="2">APELLIDO</td>
                                                            <td rowspan="2">APODO</td>
                                                            <td rowspan="2">EDAD</td>
                                                            <td colspan="5">UBICACION DE LA VICTIMA</td>
                                                            <td rowspan="2">TELEFONO</td>
                                                            <td rowspan="2">CELULAR</td>
                                                            <td colspan="2">FAMILIAR DE CONTACTO</td>
                                                            <td rowspan="2">NACIONALIDAD</td>
                                                            <td rowspan="2">OTRO</td>
                                                            <td rowspan="2">HIJOS</td>
                                                            <td rowspan="2">LUGAR DEL HECHO</td>
                                                            <td rowspan="2">OTRO</td>
                                                            <td colspan="5">DIRECCION DE LA VICTIMA</td>
                                                            <td rowspan="2">EMBARAZADA</td>
                                                            <td rowspan="2">NOMBRE</td>
                                                            <td rowspan="2">APELLIDO</td>
                                                            <td rowspan="2">APODO</td>
                                                            <td rowspan="2">EDAD</td>
                                                            <td rowspan="2">NACIONALIDAD</td>
                                                            <td rowspan="2">OTRO</td>
                                                            <td rowspan="2">PARENTESCO</td>
                                                            <td rowspan="2">OTRO</td>
                                                        </tr>
                                                        <tr>
                                                            <td>PROVINCIA</td>
                                                            <td>MUNICIPIO</td>
                                                            <td>BARRIO</td>
                                                            <td>CALLE</td>
                                                            <td>REFERENCIA</td>
                                                            <td>NOMBRE</td>
                                                            <td>TELEFONO</td>
                                                            <td>PROVINCIA</td>
                                                            <td>MUNICIPIO</td>
                                                            <td>BARRIO</td>
                                                            <td>CALLE</td>
                                                            <td>REFERENCIA</td>
                                                        </tr>
                                                        <asp:Literal ID="ltlReporte" runat="server"></asp:Literal>
                                                    </table>

                                                </div>
                                                <br />
                                            </div>
                                            <div class="col-lg-1"></div>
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
        <script src="assets/pages/scripts/components-date-time-pickers.min.js" type="text/javascript"></script>
        <script src="assets/pages/scripts/ui-bootbox.min.js" type="text/javascript"></script>
        <!-- END PAGE LEVEL SCRIPTS -->
        <!-- BEGIN THEME LAYOUT SCRIPTS -->
        <script src="assets/layouts/layout3/scripts/layout.min.js" type="text/javascript"></script>
        <script src="assets/layouts/layout3/scripts/demo.min.js" type="text/javascript"></script>
        <script src="assets/layouts/global/scripts/quick-sidebar.min.js" type="text/javascript"></script>
        <script src="assets/layouts/global/scripts/quick-nav.min.js" type="text/javascript"></script>
        <!-- END THEME LAYOUT SCRIPTS -->

        <script src="assets/global/scripts/saveAsExcel.js"></script>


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
