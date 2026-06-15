{include file="sections/header.tpl"}

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>
    table.table thead tr {
        color: #000000;
        text-align: center;
        font-size: 16px;
    }
    table.table th, table.table td {
        padding: 15px;
        border: 1px solid #ccc;
        vertical-align: middle;
        text-align: center;
        min-height: 40px;
    }
    table.table tbody tr:nth-child(odd) {
        background-color: #f9f9f9;
    }
    table.table tbody tr td, table.table thead tr th {
        line-height: 3;
    }
    table.table tbody tr:nth-child(even) {
        background-color: #eef3f7;
    }
    table.table tbody tr:hover {
        background-color: #d0e7ff;
        color: #000;
    }
    .nav-tabs > li > a {
        font-size: 13px;
        padding: 10px 15px;
    }

    .nav-tabs > li.active > a, .nav-tabs > li.active > a:hover, .nav-tabs > li.active > a:focus {
        border: 3px solid #dddddd;
        border-bottom-color: transparent;
        cursor: default;
    }
</style>

<div class="row">
    <div class="col-sm-12">
        <div class="panel panel-hovered mb20 panel-default">
            <div class="panel-heading">{$_L['Manage_Accounts']}</div>
            <div class="panel-body">
                <form method="POST" action="{$_url}customers/manage-pppoe">
                    <div class="row">
                        <div class="col-md-4" style="width:132px">
                            <a href="{$_url}customers/add" class="btn btn-primary btn-block waves-effect" style="background:rgb(11, 12, 12); border-radius:5px;"><i class="ion ion-android-add"> </i> {$_L['Add_Contacts']}</a>
                        </div>
                        <div class="col-md-4" style="width:185px">
                            <button type="submit" value="edit" name="myBut" class="btn btn-primary btn-block waves-effect" style="background: #005E90; border-radius:5px"><i class="ion ion-android-add"> </i> {'Change Password'}</button>
                        </div>
                        <div class="col-md-4" style="width:125px">
                            <button type="submit" value="my1" name="myBut" class="btn btn-primary btn-block waves-effect" style="background: #FF0000; border-radius:5px"><i class="ion ion-android-add"> </i> {$_L['Disable_Contact']}</button>
                        </div>
                        <div class="col-md-4" style="width:125px">
                            <button type="submit" value="my2" name="myBut" class="btn btn-primary btn-block waves-effect" style="background: #008BA1; border-radius:5px"><i class="ion ion-android-add"> </i> {$_L['Activate_Contacts']}</button>
                        </div>
                        <div class="col-md-4" style="width:142px">
                            <button type="submit" value="my3" name="myBut" class="btn btn-primary btn-block waves-effect" style="background: #FF0000; border-radius:5px"><i class="ion ion-android-add"> </i> {$_L['Deactivate_Contacts']}</button>
                        </div>
                        <div class="col-md-4" style="width:135px">
                            <button type="submit" value="recharge" name="myBut" class="btn btn-primary btn-block waves-effect" style="background: #005E90; border-radius:5px"><i class="ion ion-android-add"> </i> Recharge</button>
                        </div>
                        <div class="col-md-4" style="width:155px">
                            <button type="submit" value="mac" name="myBut" class="btn btn-primary btn-block waves-effect" style="background: #02830d; border-radius:5px"><i class="ion ion-android-add"> </i> Change MAC</button>
                        </div>
                    </div>
                    <br>
                    <div style="height:3px; width:100%; background:#003164; margin-top:25px;"></div>

                    <!-- Search bar -->
                    <div class="col-md-4" style="margin-top:15px">
                        <div class="input-group">
                            <div class="input-group-addon" style="background:#003164">
                                <span class="fa fa-search"></span>
                            </div>
                            <input type="text" name="username" class="form-control" placeholder="{$_L['Search_by_Username']}...">
                            <div class="input-group-btn">
                                <button class="btn" type="submit" name="myBut" value="searchname" style="background:#003164; color:white;">{$_L['Search']}</button>
                                <button class="btn" type="submit" name="myBut" value="searchid" style="background:#5991cc; color:white;">Search By ID</button>
                            </div>
                        </div>
                    </div>

                    <!-- Filter Tabs -->
                    <ul class="nav nav-tabs" id="filterTabs" style="margin: 70px 0 20px 0;
                    font-weight:
                    bold;
                    background: rgba(0, 0, 0, 0.03);">
                        <li class="active"><a href="#" data-range="all" style="color:black;"><i class="fa-solid fa-users"></i> All</a></li>
                        <li><a href="#" data-range="1" style="color:#ffc107;"><i class="fas fa-hourglass-end"></i> Expiring (1 Day)</a></li>
                        <li><a href="#" data-range="3" style="color:#17a2b8;"><i class="fa-solid fa-hourglass-half"></i> Expiring (3 Days)</a></li>
                        <li><a href="#" data-range="7" style="color:#007bff;"><i class="fa-solid fa-hourglass-end"></i> Expiring (1 Week)</a></li>
                        <li><a href="#" data-range="14" style="color:#28a745;"><i class="fa-solid fa-hourglass-half"></i> Expiring (2 Weeks)</a></li>
                        <li><a href="#" data-range="30" style="color:purple;"><i class="fa-solid fa-hourglass"></i> Expiring (30 Days)</a></li>
                        <li><a href="#" data-range="expired" style="color:#dc3545;"><i class="fa fa-users-slash"></i> Expired</a></li>
                    </ul>

                    <!-- Data Table -->
                    <table class="table table-bordered table-striped" id="customerTable">
                        <thead>
                        <tr>
                            <th>{$_L['SN']}</th>
                            <th>Username</th>
                            <th>Profile</th>
                            <th>Full Name</th>
                            <th>{$_L['Status']}</th>
                            <th>Expire On</th>
                            <th>Action</th>
                        </tr>
                        </thead>
                        <tbody style="font-size:13px;">
                        {foreach $d as $ds}
                            <tr data-last-login="{$ds['last_login']}" data-validity="{$ds['validity']}" data-validity-unit="{$ds['validity_unit']}">
                                <td><input type="checkbox" name="delete_id[]" value="{$ds['id']}"></td>
                                <td>{$ds['username']}</td>
                                <td>{$ds['profile']}</td>
                                <td>{$ds['fullname']}</td>
                                <td>{$ds['status']}d</td>
                                <td>
                                    {if ($ds['validity_unit'] eq 'h')}
                                        {assign var="acctstarttime" value=$ds['last_login']}
                                        {assign var="modified_date" value=$acctstarttime|strtotime}
                                        {assign var="modified_date" value=$modified_date+$ds['validity']*60*60}
                                        {if empty($ds['last_login'])}
                                            N/A
                                        {else}
                                            {$modified_date|date_format:"%Y-%m-%d %H:%M:%S"}
                                        {/if}
                                    {else}
                                        {assign var="acctstarttime" value=$ds['last_login']}
                                        {assign var="modified_date" value=$acctstarttime|strtotime}
                                        {assign var="modified_date" value=$modified_date+$ds['validity']*24*60*60}
                                        {if empty($ds['last_login'])}
                                            N/A
                                        {else}
                                            {$modified_date|date_format:"%Y-%m-%d %H:%M:%S"}
                                        {/if}
                                    {/if}
                                </td>
                                <td>
                                    <a href="{$_url}customers/edit/{$ds['id']}" class="btn btn-xs btn-info">Edit</a>
                                    <button type="submit" value="my1" name="myBut" class="btn btn-xs btn-danger"
                                            onclick="this.closest('tr').querySelector('input[type=checkbox]').checked = true;">Delete</button>
                                </td>
                            </tr>
                        {/foreach}
                        </tbody>
                    </table>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        const tabs = document.querySelectorAll("#filterTabs a");
        const rows = document.querySelectorAll("#customerTable tbody tr");

        tabs.forEach(tab => {
            tab.addEventListener("click", function (e) {
                e.preventDefault();
                document.querySelector("#filterTabs .active").classList.remove("active");
                this.parentElement.classList.add("active");
                const range = this.getAttribute("data-range");
                const today = new Date();

                rows.forEach(row => {
                    if (range === "all") {
                        // Show all rows when "All" is clicked
                        row.style.display = "";
                        return;
                    }

                    const lastLogin = row.getAttribute("data-last-login");
                    const validity = parseInt(row.getAttribute("data-validity"));
                    const validityUnit = row.getAttribute("data-validity-unit");

                    if (!lastLogin || isNaN(validity)) {
                        row.style.display = "none";
                        return;
                    }

                    const lastLoginDate = new Date(lastLogin);
                    let expiryDate;
                    if (validityUnit === "h") {
                        expiryDate = new Date(lastLoginDate.getTime() + validity * 60 * 60 * 1000);
                    } else {
                        expiryDate = new Date(lastLoginDate.getTime() + validity * 24 * 60 * 60 * 1000);
                    }

                    const diffDays = Math.floor((expiryDate - today) / (1000 * 60 * 60 * 24));

                    let show = false;
                    if (range === "expired") {
                        show = expiryDate < today;
                    } else {
                        show = diffDays >= 0 && diffDays <= parseInt(range);
                    }
                    row.style.display = show ? "" : "none";
                });
            });
        });
    });
</script>

{include file="sections/footer.tpl"}