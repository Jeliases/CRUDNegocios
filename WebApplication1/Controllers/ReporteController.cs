using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using WebApplication1.Models;

namespace WebApplication1.Controllers
{
    public class ReporteController : Controller
    {
        string cadena = System.Configuration.ConfigurationManager.ConnectionStrings["cn"].ConnectionString;

        public ActionResult MontoPorCliente()
        {
            return View(new List<ClienteMonto>());
        }

        [HttpPost]
        public ActionResult MontoPorCliente(int anio)
        {
            List<ClienteMonto> lista = new List<ClienteMonto>();
            using (SqlConnection cn = new SqlConnection(cadena))
            {
                SqlCommand cmd = new SqlCommand("usp_monto_por_cliente_ano", cn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@anio", anio);
                cn.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    lista.Add(new ClienteMonto
                    {
                        nomCliente = dr["nomCliente"].ToString(),
                        dirCliente = dr["dirCliente"].ToString(),
                        MontoTotal = Convert.ToDecimal(dr["MontoTotal"])
                    });
                }
            }
            return View(lista);
        }
    }

}