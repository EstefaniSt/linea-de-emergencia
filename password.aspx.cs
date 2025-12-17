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
    public partial class password : System.Web.UI.Page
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
        Clases.scrConsulta Con2SQL = new Clases.scrConsulta();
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
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }

        protected void lnkCancelar_Click(object sender, EventArgs e)
        {
            Response.Redirect("password.aspx");
        }

        protected void lnkGuardar_Click(object sender, EventArgs e)
        {
            //VALIDAR CONTRASEÑA ACTUAL
            if (Con2SQL.validarPass(usuario, txtPass01.Value).Rows.Count > 0)
            {
                //VALIDAR CONTRASEÑAS IGUALES
                if (txtPass02.Value == txtPass03.Value)
                {
                    //VALIDAR SEGURIDAD DE CONTRASEÑA
                    if (txtPass02.Value.Length > 7)
                    {
                        //REALIZAR CAMBIO
                        Con2SQL.cambiarPass(usuario, txtPass02.Value);
                        ltlScript.Text = @"
<script>
                toastr.success('Su contrase&ntilde;a se ha cambiado con exito', 'AVISO', {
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
                        ltlScript.Text = @"
<script>
                toastr.error('Su contrase&ntilde;a debe poseer un minimo de 8 caracteres', 'ERROR', {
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
                else
                {
                    ltlScript.Text = @"
<script>
                toastr.error('Las contrase&ntilde;as no coinciden', 'ERROR', {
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
            else
            {
                ltlScript.Text = @"
<script>
                toastr.error('Su contrase&ntilde;a actual es incorrecta', 'ERROR', {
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
}