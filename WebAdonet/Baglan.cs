using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace WebAdonet
{

    public class Baglan
    {
        private readonly string _connectionString;

        public Baglan()
        {
            _connectionString = "Data Source=DESKTOP-7UPVTBO\\SQLEXPRESS;Initial Catalog=okul;Integrated Security=True;TrustServerCertificate=True";
        }

        public SqlConnection GetConnection()
        {
            return new SqlConnection(_connectionString);
        }

    }
}