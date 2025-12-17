using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace Sistema_Casos_de_Violencia
{
    public partial class llamadas : System.Web.UI.Page
    {
        #region Globales Temporales
        static string unidad = "";
        static string usuario = "";
        static string supervisor = "";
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
            DataTable dt = Con2SQL.cargarCaso(IDid);
            txtId.Text = IDid;
            IDnumero = dt.Rows[0][0].ToString();
            IDdenunciante = dt.Rows[0][1].ToString();
            IDvictima = dt.Rows[0][2].ToString();
            IDcontacto = dt.Rows[0][3].ToString();
            IDagresor = dt.Rows[0][4].ToString();

            #region denunciante
            cedula01.Value = dt.Rows[0][5].ToString();
            nombre01.Value = dt.Rows[0][6].ToString();
            apellido01.Value = dt.Rows[0][7].ToString();
            apodo01.Value = dt.Rows[0][8].ToString();
            telefono01.Value = dt.Rows[0][9].ToString();
            celular01.Value = dt.Rows[0][10].ToString();
            #endregion

            #region llamada
            tipoLlamada.Value = dt.Rows[0][11].ToString();
            if (dt.Rows[0][12].ToString() == "0") { esVictima.Checked = false; }
            else { esVictima.Checked = true; }
            motivoLlamada.Value = dt.Rows[0][13].ToString();
            resultadoLlamada.Value = dt.Rows[0][14].ToString();
            #endregion

            #region victima
            cedula02.Value = dt.Rows[0][15].ToString();
            nombre02.Value = dt.Rows[0][16].ToString();
            apellido02.Value = dt.Rows[0][17].ToString();
            apodo02.Value = dt.Rows[0][18].ToString();
            telefono02.Value = dt.Rows[0][19].ToString();
            celular02.Value = dt.Rows[0][20].ToString();
            edad01.Value = dt.Rows[0][21].ToString();
            edad01.Value = edad01.Value.Replace("_", "");
            hijos.Value = dt.Rows[0][22].ToString();
            hijos.Value = hijos.Value.Replace("_","");
            nacionalidad01.Value = dt.Rows[0][23].ToString();
            OTROnacionalidad01.Value = dt.Rows[0][24].ToString();
            if (dt.Rows[0][25].ToString() == "N") { embarazada.Checked = false; }
            else { embarazada.Checked = true; }
            lugar01.Value = dt.Rows[0][26].ToString();
            OTROlugar01.Value = dt.Rows[0][27].ToString();

            #region multiselect
            ltlScript.Text = "<script>";
            ltlScript.Text += "var values=\"" + dt.Rows[0][28].ToString() + "\";";
            ltlScript.Text += "$.each(values.split(\",\"), function(i,e){";
            ltlScript.Text += "$(\"#ddlTipoViolencia option[value='\" + e + \"']\").prop(\"selected\", true);";
            ltlScript.Text += "});";
            ltlScript.Text += "</script>";
            #endregion

            objeto01.Value = dt.Rows[0][29].ToString();
            OTROobjeto01.Value = dt.Rows[0][30].ToString();

            #region provincia
            ddlProvincia.SelectedValue = dt.Rows[0][31].ToString();
            ddlMunicipio.DataSource = Conexion.llenarMunicipio(ddlProvincia.SelectedValue);
            ddlMunicipio.DataTextField = "descripcion";
            ddlMunicipio.DataValueField = "id_municipio";
            ddlMunicipio.DataBind();
            #endregion

            #region municipio
            ddlMunicipio.SelectedValue = dt.Rows[0][32].ToString();
            ddlSector.DataSource = Conexion.llenarSector(ddlMunicipio.SelectedValue);
            ddlSector.DataTextField = "descripcion";
            ddlSector.DataValueField = "id_sector";
            ddlSector.DataBind();
            #endregion

            ddlSector.SelectedValue = dt.Rows[0][33].ToString();

            calle01.Value = dt.Rows[0][34].ToString();
            referencia01.Value = dt.Rows[0][35].ToString();
            #endregion

            #region contacto
            parentesco01.Value = dt.Rows[0][36].ToString();
            nombre03.Value = dt.Rows[0][37].ToString();
            telefono03.Value = dt.Rows[0][38].ToString();
            celular03.Value = dt.Rows[0][39].ToString();
            #endregion

            #region agresor
            cedula03.Value = dt.Rows[0][40].ToString();
            nombre04.Value = dt.Rows[0][41].ToString();
            apellido03.Value = dt.Rows[0][42].ToString();
            apodo03.Value = dt.Rows[0][43].ToString();
            telefono04.Value = dt.Rows[0][44].ToString();
            celular04.Value = dt.Rows[0][45].ToString();
            edad02.Value = dt.Rows[0][46].ToString();
            edad02.Value = edad02.Value.Replace("_", "");
            parentesco02.Value = dt.Rows[0][47].ToString();
            nacionalidad02.Value = dt.Rows[0][48].ToString();
            #endregion
        }

        protected void startPage()
        {
            if (Session["nombre"] != null)
            {
                unidad = Session["unidad"].ToString();
                usuario = Session["usuario"].ToString();
                supervisor = Session["supervisor"].ToString();
                nombre = Session["nombre"].ToString();
                ltlLogUser.Text = nombre;

                nacionalidad01.DataSource = Conexion.llenarDdl("2", "0", true);
                nacionalidad01.DataTextField = "descripcion";
                nacionalidad01.DataValueField = "id_dato";
                nacionalidad01.DataBind();

                nacionalidad02.DataSource = Conexion.llenarDdl("2", "0", true);
                nacionalidad02.DataTextField = "descripcion";
                nacionalidad02.DataValueField = "id_dato";
                nacionalidad02.DataBind();


                tipoLlamada.DataSource = Conexion.llenarDdl("1", "0", false);
                tipoLlamada.DataTextField = "descripcion";
                tipoLlamada.DataValueField = "id_dato";
                tipoLlamada.DataBind();

                lugar01.DataSource = Conexion.llenarDdl("3", "0", true);
                lugar01.DataTextField = "descripcion";
                lugar01.DataValueField = "id_dato";
                lugar01.DataBind();

                ddlTipoViolencia.DataSource = Conexion.llenarDdl("4", "0", false);
                ddlTipoViolencia.DataTextField = "descripcion";
                ddlTipoViolencia.DataValueField = "id_dato";
                ddlTipoViolencia.DataBind();

                objeto01.DataSource = Conexion.llenarDdl("5", "0", true);
                objeto01.DataTextField = "descripcion";
                objeto01.DataValueField = "id_dato";
                objeto01.DataBind();

                parentesco01.DataSource = Conexion.llenarDdl("6", "0", false);
                parentesco01.DataTextField = "descripcion";
                parentesco01.DataValueField = "id_dato";
                parentesco01.DataBind();

                parentesco02.DataSource = Conexion.llenarDdl("7", "0", true);
                parentesco02.DataTextField = "descripcion";
                parentesco02.DataValueField = "id_dato";
                parentesco02.DataBind();

                ddlProvincia.DataSource = Conexion.llenarProvincia();
                ddlProvincia.DataTextField = "descripcion";
                ddlProvincia.DataValueField = "id_provincia";
                ddlProvincia.DataBind();

                ddlMunicipio.DataSource = Conexion.llenarMunicipio(ddlProvincia.SelectedValue);
                ddlMunicipio.DataTextField = "descripcion";
                ddlMunicipio.DataValueField = "id_municipio";
                ddlMunicipio.DataBind();

                ddlSector.DataSource = Conexion.llenarSector(ddlMunicipio.SelectedValue);
                ddlSector.DataTextField = "descripcion";
                ddlSector.DataValueField = "id_sector";
                ddlSector.DataBind();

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
            Response.Redirect("llamadas.aspx");
        }

        protected void lnkSeguimiento_Click(object sender, EventArgs e)
        {
            if (validar())
            {
                if (txtId.Text == "")
                {
                    // GUARDAR NUEVO
                    obtenerValores();
                    string denunciante = Con2SQL.agregarDenunciante(Denunciante.cedula, Denunciante.nombre, Denunciante.apellido, Denunciante.apodo, Denunciante.telefono, Denunciante.celular);
                    string victima = Con2SQL.agregarVictima(Victima.cedula, Victima.nombre, Victima.apellido, Victima.apodo, Victima.telefono, Victima.celular, Victima.edad, Victima.hijos, Victima.nacionalidad, Victima.nacionalidadOtro, Victima.embarazo);
                    string contacto = Con2SQL.agregarContacto(Contacto.parentesco, Contacto.nombre, Contacto.telefono, Contacto.celular);
                    string agresor = Con2SQL.agregarAgresor(Agresor.cedula, Agresor.nombre, Agresor.apellido, Agresor.apodo, Agresor.telefono, Agresor.celular, Agresor.edad, Agresor.parentesco, Agresor.parentescoOtro, Agresor.nacionalidad, Agresor.nacionalidadOtro);
                    string numero = Con2SQL.agregarCaso(Llamada.esVictima, denunciante, victima, contacto, agresor, Llamada.lugar, Llamada.lugarOtro, Llamada.tipoViolencia, Llamada.objeto, Llamada.objetoOtro, unidad, unidad);
                    string id = "";//Con2SQL.agregarLinea(numero, Llamada.tipo, Llamada.motivo, Llamada.sector, Llamada.calle, Llamada.referencia, Llamada.resultado, usuario, supervisor);

                    Response.Redirect("seguimiento.aspx?id=" + id);
                }
                else
                {
                    // EDITAR REGISTRO
                    obtenerValores();
                    Con2SQL.editarDenunciante(Denunciante.cedula, Denunciante.nombre, Denunciante.apellido, Denunciante.apodo, Denunciante.telefono, Denunciante.celular, IDdenunciante);
                    Con2SQL.editarVictima(Victima.cedula, Victima.nombre, Victima.apellido, Victima.apodo, Victima.telefono, Victima.celular, Victima.edad, Victima.hijos, Victima.nacionalidad, Victima.nacionalidadOtro, Victima.embarazo, IDvictima);
                    Con2SQL.editarContacto(Contacto.parentesco, Contacto.nombre, Contacto.telefono, Contacto.celular, IDcontacto);
                    Con2SQL.editarAgresor(Agresor.cedula, Agresor.nombre, Agresor.apellido, Agresor.apodo, Agresor.telefono, Agresor.celular, Agresor.edad, Agresor.parentesco, Agresor.parentescoOtro, Agresor.nacionalidad, Agresor.nacionalidadOtro, IDagresor);
                    Con2SQL.editarCaso(Llamada.esVictima, Llamada.lugar, Llamada.lugarOtro, Llamada.tipoViolencia, Llamada.objeto, Llamada.objetoOtro, IDnumero);
                    Con2SQL.editarLinea(Llamada.tipo, Llamada.motivo, Llamada.sector, Llamada.calle, Llamada.referencia, Llamada.resultado, usuario, supervisor, txtId.Text);
                    Response.Redirect("seguimiento.aspx?id=" + txtId.Text);

                }
            }
        }

        protected void lnkGuardar_Click(object sender, EventArgs e)
        {
            string denunciante;
            string victima;
            string contacto;
            string agresor;
            string numero;
            string id;

            obtenerValores();
            if (validar())
            {
                if (txtId.Text == "")
                {
                    // GUARDAR NUEVO
                    denunciante = Con2SQL.agregarDenunciante(Denunciante.cedula, Denunciante.nombre, Denunciante.apellido, Denunciante.apodo, Denunciante.telefono, Denunciante.celular);
                    victima = Con2SQL.agregarVictima(Victima.cedula, Victima.nombre, Victima.apellido, Victima.apodo, Victima.telefono, Victima.celular, Victima.edad, Victima.hijos, Victima.nacionalidad, Victima.nacionalidadOtro, Victima.embarazo);
                    contacto = Con2SQL.agregarContacto(Contacto.parentesco, Contacto.nombre, Contacto.telefono, Contacto.celular);
                    agresor = Con2SQL.agregarAgresor(Agresor.cedula, Agresor.nombre, Agresor.apellido, Agresor.apodo, Agresor.telefono, Agresor.celular, Agresor.edad, Agresor.parentesco, Agresor.parentescoOtro, Agresor.nacionalidad, Agresor.nacionalidadOtro);
                    numero = Con2SQL.agregarCaso(Llamada.esVictima, denunciante, victima, contacto, agresor, Llamada.lugar, Llamada.lugarOtro, Llamada.tipoViolencia, Llamada.objeto, Llamada.objetoOtro, unidad, unidad);
                    id = "";// Con2SQL.agregarLinea(numero, Llamada.tipo, Llamada.motivo, Llamada.sector, Llamada.calle, Llamada.referencia, Llamada.resultado, usuario, supervisor);
                    //REDIRECCIONAR A AL MISMA PAG EN MODO EDICION CON MENSAJE DE GUARDADO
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
                    IDdenunciante = denunciante;
                    IDvictima = victima;
                    IDcontacto = contacto;
                    IDagresor = agresor;
                    IDnumero = numero;
                    IDid = id;
                }
                else
                {
                    // EDITAR REGISTRO
                    Con2SQL.editarDenunciante(Denunciante.cedula, Denunciante.nombre, Denunciante.apellido, Denunciante.apodo, Denunciante.telefono, Denunciante.celular, IDdenunciante);
                    Con2SQL.editarVictima(Victima.cedula, Victima.nombre, Victima.apellido, Victima.apodo, Victima.telefono, Victima.celular, Victima.edad, Victima.hijos, Victima.nacionalidad, Victima.nacionalidadOtro, Victima.embarazo, IDvictima);
                    Con2SQL.editarContacto(Contacto.parentesco, Contacto.nombre, Contacto.telefono, Contacto.celular, IDcontacto);
                    Con2SQL.editarAgresor(Agresor.cedula, Agresor.nombre, Agresor.apellido, Agresor.apodo, Agresor.telefono, Agresor.celular, Agresor.edad, Agresor.parentesco, Agresor.parentescoOtro, Agresor.nacionalidad, Agresor.nacionalidadOtro, IDagresor);
                    Con2SQL.editarCaso(Llamada.esVictima, Llamada.lugar, Llamada.lugarOtro, Llamada.tipoViolencia, Llamada.objeto, Llamada.objetoOtro, IDnumero);
                    Con2SQL.editarLinea(Llamada.tipo, Llamada.motivo, Llamada.sector, Llamada.calle, Llamada.referencia, Llamada.resultado, usuario, supervisor, txtId.Text);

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
        }

        protected bool validar()
        {
            //DENUNCIANTE NOMBRE O APODO Y TELEFONO O CELULAR
            if ((nombre01.Value != "" || apodo01.Value != "") && (telefono01.Value != "" || celular01.Value != ""))
            {
                //VICTIMA NOMBRE O APODO Y TELEFONO O CELULAR
                if ((nombre02.Value != "" || apodo02.Value != "") && (telefono02.Value != "" || celular02.Value != ""))
                {
                    //SI TIPO LLAMADA VIOLENCIA DE GENERO
                    if (tipoLlamada.Value == "22")
                    {
                        //SI OTRO CONTACTO PARENTESCO DIFERENTE N/A
                        if (parentesco01.Value != "24")
                        {
                            //NOMBRE Y TELEFONO O CELULAR
                            if (nombre03.Value == "" && (telefono03.Value == "" || celular03.Value == ""))
                            {
                                //MENSAJE DATOS OTRO CONTACTO
                                ltlScriptMensaje.Text = @"
<script>
                toastr.error('Debe ingresar al menos un nombre y telefono del contacto!', 'ERROR', {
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
                                return false;
                            }
                        }

                        //AGRESOR NOMBRE O APODO
                        if (nombre04.Value == "" && apodo03.Value == "")
                        {
                            //MENSAJE DATOS AGRESOR
                            ltlScriptMensaje.Text = @"
<script>
                toastr.error('Debe ingresar al menos un nombre del agresor!', 'ERROR', {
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
                            return false;
                        }
                        else
                        {
                            return true;
                        }
                    }
                    else
                    {
                        return true;
                    }
                }
                else
                {
                    //MENSAJE SE REQUIERE DATOS DE LA VICTIMA
                    ltlScriptMensaje.Text = @"
<script>
                toastr.error('Debe ingresar al menos un nombre y telefono de la victima!', 'ERROR', {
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
                    return false;
                }
            }
            else
            {
                //MENSAJE SE REQUIERE DATOS DE DENUNCIANTE
                ltlScriptMensaje.Text = @"
<script>
                toastr.error('Debe ingresar al menos un nombre y telefono del denunciante!', 'ERROR', {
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
                return false;
            }
        }

        protected void obtenerValores()
        {

            // VALIDAR TODOS LOS CAMPOS

            #region Denunciante
            // DENUNCIANTE

            Denunciante.cedula = cedula01.Value.Replace("-", "");
            Denunciante.nombre = nombre01.Value;
            Denunciante.apellido = apellido01.Value;
            Denunciante.apodo = apodo01.Value;
            Denunciante.telefono = telefono01.Value.Replace("-", "").Replace("(", "").Replace(") ", "");
            Denunciante.celular = celular01.Value.Replace("-", "").Replace("(", "").Replace(") ", "");
            #endregion

            #region Victima
            // VICTIMA
            Victima.cedula = cedula02.Value.Replace("-", "");
            Victima.nombre = nombre02.Value;
            Victima.apellido = apellido02.Value;
            Victima.apodo = apodo02.Value;
            Victima.telefono = telefono02.Value.Replace("-", "").Replace("(", "").Replace(") ", "");
            Victima.celular = celular02.Value.Replace("-", "").Replace("(", "").Replace(") ", "");
            Victima.edad = edad01.Value.Replace("_", "");
            Victima.hijos = hijos.Value.Replace("_", "");
            Victima.nacionalidad = nacionalidad01.Value;
            Victima.nacionalidadOtro = OTROnacionalidad01.Value;
            if (embarazada.Checked) { Victima.embarazo = "S"; }
            else { Victima.embarazo = "N"; }
            #endregion

            #region Otro_contacto
            // OTRO CONTACTO
            Contacto.parentesco = parentesco01.Value;
            Contacto.nombre = nombre03.Value;
            Contacto.telefono = telefono03.Value.Replace("-", "").Replace("(", "").Replace(") ", "");
            Contacto.celular = celular03.Value.Replace("-", "").Replace("(", "").Replace(") ", "");
            #endregion

            #region Agresor
            // AGRESOR
            Agresor.cedula = cedula03.Value.Replace("-", ""); ;
            Agresor.nombre = nombre04.Value;
            Agresor.apellido = apellido03.Value;
            Agresor.apodo = apodo03.Value;
            Agresor.telefono = telefono04.Value.Replace("-", "").Replace("(", "").Replace(") ", ""); ;
            Agresor.celular = celular04.Value.Replace("-", "").Replace("(", "").Replace(") ", ""); ;
            Agresor.edad = edad02.Value.Replace("_", "");
            Agresor.parentesco = parentesco02.Value;
            Agresor.parentescoOtro = OTROparentesco02.Value;
            Agresor.nacionalidad = nacionalidad02.Value;
            Agresor.nacionalidadOtro = OTROnacionalidad02.Value;
            #endregion

            #region Datos_llamada
            // DATOS DE LLAMADA
            Llamada.tipo = tipoLlamada.Value;
            if (esVictima.Checked) { Llamada.esVictima = "1"; }
            else { Llamada.esVictima = "0"; }
            Llamada.motivo = motivoLlamada.Value;
            Llamada.resultado = resultadoLlamada.Value;
            Llamada.calle = calle01.Value;
            Llamada.sector = ddlSector.SelectedValue;
            Llamada.referencia = referencia01.Value;

            Llamada.lugar = lugar01.Value;
            Llamada.lugarOtro = OTROlugar01.Value;
            Llamada.tipoViolencia = Request.Form["ddlTipoViolencia"];
            Llamada.objeto = objeto01.Value;
            Llamada.objetoOtro = OTROobjeto01.Value;
            #endregion
        }

        protected void ddlProvincia_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlMunicipio.DataSource = Conexion.llenarMunicipio(ddlProvincia.SelectedValue);
            ddlMunicipio.DataTextField = "descripcion";
            ddlMunicipio.DataValueField = "id_municipio";
            ddlMunicipio.DataBind();

            ddlSector.DataSource = Conexion.llenarSector(ddlMunicipio.SelectedValue);
            ddlSector.DataTextField = "descripcion";
            ddlSector.DataValueField = "id_sector";
            ddlSector.DataBind();
        }

        protected void ddlMunicipio_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlSector.DataSource = Conexion.llenarSector(ddlMunicipio.SelectedValue);
            ddlSector.DataTextField = "descripcion";
            ddlSector.DataValueField = "id_sector";
            ddlSector.DataBind();
        }

    }
}