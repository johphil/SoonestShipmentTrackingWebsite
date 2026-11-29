<%@ Page Language="C#" MasterPageFile="~/Views/Site.Master" AutoEventWireup="true" CodeBehind="Shipments.aspx.cs" Inherits="SoonestShipmentTrackingWebsite.Views.Admin.Shipments" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">Shipments</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
<div class="section app-section">
    <div class="container">
        <div class="card-panel">
            <div class="page-head">
                <div>
                    <div class="page-heading">Shipments</div>
                    <div class="page-subheading">Search, or filter by status using the chips below. Newest activity first.</div>
                </div>
                <div class="quick-find" role="search">
                    <input id="quickFind" type="search" class="form-control" data-target="<%= ResolveUrl("~/Views/Admin/Shipments.aspx") %>" value="<%: Request.QueryString["q"] %>" placeholder="Find shipment: control no., name, phone, container" aria-label="Find a shipment" autocomplete="off" />
                    <button type="button" id="quickFindGo" class="btn btn-primary">Search</button>
                </div>
            </div>
            <asp:Literal ID="litStatusChips" runat="server" />
            <div class="table-scroll">
            <asp:GridView ID="gvShipments" runat="server" AutoGenerateColumns="false" CssClass="data-grid data-grid-shipments" GridLines="None"
                            AllowPaging="true" PageSize="20" OnPageIndexChanging="gvShipments_PageIndexChanging" PagerStyle-CssClass="grid-pager"
                EmptyDataText="No shipments match this view.">
                <Columns>
                    <asp:TemplateField HeaderText="Shipment">
                        <ItemTemplate><%# SoonestShipmentTrackingWebsite.Helpers.StatusDisplayHelper.ShipmentCell(Eval("ControlNumber"), Eval("ShipmentType"), Eval("CreatedDate")) %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Customer">
                        <ItemTemplate><%# SoonestShipmentTrackingWebsite.Helpers.StatusDisplayHelper.PartyCell(Eval("CustomerName"), Eval("CustomerEmail")) %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Area">
                        <ItemTemplate><%# SoonestShipmentTrackingWebsite.Helpers.StatusDisplayHelper.RegionAreaCell(Eval("RegionArea")) %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Route / Container">
                        <ItemTemplate><%# SoonestShipmentTrackingWebsite.Helpers.StatusDisplayHelper.RouteCell(Eval("ShipmentType"), Eval("BranchOrigin"), Eval("ContainerNumber"), Eval("PackingList"), Eval("RegionArea"), Eval("RecipientAddress")) %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Cargo">
                        <ItemTemplate><%# SoonestShipmentTrackingWebsite.Helpers.StatusDisplayHelper.CargoCell(Eval("PackageDescription"), Eval("WeightKg")) %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate><%# SoonestShipmentTrackingWebsite.Helpers.StatusDisplayHelper.StatusCell(Eval("CurrentStatus"), Eval("IssueReported"), Eval("IsIssueResolved")) %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Est. Delivery">
                        <ItemTemplate><%# SoonestShipmentTrackingWebsite.Helpers.StatusDisplayHelper.EtaCell(Eval("EstimatedDeliveryDate"), Eval("CurrentStatus")) %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Updated">
                        <ItemTemplate><%# SoonestShipmentTrackingWebsite.Helpers.StatusDisplayHelper.UpdatedCell(Eval("UpdatedDate")) %></ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="">
                        <ItemStyle CssClass="col-action" />
                        <ItemTemplate>
                            <asp:HyperLink runat="server" NavigateUrl='<%# "~/Views/Admin/UpdateStatus.aspx?id=" + Eval("Id") %>' CssClass="btn btn-sm" Text="Update status" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
            </div>
        </div>
    </div>
</div>
<script>
(function () {
    var input = document.getElementById('quickFind'), go = document.getElementById('quickFindGo');
    if (!input || !go) return;
    function run() {
        var u = new URL(input.getAttribute('data-target'), window.location.href);
        if (window.location.pathname.toLowerCase() === u.pathname.toLowerCase()) {
            u = new URL(window.location.href);
            u.searchParams.delete('page');
        }
        var v = input.value.trim();
        if (v) u.searchParams.set('q', v); else u.searchParams.delete('q');
        window.location.href = u.toString();
    }
    go.addEventListener('click', run);
    input.addEventListener('keydown', function (e) { if (e.key === 'Enter') { e.preventDefault(); run(); } });
})();
</script>
</asp:Content>
