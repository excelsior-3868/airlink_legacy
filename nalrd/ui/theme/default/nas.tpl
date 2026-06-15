{include file="sections/header.tpl"}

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
		font-size: 14px;
		padding: 10px 15px;
	}

	.nav-tabs > li.active > a, .nav-tabs > li.active > a:hover, .nav-tabs > li.active > a:focus {
		border: 3px solid #dddddd;
		border-bottom-color: transparent;
		cursor: default;
	}
</style>

{if ($_admin['user_type']) eq 'Admin' || ($_admin['user_type']) eq 'Sales' || ($_admin['user_type']) eq 'Regular'}
					<div class="row hidden">
						<div class="col-md-12">
							<div class="dash-head clearfix mt15 mb20">
								<div class="left">
									<h4 class="mb5 text-light">Dashboard</h4>
									<p class="small"></p>
								</div>
							</div>
						</div>
					</div>
 <h2 style="text-align:center; font-weight:bold; "> NAS Logs</h2>
<br>

<form class="form-vertical" method="POST" action="{$_url}monitornas/logs">
<h4>Select Your NAS:</h4> <select  name="serve" class="form-control" style="width:200px; margin-top:-35px; margin-left:180px;">
{foreach $p as $ps}
			<option value='{$ps['name']}'>{$ps['name']} </option>

						{/foreach}
						</select>
						<input type="submit" value="submit" style=" float:left; margin-top:-35px; background:blue; border-radius:6px; color:white; height:30px; margin-left:390px;">
</form>
<br>
  <div class="row">
                        

					
<br>
			


						
			
                  
                    
						

						
					
{/if}

{include file="sections/footer.tpl"}
