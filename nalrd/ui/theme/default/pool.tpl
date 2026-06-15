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

					<div class="row">
						<div class="col-sm-12">
							<div class="panel panel-hovered mb20 panel-default">
								<div class="panel-heading">{$_L['Pool']}</div>
								<div class="panel-body">
									<div class="md-whiteframe-z1 mb20 text-center" style="padding: 15px">
										<div class="col-md-8">
										
											<form id="site-search" method="post" action="{$_url}pool/list/">
											<div class="input-group">
												<div class="input-group-addon">
													<span class="fa fa-search"></span>
												</div>
												<input type="text" name="name" class="form-control" placeholder="{$_L['Search_by_Name']}...">
												<div class="input-group-btn">
													<button class="btn btn-success">{$_L['Search']}</button>
												</div>
											</div>
											</form>
										</div>
										<div class="col-md-4">
											<a href="{$_url}pool/add" class="btn btn-primary btn-block waves-effect"><i class="ion ion-android-add"> </i> {$_L['New_Pool']}</a>
										</div>&nbsp;
									</div>
									<table class="table table-striped table-bordered">
										<thead>
											<tr>
												<th>{$_L['SN']}</th>
												<th>{$_L['Pool_Name']}</th>
												<th>{$_L['Range_IP']}</th>
												<th>{$_L['Routers']}</th>
												<th>{$_L['Manage']}</th>
											</tr>
										</thead>
										<tbody>
										{$no = 1}
										{foreach $d as $ds}
											<tr>
												<td align="center">{$no++}</td>
												<td>{$ds['pool_name']}</td>
												<td>{$ds['range_ip']}</td>
												<td>{$ds['routers']}</td>
												<td align="center">
													<a href="{$_url}pool/edit/{$ds['id']}" class="btn btn-warning btn-sm">{$_L['Edit']}</a>
													<a href="{$_url}pool/delete/{$ds['id']}" id="{$ds['id']}" class="btn btn-danger btn-sm cdelete">{$_L['Delete']}</a>
												</td>
											</tr>
										{/foreach}
										</tbody>
									</table>
									{$paginator['contents']}
								</div>
							</div>
						</div>
					</div>

{include file="sections/footer.tpl"}
