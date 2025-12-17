using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sistema_Casos_de_Violencia
{
    public partial class c911 : System.Web.UI.Page
    {
        Clases.scrConsulta Consulta = new Clases.scrConsulta();
        Clases.Conexion Conexion = new Clases.Conexion();

        static string usuario = "";
        static string id_usuario = "";
        static string nombre = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["nombre"] != null)
            {
                usuario = Session["usuario"].ToString();
                id_usuario = Session["id_user"].ToString();
                nombre = Session["nombre"].ToString();
                ltlLogUser.Text = nombre;

                string ref_Id = Request.QueryString["ref"];

                if (ref_Id != null)
                {
                    string codigo = Consulta.transferData(ref_Id, id_usuario);
                    Response.Redirect("registro.aspx?id=" + codigo);

                }

                string IDid = Request.QueryString["id"];
                if (IDid != "" && IDid != null && Session["tipo"].ToString() == "1")
                {
                    string consulta = "DELETE FROM CASOS WHERE id_caso = '" + IDid + "'";
                    Conexion.executeSQL(consulta);
                }

                ltlTabla.Text = "";

                DataTable dt = Consulta.cargar911();

                for (int i = 0; i < dt.Rows.Count; i++)
                {

                    #region condiciones

                    #endregion

                    ltlTabla.Text += @"
                <tr>
                    <td>" + dt.Rows[i][0].ToString() + @"</td>
                    <td>" + dt.Rows[i][1].ToString() + @"</td>
                    <td>" + dt.Rows[i][2].ToString() + @"</td>
                    <td>" + dt.Rows[i][3].ToString() + dt.Rows[i][4].ToString() + @"</td>
                    <td>" + dt.Rows[i][6].ToString() + dt.Rows[i][7].ToString() + @"</td>
                    <td>" + dt.Rows[i][24].ToString() + @"</td>
                    <th><a href=c911.aspx?ref=" + dt.Rows[i][0].ToString() + @" class='btn btn-outline btn-circle btn-sm blue'><i class='fa fa-send-o'></i> Recibir</a></th>
                </tr>
                ";
                }
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }

        protected void UpdateTimer_Tick(object sender, EventArgs e)
        {
            ltlTabla.Text = "";

            DataTable dt = Consulta.cargar911();

            for (int i = 0; i < dt.Rows.Count; i++)
            {
                ltlTabla.Text += @"
                <tr>
                    <td>" + dt.Rows[i][0].ToString() + @"</td>
                    <td>" + dt.Rows[i][1].ToString() + @"</td>
                    <td>" + dt.Rows[i][2].ToString() + @"</td>
                    <td>" + dt.Rows[i][3].ToString() + " " + dt.Rows[i][4].ToString() + @"</td>
                    <td>" + dt.Rows[i][6].ToString() + " " + dt.Rows[i][7].ToString() + @"</td>
                    <td>" + dt.Rows[i][24].ToString() + @"</td>
                    <th><a href=c911.aspx?ref=" + dt.Rows[i][0].ToString() + @" class='btn btn-outline btn-circle btn-sm blue'><i class='fa fa-send-o'></i> Recibir</a></th>
                </tr>
                ";
            }
        }
    }
}