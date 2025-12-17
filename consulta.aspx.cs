using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sistema_Casos_de_Violencia
{
    public partial class consulta : System.Web.UI.Page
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

                string IDid = Request.QueryString["id"];
                if (IDid != "" && IDid != null && Session["tipo"].ToString() == "1")
                {
                    string consulta = "DELETE FROM CASOS WHERE id_caso = '" + IDid + "'";
                    Conexion.executeSQL(consulta);
                }

                ltlTabla.Text = "";

                DataTable dt = Consulta.cargarConsulta();
                string tipo = "";
                string apodo = "";
                string apodo2 = "";
                string embarazo = "";
                string estado = "";
                string enlace = "";
                string edad = "";

                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    apodo = "";
                    apodo2 = "";

                    #region condiciones
                    if (dt.Rows[i][1].ToString() == "")
                    {
                        tipo = "LLAMADA";
                        enlace = "registro.aspx?id=";
                    }
                    else
                    {
                        tipo = "REFERIDO 911";
                        enlace = "registro.aspx?id=";
                    }

                    if (dt.Rows[i][4].ToString() != "")
                    {
                        apodo = "(" + dt.Rows[i][4].ToString() + ")";
                    }

                    if (dt.Rows[i][12].ToString() != "")
                    {
                        apodo2 = "(" + dt.Rows[i][12].ToString() + ")";
                    }

                    if (dt.Rows[i][5].ToString() == "0") { embarazo = "NO"; }
                    else { embarazo = "SI"; }

                    switch (dt.Rows[i][8].ToString())
                    {
                        case "1":
                            estado = "<span class='label label-sm label-warning'>Pendiente</span>";
                            break;

                        case "2":
                            estado = "<span class='label label-sm label-info'>Seguimiento</span>";
                            break;

                        case "3":
                            estado = "<span class='label label-sm label-danger'>Cerrado</span>";
                            break;

                        default:
                            estado = "";
                            break;
                    }

                    edad = dt.Rows[i][6].ToString();
                    if (edad == "0") { edad = "N/A"; }
                    #endregion

                    ltlTabla.Text += @"
                <tr>
                    <td>" + dt.Rows[i][0].ToString() + @"</td>
                    <td>" + tipo + @"</td>
                    <td>" + dt.Rows[i][10].ToString() + @" " + dt.Rows[i][11].ToString() + @"
                    " + apodo2 + @"</td>
                    <td>" + dt.Rows[i][2].ToString() + @" " + dt.Rows[i][3].ToString() + @"
                    " + apodo + @"</td>

                    <td>" + embarazo + @"</td>
                    <td>" + edad + @"</td>
                    <td>" + dt.Rows[i][7].ToString() + @"</td>
                    <td>
                        " + estado + @"
                    </td>
                    <td>
                        " + dt.Rows[i][9].ToString() + @"
                    </td>
                    <td>
                        ";

                    if (estado != "<span class='label label-sm label-danger'>Cerrado</span>")
                    {
                        ltlTabla.Text += @"<a href='" + enlace + dt.Rows[i][0].ToString() + @"' class='btn btn-outline btn-circle btn-sm green'><i class='fa fa-edit'></i> Editar</a>";
                    }

                    if (Session["tipo"].ToString() == "1")
                    {
                        ltlTabla.Text += @"<a href='javascript:eliminar(" + dt.Rows[i][0].ToString() + @");' class='btn btn-outline btn-circle btn-sm red'><i class='fa fa-edit'></i> Eliminar</a>";
                    }

                    ltlTabla.Text += @"
                    </td>
                </tr>
                ";
                }
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }
    }
}