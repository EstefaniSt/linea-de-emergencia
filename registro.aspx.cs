using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace Sistema_Casos_de_Violencia
{
    public partial class registro : System.Web.UI.Page
    {
        #region Globales Temporales
        static string usuario = "";
        static string id_usuario = "";
        static string nombre = "";

        static string IDdenunciante = "";
        static string IDvictima = "";
        static string IDcontacto = "";
        static string IDagresor = "";
        static string IDnumero = "";
        static string IDid = "";
        #endregion

        Clases.Denunciante Denunciante = new Clases.Denunciante();
        Clases.Llamada Llamada = new Clases.Llamada();
        Clases.Victima Victima = new Clases.Victima();
        Clases.Contacto Contacto = new Clases.Contacto();
        Clases.Agresor Agresor = new Clases.Agresor();
        Clases.scrLlamada Con2SQL = new Clases.scrLlamada();
        Clases.Conexion Conexion = new Clases.Conexion();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) { startPage(); }
        }

        protected void llenarFormulario(string IDid)
        {
            DataTable dt = Con2SQL.cargarLinea(IDid);

            txtId.Text = dt.Rows[0][0].ToString();
            txtNombreDen.Value = dt.Rows[0][1].ToString();
            txtApellidoDen.Value = dt.Rows[0][2].ToString();
            txtApodoDen.Value = dt.Rows[0][3].ToString();
            txtTelefonoDen.Value = dt.Rows[0][4].ToString();

            txtNombreVic.Value = dt.Rows[0][5].ToString();
            txtApellidoVic.Value = dt.Rows[0][6].ToString();
            txtApodoVic.Value = dt.Rows[0][7].ToString();
            ddlNacionalidadVic.SelectedValue = dt.Rows[0][8].ToString();
            if (ddlNacionalidadVic.SelectedValue == "6")
            {
                txtNacionalidadVic.Visible = true;
                lnkBack01.Visible = true;
                ddlNacionalidadVic.Visible = false;

                txtNacionalidadVic.Value = dt.Rows[0][9].ToString();
            }
            txtEdadVic.Value = dt.Rows[0][10].ToString();
            txtHijosVic.Value = dt.Rows[0][11].ToString();
            txtDireccionVic.Value = dt.Rows[0][12].ToString();
            txtSectorVic.Value = dt.Rows[0][13].ToString();
            ddlMunicipioVic.SelectedValue = dt.Rows[0][14].ToString();
            txtReferenciaVic.Value = dt.Rows[0][15].ToString();
            txtTelefonoVic.Value = dt.Rows[0][16].ToString();
            txtCelularVic.Value = dt.Rows[0][17].ToString();
            txtNombreFam.Value = dt.Rows[0][18].ToString();
            txtTelefonoFam.Value = dt.Rows[0][19].ToString();

            ddlLugarHecho.SelectedValue = dt.Rows[0][20].ToString();
            if (ddlLugarHecho.SelectedValue == "6")
            {
                txtLugarHecho.Visible = true;
                lnkBack02.Visible = true;
                ddlLugarHecho.Visible = false;

                txtLugarHecho.Value = dt.Rows[0][21].ToString();
            }
            txtDireccionHecho.Value = dt.Rows[0][22].ToString();
            txtSectorHecho.Value = dt.Rows[0][23].ToString();
            ddlMunicipioHecho.SelectedValue = dt.Rows[0][24].ToString();
            txtReferenciaHecho.Value = dt.Rows[0][25].ToString();

            txtNombreAgr.Value = dt.Rows[0][26].ToString();
            txtApellidoAgr.Value = dt.Rows[0][27].ToString();
            txtApodoAgr.Value = dt.Rows[0][28].ToString();

            if (dt.Rows[0][29].ToString().Length > 0)
            {
                string[] violencia = dt.Rows[0][29].ToString().Split(',');
                foreach (var item in violencia)
                {
                    lstTipoViolencia.Items[Convert.ToInt32(item)].Selected = true;
                }
            }
            //lstTipoViolencia
            ddlObjeto.SelectedValue = dt.Rows[0][30].ToString();
            if (ddlObjeto.SelectedValue == "5")
            {
                txtObjeto.Visible = true;
                lnkBack03.Visible = true;
                ddlObjeto.Visible = false;

                txtObjeto.Value = dt.Rows[0][31].ToString();
            }
            txtMotivo.Text = dt.Rows[0][32].ToString();

            txtRepresentante.Value = dt.Rows[0][33].ToString();
            txtChofer.Value = dt.Rows[0][34].ToString();
            ddlVehiculo.SelectedValue = dt.Rows[0][35].ToString();

            ddlUbicacion.SelectedValue = dt.Rows[0][36].ToString();
            switch (ddlUbicacion.SelectedValue)
            {
                case "1":
                    //N/A
                    ltlUbicacion.Text = "";
                    txtUbicacion.Value = "";
                    txtUbicacion.Visible = false;
                    break;

                case "2":
                    //destacamento
                    ltlUbicacion.Text = "Destacamento";
                    txtUbicacion.Visible = true;
                    txtUbicacion.Value = dt.Rows[0][37].ToString();
                    break;

                case "3":
                    //su residencia
                    ltlUbicacion.Text = "";
                    txtUbicacion.Value = "";
                    txtUbicacion.Visible = false;
                    break;

                case "4":
                    //otro
                    ltlUbicacion.Text = "Ubicacion";
                    txtUbicacion.Visible = true;
                    txtUbicacion.Value = dt.Rows[0][37].ToString();
                    break;
            }
            ddlUnidades.SelectedValue = dt.Rows[0][38].ToString();
            ltlProcesoLegal.Text = Conexion.llenarDireccionUnidad(ddlUnidades.SelectedValue).Rows[0][2].ToString();
            ddlTraslado.SelectedValue = dt.Rows[0][39].ToString();

            switch (ddlTraslado.SelectedValue)
            {
                case "1":
                    lblSitio.Visible = false;
                    ltlSitio.Text = "";
                    txtSitio.Visible = false;
                    ddlSitio.Visible = false;
                    txtSitio.Text = "";
                    ddlSitio.Items.Clear();
                    ltlDireccionSitio.Text = "";
                    redfamiliar.Visible = false;
                    ddlParentesco.SelectedValue = "1";
                    txtNombre.Text = "";
                    txtTelefono.Text = "";
                    espacio.Visible = true;
                    break;

                case "2":
                    lblSitio.Visible = true;
                    ltlSitio.Text = "Fiscalia";
                    txtSitio.Visible = false;
                    ddlSitio.Visible = true;
                    txtSitio.Text = "";
                    ddlSitio.DataSource = Conexion.llenarSitios(ddlTraslado.SelectedValue);
                    ddlSitio.DataValueField = "id_sitio";
                    ddlSitio.DataTextField = "descripcion";
                    ddlSitio.DataBind();
                    ltlDireccionSitio.Text = Conexion.llenarDireccion(ddlSitio.SelectedValue).Rows[0][3].ToString();
                    redfamiliar.Visible = false;
                    ddlParentesco.SelectedValue = "1";
                    txtNombre.Text = "";
                    txtTelefono.Text = "";
                    espacio.Visible = true;

                    ddlSitio.SelectedValue = dt.Rows[0][40].ToString();
                    break;

                case "3":
                    lblSitio.Visible = true;
                    ltlSitio.Text = "Contacto";
                    txtSitio.Visible = false;
                    ddlSitio.Visible = true;
                    txtSitio.Text = "";
                    ddlSitio.Items.Clear();
                    ddlSitio.DataSource = Conexion.llenarContactos();
                    ddlSitio.DataTextField = "descripcion";
                    ddlSitio.DataValueField = "id_contacto";
                    ddlSitio.DataBind();
                    ltlDireccionSitio.Text = "";
                    redfamiliar.Visible = false;
                    ddlParentesco.SelectedValue = "1";
                    txtNombre.Text = "";
                    txtTelefono.Text = "";
                    espacio.Visible = true;

                    ddlSitio.SelectedValue = dt.Rows[0][41].ToString();
                    break;

                case "4":
                    lblSitio.Visible = true;
                    ltlSitio.Text = "Direccion";
                    txtSitio.Visible = true;
                    ddlSitio.Visible = false;
                    txtSitio.Text = "";
                    ddlSitio.Items.Clear();
                    ltlDireccionSitio.Text = "";
                    redfamiliar.Visible = true;
                    txtNombre.Text = "";
                    txtTelefono.Text = "";
                    espacio.Visible = false;

                    txtSitio.Text = dt.Rows[0][42].ToString();
                    ddlParentesco.SelectedValue = dt.Rows[0][43].ToString();
                    txtNombre.Text = dt.Rows[0][44].ToString();
                    txtTelefono.Text = dt.Rows[0][45].ToString();
                    break;

                case "5":
                    lblSitio.Visible = false;
                    ltlSitio.Text = "";
                    txtSitio.Visible = false;
                    ddlSitio.Visible = false;
                    txtSitio.Text = "";
                    ddlSitio.Items.Clear();
                    ltlDireccionSitio.Text = "";
                    redfamiliar.Visible = false;
                    ddlParentesco.SelectedValue = "1";
                    txtNombre.Text = "";
                    txtTelefono.Text = "";
                    espacio.Visible = true;
                    break;
            }

            txtNombreOfi.Value = dt.Rows[0][46].ToString();
            txtTelefonoOfi.Value = dt.Rows[0][47].ToString();
            txtDestacamento.Value = dt.Rows[0][48].ToString();
            ddlEstado.SelectedValue = dt.Rows[0][49].ToString();
            txtRespuesta.Text = dt.Rows[0][50].ToString();

            ddlSede.SelectedValue = dt.Rows[0][51].ToString();
            txtNombreRef.Value = dt.Rows[0][52].ToString();
            ddlCargo.SelectedValue = dt.Rows[0][53].ToString();
            txtRespuestaRef.Text = dt.Rows[0][54].ToString();

            txtNumero.Text = dt.Rows[0][55].ToString();

            ddlParentesco2.SelectedValue = dt.Rows[0][65].ToString();
            txtEdadAgr.Value = dt.Rows[0][66].ToString();
            ddlLegal.SelectedValue = dt.Rows[0][38].ToString();
            txtNombreOfi2.Value = dt.Rows[0][67].ToString();
            txtTelefonoOfi2.Value = dt.Rows[0][68].ToString();
            txtDestacamento2.Value = dt.Rows[0][69].ToString();
            ddlLlamada.SelectedValue = dt.Rows[0][71].ToString();
            txtLlamada.Value = dt.Rows[0][72].ToString();

            if (ddlParentesco2.SelectedValue == "8")
            {
                txtParentesco2.Value = dt.Rows[0][70].ToString();
                txtParentesco2.Visible = true;
                lnkBack04.Visible = true;
                ddlParentesco2.Visible = false;

            }

            ddlLlamada.SelectedValue = dt.Rows[0][71].ToString();
            txtLlamada.Value = dt.Rows[0][72].ToString();

            string fecha = dt.Rows[0][56].ToString();

            string hora = fecha;

            string dia = "";
            string mes = "";
            string anio = "";

            if (fecha.Substring(1, 1) == "/" && fecha.Substring(3, 1) == "/")
            {
                mes = "0" + fecha.Substring(0, 1);
                dia = "0" + fecha.Substring(2, 1);
                anio = fecha.Substring(4, 4);
            }

            if (fecha.Substring(1, 1) == "/" && fecha.Substring(4, 1) == "/")
            {
                mes = "0" + fecha.Substring(0, 1);
                dia = fecha.Substring(2, 2);
                anio = fecha.Substring(5, 4);
            }

            if (fecha.Substring(2, 1) == "/" && fecha.Substring(4, 1) == "/")
            {
                mes = fecha.Substring(0, 2);
                dia = "0" + fecha.Substring(3, 1);
                anio = fecha.Substring(5, 4);
            }

            if (fecha.Substring(2, 1) == "/" && fecha.Substring(5, 1) == "/")
            {
                mes = fecha.Substring(0, 2);
                dia = fecha.Substring(3, 2);
                anio = fecha.Substring(6, 4);
            }

            fecha = dia + "/" + mes + "/" + anio;

            int total = hora.Length - 11;
            int total2 = hora.Length - 2;
            string equis = "";
            if (hora.Substring(total2, 1) == "P") { equis = "p"; }
            else { equis = "a"; }
            hora = hora.Substring(total, 5);
            if (hora.Substring(0, 1) == " ") { hora = "0" + hora.Substring(1, 4); }
            hora += " " + equis + "m";

            txtFecha.Text = fecha;
            txtHora.Text = hora;
            txtResultado.Text = dt.Rows[0][57].ToString();
            if (dt.Rows[0][64].ToString() == "0")
            {
                embarazo.Checked = false;
            }
            else
            {
                embarazo.Checked = true;
            }

            if (Session["tipo"].ToString() == "1")
            {
                btnCerrarLink1.Visible = true;
                btnCerrarLink2.Visible = false;
            }
            else
            {
                btnCerrarLink1.Visible = false;
                btnCerrarLink2.Visible = true;
                btnCerrarLink2.Disabled = true;
            }
        }

        protected void startPage()
        {
            if (Session["nombre"] != null)
            {
                //unidad = Session["unidad"].ToString();
                usuario = Session["usuario"].ToString();
                //supervisor = Session["supervisor"].ToString();
                id_usuario = Session["id_user"].ToString();
                nombre = Session["nombre"].ToString();

                btnCerrarLink1.Visible = false;
                btnCerrarLink2.Visible = true;
                btnCerrarLink2.Disabled = true;

                ltlLogUser.Text = nombre;

                ddlNacionalidadVic.DataSource = Conexion.llenarNacionalidad();
                ddlNacionalidadVic.DataTextField = "descripcion";
                ddlNacionalidadVic.DataValueField = "id_nacionalidad";
                ddlNacionalidadVic.DataBind();

                txtNacionalidadVic.Visible = false;
                lnkBack01.Visible = false;

                ddlLugarHecho.DataSource = Conexion.llenarLugar();
                ddlLugarHecho.DataTextField = "descripcion";
                ddlLugarHecho.DataValueField = "id_lugar_hecho";
                ddlLugarHecho.DataBind();

                txtLugarHecho.Visible = false;
                lnkBack02.Visible = false;

                lstTipoViolencia.DataSource = Conexion.llenarTipoViolencia();
                lstTipoViolencia.DataTextField = "descripcion";
                lstTipoViolencia.DataValueField = "id_tipo_violencia";
                lstTipoViolencia.DataBind();

                ddlTraslado.DataSource = Conexion.llenarTraslado();
                ddlTraslado.DataTextField = "descripcion";
                ddlTraslado.DataValueField = "id_traslado";
                ddlTraslado.DataBind();

                ddlVehiculo.DataSource = Conexion.llenarVehiculos();
                ddlVehiculo.DataTextField = "descripcion";
                ddlVehiculo.DataValueField = "id_vehiculo";
                ddlVehiculo.DataBind();

                ddlUbicacion.DataSource = Conexion.llenarUbicacion();
                ddlUbicacion.DataTextField = "descripcion";
                ddlUbicacion.DataValueField = "id_ubicacion";
                ddlUbicacion.DataBind();

                ddlUnidades.DataSource = Conexion.llenarUnidades();
                ddlUnidades.DataTextField = "descripcion";
                ddlUnidades.DataValueField = "id_unidad";
                ddlUnidades.DataBind();

                ddlLegal.DataSource = Conexion.llenarUnidades();
                ddlLegal.DataTextField = "descripcion";
                ddlLegal.DataValueField = "id_unidad";
                ddlLegal.DataBind();

                lblSitio.Visible = false;
                ltlSitio.Text = "";
                txtSitio.Visible = false;
                ddlSitio.Visible = false;

                ddlCargo.DataSource = Conexion.llenarCargos();
                ddlCargo.DataTextField = "descripcion";
                ddlCargo.DataValueField = "id_cargo";
                ddlCargo.DataBind();

                ddlEstado.DataSource = Conexion.llenarEstados();
                ddlEstado.DataTextField = "descripcion";
                ddlEstado.DataValueField = "id_estado";
                ddlEstado.DataBind();

                ddlSede.DataSource = Conexion.llenarSedes();
                ddlSede.DataTextField = "descripcion";
                ddlSede.DataValueField = "id_sede";
                ddlSede.DataBind();

                ddlMunicipioVic.DataSource = Conexion.llenarMunicipios();
                ddlMunicipioVic.DataTextField = "descripcion";
                ddlMunicipioVic.DataValueField = "id_municipio";
                ddlMunicipioVic.DataBind();

                ddlMunicipioHecho.DataSource = Conexion.llenarMunicipios();
                ddlMunicipioHecho.DataTextField = "descripcion";
                ddlMunicipioHecho.DataValueField = "id_municipio";
                ddlMunicipioHecho.DataBind();

                aTab01.Attributes.Add("class", "active");
                tab_1_1.Attributes.Add("class", "tab-pane active");
                tab_1_2.Attributes.Add("class", "tab-pane fade");
                tab_1_3.Attributes.Add("class", "tab-pane fade");

                bTab01.Attributes.Add("class", "active");
                tab_2_1.Attributes.Add("class", "tab-pane active");
                tab_2_2.Attributes.Add("class", "tab-pane fade");
                tab_2_3.Attributes.Add("class", "tab-pane fade");

                txtUbicacion.Visible = false;
                redfamiliar.Visible = false;

                ddlTipo.DataSource = Conexion.llenarTipos();
                ddlTipo.DataTextField = "descripcion";
                ddlTipo.DataValueField = "id_tipo_caso";
                ddlTipo.DataBind();

                ddlParentesco.DataSource = Conexion.llenarParentesco();
                ddlParentesco.DataTextField = "descripcion";
                ddlParentesco.DataValueField = "id_parentesco";
                ddlParentesco.DataBind();

                ddlParentesco2.DataSource = Conexion.llenarParentesco2();
                ddlParentesco2.DataTextField = "descripcion";
                ddlParentesco2.DataValueField = "id_parentesco";
                ddlParentesco2.DataBind();

                ddlObjeto.DataSource = Conexion.llenarObjeto();
                ddlObjeto.DataTextField = "descripcion";
                ddlObjeto.DataValueField = "id_objeto";
                ddlObjeto.DataBind();

                txtObjeto.Visible = false;
                lnkBack03.Visible = false;

                txtParentesco2.Visible = false;
                lnkBack04.Visible = false;

                ddlLlamada.Items.Add("N/A");
                ddlLlamada.Items.Add("NO CONTESTA");
                ddlLlamada.Items.Add("BUZON DE VOZ");
                ddlLlamada.Items.Add("FUERA DE SERVICIO");
                ddlLlamada.Items.Add("EQUIVOCADO");
                ddlLlamada.Items.Add("OTRO");

                txtLlamada.Visible = false;
                lnkBack05.Visible = false;

                IDid = Request.QueryString["id"];
                if (IDid != "" && IDid != null)
                {
                    llenarFormulario(IDid);
                }
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }

        protected void lnkCancelar_Click(object sender, EventArgs e)
        {
            // RECARGAR PAGINA
            Response.Redirect("registro.aspx");
        }

        protected void lnkGuardar_Click(object sender, EventArgs e)
        {
            string id = "";
            string violencia = "";
            foreach (int i in lstTipoViolencia.GetSelectedIndices())
            {
                violencia += i.ToString() + ",";
            }
            if (violencia != "")
            {
                violencia += ".";
                violencia = violencia.Replace(",.", "");
            }
            string unidad = "";
            if (ddlUnidades.SelectedValue == "1")
            {
                unidad = ddlLegal.SelectedValue;
            }
            else
            {
                unidad = ddlUnidades.SelectedValue;
            }
            //obtenerValores();
            //if (validar())
            //{
            #region fecha y hora
            string fecha01 = "";
            if (txtFecha.Text != "")
            {
                //0123456789
                //14/10/2018
                fecha01 += txtFecha.Text.Substring(6, 4) + txtFecha.Text.Substring(3, 2) + txtFecha.Text.Substring(0, 2);
            }
            //01234567
            //08:28 pm
            if (txtHora.Text != "")
            {
                string hor = txtHora.Text.Substring(0, 2);
                string min = txtHora.Text.Substring(3, 2);
                if (txtHora.Text.Substring(6, 2) == "pm")
                {
                    if (hor == "12")
                    {
                        hor = "00";
                    }
                    else
                    {
                        hor = (Convert.ToInt32(hor) + 12).ToString();
                    }
                }
                fecha01 += " " + hor + ":" + min;
            }
            #endregion

            if (txtId.Text == "")
            {
                #region guardar
                try
                {
                    // GUARDAR NUEVO
                    id = Con2SQL.agregarLinea(txtNombreDen.Value, txtApellidoDen.Value, txtApodoDen.Value, txtTelefonoDen.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtNombreVic.Value, txtApellidoVic.Value, txtApodoVic.Value, ddlNacionalidadVic.SelectedValue, txtNacionalidadVic.Value, txtEdadVic.Value, txtHijosVic.Value, txtDireccionVic.Value, txtSectorVic.Value, ddlMunicipioVic.SelectedValue, txtReferenciaVic.Value, txtTelefonoVic.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtCelularVic.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtNombreFam.Value, txtTelefonoFam.Value, ddlLugarHecho.SelectedValue, txtLugarHecho.Value, txtDireccionHecho.Value, txtSectorHecho.Value, ddlMunicipioHecho.SelectedValue, txtReferenciaHecho.Value, txtNombreAgr.Value, txtApellidoAgr.Value, txtApodoAgr.Value, violencia, ddlObjeto.SelectedValue, txtObjeto.Value, txtMotivo.Text, txtRepresentante.Value, txtChofer.Value, ddlVehiculo.SelectedValue, ddlUbicacion.SelectedValue, txtUbicacion.Value, unidad, ddlTraslado.SelectedValue, ddlSitio.SelectedValue, ddlSitio.SelectedValue, txtSitio.Text, ddlParentesco.SelectedValue, txtNombre.Text, txtTelefono.Text.Replace("(", "").Replace(") ", "").Replace("-", ""), txtNombreOfi.Value, txtTelefonoOfi.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtDestacamento.Value, ddlEstado.SelectedValue, txtRespuesta.Text, ddlSede.SelectedValue, txtNombreRef.Value, ddlCargo.SelectedValue, txtRespuestaRef.Text, txtNumero.Text, fecha01, txtResultado.Text, id_usuario, embarazo.Checked, ddlParentesco2.SelectedValue, txtEdadAgr.Value, txtNombreOfi2.Value, txtTelefonoOfi2.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtDestacamento2.Value, txtParentesco2.Value, ddlLlamada.SelectedValue, txtLlamada.Value);
                    if (id.Length > 5 && id != "Referencia a objeto no establecida como instancia de un objeto.")
                    {
                        id = id.Replace("'", "-");
                        id = Regex.Replace(id, @"\s+", " ");

                        ltlScriptMensaje.Text = @"<script>
toastr.error('" + id + @"', 'ERROR', {
'closeButton': true,
'onclick': null,
'showDuration': '1000',
'hideDuration': '1000',
'timeOut': '50000',
'extendedTimeOut': '1000',
'showEasing': 'swing',
'hideEasing': 'linear',
'showMethod': 'fadeIn',
'hideMethod': 'fadeOut'
});
</script>";
                    }
                    else
                    {
                        ltlScriptMensaje.Text = @"
                    <script>
                                    toastr.success('Datos guardados correctamente!', 'AVISO', {
                                    'closeButton': true,
                                    'onclick': null,
                                    'showDuration': '1000',
                                    'hideDuration': '1000',
                                    'timeOut': '50000',
                                    'extendedTimeOut': '1000',
                                    'showEasing': 'swing',
                                    'hideEasing': 'linear',
                                    'showMethod': 'fadeIn',
                                    'hideMethod': 'fadeOut'
                                });
                    </script>
                                    ";
                        txtId.Text = id;
                        IDid = id;
                        if (Session["tipo"].ToString() == "1")
                        {
                            btnCerrarLink1.Visible = true;
                            btnCerrarLink2.Visible = false;
                        }
                        else
                        {
                            btnCerrarLink1.Visible = false;
                            btnCerrarLink2.Visible = true;
                            btnCerrarLink2.Disabled = true;
                        }
                    }

                }
                catch (Exception x)
                {
                    string mensaje = x.Message;

                    mensaje = mensaje.Replace("'", "-");
                    mensaje = Regex.Replace(mensaje, @"\s+", " ");

                    ltlScriptMensaje.Text = @"
                    <script>
                                    toastr.error('" + mensaje + @"', 'ERROR', {
                                    'closeButton': true,
                                    'onclick': null,
                                    'showDuration': '1000',
                                    'hideDuration': '1000',
                                    'timeOut': '50000',
                                    'extendedTimeOut': '1000',
                                    'showEasing': 'swing',
                                    'hideEasing': 'linear',
                                    'showMethod': 'fadeIn',
                                    'hideMethod': 'fadeOut'
                                });
                    </script>
                                    ";
                    throw;
                }
                #endregion
            }
            else
            {
                #region editar
                try
                {
                    // EDITAR REGISTRO
                    id = Con2SQL.editarLinea(txtNombreDen.Value, txtApellidoDen.Value, txtApodoDen.Value, txtTelefonoDen.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtNombreVic.Value, txtApellidoVic.Value, txtApodoVic.Value, ddlNacionalidadVic.SelectedValue, txtNacionalidadVic.Value, txtEdadVic.Value, txtHijosVic.Value, txtDireccionVic.Value, txtSectorVic.Value, ddlMunicipioVic.SelectedValue, txtReferenciaVic.Value, txtTelefonoVic.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtCelularVic.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtNombreFam.Value, txtTelefonoFam.Value, ddlLugarHecho.SelectedValue, txtLugarHecho.Value, txtDireccionHecho.Value, txtSectorHecho.Value, ddlMunicipioHecho.SelectedValue, txtReferenciaHecho.Value, txtNombreAgr.Value, txtApellidoAgr.Value, txtApodoAgr.Value, violencia, ddlObjeto.SelectedValue, txtObjeto.Value, txtMotivo.Text, txtRepresentante.Value, txtChofer.Value, ddlVehiculo.SelectedValue, ddlUbicacion.SelectedValue, txtUbicacion.Value, unidad, ddlTraslado.SelectedValue, ddlSitio.SelectedValue, ddlSitio.SelectedValue, txtSitio.Text, ddlParentesco.SelectedValue, txtNombre.Text, txtTelefono.Text.Replace("(", "").Replace(") ", "").Replace("-", ""), txtNombreOfi.Value, txtTelefonoOfi.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtDestacamento.Value, ddlEstado.SelectedValue, txtRespuesta.Text, ddlSede.SelectedValue, txtNombreRef.Value, ddlCargo.SelectedValue, txtRespuestaRef.Text, txtNumero.Text, fecha01, txtResultado.Text, embarazo.Checked, ddlParentesco2.SelectedValue, txtEdadAgr.Value, txtNombreOfi2.Value, txtTelefonoOfi2.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtDestacamento2.Value, txtParentesco2.Value, ddlLlamada.SelectedValue, txtLlamada.Value, txtId.Text);

                    if (id.Length > 5 && id != "Referencia a objeto no establecida como instancia de un objeto.")
                    {
                        id = id.Replace("'", "-");
                        id = Regex.Replace(id, @"\s+", " ");

                        ltlScriptMensaje.Text = @"<script>
toastr.error('" + id + @"', 'ERROR', {
'closeButton': true,
'onclick': null,
'showDuration': '1000',
'hideDuration': '1000',
'timeOut': '50000',
'extendedTimeOut': '1000',
'showEasing': 'swing',
'hideEasing': 'linear',
'showMethod': 'fadeIn',
'hideMethod': 'fadeOut'
});
</script>";
                    }
                    else
                    {
                        ltlScriptMensaje.Text = @"
                <script>
                                toastr.info('Datos editados correctamente!', 'AVISO', {
                                'closeButton': true,
                                'onclick': null,
                                'showDuration': '1000',
                                'hideDuration': '1000',
                                'timeOut': '50000',
                                'extendedTimeOut': '1000',
                                'showEasing': 'swing',
                                'hideEasing': 'linear',
                                'showMethod': 'fadeIn',
                                'hideMethod': 'fadeOut'
                            });
                </script>
                                ";
                    }
                }
                catch (Exception x)
                {
                    string mensaje = x.Message;

                    mensaje = mensaje.Replace("'", "-");
                    mensaje = Regex.Replace(mensaje, @"\s+", " ");

                    ltlScriptMensaje.Text = @"
                    <script>
                                    toastr.error('" + mensaje + @"', 'ERROR', {
                                    'closeButton': true,
                                    'onclick': null,
                                    'showDuration': '1000',
                                    'hideDuration': '1000',
                                    'timeOut': '50000',
                                    'extendedTimeOut': '1000',
                                    'showEasing': 'swing',
                                    'hideEasing': 'linear',
                                    'showMethod': 'fadeIn',
                                    'hideMethod': 'fadeOut'
                                });
                    </script>
                                    ";
                    throw;
                }

                #endregion
            }
            //}
        }

        protected bool validar()
        {
            return true;
        }

        protected void btnCerrar_Click(object sender, EventArgs e)
        {
            string id = "";
            string violencia = "";
            foreach (int i in lstTipoViolencia.GetSelectedIndices())
            {
                violencia += i.ToString() + ",";
            }
            if (violencia != "")
            {
                violencia += ".";
                violencia = violencia.Replace(",.", "");
            }
            string unidad = "";
            if (ddlUnidades.SelectedValue == "1")
            {
                unidad = ddlLegal.SelectedValue;
            }
            else
            {
                unidad = ddlUnidades.SelectedValue;
            }
            #region fecha y hora
            string fecha01 = "";
            if (txtFecha.Text != "")
            {
                //0123456789
                //14/10/2018
                fecha01 += txtFecha.Text.Substring(6, 4) + txtFecha.Text.Substring(3, 2) + txtFecha.Text.Substring(0, 2);
            }
            //01234567
            //08:28 pm
            if (txtHora.Text != "")
            {
                string hor = txtHora.Text.Substring(0, 2);
                string min = txtHora.Text.Substring(3, 2);
                if (txtHora.Text.Substring(6, 2) == "pm")
                {
                    if (hor == "12")
                    {
                        hor = "00";
                    }
                    else
                    {
                        hor = (Convert.ToInt32(hor) + 12).ToString();
                    }
                }
                fecha01 += " " + hor + ":" + min;
            }


            string fecha02 = "";
            if (txtFecha2.Text != "")
            {
                //0123456789
                //14/10/2018
                fecha02 += txtFecha2.Text.Substring(6, 4) + txtFecha2.Text.Substring(3, 2) + txtFecha2.Text.Substring(0, 2);
            }
            //01234567
            //08:28 pm
            if (txtHora2.Text != "")
            {
                string hor = txtHora2.Text.Substring(0, 2);
                string min = txtHora2.Text.Substring(3, 2);
                if (txtHora2.Text.Substring(6, 2) == "pm")
                {
                    if (hor == "12")
                    {
                        hor = "00";
                    }
                    else
                    {
                        hor = (Convert.ToInt32(hor) + 12).ToString();
                    }
                }
                fecha02 += " " + hor + ":" + min;
            }
            #endregion

            try
            {
                id = Con2SQL.cerrarLinea(txtNombreDen.Value, txtApellidoDen.Value, txtApodoDen.Value, txtTelefonoDen.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtNombreVic.Value, txtApellidoVic.Value, txtApodoVic.Value, ddlNacionalidadVic.SelectedValue, txtNacionalidadVic.Value, txtEdadVic.Value, txtHijosVic.Value, txtDireccionVic.Value, txtSectorVic.Value, ddlMunicipioVic.SelectedValue, txtReferenciaVic.Value, txtTelefonoVic.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtCelularVic.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtNombreFam.Value, txtTelefonoFam.Value, ddlLugarHecho.SelectedValue, txtLugarHecho.Value, txtDireccionHecho.Value, txtSectorHecho.Value, ddlMunicipioHecho.SelectedValue, txtReferenciaHecho.Value, txtNombreAgr.Value, txtApellidoAgr.Value, txtApodoAgr.Value, violencia, ddlObjeto.SelectedValue, txtObjeto.Value, txtMotivo.Text, txtRepresentante.Value, txtChofer.Value, ddlVehiculo.SelectedValue, ddlUbicacion.SelectedValue, txtUbicacion.Value, unidad, ddlTraslado.SelectedValue, ddlSitio.SelectedValue, ddlSitio.SelectedValue, txtSitio.Text, ddlParentesco.SelectedValue, txtNombre.Text, txtTelefono.Text.Replace("(", "").Replace(") ", "").Replace("-", ""), txtNombreOfi.Value, txtTelefonoOfi.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtDestacamento.Value, ddlEstado.SelectedValue, txtRespuesta.Text, ddlSede.SelectedValue, txtNombreRef.Value, ddlCargo.SelectedValue, txtRespuestaRef.Text, txtNumero.Text, fecha01, txtResultado.Text, ddlTipo.SelectedValue, fecha02, comentarioCierre.Value, id_usuario, embarazo.Checked, ddlParentesco2.SelectedValue, txtEdadAgr.Value, txtNombreOfi2.Value, txtTelefonoOfi2.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), txtDestacamento2.Value, txtParentesco2.Value, ddlLlamada.SelectedValue, txtLlamada.Value, txtId.Text);

                if (id.Length > 5 && id != "Referencia a objeto no establecida como instancia de un objeto.")
                {
                    id = id.Replace("'", "-");
                    id = Regex.Replace(id, @"\s+", " ");

                    ltlScriptMensaje.Text = @"<script>
toastr.error('" + id + @"', 'ERROR', {
'closeButton': true,
'onclick': null,
'showDuration': '1000',
'hideDuration': '1000',
'timeOut': '50000',
'extendedTimeOut': '1000',
'showEasing': 'swing',
'hideEasing': 'linear',
'showMethod': 'fadeIn',
'hideMethod': 'fadeOut'
});
</script>";
                }
                else
                {
                    ltlScriptMensaje.Text = @"
                    <script>
                                    toastr.info('Caso cerrado correctamente!', 'AVISO', {
                                    'closeButton': true,
                                    'onclick': null,
                                    'showDuration': '1000',
                                    'hideDuration': '1000',
                                    'timeOut': '50000',
                                    'extendedTimeOut': '1000',
                                    'showEasing': 'swing',
                                    'hideEasing': 'linear',
                                    'showMethod': 'fadeIn',
                                    'hideMethod': 'fadeOut'
                                });
                    </script>
                                    ";
                }
            }
            catch (Exception x)
            {
                string mensaje = x.Message;

                mensaje = mensaje.Replace("'", "-");
                mensaje = Regex.Replace(mensaje, @"\s+", " ");

                ltlScriptMensaje.Text = @"
                    <script>
                                    toastr.error('" + mensaje + @"', 'ERROR', {
                                    'closeButton': true,
                                    'onclick': null,
                                    'showDuration': '1000',
                                    'hideDuration': '1000',
                                    'timeOut': '50000',
                                    'extendedTimeOut': '1000',
                                    'showEasing': 'swing',
                                    'hideEasing': 'linear',
                                    'showMethod': 'fadeIn',
                                    'hideMethod': 'fadeOut'
                                });
                    </script>
                                    ";
                throw;
            }
        }

        protected void ddlNacionalidadVic_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlNacionalidadVic.SelectedValue == "6")
            {
                txtNacionalidadVic.Visible = true;
                lnkBack01.Visible = true;
                ddlNacionalidadVic.Visible = false;
            }
        }

        protected void lnkBack01_Click(object sender, EventArgs e)
        {
            txtNacionalidadVic.Visible = false;
            lnkBack01.Visible = false;
            ddlNacionalidadVic.Visible = true;
            txtNacionalidadVic.Value = "";
        }

        protected void ddlSitio_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlTraslado.SelectedValue == "2")
            {
                ltlDireccionSitio.Text = Conexion.llenarDireccion(ddlSitio.SelectedValue).Rows[0][3].ToString();
            }
        }

        protected void lnkBack02_Click(object sender, EventArgs e)
        {
            txtLugarHecho.Visible = false;
            lnkBack02.Visible = false;
            ddlLugarHecho.Visible = true;
            txtLugarHecho.Value = "";
        }

        protected void ddlLugarHecho_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlLugarHecho.SelectedValue == "6")
            {
                txtLugarHecho.Visible = true;
                lnkBack02.Visible = true;
                ddlLugarHecho.Visible = false;
            }
        }

        protected void ddlTraslado_SelectedIndexChanged(object sender, EventArgs e)
        {
            switch (ddlTraslado.SelectedValue)
            {
                case "1":
                    lblSitio.Visible = false;
                    ltlSitio.Text = "";
                    txtSitio.Visible = false;
                    ddlSitio.Visible = false;
                    txtSitio.Text = "";
                    ddlSitio.Items.Clear();
                    ltlDireccionSitio.Text = "";
                    redfamiliar.Visible = false;
                    ddlParentesco.SelectedValue = "1";
                    txtNombre.Text = "";
                    txtTelefono.Text = "";
                    espacio.Visible = true;
                    break;

                case "2":
                    lblSitio.Visible = true;
                    ltlSitio.Text = "Fiscalia";
                    txtSitio.Visible = false;
                    ddlSitio.Visible = true;
                    txtSitio.Text = "";
                    ddlSitio.DataSource = Conexion.llenarSitios(ddlTraslado.SelectedValue);
                    ddlSitio.DataValueField = "id_sitio";
                    ddlSitio.DataTextField = "descripcion";
                    ddlSitio.DataBind();
                    ltlDireccionSitio.Text = Conexion.llenarDireccion(ddlSitio.SelectedValue).Rows[0][3].ToString();
                    redfamiliar.Visible = false;
                    ddlParentesco.SelectedValue = "1";
                    txtNombre.Text = "";
                    txtTelefono.Text = "";
                    espacio.Visible = true;
                    break;

                case "3":
                    lblSitio.Visible = true;
                    ltlSitio.Text = "Contacto";
                    txtSitio.Visible = false;
                    ddlSitio.Visible = true;
                    txtSitio.Text = "";
                    ddlSitio.Items.Clear();
                    ddlSitio.DataSource = Conexion.llenarContactos();
                    ddlSitio.DataTextField = "descripcion";
                    ddlSitio.DataValueField = "id_contacto";
                    ddlSitio.DataBind();
                    ltlDireccionSitio.Text = "";
                    redfamiliar.Visible = false;
                    ddlParentesco.SelectedValue = "1";
                    txtNombre.Text = "";
                    txtTelefono.Text = "";
                    espacio.Visible = true;
                    break;

                case "4":
                    lblSitio.Visible = true;
                    ltlSitio.Text = "Direccion";
                    txtSitio.Visible = true;
                    ddlSitio.Visible = false;
                    txtSitio.Text = "";
                    ddlSitio.Items.Clear();
                    ltlDireccionSitio.Text = "";
                    redfamiliar.Visible = true;
                    txtNombre.Text = "";
                    txtTelefono.Text = "";
                    espacio.Visible = false;
                    break;

                case "5":
                    lblSitio.Visible = false;
                    ltlSitio.Text = "";
                    txtSitio.Visible = false;
                    ddlSitio.Visible = false;
                    txtSitio.Text = "";
                    ddlSitio.Items.Clear();
                    ltlDireccionSitio.Text = "";
                    redfamiliar.Visible = false;
                    ddlParentesco.SelectedValue = "1";
                    txtNombre.Text = "";
                    txtTelefono.Text = "";
                    espacio.Visible = true;
                    break;
            }
        }

        protected void ddlSede_SelectedIndexChanged(object sender, EventArgs e)
        {
            ltlDireccionSede.Text = Conexion.llenarDireccionSede(ddlSede.SelectedValue).Rows[0][2].ToString();
        }

        protected void lnkTab01_Click(object sender, EventArgs e)
        {
            aTab01.Attributes.Add("class", "active");
            aTab02.Attributes.Clear();
            aTab03.Attributes.Clear();

            tab_1_1.Attributes.Clear();
            tab_1_2.Attributes.Clear();
            tab_1_3.Attributes.Clear();

            tab_1_1.Attributes.Add("class", "tab-pane active");
            tab_1_2.Attributes.Add("class", "tab-pane fade");
            tab_1_3.Attributes.Add("class", "tab-pane fade");
        }

        protected void lnkTab02_Click(object sender, EventArgs e)
        {
            aTab01.Attributes.Clear();
            aTab02.Attributes.Add("class", "active");
            aTab03.Attributes.Clear();

            tab_1_1.Attributes.Clear();
            tab_1_2.Attributes.Clear();
            tab_1_3.Attributes.Clear();

            tab_1_1.Attributes.Add("class", "tab-pane fade");
            tab_1_2.Attributes.Add("class", "tab-pane active");
            tab_1_3.Attributes.Add("class", "tab-pane fade");
        }

        protected void lnkTab03_Click(object sender, EventArgs e)
        {
            aTab01.Attributes.Clear();
            aTab02.Attributes.Clear();
            aTab03.Attributes.Add("class", "active");

            tab_1_1.Attributes.Clear();
            tab_1_2.Attributes.Clear();
            tab_1_3.Attributes.Clear();

            tab_1_1.Attributes.Add("class", "tab-pane fade");
            tab_1_2.Attributes.Add("class", "tab-pane fade");
            tab_1_3.Attributes.Add("class", "tab-pane active");
        }

        protected void ddlUnidades_SelectedIndexChanged(object sender, EventArgs e)
        {
            ltlProcesoLegal.Text = Conexion.llenarDireccionUnidad(ddlUnidades.SelectedValue).Rows[0][2].ToString();
        }

        protected void ddlUbicacion_SelectedIndexChanged(object sender, EventArgs e)
        {
            switch (ddlUbicacion.SelectedValue)
            {
                case "1":
                    //N/A
                    ltlUbicacion.Text = "";
                    txtUbicacion.Value = "";
                    txtUbicacion.Visible = false;
                    break;

                case "2":
                    //destacamento
                    ltlUbicacion.Text = "Destacamento";
                    txtUbicacion.Value = "";
                    txtUbicacion.Visible = true;
                    break;

                case "3":
                    //su residencia
                    ltlUbicacion.Text = "";
                    txtUbicacion.Value = "";
                    txtUbicacion.Visible = false;
                    break;

                case "4":
                    //otro
                    ltlUbicacion.Text = "Ubicacion";
                    txtUbicacion.Value = "";
                    txtUbicacion.Visible = true;
                    break;
            }

        }

        protected void lnkBack03_Click(object sender, EventArgs e)
        {
            txtObjeto.Visible = false;
            lnkBack03.Visible = false;
            ddlObjeto.Visible = true;
            txtObjeto.Value = "";
        }

        protected void ddlObjeto_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlObjeto.SelectedValue == "5")
            {
                txtObjeto.Visible = true;
                lnkBack03.Visible = true;
                ddlObjeto.Visible = false;
            }
        }

        protected void lnkTab04_Click(object sender, EventArgs e)
        {
            bTab01.Attributes.Add("class", "active");
            bTab02.Attributes.Clear();
            bTab03.Attributes.Clear();

            tab_2_1.Attributes.Clear();
            tab_2_2.Attributes.Clear();
            tab_2_3.Attributes.Clear();

            tab_2_1.Attributes.Add("class", "tab-pane active");
            tab_2_2.Attributes.Add("class", "tab-pane fade");
            tab_2_3.Attributes.Add("class", "tab-pane fade");
        }

        protected void lnkTab05_Click(object sender, EventArgs e)
        {
            bTab01.Attributes.Clear();
            bTab02.Attributes.Add("class", "active");
            bTab03.Attributes.Clear();

            tab_2_1.Attributes.Clear();
            tab_2_2.Attributes.Clear();
            tab_2_3.Attributes.Clear();

            tab_2_1.Attributes.Add("class", "tab-pane fade");
            tab_2_2.Attributes.Add("class", "tab-pane active");
            tab_2_3.Attributes.Add("class", "tab-pane fade");
        }

        protected void lnkTab06_Click(object sender, EventArgs e)
        {
            bTab01.Attributes.Clear();
            bTab02.Attributes.Clear();
            bTab03.Attributes.Add("class", "active");

            tab_2_1.Attributes.Clear();
            tab_2_2.Attributes.Clear();
            tab_2_3.Attributes.Clear();

            tab_2_1.Attributes.Add("class", "tab-pane fade");
            tab_2_2.Attributes.Add("class", "tab-pane fade");
            tab_2_3.Attributes.Add("class", "tab-pane active");
        }

        protected void ddlLegal_SelectedIndexChanged(object sender, EventArgs e)
        {
            ltlProcesoLegal.Text = Conexion.llenarDireccionUnidad(ddlLegal.SelectedValue).Rows[0][2].ToString();
        }

        protected void lnkBack04_Click(object sender, EventArgs e)
        {
            txtParentesco2.Visible = false;
            lnkBack04.Visible = false;
            ddlParentesco2.Visible = true;
            txtParentesco2.Value = "";
        }

        protected void ddlParentesco2_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlParentesco2.SelectedValue == "10")
            {
                txtParentesco2.Visible = true;
                lnkBack04.Visible = true;
                ddlParentesco2.Visible = false;
            }
        }

        protected void lnkBack05_Click(object sender, EventArgs e)
        {
            txtLlamada.Visible = false;
            lnkBack05.Visible = false;
            ddlLlamada.Visible = true;
            txtLlamada.Value = "";
        }

        protected void ddlLlamada_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlLlamada.SelectedValue == "OTRO")
            {
                txtLlamada.Visible = true;
                lnkBack05.Visible = true;
                ddlLlamada.Visible = false;
            }
        }

    }
}