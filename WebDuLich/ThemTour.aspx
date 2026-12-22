<%@ Page Title="Thêm mới tour" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="ThemTour.aspx.cs" Inherits="WebDuLich.ThemTour" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <style>
        .add-tour-card {
            background: linear-gradient(180deg, #fff8eb 0%, #ffefd2 100%);
            border: 2px solid #e63946;
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 10px 28px rgba(217, 4, 41, 0.18);
        }

        .add-tour-header {
            background: linear-gradient(90deg, #8f0018 0%, #d90429 55%, #ef233c 100%);
            color: #fff7e6;
            padding: 14px 22px;
            border-bottom: 3px solid #ffd58a;
            font-weight: 800;
            letter-spacing: 0.6px;
            text-transform: uppercase;
            font-size: 1.05rem;
        }

        .add-tour-body {
            padding: 24px;
            background-color: #fffaf0;
        }

        .add-tour-label {
            color: #8f0018;
            font-weight: 700;
            margin-bottom: 6px;
            display: block;
        }

        .tour-input.form-control,
        .tour-input.custom-select {
            background-color: #fffdf8;
            border: 2px solid #e63946;
            color: #5c0b16;
            font-weight: 500;
            border-radius: 8px;
        }

        .tour-input.form-control:focus,
        .tour-input.custom-select:focus {
            border-color: #9b001a;
            box-shadow: 0 0 0 0.22rem rgba(230, 57, 70, 0.25);
            background-color: #ffffff;
        }

        .tour-file-box {
            background: linear-gradient(180deg, #fff6e5 0%, #ffe6be 100%);
            border: 2px dashed #d90429;
            border-radius: 10px;
            padding: 12px 14px;
        }

        .btn-add-tour {
            background: linear-gradient(135deg, #ff1e42 0%, #b8001f 100%);
            border: 1px solid #8f0018;
            color: #fff8eb;
            font-weight: 700;
            padding: 9px 26px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(184, 0, 31, 0.25);
            transition: all 0.2s ease;
        }

        .btn-add-tour:hover {
            background: linear-gradient(135deg, #e00b2d 0%, #7d0015 100%);
            color: #ffffff;
        }

        .btn-back-tour {
            background-color: #ffe3b3;
            border: 1px solid #c90022;
            color: #8f0018;
            font-weight: 700;
            padding: 9px 20px;
            border-radius: 8px;
        }

        .btn-back-tour:hover {
            background-color: #ffd085;
            color: #5c0b16;
        }
    </style>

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
