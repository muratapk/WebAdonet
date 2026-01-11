using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebAdonet
{
    
    public partial class ogrenci_sil : System.Web.UI.Page
    {
        Baglan con = new Baglan();
        protected void Page_Load(object sender, EventArgs e)
        {
            SqlConnection connection = con.GetConnection();
            connection.Open();
            int id=Convert.ToInt32(Request.QueryString["id"]);
            string sql = "Delete from ogrenci where ogrenciId=@id";
            SqlCommand cmd=new SqlCommand(sql, connection);
            cmd.Parameters.Clear();
            cmd.Parameters.AddWithValue("id", id);
            cmd.ExecuteNonQuery();
            Label1.Text = "Kaydınız Silinmiştir";
            connection.Close();
        }
    }
}