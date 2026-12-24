<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="QTTour.aspx.cs" Inherits="WebDuLich.QTTour" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">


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
                    GridLines="None" AllowPaging="True" PageSize="5"
                     OnRowUpdated="GridView1_RowUpdated"
                    OnRowDeleted="GridView1_RowDeleted">
                    <Columns>
                        <asp:BoundField DataField="TenTour" HeaderText="Tên Tour" SortExpression="TenTour" ReadOnly="True">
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
                UpdateCommand="UPDATE [Tour] SET  [Dongia] = @Dongia, [Songay] = @Songay WHERE [MaTour] = @MaTour">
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
