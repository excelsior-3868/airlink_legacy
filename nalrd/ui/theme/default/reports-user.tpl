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
    .customer-search-container {
        position: relative;
        margin-bottom: 15px;
    }
    #customer_dropdown {
        position: absolute;
        width: 100%;
        max-height: 200px;
        overflow-y: auto;
        background-color: white;
        border: 1px solid #ced6e0;
        border-radius: 0 0 8px 8px;
        z-index: 100;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        display: none;
    }
    .customer-item {
        padding: 10px;
        cursor: pointer;
        border-bottom: 1px solid #f1f2f6;
    }
    .customer-item:hover {
        background-color: #d0e7ff;
    }
</style>

<div class="row">
    <div class="col-sm-12 col-md-6">
        <div class="panel panel-default panel-hovered panel-stacked mb30">
            <div class="panel-heading">{$_L['User_Reports']}</div>
            <div class="panel-body">
                <form class="form-horizontal" method="post" role="form" action="{$_url}reports/user-view">
                    <div class="form-group">
                        <label class="col-md-3 control-label">{$_L['Select_Customer']}</label>
                        <div class="col-md-9">
                            <div class="customer-search-container">
                                <input type="text" id="customer_search" class="form-control" placeholder="Type at least 3 letters to search users">
                                <div id="customer_dropdown">
                                    {foreach $c as $cs}
                                        <div class="customer-item" onclick="selectCustomer('{$cs.id}', '{$cs.username}')">
                                            {$cs.username} - {$cs.fullname}
                                        </div>
                                    {/foreach}
                                </div>
                            </div>
                            <input type="hidden" id="user_id" name="user_id">
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-md-3 control-label">{$_L['From_Date']}</label>
                        <div class="col-md-9">
                            <div class="input-group date" id="datepicker1">
                                <input type="text" class="form-control" value="{$tdate}" name="fdate" id="fdate">
                                <span class="input-group-addon ion ion-calendar"></span>
                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-md-3 control-label">{$_L['To_Date']}</label>
                        <div class="col-md-9">
                            <div class="input-group date" id="datepicker2">
                                <input type="text" class="form-control" value="{$mdate}" name="tdate" id="tdate">
                                <span class="input-group-addon ion ion-calendar"></span>
                            </div>
                        </div>
                    </div>

                    <div class="form-group">
                        <div class="col-sm-offset-3 col-sm-9">
                            <button type="submit" id="submit" class="btn btn-primary" disabled>{$_L['View_Reports']}</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const searchInput = document.getElementById('customer_search');
        const dropdown = document.getElementById('customer_dropdown');
        const items = dropdown.querySelectorAll('.customer-item');
        const submitButton = document.getElementById('submit');

        // Show/hide dropdown based on input
        searchInput.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();

            if (searchTerm.length < 3) {
                dropdown.style.display = 'none';
                return;
            }

            let anyVisible = false;

            items.forEach(function(item) {
                const text = item.textContent.toLowerCase();
                if (text.includes(searchTerm)) {
                    item.style.display = 'block';
                    anyVisible = true;
                } else {
                    item.style.display = 'none';
                }
            });

            dropdown.style.display = anyVisible ? 'block' : 'none';
        });

        // Hide dropdown when clicking outside
        document.addEventListener('click', function(e) {
            if (e.target !== searchInput) {
                dropdown.style.display = 'none';
            }
        });

        // Show dropdown when clicking on input
        searchInput.addEventListener('click', function() {
            const searchTerm = this.value.toLowerCase();
            if (searchTerm.length >= 3) {
                dropdown.style.display = 'block';
            }
        });
    });

    // Select customer function
    function selectCustomer(id, username) {
        document.getElementById('customer_search').value = username;
        document.getElementById('user_id').value = id;
        document.getElementById('customer_dropdown').style.display = 'none';
        document.getElementById('submit').disabled = false;
    }
</script>

{include file="sections/footer.tpl"}