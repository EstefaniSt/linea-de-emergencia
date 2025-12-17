using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sistema_Casos_de_Violencia
{
    public partial class seguimiento : System.Web.UI.Page
    {
        #region Globales Temporales
        static string unidad = "";
        static string usuario = "";
        static string supervisor = "";
        static string nombre = "";

        static string IDunidad = "";
        static string IDpolicial = "";
        static string IDvictima = "";
        static string IDagresor = "";
        static string IDreferido = "";
        static string IDnumero = "";
        static string IDid = "";
        static string status = "";
        #endregion

        Clases.Llamada Llamada = new Clases.Llamada();
        Clases.Nueve11 Nueve11 = new Clases.Nueve11();
        Clases.Victima Victima = new Clases.Victima();
        Clases.Contacto Contacto = new Clases.Contacto();
        Clases.Agresor Agresor = new Clases.Agresor();
        Clases.scrSeguimiento Con2SQL = new Clases.scrSeguimiento();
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

                ddlChofer.DataSource = Conexion.llenarDdl("9", "0", false);
                ddlChofer.DataTextField = "descripcion";
                ddlChofer.DataValueField = "id_dato";
                ddlChofer.DataBind();

                vehiculo.DataSource = Conexion.llenarDdl("8", ddlChofer.SelectedValue, false);
                vehiculo.DataTextField = "descripcion";
                vehiculo.DataValueField = "id_dato";
                vehiculo.DataBind();
                vehiculo.Disabled = true;

                abogada.DataSource = Conexion.llenarDdl("10", "0", false);
                abogada.DataTextField = "descripcion";
                abogada.DataValueField = "id_dato";
                abogada.DataBind();

                psicologa.DataSource = Conexion.llenarDdl("11", "0", false);
                psicologa.DataTextField = "descripcion";
                psicologa.DataValueField = "id_dato";
                psicologa.DataBind();

                rango.DataSource = Conexion.llenarDdl("12", "0", false);
                rango.DataTextField = "descripcion";
                rango.DataValueField = "id_dato";
                rango.DataBind();

                traslado.DataSource = Conexion.llenarDdl("16", "0", false);
                traslado.DataTextField = "descripcion";
                traslado.DataValueField = "id_dato";
                traslado.DataBind();

                estado.DataSource = Conexion.llenarDdl("17", "0", false);
                estado.DataTextField = "descripcion";
                estado.DataValueField = "id_dato";
                estado.DataBind();

                ddlTipo.DataSource = Conexion.llenarDdl("18", "0", false);
                ddlTipo.DataTextField = "descripcion";
                ddlTipo.DataValueField = "id_dato";
                ddlTipo.DataBind();

                ddlSede.DataSource = Conexion.llenarDdl("19", ddlTipo.SelectedValue, false);
                ddlSede.DataTextField = "descripcion";
                ddlSede.DataValueField = "id_dato";
                ddlSede.DataBind();

                cargo.DataSource = Conexion.llenarDdl("15", "0", false);
                cargo.DataTextField = "descripcion";
                cargo.DataValueField = "id_dato";
                cargo.DataBind();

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
                else { Response.Redirect("llamadas.aspx"); }
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }

        protected void llenarFormulario(string IDid)
        {
            DataTable dt = Con2SQL.cargarCaso(IDid);
            if (dt.Rows.Count > 0)
            {
                ltlNombreVictima.Text = dt.Rows[0][0].ToString();
                if (dt.Rows[0][1].ToString() != "") { ltlNombreVictima.Text += " (" + dt.Rows[0][1].ToString() + ")"; }
                ltlEdadVictima.Text = dt.Rows[0][2].ToString();
                ltlHijosVictima.Text = dt.Rows[0][3].ToString();
                ltlTelefnoVictima.Text = formatoTelefono(dt.Rows[0][4].ToString());
                ltlCelularVictima.Text = formatoTelefono(dt.Rows[0][5].ToString());
                ltlNacionalidadVictima.Text = dt.Rows[0][6].ToString();
                if (ltlNacionalidadVictima.Text == "OTRO") { ltlNacionalidadVictima.Text = dt.Rows[0][7].ToString(); }
                if (dt.Rows[0][8].ToString() == "S") { ltlEmbarazoVictima.Text = "SI"; }
                else { ltlEmbarazoVictima.Text = "NO"; }
                ltlLugarVictima.Text = dt.Rows[0][9].ToString();
                if (ltlLugarVictima.Text == "OTRO") { ltlLugarVictima.Text = dt.Rows[0][10].ToString(); }
                ltlUbicacionVictima.Text = dt.Rows[0][11].ToString();
                ltlReferenciaVictima.Text = dt.Rows[0][12].ToString();

                ltlNombreAgresor.Text = dt.Rows[0][13].ToString();
                if (dt.Rows[0][14].ToString() != "") { ltlNombreVictima.Text += " (" + dt.Rows[0][14].ToString() + ")"; }
                ltlParentescoAgresor.Text = dt.Rows[0][15].ToString();
                if (ltlParentescoAgresor.Text == "N/A") { ltlParentescoAgresor.Text = ""; }
                if (ltlParentescoAgresor.Text == "OTRO") { ltlParentescoAgresor.Text = dt.Rows[0][16].ToString(); }
                ltlTelfonoAgresor.Text = formatoTelefono(dt.Rows[0][17].ToString());
                ltlCelularAgresor.Text = formatoTelefono(dt.Rows[0][18].ToString());
                IDnumero = dt.Rows[0][19].ToString();
                IDunidad = dt.Rows[0][20].ToString();
                IDpolicial = dt.Rows[0][21].ToString();
                IDreferido = dt.Rows[0][22].ToString();
                IDvictima = dt.Rows[0][23].ToString();
                IDagresor = dt.Rows[0][24].ToString();

                if(dt.Rows[0][25].ToString() != "22")
                {
                    vehiculo.Disabled = true;
                    ddlChofer.Enabled = false;
                    abogada.Disabled = true;
                    psicologa.Disabled = true;
                    nombre01.Disabled = true;
                    apellido01.Disabled = true;
                    rango.Disabled = true;
                    telefono.Disabled = true;
                    destacamento.Disabled = true;
                    respuestaPolicia.Disabled = true;
                    estado.Disabled = true;
                    ddlTipo.Enabled = false;
                    ddlSede.Enabled = false;
                    nombre02.Disabled = true;
                    cargo.Disabled = true;
                    respuestaReferido.Disabled = true;
                    traslado.Disabled = true;
                }

                dt = new DataTable();
                dt = Con2SQL.cargarSeguimiento(IDid);
                if (dt.Rows.Count > 0)
                {
                    //vehiculo.Value = dt.Rows[0][0].ToString();
                    ddlChofer.SelectedValue = dt.Rows[0][1].ToString();
                    vehiculo.DataSource = Conexion.llenarDdl("8", ddlChofer.SelectedValue, false);
                    vehiculo.DataTextField = "descripcion";
                    vehiculo.DataValueField = "id_dato";
                    vehiculo.DataBind();
                    abogada.Value = dt.Rows[0][2].ToString();
                    psicologa.Value = dt.Rows[0][3].ToString();
                    nombre01.Value = dt.Rows[0][4].ToString();
                    apellido01.Value = dt.Rows[0][5].ToString();
                    rango.Value = dt.Rows[0][6].ToString();
                    telefono.Value = dt.Rows[0][7].ToString();
                    destacamento.Value = dt.Rows[0][8].ToString();
                    respuestaPolicia.Value = dt.Rows[0][9].ToString();
                    ddlProvincia.SelectedValue = dt.Rows[0][10].ToString();

                    #region cambio de provincia
                    ddlMunicipio.DataSource = Conexion.llenarMunicipio(ddlProvincia.SelectedValue);
                    ddlMunicipio.DataTextField = "descripcion";
                    ddlMunicipio.DataValueField = "id_municipio";
                    ddlMunicipio.DataBind();

                    ddlSector.DataSource = Conexion.llenarSector(ddlMunicipio.SelectedValue);
                    ddlSector.DataTextField = "descripcion";
                    ddlSector.DataValueField = "id_sector";
                    ddlSector.DataBind();
                    #endregion

                    ddlMunicipio.SelectedValue = dt.Rows[0][11].ToString();

                    #region cambio de municipio
                    ddlSector.DataSource = Conexion.llenarSector(ddlMunicipio.SelectedValue);
                    ddlSector.DataTextField = "descripcion";
                    ddlSector.DataValueField = "id_sector";
                    ddlSector.DataBind();
                    #endregion

                    ddlSector.SelectedValue = dt.Rows[0][12].ToString();
                    calle.Value = dt.Rows[0][13].ToString();
                    referencia.Value = dt.Rows[0][14].ToString();
                    traslado.Value = dt.Rows[0][15].ToString();
                    estado.Value = dt.Rows[0][16].ToString();
                    ddlTipo.SelectedValue = dt.Rows[0][17].ToString();

                    #region cambio de tipo
                    ddlSede.DataSource = Conexion.llenarDdl("19", ddlTipo.SelectedValue, false);
                    ddlSede.DataTextField = "descripcion";
                    ddlSede.DataValueField = "id_dato";
                    ddlSede.DataBind();
                    #endregion

                    ddlSede.SelectedValue = dt.Rows[0][18].ToString();
                    nombre02.Value = dt.Rows[0][19].ToString();
                    cargo.Value = dt.Rows[0][20].ToString();
                    respuestaReferido.Value = dt.Rows[0][21].ToString();

                    status = "edt";
                }
            }
            else
            {
                Response.Redirect("llamadas.aspx");
            }
        }

        protected string formatoTelefono(string telefono)
        {
            if (telefono != "" && telefono.Length == 10)
            {
                return "(" + telefono.Substring(0, 3) + ") " + telefono.Substring(3, 3) + "-" + telefono.Substring(6, 4);
            }
            else
            {
                return "";
            }
        }

        protected void ddlTipo_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlSede.DataSource = Conexion.llenarDdl("19", ddlTipo.SelectedValue, false);
            ddlSede.DataTextField = "descripcion";
            ddlSede.DataValueField = "id_dato";
            ddlSede.DataBind();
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

        protected void lnkCancelar_Click(object sender, EventArgs e)
        {
            Response.Redirect("seguimiento.aspx?id=" + IDid);
        }

        protected void lnkGuardar_Click(object sender, EventArgs e)
        {
            if (status != "edt")
            {
                //guardar
                IDunidad = Con2SQL.agregarUnidadRescate(vehiculo.Value, ddlChofer.SelectedValue, abogada.Value, psicologa.Value);
                IDpolicial = Con2SQL.agregarPolicial(nombre01.Value, apellido01.Value, rango.Value, telefono.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), destacamento.Value, respuestaPolicia.Value);
                Con2SQL.editarVictima(ddlSector.SelectedValue, calle.Value, referencia.Value, traslado.Value, IDvictima);
                Con2SQL.editarAgresor(estado.Value, IDagresor);
                IDreferido = Con2SQL.agregarReferido(ddlTipo.SelectedValue, ddlSede.SelectedValue, nombre02.Value, cargo.Value, respuestaReferido.Value);
                Con2SQL.editarCaso(IDunidad, IDpolicial, IDreferido, IDnumero);

                status = "edt";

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
            }
            else
            {
                //editar
                Con2SQL.editarUnidad(vehiculo.Value, ddlChofer.SelectedValue, abogada.Value, psicologa.Value, IDunidad);
                Con2SQL.editarPolicial(nombre01.Value, apellido01.Value, rango.Value, telefono.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), destacamento.Value, respuestaPolicia.Value, IDpolicial);
                Con2SQL.editarVictima(ddlSector.SelectedValue, calle.Value, referencia.Value, traslado.Value, IDvictima);
                Con2SQL.editarAgresor(estado.Value, IDagresor);
                Con2SQL.editarReferido(ddlTipo.SelectedValue, ddlSede.SelectedValue, nombre02.Value, cargo.Value, respuestaReferido.Value, IDreferido);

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

        protected void btnCerrar_Click(object sender, EventArgs e)
        {
            if (status != "edt")
            {
                //guardar
                IDunidad = Con2SQL.agregarUnidadRescate(vehiculo.Value, ddlChofer.SelectedValue, abogada.Value, psicologa.Value);
                IDpolicial = Con2SQL.agregarPolicial(nombre01.Value, apellido01.Value, rango.Value, telefono.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), destacamento.Value, respuestaPolicia.Value);
                Con2SQL.editarVictima(ddlSector.SelectedValue, calle.Value, referencia.Value, traslado.Value, IDvictima);
                Con2SQL.editarAgresor(estado.Value, IDagresor);
                IDreferido = Con2SQL.agregarReferido(ddlTipo.SelectedValue, ddlSede.SelectedValue, nombre02.Value, cargo.Value, respuestaReferido.Value);
                Con2SQL.editarCaso(IDunidad, IDpolicial, IDreferido, IDnumero);

                status = "edt";
            }
            else
            {
                //editar
                Con2SQL.editarUnidad(vehiculo.Value, ddlChofer.SelectedValue, abogada.Value, psicologa.Value, IDunidad);
                Con2SQL.editarPolicial(nombre01.Value, apellido01.Value, rango.Value, telefono.Value.Replace("(", "").Replace(") ", "").Replace("-", ""), destacamento.Value, respuestaPolicia.Value, IDpolicial);
                Con2SQL.editarVictima(ddlSector.SelectedValue, calle.Value, referencia.Value, traslado.Value, IDvictima);
                Con2SQL.editarAgresor(estado.Value, IDagresor);
                Con2SQL.editarReferido(ddlTipo.SelectedValue, ddlSede.SelectedValue, nombre02.Value, cargo.Value, respuestaReferido.Value, IDreferido);
            }

            //bloquear todos los campos

            Con2SQL.cerrarCaso(IDid, comentarioCierre.Value, usuario);

            ltlScriptMensaje.Text = @"
<script>
                toastr.success('Caso cerrado con exito!', 'AVISO', {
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

        protected void ddlChofer_SelectedIndexChanged(object sender, EventArgs e)
        {
            vehiculo.DataSource = Conexion.llenarDdl("8", ddlChofer.SelectedValue, false);
            vehiculo.DataTextField = "descripcion";
            vehiculo.DataValueField = "id_dato";
            vehiculo.DataBind();
        }

    }
}