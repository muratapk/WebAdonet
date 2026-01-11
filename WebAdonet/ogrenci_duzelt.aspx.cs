using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebAdonet
{
    public partial class ogrenci_duzelt : System.Web.UI.Page
    {
        Baglan con=new Baglan();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SqlConnection connec = con.GetConnection();
                connec.Open();
                int id = Convert.ToInt32(Request.QueryString["id"]);
                string sql = "Select * from ogrenci where ogrenciId=@id";
                SqlCommand cmd = new SqlCommand(sql, connec);
                cmd.Parameters.AddWithValue("id", id);
                SqlDataReader dr;
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    HidOgrecni.Value = dr[0].ToString();
                    TextBox1.Text = dr[1].ToString();
                    TextBox2.Text = dr[2].ToString();

                }
                connec.Close();
            }
           
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlConnection connec=con.GetConnection();
            connec.Open();
            string sql = "update ogrenci set ad=@ad, soyad=@soyad where ogrenciId=@id";
            SqlCommand cmd = new SqlCommand(sql,connec);
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("@ad", TextBox1.Text);
            cmd.Parameters.AddWithValue("@soyad", TextBox2.Text);
            cmd.Parameters.AddWithValue("@id", HidOgrecni.Value);
            cmd.ExecuteNonQuery();

            connec.Close();
            Response.Write("<script>alert('Kayıt Güncellendi')</script>");
            Response.Write("<script> setTimeout(() => window.location.href='ogrenci.aspx', 1000);</script>");
        }
    }
}