using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebDuLich
{
    public partial class ThemTour : System.Web.UI.Page
    {
     
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }

        protected void btnThem_Click(object sender, EventArgs e)
        {
           
            string tenFile = "";
            if (fuHinh.HasFile)
            {
                tenFile = Path.GetFileName(fuHinh.FileName);
                string thuMuc = Server.MapPath("~/Hinh_tour/");
                Directory.CreateDirectory(thuMuc);

                string duongDan = Path.Combine(thuMuc, tenFile);
                fuHinh.SaveAs(duongDan);

                 
            }
            dsDuLich.InsertParameters["MDD"].DefaultValue = ddlDiaDiem.SelectedValue;
            dsDuLich.InsertParameters["TenTour"].DefaultValue = txtTenTour.Text;
            dsDuLich.InsertParameters["ChuongTrinh"].DefaultValue = txtChuongTrinh.Text;
            dsDuLich.InsertParameters["Songay"].DefaultValue = txtSoNgay.Text;
            dsDuLich.InsertParameters["Dongia"].DefaultValue = txtDonGia.Text;
            dsDuLich.InsertParameters["Hinh"].DefaultValue = tenFile;

     
            if (dsDuLich.Insert() > 0)
            {
                ClientScript.RegisterStartupScript(
    this.GetType(),
    "Success",
    "Swal.fire({ icon: 'success', title: 'Thành công', text: 'Thêm thành công!' });",
    true);
            }
            else
            {
                ClientScript.RegisterStartupScript(
    this.GetType(),
    "Error",
    "Swal.fire({ icon: 'error', title: 'Thất bại', text: 'Thêm thất bại!' });",
    true
);
            }
               
        }

       
    }
}