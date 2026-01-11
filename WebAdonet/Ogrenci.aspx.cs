using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebAdonet
{
    public partial class Ogrenci : System.Web.UI.Page
    {
        Baglan con = new Baglan();
        protected void Page_Load(object sender, EventArgs e)
        {
            doldur();
           
        }
        

        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlConnection connection = con.GetConnection();
            connection.Open();

            string sql = "insert into ogrenci (ad,soyad) values (@ad,@soyad)";
            SqlCommand cmd = new SqlCommand(sql,connection);
            
            
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("ad", TextBox1.Text);
            cmd.Parameters.AddWithValue("soyad", TextBox2.Text);
            cmd.ExecuteNonQuery();
            
            con.GetConnection().Close();
            doldur();
        }

        public void doldur()
        {
            SqlConnection connection=con.GetConnection();
            connection.Open();
            string sql = "Select * from ogrenci";
            SqlDataAdapter da=new SqlDataAdapter(sql,connection);
            DataTable tb=new DataTable();
            da.Fill(tb);
            GridView1.DataSource = tb;
            GridView1.DataBind();

            connection.Close();

        }
    }
}