<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="QTTour.aspx.cs" Inherits="WebDuLich.QTTour" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <style>
        .tour-page {
            background: linear-gradient(180deg, #fff8eb 0%, #ffefd2 100%);
            border: 2px solid #e63946;
            border-radius: 14px;
            box-shadow: 0 10px 28px rgba(217, 4, 41, 0.16);
        }

        .tour-title {
            color: #b8001f;
            text-shadow: 0 1px 0 #fff5e1;
            letter-spacing: 0.3px;
        }

        .tour-search-box .form-control {
            background-color: #fffdf8;
            border: 2px solid #e63946;
            color: #5c0b16;
            font-weight: 500;
        }

        .tour-search-box .form-control:focus {
            border-color: #9b001a;
            box-shadow: 0 0 0 0.22rem rgba(230, 57, 70, 0.28);
        }

        .btn-red-pop {
            background: linear-gradient(135deg, #ff1e42 0%, #b8001f 100%);
            border: 1px solid #8f0018;
            color: #fff8eb;
            font-weight: 600;
        }

        .btn-red-pop:hover {
            background: linear-gradient(135deg, #e00b2d 0%, #7d0015 100%);
            color: #ffffff;
        }

        .tour-card-wrap {
            background-color: #fffaf0;
            border: 2px solid #e63946;
            border-radius: 12px;
        }

        .tour-grid thead th {
            background: linear-gradient(90deg, #c90022 0%, #ef233c 100%) !important;
            color: #fff7e6 !important;
            border-color: #9b001a !important;
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 0.4px;
        }

        .tour-grid tbody tr {
            background-color: #fff9ec;
        }

        .tour-grid tbody tr:nth-child(even) {
            background-color: #ffe9c7;
        }

        .tour-grid tbody tr:hover {
            background-color: #ffd5d8 !important;
        }

        .tour-grid td,
        .tour-grid th {
            border-color: #f0a8a8 !important;
        }

        .tour-grid img {
            width: 156px;
            height: 98px;
            object-fit: cover;
            border-radius: 8px;
            border: 3px solid #d90429;
            background-color: #fff8eb;
        }

        .btn-cream-edit {
            background-color: #ffe3b3;
            border: 1px solid #c90022;
            color: #8f0018;
            font-weight: 600;
        }

        .btn-cream-edit:hover {
            background-color: #ffd085;
            color: #5c0b16;
        }

        .btn-crimson-del {
            background-color: #c90022;
            border: 1px solid #7d0015;
            color: #fff8eb;
            font-weight: 600;
        }

        .btn-crimson-del:hover {
            background-color: #8f0018;
            color: #ffffff;
        }
    </style>

    <div class="container py-4">
        <div class="tour-page p-4">
            <div class="d-flex flex-wrap justify-content-between align-items-center mb-3 pb-2 border-bottom border-danger-subtle gap-2">
                <h2 class="h3 mb-0 fw-bold tour-title">Trang quản trị tour</h2>
                
            </div>

            <div class="row g-2 mb-3 tour-search-box">
                <div class="col-md-6 col-lg-5">
                    <div class="input-group">
                        <asp:TextBox ID="txtTim" runat="server" CssClass="form-control" placeholder="Nhập tên tour cần tìm..." />
                        <asp:Button ID="btnTim" runat="server" Text="Tìm" OnClick="btnTim_Click" CssClass="btn btn-red-pop px-4" />
                    </div>
                </div>
            </div>

            <div class="table-responsive tour-card-wrap">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="MaTour"
                    DataSourceID="dsDuLich"
                    EmptyDataText="Không tìm thấy tour nào."
                    CssClass="table table-bordered align-middle mb-0 tour-grid"
                    GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="TenTour" HeaderText="Tên Tour" SortExpression="TenTour">
                            <ItemStyle CssClass="fw-semibold" Width="220px" ForeColor="#6b0816" />
                        </asp:BoundField>

                        <asp:ImageField DataImageUrlField="Hinh"
                            DataImageUrlFormatString="~/Hinh_tour/{0}"
                            ReadOnly="True"
                            HeaderText="Hình ảnh">
                            <ItemStyle Width="176px" CssClass="text-center" />
                        </asp:ImageField>

                        <asp:TemplateField HeaderText="Đơn Giá">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtDonGia" runat="server" Text='<%# Bind("Dongia") %>' TextMode="Number" min="1"></asp:TextBox>
                                <asp:RangeValidator ID="rvDonGia" runat="server" ControlToValidate="txtDonGia" Display="Dynamic" ErrorMessage="Giá Trị Phải Từ 1000000 đến 1000000000 đồng" ForeColor="Red" MaximumValue="1000000000" MinimumValue="1000" Type="Integer">(*)</asp:RangeValidator>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label2" runat="server" Text='<%# Eval("Dongia", "{0:#,##0 đồng}") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Số Ngày">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtSoNgay" runat="server" Text='<%# Bind("Songay") %>' TextMode="Number" min="1" max="365"></asp:TextBox>
                                <asp:RangeValidator ID="rvSoNgay" runat="server" ControlToValidate="txtSoNgay" Display="Dynamic" ErrorMessage="Số Ngày Phải Từ 1 Và Nhỏ Hơn 365 ngày" ForeColor="Red" MaximumValue="365" MinimumValue="1" Type="Integer">(*)</asp:RangeValidator>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("Songay") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Thao tác">
                            <ItemStyle CssClass="text-nowrap text-center" Width="154px" />
                            <EditItemTemplate>
                                <div class="btn-group btn-group-sm" role="group">
                                    <asp:Button ID="btnGhi" runat="server" CommandName="Update" Text="Ghi" CssClass="btn btn-success fw-semibold" />
                                    <asp:Button ID="btnKhong" runat="server" CommandName="Cancel" Text="Không" CssClass="btn btn-cream-edit" CausesValidation="False" />
                                </div>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <div class="btn-group btn-group-sm" role="group">
                                    <asp:Button ID="btnSua" runat="server" CommandName="Edit" Text="Sửa" CssClass="btn btn-cream-edit" />
                                    <asp:Button ID="btnXoa" runat="server" CommandName="Delete" Text="Xóa" CssClass="btn btn-crimson-del"
                                        OnClientClick="return confirm('Bạn có chắc muốn xóa tour này?');" />
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>

            <asp:SqlDataSource ID="dsDuLich" runat="server"
                ConnectionString="<%$ ConnectionStrings:QlTourDBConnectionString %>"
                SelectCommand="SELECT [MaTour], [TenTour], [ChuongTrinh], [Songay], [Dongia], [MDD], [Hinh] FROM [Tour] WHERE (@TenTour IS NULL OR @TenTour = '' OR [TenTour] LIKE N'%' + @TenTour + N'%')"
                DeleteCommand="DELETE FROM [Tour] WHERE [MaTour] = @MaTour"
                InsertCommand="INSERT INTO [Tour] ([TenTour], [ChuongTrinh], [Songay], [Dongia], [MDD], [Hinh]) VALUES (@TenTour, @ChuongTrinh, @Songay, @Dongia, @MDD, @Hinh)"
                UpdateCommand="UPDATE [Tour] SET [TenTour] = @TenTour, [Dongia] = @Dongia, [Songay] = @Songay WHERE [MaTour] = @MaTour">
                <SelectParameters>
                    <asp:ControlParameter ControlID="txtTim" Name="TenTour" PropertyName="Text" Type="String" ConvertEmptyStringToNull="false" />
                </SelectParameters>
                <DeleteParameters>
                    <asp:Parameter Name="MaTour" Type="Int32" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="TenTour" Type="String" />
                    <asp:Parameter Name="ChuongTrinh" Type="String" />
                    <asp:Parameter Name="Songay" Type="Int16" />
                    <asp:Parameter Name="Dongia" Type="Int32" />
                    <asp:Parameter Name="MDD" Type="Int32" />
                    <asp:Parameter Name="Hinh" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="TenTour" Type="String" />
                    <asp:Parameter Name="Dongia" Type="Int32" />
                    <asp:Parameter Name="Songay" Type="Int16" />
                    <asp:Parameter Name="MaTour" Type="Int32" />
                </UpdateParameters>
            </asp:SqlDataSource>
        </div>
    </div>
    <asp:ValidationSummary ID="vsBaoLoi" runat="server" ShowMessageBox="True" ShowSummary="False" />
</asp:Content>
