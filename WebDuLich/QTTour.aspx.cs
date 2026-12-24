using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebDuLich
{
    public partial class QTTour : System.Web.UI.Page
    {
       
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void btnTim_Click(object sender, EventArgs e)
        {
            GridView1.DataBind();
        }

        protected void GridView1_RowDeleted(object sender, GridViewDeletedEventArgs e)
        {

            if (e.AffectedRows > 0)
            {
                ClientScript.RegisterStartupScript(
                    this.GetType(),
                    "DeleteSuccess",
                    "Swal.fire({ icon: 'success', title: 'Thành công', text: 'Xóa tour thành công!' });",
                    true
                );
            }
        }
        protected void GridView1_RowUpdated(object sender, GridViewUpdatedEventArgs e)
        {

            if (e.AffectedRows > 0)
            {
                ClientScript.RegisterStartupScript(
                    this.GetType(),
                    "UpdateSuccess",
                    "Swal.fire({ icon: 'success', title: 'Thành công', text: 'Sửa tour thành công!' });",
                    true
                );
            }
        }

    }
}