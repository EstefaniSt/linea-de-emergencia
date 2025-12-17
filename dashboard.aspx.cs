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
    public partial class dashboard : System.Web.UI.Page
    {
        #region Globales Temporales
        static string unidad = "";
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
                //unidad = Session["unidad"].ToString();
                usuario = Session["usuario"].ToString();
                id_usuario = Session["id_user"].ToString();
                nombre = Session["nombre"].ToString();
                ltlLogUser.Text = nombre;
                string anio = DateTime.Now.Year.ToString();
                ltlAnio.Text = anio;
                DataTable dt = Con2SQL.dashboard01(anio);

                string pendientes = "0";
                string seguimiento = "0";
                string cerrado = "0";

                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    switch (dt.Rows[i][0].ToString())
                    {
                        case "1":
                            pendientes = dt.Rows[i][1].ToString();
                            break;
                        case "2":
                            seguimiento = dt.Rows[i][1].ToString();
                            break;
                        case "3":
                            cerrado = dt.Rows[i][1].ToString();
                            break;
                    }
                }
                
                ltlValor01.Text = "<span data-counter='counterup' data-value='" + pendientes + @"'>0</span>";
                ltlValor02.Text = "<span data-counter='counterup' data-value='" + seguimiento + @"'>0</span>";
                ltlValor03.Text = "<span data-counter='counterup' data-value='" + cerrado + @"'>0</span>";
                int suma = Convert.ToInt32(pendientes) + Convert.ToInt32(seguimiento) + Convert.ToInt32(cerrado);
                ltlValor04.Text = "<span data-counter='counterup' data-value='" + suma.ToString() + @"'>0</span>";
                dt = new DataTable();
                dt = Con2SQL.dashboard02(anio);

                ltlGrafico.Text = "<script> \n";
                ltlGrafico.Text += "AmCharts.makeChart(\"chart_4\", { \n";
                ltlGrafico.Text += "type: \"serial\", \n";
                ltlGrafico.Text += "theme: \"light\", \n";
                ltlGrafico.Text += "handDrawn: !0, \n";
                ltlGrafico.Text += "handDrawScatter: 3, \n";
                ltlGrafico.Text += "legend: { \n";
                ltlGrafico.Text += "useGraphSettings: !0, \n";
                ltlGrafico.Text += "markerSize: 12, \n";
                ltlGrafico.Text += "valueWidth: 0, \n";
                ltlGrafico.Text += "verticalGap: 0 \n";
                ltlGrafico.Text += "}, \n";
                ltlGrafico.Text += "dataProvider: [ \n";
                ltlGrafico.Text += "{ \n";
                ltlGrafico.Text += "year: \'Enero\', \n";
                ltlGrafico.Text += "income: " + dt.Rows[0][1].ToString() + ", \n";
                ltlGrafico.Text += "expenses: " + dt.Rows[0][2].ToString() + " \n";
                ltlGrafico.Text += "}, \n";
                ltlGrafico.Text += "{ \n";
                ltlGrafico.Text += "year: \'Febrero\', \n";
                ltlGrafico.Text += "income: " + dt.Rows[1][1].ToString() + ", \n";
                ltlGrafico.Text += "expenses: " + dt.Rows[1][2].ToString() + " \n";
                ltlGrafico.Text += "}, \n";
                ltlGrafico.Text += "{ \n";
                ltlGrafico.Text += "year: \'Marzo\', \n";
                ltlGrafico.Text += "income: " + dt.Rows[2][1].ToString() + ", \n";
                ltlGrafico.Text += "expenses: " + dt.Rows[2][2].ToString() + " \n";
                ltlGrafico.Text += "}, \n";
                ltlGrafico.Text += "{ \n";
                ltlGrafico.Text += "year: \'Abril\', \n";
                ltlGrafico.Text += "income: " + dt.Rows[3][1].ToString() + ", \n";
                ltlGrafico.Text += "expenses: " + dt.Rows[3][2].ToString() + " \n";
                ltlGrafico.Text += "}, \n";
                ltlGrafico.Text += "{ \n";
                ltlGrafico.Text += "year: \'Mayo\', \n";
                ltlGrafico.Text += "income: " + dt.Rows[4][1].ToString() + ", \n";
                ltlGrafico.Text += "expenses: " + dt.Rows[4][2].ToString() + " \n";
                ltlGrafico.Text += "}, \n";
                ltlGrafico.Text += "{ \n";
                ltlGrafico.Text += "year: \'Junio\', \n";
                ltlGrafico.Text += "income: " + dt.Rows[5][1].ToString() + ", \n";
                ltlGrafico.Text += "expenses: " + dt.Rows[5][2].ToString() + " \n";
                ltlGrafico.Text += "}, \n";
                ltlGrafico.Text += "{ \n";
                ltlGrafico.Text += "year: \'Julio\', \n";
                ltlGrafico.Text += "income: " + dt.Rows[6][1].ToString() + ", \n";
                ltlGrafico.Text += "expenses: " + dt.Rows[6][2].ToString() + " \n";
                ltlGrafico.Text += "}, \n";
                ltlGrafico.Text += "{ \n";
                ltlGrafico.Text += "year: \'Agosto\', \n";
                ltlGrafico.Text += "income: " + dt.Rows[7][1].ToString() + ", \n";
                ltlGrafico.Text += "expenses: " + dt.Rows[7][2].ToString() + " \n";
                ltlGrafico.Text += "}, \n";
                ltlGrafico.Text += "{ \n";
                ltlGrafico.Text += "year: \'Septiembre\', \n";
                ltlGrafico.Text += "income: " + dt.Rows[8][1].ToString() + ", \n";
                ltlGrafico.Text += "expenses: " + dt.Rows[8][2].ToString() + " \n";
                ltlGrafico.Text += "}, \n";
                ltlGrafico.Text += "{ \n";
                ltlGrafico.Text += "year: \'Octubre\', \n";
                ltlGrafico.Text += "income: " + dt.Rows[9][1].ToString() + ", \n";
                ltlGrafico.Text += "expenses: " + dt.Rows[9][2].ToString() + " \n";
                ltlGrafico.Text += "}, \n";
                ltlGrafico.Text += "{ \n";
                ltlGrafico.Text += "year: \'Noviembre\', \n";
                ltlGrafico.Text += "income: " + dt.Rows[10][1].ToString() + ", \n";
                ltlGrafico.Text += "expenses: " + dt.Rows[10][2].ToString() + " \n";
                ltlGrafico.Text += "}, \n";
                ltlGrafico.Text += "{ \n";
                ltlGrafico.Text += "year: \'Diciembre\', \n";
                ltlGrafico.Text += "income: " + dt.Rows[11][1].ToString() + ", \n";
                ltlGrafico.Text += "expenses: " + dt.Rows[11][2].ToString() + " \n";
                ltlGrafico.Text += "}], \n";
                ltlGrafico.Text += "valueAxes: [{ minorGridAlpha: .08, minorGridEnabled: !0, position: \"top\", axisAlpha: 0 }], \n";
                ltlGrafico.Text += "startDuration: 1, \n";
                ltlGrafico.Text += "graphs: [{ \n";
                ltlGrafico.Text += "balloonText: \"<span style=\'font-size:13px;\'>[[title]] en [[category]]:<b>[[value]]</b></span>\", \n";
                ltlGrafico.Text += "title: \"Recibidos\", \n";
                ltlGrafico.Text += "type: \"column\", \n";
                ltlGrafico.Text += "fillAlphas: .8, \n";
                ltlGrafico.Text += "valueField: \"income\" \n";
                ltlGrafico.Text += "}, \n";
                ltlGrafico.Text += "{ \n";
                ltlGrafico.Text += "balloonText: \"<span style=\'font-size:13px;\'>[[title]] en [[category]]:<b>[[value]]</b></span>\", \n";
                ltlGrafico.Text += "bullet: \"round\", \n";
                ltlGrafico.Text += "bulletBorderAlpha: 1, \n";
                ltlGrafico.Text += "bulletColor: \"#FFFFFF\", \n";
                ltlGrafico.Text += "useLineColorForBulletBorder: !0, \n";
                ltlGrafico.Text += "fillAlphas: 0, \n";
                ltlGrafico.Text += "lineThickness: 2, \n";
                ltlGrafico.Text += "lineAlpha: 1, \n";
                ltlGrafico.Text += "bulletSize: 7, \n";
                ltlGrafico.Text += "title: \"Cerrados\", \n";
                ltlGrafico.Text += "valueField: \"expenses\" \n";
                ltlGrafico.Text += "}], rotate: !0, categoryField: \"year\", categoryAxis: { gridPosition: \"start\" } \n";
                ltlGrafico.Text += "}); \n";
                ltlGrafico.Text += "</script> \n";
                
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }
    }
}