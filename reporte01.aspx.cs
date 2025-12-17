using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sistema_Casos_de_Violencia
{
    public partial class reporte01 : System.Web.UI.Page
    {
        Clases.scrConsulta Consulta = new Clases.scrConsulta();

        
        static string usuario = "";
        static string id_usuario = "";
        static string nombre = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) { startpage(); }

        }

        protected void startpage()
        {
            if (Session["nombre"] != null)
            {
                usuario = Session["usuario"].ToString();
                id_usuario = Session["id_user"].ToString();
                nombre = Session["nombre"].ToString();
                ltlLogUser.Text = nombre;

                ddlFiltro.Items.Add("SIN FILTRO");
                ddlFiltro.Items.Add("VICTIMA");
                ddlFiltro.Items.Add("TIPO DE CASO");

                string fecha = DateTime.Now.ToString("dd/MM/yyyy");
                txtDesde.Text = fecha;
                txtHasta.Text = fecha;
                filtro.Visible = false;
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }

        protected void sinFiltro(string desde, string hasta)
        {
            ltlTabla.Text = "";

            DataTable dt = Consulta.cargarReporte01A(desde, hasta);
            string denunciante = "";
            string victima = "";
            string embarazo = "";
            string nacionalidad = "";
            string direccion = "";
            string telefonos = "";
            string agresor = "";
            string tipo_violencia = "";
            string tipo = "";

            for (int i = 0; i < dt.Rows.Count; i++)
            {
                #region condiciones
                denunciante = dt.Rows[i][2].ToString() + " " + dt.Rows[i][3].ToString();
                if (dt.Rows[i][4].ToString() != "") 
                { 
                    denunciante += " (" + dt.Rows[i][4].ToString() + ")"; 
                }
                else
                {
                    //denunciante = dt.Rows[i][4].ToString();
                }
                victima = dt.Rows[i][5].ToString() + " " + dt.Rows[i][6].ToString();
                if (dt.Rows[i][7].ToString() != "")
                {
                    victima += " (" + dt.Rows[i][7].ToString() + ")";
                }
                else
                {
                    //victima = dt.Rows[i][7].ToString();
                }
                if (dt.Rows[i][8].ToString() == "1") { embarazo = "SI"; } else { embarazo = "NO"; }
                if (dt.Rows[i][10].ToString() == "")
                {
                    nacionalidad = dt.Rows[i][9].ToString();
                }
                else
                {
                    nacionalidad = dt.Rows[i][10].ToString();
                }
                if (dt.Rows[i][13].ToString() != "")
                {
                    direccion = dt.Rows[i][13].ToString();
                }
                else
                {
                    direccion = "";
                }
                if (dt.Rows[i][14].ToString() != "")
                {
                    if (direccion != "") { direccion += ", "; }
                    direccion += dt.Rows[i][14].ToString();
                }
                if (dt.Rows[i][15].ToString() != "N")
                {
                    if (direccion != "") { direccion += ", "; }
                    direccion += dt.Rows[i][15].ToString();
                }
                telefonos = dt.Rows[i][16].ToString();
                if (telefonos != "")
                {
                    if (dt.Rows[i][17].ToString() != "")
                    {
                        telefonos += " | ";
                    }
                }
                telefonos += dt.Rows[i][17].ToString();
                agresor = dt.Rows[i][18].ToString() + " " + dt.Rows[i][19].ToString();
                if (dt.Rows[i][20].ToString() != "")
                {
                    agresor += " (" + dt.Rows[i][20].ToString() + ")";
                }
                else
                {
                    //agresor = dt.Rows[i][20].ToString();
                }
                #endregion

                ltlTabla.Text += @"
                <tr>
                    <th><a href='reporte02.aspx?id=" + dt.Rows[i][0].ToString() + @"' >" + dt.Rows[i][0].ToString() + @"</a></th>
                    <th>" + dt.Rows[i][1].ToString() + @"</th>
                    <th>" + dt.Rows[i][26].ToString() + @"</th>                    
                    <th>" + denunciante + @"</th>
                    <th>" + victima + @"</th>
                    <th>" + embarazo + @"</th>
                    <th>" + nacionalidad + @"</th>
                    <th>" + dt.Rows[i][11].ToString() + @"</th>
                    <th>" + dt.Rows[i][12].ToString() + @"</th>
                    <th>" + direccion + @"</th>
                    <th>" + telefonos + @"</th>
                    <th>" + agresor + @"</th>
                    <th>" + dt.Rows[i][21].ToString() + @"</th>
                    <th>" + dt.Rows[i][23].ToString() + @"</th>
                    <th>" + dt.Rows[i][25].ToString() + @"</th>
                    <th>" + dt.Rows[i][24].ToString() + @"</th>
                </tr>
                ";
            }
        }

        protected void filtroVictima(string desde, string hasta, string nombre)
        {
            ltlTabla.Text = "";

            DataTable dt = Consulta.cargarReporte01B(desde, hasta, nombre);
            string denunciante = "";
            string victima = "";
            string embarazo = "";
            string nacionalidad = "";
            string direccion = "";
            string telefonos = "";
            string agresor = "";
            string tipo_violencia = "";
            string tipo = "";

            for (int i = 0; i < dt.Rows.Count; i++)
            {
                #region condiciones
                denunciante = dt.Rows[i][2].ToString() + " " + dt.Rows[i][3].ToString();
                if (dt.Rows[i][4].ToString() != "")
                {
                    denunciante += " (" + dt.Rows[i][4].ToString() + ")";
                }
                else
                {
                    //denunciante = dt.Rows[i][4].ToString();
                }
                victima = dt.Rows[i][5].ToString() + " " + dt.Rows[i][6].ToString();
                if (dt.Rows[i][7].ToString() != "")
                {
                    victima += " (" + dt.Rows[i][7].ToString() + ")";
                }
                else
                {
                    //victima = dt.Rows[i][7].ToString();
                }
                if (dt.Rows[i][8].ToString() == "1") { embarazo = "SI"; } else { embarazo = "NO"; }
                if (dt.Rows[i][10].ToString() == "")
                {
                    nacionalidad = dt.Rows[i][9].ToString();
                }
                else
                {
                    nacionalidad = dt.Rows[i][10].ToString();
                }
                if (dt.Rows[i][13].ToString() != "")
                {
                    direccion = dt.Rows[i][13].ToString();
                }
                if (dt.Rows[i][14].ToString() != "")
                {
                    if (direccion != "") { direccion += ", "; }
                    direccion += dt.Rows[i][14].ToString();
                }
                if (dt.Rows[i][15].ToString() != "N")
                {
                    if (direccion != "") { direccion += ", "; }
                    direccion += dt.Rows[i][15].ToString();
                }
                telefonos = dt.Rows[i][16].ToString();
                if (telefonos != "")
                {
                    if (dt.Rows[i][17].ToString() != "")
                    {
                        telefonos += " | ";
                    }
                }
                telefonos += dt.Rows[i][17].ToString();
                agresor = dt.Rows[i][18].ToString() + " " + dt.Rows[i][19].ToString();
                if (dt.Rows[i][20].ToString() != "")
                {
                    agresor += " (" + dt.Rows[i][20].ToString() + ")";
                }
                else
                {
                    //agresor = dt.Rows[i][20].ToString();
                }
                #endregion

                ltlTabla.Text += @"
                <tr>
                    <th><a href='reporte02.aspx?id=" + dt.Rows[i][0].ToString() + @"' >" + dt.Rows[i][0].ToString() + @"</a></th>
                    <th>" + dt.Rows[i][1].ToString() + @"</th>
                    <th>" + dt.Rows[i][26].ToString() + @"</th>                    
                    <th>" + denunciante + @"</th>
                    <th>" + victima + @"</th>
                    <th>" + embarazo + @"</th>
                    <th>" + nacionalidad + @"</th>
                    <th>" + dt.Rows[i][11].ToString() + @"</th>
                    <th>" + dt.Rows[i][12].ToString() + @"</th>
                    <th>" + direccion + @"</th>
                    <th>" + telefonos + @"</th>
                    <th>" + agresor + @"</th>
                    <th>" + dt.Rows[i][21].ToString() + @"</th>
                    <th>" + dt.Rows[i][23].ToString() + @"</th>
                    <th>" + dt.Rows[i][25].ToString() + @"</th>
                    <th>" + dt.Rows[i][24].ToString() + @"</th>
                </tr>
                ";
            }
        }
        
        protected void filtroTipo(string desde, string hasta, string filEstado)
        {
            ltlTabla.Text = "";
            string seleccion = "";
            
            DataTable dt = Consulta.cargarReporte01A(desde, hasta);
            string denunciante = "";
            string victima = "";
            string embarazo = "";
            string nacionalidad = "";
            string direccion = "";
            string telefonos = "";
            string agresor = "";
            string tipo_violencia = "";
            string tipo = "";

            for (int i = 0; i < dt.Rows.Count; i++)
            {
                #region condiciones
                denunciante = dt.Rows[i][2].ToString() + " " + dt.Rows[i][3].ToString();
                if (dt.Rows[i][4].ToString() != "")
                {
                    denunciante += " (" + dt.Rows[i][4].ToString() + ")";
                }
                else
                {
                    denunciante = dt.Rows[i][4].ToString();
                }
                victima = dt.Rows[i][5].ToString() + " " + dt.Rows[i][6].ToString();
                if (dt.Rows[i][7].ToString() != "")
                {
                    victima += " (" + dt.Rows[i][7].ToString() + ")";
                }
                else
                {
                    victima = dt.Rows[i][7].ToString();
                }
                if (dt.Rows[i][8].ToString() == "1") { embarazo = "SI"; } else { embarazo = "NO"; }
                if (dt.Rows[i][10].ToString() == "")
                {
                    nacionalidad = dt.Rows[i][9].ToString();
                }
                else
                {
                    nacionalidad = dt.Rows[i][10].ToString();
                }
                if (dt.Rows[i][13].ToString() != "")
                {
                    direccion = dt.Rows[i][13].ToString();
                }
                if (dt.Rows[i][14].ToString() != "")
                {
                    if (direccion != "") { direccion += ", "; }
                    direccion += dt.Rows[i][14].ToString();
                }
                if (dt.Rows[i][15].ToString() != "N")
                {
                    if (direccion != "") { direccion += ", "; }
                    direccion += dt.Rows[i][15].ToString();
                }
                telefonos = dt.Rows[i][16].ToString();
                if (telefonos != "")
                {
                    if (dt.Rows[i][17].ToString() != "")
                    {
                        telefonos += " | ";
                    }
                }
                telefonos += dt.Rows[i][17].ToString();
                agresor = dt.Rows[i][18].ToString() + " " + dt.Rows[i][19].ToString();
                if (dt.Rows[i][20].ToString() != "")
                {
                    agresor += " (" + dt.Rows[i][20].ToString() + ")";
                }
                else
                {
                    agresor = dt.Rows[i][20].ToString();
                }
                #endregion

                ltlTabla.Text += @"
                <tr>
                    <th><a href='reporte02.aspx?id=" + dt.Rows[i][0].ToString() + @"' >" + dt.Rows[i][0].ToString() + @"</a></th>
                    <th>" + dt.Rows[i][1].ToString() + @"</th>
                    <th>" + dt.Rows[i][26].ToString() + @"</th>                    
                    <th>" + denunciante + @"</th>
                    <th>" + victima + @"</th>
                    <th>" + embarazo + @"</th>
                    <th>" + nacionalidad + @"</th>
                    <th>" + dt.Rows[i][11].ToString() + @"</th>
                    <th>" + dt.Rows[i][12].ToString() + @"</th>
                    <th>" + direccion + @"</th>
                    <th>" + telefonos + @"</th>
                    <th>" + agresor + @"</th>
                    <th>" + dt.Rows[i][21].ToString() + @"</th>
                    <th>" + dt.Rows[i][23].ToString() + @"</th>
                    <th>" + dt.Rows[i][25].ToString() + @"</th>
                    <th>" + dt.Rows[i][24].ToString() + @"</th>
                </tr>
                ";
            }
        }

        protected void lnkGenerar_Click(object sender, EventArgs e)
        {
            switch (ddlFiltro.SelectedValue)
            {
                case "SIN FILTRO":
                    sinFiltro(txtDesde.Text, txtHasta.Text);
                    break;

                case "TIPO DE CASO":
                    filtroTipo(txtDesde.Text, txtHasta.Text, ddlValor.SelectedValue);
                    break;

                case "VICTIMA":
                    filtroVictima(txtDesde.Text, txtHasta.Text, txtVictima.Text);
                    break;
            }
        }

        protected void ddlFiltro_SelectedIndexChanged(object sender, EventArgs e)
        {
            switch (ddlFiltro.SelectedValue)
            {
                case "SIN FILTRO":
                    filtro.Visible = false;
                    Label4.Text = "";
                    break;

                case "TIPO DE CASO":
                    filtro.Visible = true;
                    txtVictima.Visible = false;
                    ddlValor.Visible = true;
                    Label4.Text = "Caso:";
                    ddlValor.DataSource = Consulta.ddlTipoCaso();
                    ddlValor.DataTextField = "descripcion";
                    ddlValor.DataValueField = "id_tipo_caso";
                    ddlValor.DataBind();
                    break;

                case "VICTIMA":
                    filtro.Visible = true;
                    txtVictima.Visible = true;
                    ddlValor.Visible = false;
                    Label4.Text = "Nombre:";
                    break;
            }
        }
    }
}