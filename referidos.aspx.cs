using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sistema_Casos_de_Violencia
{
    public partial class referidos : System.Web.UI.Page
    {
        #region Globales Temporales
        static string unidad = "";
        static string usuario = "";
        static string supervisor = "";
        static string nombre = "";

        static string ID911 = "";
        static string IDvictima = "";
        static string IDcontacto = "";
        static string IDagresor = "";
        static string IDnumero = "";
        static string IDid = "";
        #endregion

        Clases.Llamada Llamada = new Clases.Llamada();
        Clases.Nueve11 Nueve11 = new Clases.Nueve11();
        Clases.Victima Victima = new Clases.Victima();
        Clases.Contacto Contacto = new Clases.Contacto();
        Clases.Agresor Agresor = new Clases.Agresor();
        Clases.scrLlamada Con2SQL01 = new Clases.scrLlamada();
        Clases.scrReferido Con2SQL02 = new Clases.scrReferido();
        Clases.Conexion Conexion = new Clases.Conexion();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) { startPage(); }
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

                oficialRango.DataSource = Conexion.llenarDdl("12", "0", false);
                oficialRango.DataTextField = "descripcion";
                oficialRango.DataValueField = "id_dato";
                oficialRango.DataBind();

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

        protected void llenarFormulario(string IDid)
        {

            DataTable dt = Con2SQL02.cargarCaso(IDid);
            txtId.Text = IDid;
            IDnumero = dt.Rows[0][0].ToString();
            ID911 = dt.Rows[0][1].ToString();
            IDvictima = dt.Rows[0][2].ToString();
            IDcontacto = dt.Rows[0][3].ToString();
            IDagresor = dt.Rows[0][4].ToString();

            #region 911
            fecha.Value = dt.Rows[0][5].ToString();
            string HH = dt.Rows[0][6].ToString().Substring(0, 2);
            string MM = dt.Rows[0][6].ToString().Substring(3, 2);
            string XM = "am";

            if (Convert.ToInt32(HH) > 12)
            {
                HH = (Convert.ToInt32(HH) - 12).ToString();
                XM = "pm";
            }

            if (HH == "00")
            {
                HH = "12";
                XM = "pm";
            }

            hora.Value = HH + ":" + MM + " " + XM;
            numero.Value = dt.Rows[0][7].ToString();
            coordinador.Value = dt.Rows[0][8].ToString();
            descripcion.Value = dt.Rows[0][9].ToString();
            nombre01.Value = dt.Rows[0][10].ToString();
            apellido01.Value = dt.Rows[0][11].ToString();
            oficialNombre.Value = dt.Rows[0][12].ToString();
            oficialApellido.Value = dt.Rows[0][13].ToString();
            oficialRango.Value = dt.Rows[0][14].ToString();
            #endregion


            #region victima
            cedula02.Value = dt.Rows[0][15].ToString();
            nombre02.Value = dt.Rows[0][16].ToString();
            apellido02.Value = dt.Rows[0][17].ToString();
            apodo02.Value = dt.Rows[0][18].ToString();
            telefono02.Value = dt.Rows[0][19].ToString();
            celular02.Value = dt.Rows[0][20].ToString();
            edad01.Value = dt.Rows[0][21].ToString();
            hijos.Value = dt.Rows[0][22].ToString();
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
            parentesco02.Value = dt.Rows[0][47].ToString();
            nacionalidad02.Value = dt.Rows[0][48].ToString();
            #endregion

        }

        protected void lnkCancelar_Click(object sender, EventArgs e)
        {
            Response.Redirect("referidos.aspx");
        }

        protected void lnkSeguimiento_Click(object sender, EventArgs e)
        {
            string nueveonce;
            string victima;
            string contacto;
            string agresor;
            string numero;
            string id;

            obtenerValores();
            if (txtId.Text == "")
            {
                nueveonce = Con2SQL02.agregar911(Nueve11.fecha, Nueve11.num911, Nueve11.coordinador, Nueve11.descripcion, Nueve11.DEN_nombre, Nueve11.DEN_apellido, Nueve11.OFC_nombre, Nueve11.OFC_apellido, Nueve11.OFC_rango);
                victima = Con2SQL01.agregarVictima(Victima.cedula, Victima.nombre, Victima.apellido, Victima.apodo, Victima.telefono, Victima.celular, Victima.edad, Victima.hijos, Victima.nacionalidad, Victima.nacionalidadOtro, Victima.embarazo);
                contacto = Con2SQL01.agregarContacto(Contacto.parentesco, Contacto.nombre, Contacto.telefono, Contacto.celular);
                agresor = Con2SQL01.agregarAgresor(Agresor.cedula, Agresor.nombre, Agresor.apellido, Agresor.apodo, Agresor.telefono, Agresor.celular, Agresor.edad, Agresor.parentesco, Agresor.parentescoOtro, Agresor.nacionalidad, Agresor.nacionalidadOtro);
                numero = Con2SQL02.agregarCaso(nueveonce, victima, contacto, agresor, Llamada.lugar, Llamada.lugarOtro, Llamada.tipoViolencia, Llamada.objeto, Llamada.objetoOtro, unidad, unidad);
                id = Con2SQL02.agregarLinea(numero, Llamada.sector, Llamada.calle, Llamada.referencia, usuario, supervisor);

                Response.Redirect("seguimiento.aspx?id=" + id);
            }
            else
            {
                Con2SQL02.editar911(Nueve11.fecha, Nueve11.num911, Nueve11.coordinador, Nueve11.descripcion, Nueve11.DEN_nombre, Nueve11.DEN_apellido, Nueve11.OFC_nombre, Nueve11.OFC_apellido, Nueve11.OFC_rango, "1");
                Con2SQL01.editarVictima(Victima.cedula, Victima.nombre, Victima.apellido, Victima.apodo, Victima.telefono, Victima.celular, Victima.edad, Victima.hijos, Victima.nacionalidad, Victima.nacionalidadOtro, Victima.embarazo, IDvictima);
                Con2SQL01.editarContacto(Contacto.parentesco, Contacto.nombre, Contacto.telefono, Contacto.celular, IDcontacto);
                Con2SQL01.editarAgresor(Agresor.cedula, Agresor.nombre, Agresor.apellido, Agresor.apodo, Agresor.telefono, Agresor.celular, Agresor.edad, Agresor.parentesco, Agresor.parentescoOtro, Agresor.nacionalidad, Agresor.nacionalidadOtro, IDagresor);
                Con2SQL02.editarCaso(Llamada.lugar, Llamada.lugarOtro, Llamada.tipoViolencia, Llamada.objeto, Llamada.objetoOtro, IDnumero);
                Con2SQL02.editarLinea(Llamada.sector, Llamada.calle, Llamada.referencia, usuario, supervisor, txtId.Text);

                Response.Redirect("seguimiento.aspx?id=" + txtId.Text);
            }
        }

        protected void lnkGuardar_Click(object sender, EventArgs e)
        {
            string nueveonce;
            string victima;
            string contacto;
            string agresor;
            string numero;
            string id;

            if (validar())
            {
                obtenerValores();
                if (txtId.Text == "")
                {
                    // GUARDAR NUEVO
                    nueveonce = Con2SQL02.agregar911(Nueve11.fecha, Nueve11.num911, Nueve11.coordinador, Nueve11.descripcion, Nueve11.DEN_nombre, Nueve11.DEN_apellido, Nueve11.OFC_nombre, Nueve11.OFC_apellido, Nueve11.OFC_rango);
                    victima = Con2SQL01.agregarVictima(Victima.cedula, Victima.nombre, Victima.apellido, Victima.apodo, Victima.telefono, Victima.celular, Victima.edad, Victima.hijos, Victima.nacionalidad, Victima.nacionalidadOtro, Victima.embarazo);
                    contacto = Con2SQL01.agregarContacto(Contacto.parentesco, Contacto.nombre, Contacto.telefono, Contacto.celular);
                    agresor = Con2SQL01.agregarAgresor(Agresor.cedula, Agresor.nombre, Agresor.apellido, Agresor.apodo, Agresor.telefono, Agresor.celular, Agresor.edad, Agresor.parentesco, Agresor.parentescoOtro, Agresor.nacionalidad, Agresor.nacionalidadOtro);
                    numero = Con2SQL02.agregarCaso(nueveonce, victima, contacto, agresor, Llamada.lugar, Llamada.lugarOtro, Llamada.tipoViolencia, Llamada.objeto, Llamada.objetoOtro, unidad, unidad);
                    id = Con2SQL02.agregarLinea(numero, Llamada.sector, Llamada.calle, Llamada.referencia, usuario, supervisor);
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
                    ID911 = nueveonce;
                    IDvictima = victima;
                    IDcontacto = contacto;
                    IDagresor = agresor;
                    IDnumero = numero;
                    IDid = id;

                }
                else
                {
                    // EDITAR REGISTRO
                    Con2SQL02.editar911(Nueve11.fecha, Nueve11.num911, Nueve11.coordinador, Nueve11.descripcion, Nueve11.DEN_nombre, Nueve11.DEN_apellido, Nueve11.OFC_nombre, Nueve11.OFC_apellido, Nueve11.OFC_rango, "1");
                    Con2SQL01.editarVictima(Victima.cedula, Victima.nombre, Victima.apellido, Victima.apodo, Victima.telefono, Victima.celular, Victima.edad, Victima.hijos, Victima.nacionalidad, Victima.nacionalidadOtro, Victima.embarazo, IDvictima);
                    Con2SQL01.editarContacto(Contacto.parentesco, Contacto.nombre, Contacto.telefono, Contacto.celular, IDcontacto);
                    Con2SQL01.editarAgresor(Agresor.cedula, Agresor.nombre, Agresor.apellido, Agresor.apodo, Agresor.telefono, Agresor.celular, Agresor.edad, Agresor.parentesco, Agresor.parentescoOtro, Agresor.nacionalidad, Agresor.nacionalidadOtro, IDagresor);
                    Con2SQL02.editarCaso(Llamada.lugar, Llamada.lugarOtro, Llamada.tipoViolencia, Llamada.objeto, Llamada.objetoOtro, IDnumero);
                    Con2SQL02.editarLinea(Llamada.sector, Llamada.calle, Llamada.referencia, usuario, supervisor, txtId.Text);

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
            if (fecha.Value != "" && hora.Value != "" && numero.Value != "" && coordinador.Value != "")
            {
                return true;
            }
            else
            {
                ltlScriptMensaje.Text = @"
<script>
                toastr.error('Debe completar los datos del 911', 'ERROR', {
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

            #region 911
            // 911
            string fechaCompleta = fecha.Value.Substring(6, 4) + fecha.Value.Substring(3, 2) + fecha.Value.Substring(0, 2);
            string HH = hora.Value.Substring(0, 2);
            string MM = hora.Value.Substring(3, 2);
            string XM = hora.Value.Substring(6, 2);

            if (XM == "pm")
            {
                HH = (Convert.ToInt32(HH) + 12).ToString();
                if (HH == "24") { HH = "00"; }
            }
            fechaCompleta += " " + HH + ":" + MM + ":00";

            Nueve11.fecha = fechaCompleta;
            Nueve11.num911 = numero.Value;
            Nueve11.coordinador = coordinador.Value;
            Nueve11.descripcion = descripcion.Value;
            Nueve11.DEN_nombre = nombre01.Value;
            Nueve11.DEN_apellido = apellido01.Value;
            Nueve11.OFC_nombre = oficialNombre.Value;
            Nueve11.OFC_apellido = oficialApellido.Value;
            Nueve11.OFC_rango = oficialRango.Value;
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
            Agresor.edad = edad02.Value;
            Agresor.parentesco = parentesco02.Value;
            Agresor.parentescoOtro = OTROparentesco02.Value;
            Agresor.nacionalidad = nacionalidad02.Value;
            Agresor.nacionalidadOtro = OTROnacionalidad02.Value;
            #endregion

            #region Datos_llamada
            // DATOS DE LLAMADA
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