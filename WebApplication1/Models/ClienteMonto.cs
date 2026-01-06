using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication1.Models
{
    public class ClienteMonto
    {
        public string nomCliente {  get; set; }
        public string dirCliente { get; set; }
        public decimal MontoTotal { get; set; }
    }
}