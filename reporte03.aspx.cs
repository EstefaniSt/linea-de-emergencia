using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sistema_Casos_de_Violencia
{
    public partial class reporte03 : System.Web.UI.Page
    {
        Clases.scrConsulta Consulta = new Clases.scrConsulta();
        Clases.Conexion Conexion = new Clases.Conexion();

        static string unidad = "";
        static string usuario = "";
        static string supervisor = "";
        static string nombre = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            //if (!IsPostBack) { startpage(); }

        }

        protected void startpage()
        {
            if (Session["nombre"] != null)
            {
                unidad = Session["unidad"].ToString();
                usuario = Session["usuario"].ToString();
                supervisor = Session["supervisor"].ToString();
                nombre = Session["nombre"].ToString();
                ltlLogUser.Text = nombre;

                ddlMes.Items.Add(new ListItem("ENERO", "1"));
                ddlMes.Items.Add(new ListItem("FEBRERO", "2"));
                ddlMes.Items.Add(new ListItem("MARZO", "3"));
                ddlMes.Items.Add(new ListItem("ABRIL", "4"));
                ddlMes.Items.Add(new ListItem("MAYO", "5"));
                ddlMes.Items.Add(new ListItem("JUNIO", "6"));
                ddlMes.Items.Add(new ListItem("JULIO", "7"));
                ddlMes.Items.Add(new ListItem("AGOSTO", "8"));
                ddlMes.Items.Add(new ListItem("SEPTIEMBRE", "9"));
                ddlMes.Items.Add(new ListItem("OCTUBRE", "10"));
                ddlMes.Items.Add(new ListItem("NOVIEMBRE", "11"));
                ddlMes.Items.Add(new ListItem("DICIEMBRE", "12"));

                int ano = DateTime.Now.Year;
                for (int i = ano; i >= 2018; i--)
                {
                    ddlAno.Items.Add(i.ToString());
                }

                llenarTabla();
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }

        protected void ddlAno_SelectedIndexChanged(object sender, EventArgs e)
        {
            llenarTabla();
        }

        protected void ddlMes_SelectedIndexChanged(object sender, EventArgs e)
        {
            llenarTabla();
        }

        protected void llenarTabla()
        {
            DataTable dt = Consulta.cargarReporte03A(ddlAno.SelectedValue, ddlMes.SelectedValue);
            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    ltlReporte.Text += "<tr>";
                    if (dt.Rows[0][0].ToString() == "1") { ltlReporte.Text += "<td>1</td>"; }
                    else { ltlReporte.Text += "<td>2</td>"; }
                    ltlReporte.Text += "<td>" + dt.Rows[0][1].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][2].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][3].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][4].ToString() + "</td>"; //telefono den
                    ltlReporte.Text += "<td>" + dt.Rows[0][5].ToString() + "</td>"; //celular den
                    ltlReporte.Text += "<td>" + dt.Rows[0][6].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][7].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][8].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][9].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][10].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][11].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][12].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][13].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][14].ToString() + "</td>"; //telefono vic
                    ltlReporte.Text += "<td>" + dt.Rows[0][15].ToString() + "</td>"; //celular vic
                    ltlReporte.Text += "<td>" + dt.Rows[0][16].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][17].ToString() + "</td>"; //telefono familiar
                    ltlReporte.Text += "<td>" + dt.Rows[0][18].ToString() + "</td>"; //celular familiar
                    ltlReporte.Text += "<td>" + dt.Rows[0][19].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][20].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][21].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][22].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][23].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][24].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][25].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][26].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][27].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][28].ToString() + "</td>";
                    if (dt.Rows[0][29].ToString() == "S") { ltlReporte.Text += "<td>1</td>"; }
                    else { ltlReporte.Text += "<td>2</td>"; }
                    ltlReporte.Text += "<td>" + dt.Rows[0][30].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][31].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][32].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][33].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][34].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][35].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][36].ToString() + "</td>";
                    ltlReporte.Text += "<td>" + dt.Rows[0][37].ToString() + "</td>";
                    ltlReporte.Text += "</tr>";
                }

                texto.Visible = false;
                tabla.Visible = true;
            }
            else
            {
                texto.Visible = true;
                tabla.Visible = false;
                ltlReporte.Text = "";
            }
        }
    }
}