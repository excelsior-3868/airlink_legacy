{include file="sections/header.tpl"}

<style>
    table.table thead tr {
        color: #000000;
        text-align: center;
        font-size: 14px;
    }
    table.table th, table.table td {
        padding: 13px;
        border: 1px solid #ccc;
        vertical-align: middle;
        text-align: center;
        min-height: 35px;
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
        font-size: 12px;
        padding: 10px 15px;
    }
    .nav-tabs > li.active > a, .nav-tabs > li.active > a:hover, .nav-tabs > li.active > a:focus {
        border: 3px solid #dddddd;
        border-bottom-color: transparent;
        cursor: default;
    }
</style>

<div class="row">
    <div class="col-md-12">
        <div class="invoice-wrap">
            <div class="clearfix invoice-head">
                <h3 class="brand-logo text-uppercase text-bold left mt15">
                    <span class="text">{$_L['User_Reports']}</span>
                </h3>
            </div>
            <div class="clearfix invoice-subhead mb20">
                <div class="group clearfix left">
                    <p class="text-bold mb5">{$_L['All_Transactions_for_Customer']}:</p>
                    <p class="small">{$customer['fullname']} ({$customer['username']}) [{date( $_c['date_format'], strtotime($fdate))} - {date( $_c['date_format'], strtotime($tdate))}]</p>
                </div>
                <div class="group clearfix right">
                    <form method="post" action="{$_url}export/print-by-user" target="_blank">
                        <input type="hidden" name="user_id" value="{$customer['id']}">
                        <input type="hidden" name="fdate" value="{$fdate}">
                        <input type="hidden" name="tdate" value="{$tdate}">
                        <button type="submit" class="btn btn-default"><i class="fa fa-print"></i> {$_L['Export_for_Print']}</button>
                    </form>
                    <form method="post" action="{$_url}export/pdf-by-user" target="_blank">
                        <input type="hidden" name="user_id" value="{$customer['id']}">
                        <input type="hidden" name="fdate" value="{$fdate}">
                        <input type="hidden" name="tdate" value="{$tdate}">
                        <button type="submit" class="btn btn-default"><i class="fa fa-file-pdf-o"></i> {$_L['Export_to_PDF']}</button>
                    </form>
                </div>
            </div>
            <table class="table table-bordered invoice-table mb10">
                <thead>
                <tr>
                    <th>{$_L['Username']}</th>
                    <th>{$_L['Type']}</th>
                    <th>{$_L['Plan_Name']}</th>
                    <th>{$_L['Plan_Price']}</th>
                    <th>{$_L['Created_On']}</th>
                    <th>{$_L['Expires_On']}</th>
                    <th>{$_L['Method']}</th>
                    <th>{$_L['Routers']}</th>
                </tr>
                </thead>
                <tbody>
                {foreach $d as $ds}
                    <tr>
                        <td>{$ds['username']}</td>
                        <td>{$ds['type']}</td>
                        <td>{$ds['plan_name']}</td>
                        <td class="text-right">{$_c['currency_code']} {number_format($ds['price'],0,$_c['dec_point'],$_c['thousands_sep'])}</td>
                        <td>{date($_c['date_format'], strtotime($ds['recharged_on']))} {$ds['time']}</td>
                        <td>{date($_c['date_format'], strtotime($ds['expiration']))} {$ds['time']}</td>
                        <td>{$ds['method']}</td>
                        <td>{$ds['routers']}</td>
                    </tr>
                {/foreach}
                </tbody>
            </table>

            <div class="clearfix text-right total-sum mb10">
                <h4 class="text-uppercase text-bold">{$_L['Total_Income']}:</h4>
                <h3 class="sum">{$_c['currency_code']} {number_format($dr,2,$_c['dec_point'],$_c['thousands_sep'])}</h3>
            </div>
            <p class="text-center small text-info">{$customer['username']} [{date( $_c['date_format'], strtotime($fdate))} - {date( $_c['date_format'], strtotime($tdate))}]</p>
        </div>
    </div>
</div>

{include file="sections/footer.tpl"}