<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="XemTour.aspx.cs" Inherits="WebDuLich.XemTour" %>
<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    
    <link href="Content/site.css" rel="stylesheet" />

    <h2>Trang xem tour</h2>
    <p>&nbsp;</p>
    <hr />

    <div class="tour-filter-box d-flex flex-wrap align-items-center gap-2 mb-4">
        <label for="<%= ddlDiaDiem.ClientID %>" class="fw-semibold mb-0">Chọn địa điểm du lịch:</label>
        <asp:DropDownList ID="ddlDiaDiem" runat="server"
            DataSourceID="dsDiaDiem"
            DataTextField="TenDiaDiem"
            DataValueField="MDD"
            AppendDataBoundItems="true"
            AutoPostBack="true"
            CssClass="form-select w-auto">
            
            <asp:ListItem Value="0" Text="-- Tất cả địa điểm --" />
        </asp:DropDownList>

        <asp:Button ID="btnXemTour" runat="server" Text="Xem tour"
            CssClass="btn btn-danger fw-semibold px-3"
            OnClick="btnXemTour_Click" />
    </div>

   
    <asp:ListView ID="lvTour" runat="server" DataKeyNames="MaTour" DataSourceID="dsTour">
        <EmptyDataTemplate>
            <div class="alert alert-warning text-center">Không có tour nào phù hợp.</div>
        </EmptyDataTemplate>

        <LayoutTemplate>
            <div class="row g-4" id="itemPlaceholderContainer" runat="server">
                <div id="itemPlaceholder" runat="server"></div>
            </div>
            
            <div class="text-center">
                <asp:DataPager ID="DataPager1" runat="server" PageSize="5">
                    <Fields>
                        <asp:NumericPagerField />

                    </Fields>
                </asp:DataPager>

            </div>
        </LayoutTemplate>

        <ItemTemplate>
            <div class="col-12 col-md-6 col-lg-4">
                <div class="card tour-card h-100">
                    <img src='<%# ResolveUrl("/Hinh_tour/" + Eval("Hinh")) %>'
                         alt='<%# Eval("TenTour") %>'
                         class="tour-card-img" />

                    <div class="card-body d-flex flex-column">
                        <h5 class="card-title fw-bold mb-1" style="color: #8f0018;">
                            <%# Eval("TenTour") %>
                        </h5>
                        <p class="card-text text-muted small mb-3 flex-grow-1">
                            <%# Eval("ChuongTrinh") %>
                        </p>

                        <div class="d-flex align-items-center justify-content-between pt-2 border-top gap-2">
                            <div class="small text-secondary">
                                <span class="me-2"><%# Eval("Songay") %> ngày</span>
                                <span class="tour-price"><%# string.Format("{0:N0} đ", Eval("Dongia")) %></span>
                            </div>
                            <a href='<%# "XemChiTiet.aspx?id=" + Eval("MaTour") %>'
                               class="btn btn-sm btn-primary text-nowrap">
                                Xem chi tiết
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </ItemTemplate>
    </asp:ListView>

    <asp:SqlDataSource ID="dsDiaDiem" runat="server"
        ConnectionString="<%$ ConnectionStrings:QlTourDBConnectionString %>"
        SelectCommand="SELECT [MDD], [TenDiaDiem] FROM [DiaDiem]" />

    <asp:SqlDataSource ID="dsTour" runat="server"
        ConnectionString="<%$ ConnectionStrings:QlTourDBConnectionString %>"
        SelectCommand="SELECT *
                       FROM [Tour]
                       WHERE (@MDD = 0 OR [MDD] = @MDD)"
        CancelSelectOnNullParameter="false">
        <SelectParameters>
            <asp:ControlParameter Name="MDD" ControlID="ddlDiaDiem" PropertyName="SelectedValue"
                Type="String" ConvertEmptyStringToNull="false" DefaultValue="0"/>
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
