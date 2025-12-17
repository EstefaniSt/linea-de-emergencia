using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sistema_Casos_de_Violencia
{
    public partial class notificacion : System.Web.UI.Page
    {
        Clases.scrConsulta Consulta = new Clases.scrConsulta();
        Clases.Conexion Conexion = new Clases.Conexion();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                actualizar();
            }
        }

        protected void UpdateTimer_Tick(object sender, EventArgs e)
        {
            actualizar();           
        }

        protected void actualizar()
        {
            DataTable dt = Consulta.cargar911();
            int total = dt.Rows.Count;
            if (total == 0)
            {
                ltlValue.Text = "";
            }
            else
            {
                ltlValue.Text = total.ToString();
            }
        }
    }
}