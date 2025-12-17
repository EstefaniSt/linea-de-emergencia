using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sistema_Casos_de_Violencia
{
    public partial class login : System.Web.UI.Page
    {
        Clases.scrConsulta Consulta = new Clases.scrConsulta();

        protected void Page_Load(object sender, EventArgs e)
        {
            Session["usuario"] = null;
            Session["id_user"] = null;
            Session["nombre"] = null;
            Session["tipo"] = null;
        }

        protected void lnkIniciar_Click(object sender, EventArgs e)
        {
            string usuario = username.Value;
            string contrasena = password.Value;

            usuario = usuario.Replace("'", "");
            contrasena = contrasena.Replace("'", "");
            DataTable dt = Consulta.login(usuario, contrasena);

            if (dt.Rows.Count > 0)
            {
                Session["usuario"] = dt.Rows[0][4].ToString();
                Session["id_user"] = dt.Rows[0][0].ToString();
                Session["nombre"] = dt.Rows[0][1].ToString() + " " + dt.Rows[0][2].ToString();
                Session["tipo"] = dt.Rows[0][3].ToString();

                Response.Redirect("dashboard.aspx");
            }
            else
            {
                
                ltlScript.Text = @"
<script>
                toastr.error('Nombre de usuario y contraseña incorrectos, inténtelo de nuevo.', 'ERROR', {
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