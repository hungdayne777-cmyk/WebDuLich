<%@ Page Title="Thêm mới tour" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="ThemTour.aspx.cs" Inherits="WebDuLich.ThemTour" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <link href="Content/site.css" rel="stylesheet" />

    <div class="container py-2">
        <div class="add-tour-card">
            <div class="add-tour-header">
                Thêm mới tour
            </div>

            <div class="add-tour-body">
                <asp:ValidationSummary ID="vsThemTour" runat="server"
                    CssClass="alert alert-danger border-danger mb-4"
                    HeaderText="Vui lòng kiểm tra lại:" />

                <div class="form-group">
                    <label for="<%= ddlDiaDiem.ClientID %>" class="add-tour-label">Địa điểm</label>
                    <asp:DropDownList ID="ddlDiaDiem" runat="server"
                        CssClass="form-control custom-select tour-input"
                        DataSourceID="dsDiaDiem"
                        DataTextField="TenDiaDiem"
                        DataValueField="MDD"
                        AppendDataBoundItems="false" />
                </div>

                <div class="form-group">
                    <label for="<%= txtTenTour.ClientID %>" class="add-tour-label">Tên tour</label>
                    <asp:TextBox ID="txtTenTour" runat="server" CssClass="form-control tour-input"
                        placeholder="Ví dụ: Đà Nẵng - Hội An - Huế" />
                    <asp:RequiredFieldValidator ID="rfvTenTour" runat="server"
                        ControlToValidate="txtTenTour"
                        ErrorMessage="Vui lòng nhập tên tour"
                        Display="Dynamic"
                        CssClass="text-danger small font-weight-bold mt-1" >(*)</asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <label for="<%= txtChuongTrinh.ClientID %>" class="add-tour-label">Chương trình</label>
                    <asp:TextBox ID="txtChuongTrinh" runat="server" TextMode="MultiLine" Rows="5"
                        CssClass="form-control tour-input"
                        placeholder="Nhập lịch trình / nội dung tour..." />
                </div>

                <div class="form-row">
                    <div class="form-group col-md-6">
                        <label for="<%= txtSoNgay.ClientID %>" class="add-tour-label">Số ngày</label>
                        <asp:TextBox ID="txtSoNgay" runat="server" TextMode="Number" min="1" max="365"
                            CssClass="form-control tour-input" placeholder="Ví dụ: 3" />
                    <asp:RequiredFieldValidator ID="rfvTenTour0" runat="server"
                        ControlToValidate="txtSoNgay"
                        ErrorMessage="Vui lòng nhập số ngày"
                        Display="Dynamic"
                        CssClass="text-danger small font-weight-bold mt-1" >(*)</asp:RequiredFieldValidator>
                        <asp:RangeValidator ID="rvSoNgay" runat="server"
                            ControlToValidate="txtSoNgay" Type="Integer"
                            MinimumValue="1" MaximumValue="365"
                            ErrorMessage="Số ngày phải từ 1 đến 365"
                            Display="Dynamic" CssClass="text-danger small font-weight-bold mt-1" >(*)</asp:RangeValidator>
                    </div>

                    <div class="form-group col-md-6">
                        <label for="<%= txtDonGia.ClientID %>" class="add-tour-label">Đơn giá</label>
                        <asp:TextBox ID="txtDonGia" runat="server" TextMode="Number" min="1000" step="1000"
                            CssClass="form-control tour-input" placeholder="Ví dụ: 3500000" />
                    <asp:RequiredFieldValidator ID="rfvTenTour1" runat="server"
                        ControlToValidate="txtDonGia"
                        ErrorMessage="Vui lòng nhập đơn giá"
                        Display="Dynamic"
                        CssClass="text-danger small font-weight-bold mt-1" >(*)</asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cvDonGia" runat="server"
                            ControlToValidate="txtDonGia" Operator="DataTypeCheck" Type="Integer"
                            ErrorMessage="Đơn giá phải là số"
                            Display="Dynamic" CssClass="text-danger small font-weight-bold mt-1" >(*)</asp:CompareValidator>
                    </div>
                </div>

                <div class="form-group">
                    <label for="<%= fuHinh.ClientID %>" class="add-tour-label">Hình đại diện</label>
                    <div class="tour-file-box">
                        <asp:FileUpload ID="fuHinh" runat="server" CssClass="form-control-file" accept="image/*" />
                    </div>
                </div>

                <div class="d-flex flex-wrap align-items-center mt-4" style="gap: 10px;">
                    <asp:Button ID="btnThem" runat="server" Text="Thêm" CssClass="btn btn-add-tour" OnClick="btnThem_Click" />
                    <a href="QTTour.aspx" class="btn btn-back-tour">Quay lại</a>
                </div>

                <asp:SqlDataSource ID="dsDiaDiem" runat="server"
                    ConnectionString="<%$ ConnectionStrings:QlTourDBConnectionString %>"
                    SelectCommand="SELECT * FROM [DiaDiem]" />

                <asp:SqlDataSource ID="dsDuLich" runat="server"
                    ConnectionString="<%$ ConnectionStrings:QlTourDBConnectionString %>"
                    SelectCommand="SELECT [MaTour], [TenTour], [ChuongTrinh], [Songay], [Dongia], [MDD], [Hinh] FROM [Tour]"
                    InsertCommand="INSERT INTO [Tour] ([TenTour], [ChuongTrinh], [Songay], [Dongia], [MDD], [Hinh]) VALUES (@TenTour, @ChuongTrinh, @Songay, @Dongia, @MDD, @Hinh)">
                    <InsertParameters>
                        <asp:Parameter Name="TenTour" Type="String" />
                        <asp:Parameter Name="ChuongTrinh" Type="String" />
                        <asp:Parameter Name="Songay" Type="Int16" />
                        <asp:Parameter Name="Dongia" Type="Int32" />
                        <asp:Parameter Name="MDD" Type="Int32" />
                        <asp:Parameter Name="Hinh" Type="String" />
                    </InsertParameters>
                </asp:SqlDataSource>
            </div>
        </div>
    </div>
</asp:Content>
