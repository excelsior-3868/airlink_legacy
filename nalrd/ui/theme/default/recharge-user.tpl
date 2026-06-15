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
	<div class="col-sm-12 col-md-12">
		<div class="panel panel-default panel-hovered panel-stacked mb30">
			<div class="panel-heading">{$_L['Recharge_Account']}</div>
			<div class="panel-body">
				<form class="form-horizontal" method="post" role="form" action="{$_url}prepaid/recharge-post">
					{foreach $c as $cs}
						<input type="hidden" name="id_customer" value="{$cs['id']}">
					{/foreach}
					 <div class="form-group">
								<label class="col-md-2 control-label">{$_L['Select_Account']}</label>
								<div class="col-md-6">
									<select id="personSelect" name="id_customer" style="width: 100%" data-placeholder="Select a customer...">
											{if $id eq $cs['id']}
												<option value="{$cs['id']}" selected>{$cs['username']}</option>
											{else}
												<option value="{$cs['id']}">{$cs['username']}</option>
											{/if}

									</select>
								</div>

							</div>
					<div class="form-group">
						<label class="col-md-2 control-label">{$_L['Type']}</label>
						<div class="col-md-6">
							<input type="radio" id="Hot" name="type" value="Hotspot"> {$_L['Hotspot_Plans']}
							<input type="radio" id="POE" name="type" value="PPPOE"> {$_L['PPPOE_Plans']}
						</div>
					</div>
					<div class="form-group">
						<label class="col-md-2 control-label">{$_L['Routers']}</label>
						<div class="col-md-6">
							<select id="server" name="server" class="form-control">
								<option value=''>Select Routers</option>
								{* <option value='all_router'>RADIUS</option> *}
							</select>
						</div>
					</div>

					<div class="form-group">
						<label class="col-md-2 control-label">{$_L['Service_Plan']}</label>
						<div class="col-md-6">
							<select name="plan" id="planSelect" class="form-control">
								<option value="">Select Plans</option>
								{foreach $p as $ps}
									<option value="{$ps['id']}" data-type="{$ps['type']}">{$ps['name_plan']}</option>
								{/foreach}
							</select>

						</div>
					</div>

					<div class="form-group">
						<label class="col-md-2 control-label">On Behalf Of</label>
						<div class="col-md-6">
							<select name="on_behalf_of" class="form-control">
								<option value="">Select User</option>
								{foreach $tuser as $tu}
									<option value="{$tu['username']}">{$tu['username']}</option>
								{/foreach}
							</select>
						</div>
					</div>

					<div class="form-group">
						<div class="col-lg-offset-2 col-lg-10">
							<button class="btn btn-success waves-effect waves-light"
								type="submit">{$_L['Recharge']}</button>
							Or <a href="{$_url}customers/list">{$_L['Cancel']}</a>
						</div>
					</div>
				</form>

				<!-- Billing History Section -->
				<div class="row">
					<div class="col-sm-12">
						<div class="panel panel-default panel-hovered panel-stacked mb30">
							<div class="panel-heading">{$_L['Billing_History']}</div>
							<div class="panel-body">
								<div class="table-responsive">
									<table class="table table-striped table-bordered">
										<thead>
										<tr>
											<th>{$_L['SN']}</th>
											<th>{$_L['Invoice']}</th>
											<th>{$_L['Recharged_Date']}</th>
											<th>{$_L['Plan_Name']}</th>
											<th>{$_L['Plan_Type']}</th>
											<th>{$_L['Amount']}</th>
											<th>{$_L['Behalf_Of']}</th>
										</tr>
										</thead>
										<tbody>
										{if isset($tr) && count($tr) > 0}
											{assign var='counter' value=1}
											{assign var='found_records' value=false}
											{foreach $tr as $ts}
												{foreach $c as $cs}
													{if $ts['username'] == $cs['username']}
														{assign var='found_records' value=true}
														<tr>
															<td>{$counter++}</td>
															<td>{$ts['invoice']}</td>
															<td>{$ts['recharged_on']}</td>
															<td>{$ts['plan_name']}</td>
															<td>{$ts['type']}</td>
															<td>{$ts['price']}</td>
															<td>{$ts['method']}</td>
														</tr>
													{/if}
												{/foreach}
											{/foreach}
											{if !$found_records}
												<tr>
													<td colspan="6" class="text-center">{if isset($_L['No_Records_Found'])}{$_L['No_Records_Found']}{else}No Records Found{/if}</td>
												</tr>
											{/if}
										{else}
											<tr>
												<td colspan="6" class="text-center">{if isset($_L['No_Records_Found'])}{$_L['No_Records_Found']}{else}No Records Found{/if}</td>
											</tr>
										{/if}
										</tbody>
									</table>
								</div>
							</div>
						</div>
					</div>
				</div>

			</div>
		</div>
	</div>
</div>
<script>
	document.addEventListener('DOMContentLoaded', function () {
		const hotspotRadio = document.getElementById('Hot');
		const pppoeRadio = document.getElementById('POE');
		const planSelect = document.getElementById('planSelect');

		function filterPlans(selectedType) {
			const options = planSelect.querySelectorAll('option');
			options.forEach(option => {
				const type = option.getAttribute('data-type');
				if (!type || type === selectedType) {
					option.style.display = 'block';
				} else {
					option.style.display = 'none';
				}
			});

			// Reset the selection to the first valid option
			planSelect.selectedIndex = 0;
		}

		hotspotRadio.addEventListener('change', function () {
			if (this.checked) {
				filterPlans('Hotspot');
			}
		});

		pppoeRadio.addEventListener('change', function () {
			if (this.checked) {
				filterPlans('PPPOE');
			}
		});
	});
</script>


{include file="sections/footer.tpl"}