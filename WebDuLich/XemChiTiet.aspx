<%@ Page Title="Chi tiết tour" Language="C#" AutoEventWireup="true" CodeBehind="XemChiTiet.aspx.cs" MasterPageFile="~/Layout.Master" Inherits="WebDuLich.XemChiTiet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <div class="container py-4">
        <asp:FormView ID="fvTour" runat="server" DataKeyNames="MaTour" DataSourceID="dsChiTietTour">
            <ItemTemplate>
                <div class="row g-4">
                    <div class="col-md-5">
                        <img src='<%# ResolveUrl("~/Hinh_Tour/" + Eval("Hinh")) %>'
                             alt='<%# Eval("TenTour") %>'
                             class="img-fluid rounded-3 shadow-sm" />
                    </div>
                    <div class="col-md-7">
                        <h2 class="fw-bold" style="color: #8f0018;"><%# Eval("TenTour") %></h2>
                        <p class="text-muted"><%# Eval("ChuongTrinh") %></p>
                        <p><strong>Số ngày:</strong> <%# Eval("Songay") %> ngày</p>
                        <p><strong>Đơn giá:</strong> <%# string.Format("{0:N0} đ", Eval("Dongia")) %></p>
                        <a href="XemTour.aspx" class="btn btn-outline-danger mt-2">Quay lại danh sách</a>
                    </div>
                </div>
            </ItemTemplate>
            <EmptyDataTemplate>
                <div class="alert alert-warning">Không tìm thấy thông tin tour.</div>
            </EmptyDataTemplate>
        </asp:FormView>

        <asp:SqlDataSource ID="dsChiTietTour" runat="server"
            ConnectionString="<%$ ConnectionStrings:QlTourDBConnectionString %>"
            SelectCommand="SELECT [MaTour], [TenTour], [ChuongTrinh], [Songay], [Dongia], [Hinh] FROM [Tour] WHERE [MaTour] = @MaTour">
            <SelectParameters>
                <asp:QueryStringParameter Name="MaTour" QueryStringField="id" Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>
    </div>
</asp:Content>
