using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sistema_Casos_de_Violencia
{
    public partial class reporte02 : System.Web.UI.Page
    {
        Clases.scrConsulta Consulta = new Clases.scrConsulta();
        Clases.Conexion Conexion = new Clases.Conexion();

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

                string id = Request.QueryString["id"];

                DataTable dt = Consulta.cargarReporte02A(id);

                #region DATOS DEL CASO
                ltlLinea0.Text = dt.Rows[0][0].ToString();
                ltlLinea1.Text = dt.Rows[0][58].ToString();
                ltlLinea2.Text = dt.Rows[0][57].ToString();
                if (ltlLinea2.Text == "")
                {
                    Tr25.Visible = false;
                }
                Literal5.Text = dt.Rows[0][61].ToString();
                Literal6.Text = dt.Rows[0][60].ToString();
                Literal7.Text = dt.Rows[0][64].ToString();
                #endregion

                #region DATOS DEL DENUNCIANTE
                ltlLinea3.Text = dt.Rows[0][1].ToString() + " " + dt.Rows[0][2].ToString();
                if (dt.Rows[0][3].ToString() != "")
                {
                    ltlLinea3.Text += " (" + dt.Rows[0][3].ToString() + ")";
                }
                if (ltlLinea3.Text == " ")
                {
                    fila01.Visible = false;
                }
                ltlLinea4.Text = dt.Rows[0][4].ToString();
                if (ltlLinea4.Text == "")
                {
                    Tr1.Visible = false;
                }
                else
                {
                    ltlLinea4.Text = formatoTelefono(dt.Rows[0][4].ToString());
                }
                if (fila01.Visible == false && Tr1.Visible == false)
                {
                    fila00.Visible = false;
                }
                #endregion

                #region DATOS DE LA VICTIMA
                ltlLinea5.Text = dt.Rows[0][5].ToString() + " " + dt.Rows[0][6].ToString();
                if (dt.Rows[0][7].ToString() != "")
                {
                    ltlLinea5.Text += " (" + dt.Rows[0][7].ToString() + ")";
                }
                if (ltlLinea5.Text == " ")
                {
                    Tr3.Visible = false;
                }

                ltlLinea6.Text = dt.Rows[0][8].ToString();
                if (ltlLinea6.Text == "OTRO")
                {
                    ltlLinea6.Text = dt.Rows[0][9].ToString();
                }

                ltlLinea7.Text = dt.Rows[0][10].ToString();
                if (ltlLinea7.Text == "0")
                {
                    Tr5.Visible = false;
                }

                ltlLinea8.Text = dt.Rows[0][11].ToString();
                if (ltlLinea8.Text == "0")
                {
                    Tr6.Visible = false;
                }

                ltlLinea9.Text = dt.Rows[0][66].ToString();
                if (ltlLinea9.Text == "0")
                {
                    ltlLinea9.Text = "NO";
                }
                else
                {
                    ltlLinea9.Text = "SI";
                }

                ltlLinea10.Text = dt.Rows[0][12].ToString();
                if (ltlLinea10.Text != "")
                {
                    if (dt.Rows[0][13].ToString() != "")
                    {
                        ltlLinea10.Text += ", " + dt.Rows[0][13].ToString();
                    }
                }
                else
                {
                    ltlLinea10.Text = dt.Rows[0][13].ToString();
                }
                if (ltlLinea10.Text == "")
                {
                    Tr8.Visible = false;
                }

                ltlLinea11.Text = dt.Rows[0][14].ToString();
                if (ltlLinea11.Text == "N")
                {
                    Tr9.Visible = false;
                    Tr10.Visible = false;
                }
                else
                {
                    ltlLinea12.Text = dt.Rows[0][15].ToString();
                }

                ltlLinea13.Text = dt.Rows[0][16].ToString();
                if (ltlLinea13.Text == "")
                {
                    Tr11.Visible = false;
                }

                ltlLinea14.Text = dt.Rows[0][17].ToString();
                if (ltlLinea14.Text == "")
                {
                    Tr12.Visible = false;
                }
                else
                {
                    ltlLinea14.Text = formatoTelefono(ltlLinea14.Text);
                }

                ltlLinea15.Text = dt.Rows[0][18].ToString();
                if (ltlLinea15.Text == "")
                {
                    Tr13.Visible = false;
                }
                else
                {
                    ltlLinea15.Text = formatoTelefono(ltlLinea15.Text);
                }

                ltlLinea16.Text = dt.Rows[0][19].ToString();
                if (ltlLinea16.Text == "")
                {
                    Tr14.Visible = false;
                }

                ltlLinea17.Text = dt.Rows[0][20].ToString();
                if (ltlLinea17.Text == "")
                {
                    Tr15.Visible = false;
                }
                else
                {
                    ltlLinea17.Text = formatoTelefono(ltlLinea17.Text);
                }
                #endregion

                #region DATOS DEL HECHO
                Literal15.Text = dt.Rows[0][21].ToString();
                if (ltlLinea15.Text == "OTRO")
                {
                    ltlLinea15.Text = dt.Rows[0][22].ToString();
                }

                Literal16.Text = dt.Rows[0][23].ToString();
                if (Literal16.Text != "")
                {
                    if (dt.Rows[0][24].ToString() != "")
                    {
                        Literal16.Text += ", " + dt.Rows[0][24].ToString();
                    }
                }
                else
                {
                    Literal16.Text = dt.Rows[0][24].ToString();
                }
                if (Literal16.Text == "")
                {
                    Tr18.Visible = false;
                }

                Literal17.Text = dt.Rows[0][25].ToString();
                if (Literal17.Text == "N")
                {
                    Tr19.Visible = false;
                    Tr20.Visible = false;
                }
                else
                {
                    Literal18.Text = dt.Rows[0][26].ToString();
                }

                Literal19.Text = dt.Rows[0][27].ToString();
                if (Literal19.Text == "")
                {
                    Tr21.Visible = false;
                }
                #endregion

                #region DATOS DEL AGRESOR
                Literal20.Text = dt.Rows[0][28].ToString() + " " + dt.Rows[0][29].ToString();
                if (dt.Rows[0][30].ToString() != "")
                {
                    Literal20.Text += " (" + dt.Rows[0][30].ToString() + ")";
                }
                if (Literal20.Text == " ")
                {
                    Tr26.Visible = false;
                    Tr27.Visible = false;
                }

                Literal4.Text = dt.Rows[0][51].ToString();
                if (Literal4.Text == "N/A")
                {
                    Tr51.Visible = false;
                }
                #endregion

                #region SITUACION Y MOTIVO
                Literal21.Text = dt.Rows[0][31].ToString();
                if (Literal21.Text == "N/A")
                {
                    Tr29.Visible = false;
                }
                Literal22.Text = dt.Rows[0][32].ToString();
                if (Literal22.Text == "N/A")
                {
                    Tr30.Visible = false;
                }
                else
                {
                    if (Literal22.Text == "OTRO")
                    {
                        Literal22.Text = dt.Rows[0][33].ToString();
                    }
                }
                Literal23.Text = dt.Rows[0][34].ToString();
                if (Literal23.Text == "")
                {
                    Tr31.Visible = false;
                }

                if (Tr29.Visible == false && Tr30.Visible == false && Tr31.Visible == false)
                {
                    Tr28.Visible = false;
                }
                #endregion

                #region UNIDAD DE RESCATE
                Literal24.Text = dt.Rows[0][35].ToString();
                if (Literal24.Text == "")
                {
                    Tr33.Visible = false;
                }
                Literal25.Text = dt.Rows[0][36].ToString();
                if (Literal25.Text == "")
                {
                    Tr34.Visible = false;
                }
                Literal26.Text = dt.Rows[0][37].ToString();
                if (Literal26.Text == "N/A")
                {
                    Tr35.Visible = false;
                }
                if (Tr33.Visible == false && Tr34.Visible == false && Tr35.Visible == false)
                {
                    Tr32.Visible = false;
                }
                #endregion

                #region DATOS DEL RESCATE
                Literal27.Text = dt.Rows[0][38].ToString();
                if (Literal27.Text == "N/A")
                {
                    Tr37.Visible = false;
                    Tr38.Visible = false;
                }
                else
                {
                    Literal28.Text = dt.Rows[0][39].ToString();
                    if (Literal28.Text == "")
                    {
                        Tr38.Visible = false;
                    }
                }
                Literal29.Text = dt.Rows[0][40].ToString();
                if (Literal29.Text == "N/A")
                {
                    Tr39.Visible = false;
                }
                Literal30.Text = dt.Rows[0][41].ToString();
                if (Literal30.Text == "N/A")
                {
                    Tr40.Visible = false;
                    Tr41.Visible = false;
                    Tr42.Visible = false;
                    Tr43.Visible = false;
                    Tr44.Visible = false;
                    Tr45.Visible = false;
                    Tr46.Visible = false;
                }
                else
                {
                    switch (Literal30.Text)
                    {
                        case "FISCALIA BARRIAL":
                            Literal31.Text = dt.Rows[0][42].ToString();
                            Tr42.Visible = false;
                            Tr43.Visible = false;
                            Tr44.Visible = false;
                            Tr45.Visible = false;
                            Tr46.Visible = false;
                            break;

                        case "CASA DE ACOGIDA":
                            Literal32.Text = dt.Rows[0][43].ToString();
                            Tr41.Visible = false;
                            Tr43.Visible = false;
                            Tr44.Visible = false;
                            Tr45.Visible = false;
                            Tr46.Visible = false;
                            break;

                        case "RED FAMILIAR":
                            Literal33.Text = dt.Rows[0][44].ToString();
                            Literal34.Text = dt.Rows[0][45].ToString();
                            Literal35.Text = dt.Rows[0][46].ToString();
                            Literal36.Text = dt.Rows[0][47].ToString();
                            Tr41.Visible = false;
                            Tr42.Visible = false;
                            break;

                        case "SU RESIDENCIA":
                            Tr41.Visible = false;
                            Tr42.Visible = false;
                            Tr43.Visible = false;
                            Tr44.Visible = false;
                            Tr45.Visible = false;
                            Tr46.Visible = false;
                            break;
                    }
                }
                #endregion

                #region PROCESO POLICIAL
                Literal37.Text = dt.Rows[0][48].ToString();
                if (Literal37.Text == "")
                {
                    Tr48.Visible = false;
                }
                Literal38.Text = dt.Rows[0][49].ToString();
                if (Literal38.Text == "")
                {
                    Tr49.Visible = false;
                }
                else
                {
                    Literal38.Text = formatoTelefono(Literal38.Text);
                }
                Literal39.Text = dt.Rows[0][50].ToString();
                if (Literal39.Text == "")
                {
                    Tr50.Visible = false;
                }
                Literal40.Text = dt.Rows[0][52].ToString();
                if (Literal40.Text == "")
                {
                    Tr52.Visible = false;
                }

                if (Tr48.Visible == false && Tr49.Visible == false && Tr50.Visible == false && Tr52.Visible == false)
                {
                    Tr47.Visible = false;
                }
                #endregion

                #region REFERIMIENTO
                Literal41.Text = dt.Rows[0][53].ToString();
                if (Literal41.Text == "N/A")
                {
                    Tr54.Visible = false;
                }
                Literal42.Text = dt.Rows[0][54].ToString();
                if (Literal42.Text == "")
                {
                    Tr55.Visible = false;
                }
                Literal43.Text = dt.Rows[0][55].ToString();
                if (Literal43.Text == "N/A")
                {
                    Tr56.Visible = false;
                }
                Literal44.Text = dt.Rows[0][56].ToString();
                if (Literal44.Text == "")
                {
                    Tr57.Visible = false;
                }
                if (Tr54.Visible == false && Tr55.Visible == false && Tr56.Visible == false && Tr57.Visible == false)
                {
                    Tr53.Visible = false;
                }
                #endregion

                #region DATOS DE CIERRE
                Literal1.Text = dt.Rows[0][59].ToString();
                if (Literal1.Text == "")
                {
                    Tr59.Visible = false;
                }
                Literal2.Text = dt.Rows[0][62].ToString();
                Literal3.Text = dt.Rows[0][63].ToString();
                if (Literal3.Text == "")
                {
                    Tr61.Visible = false;
                }
                #endregion
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }

        protected string formatoTelefono(string telefono)
        {
            return "(" + telefono.Substring(0, 3) + ") " + telefono.Substring(3, 3) + "-" + telefono.Substring(6, 4);
        }
    }
}