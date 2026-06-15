{include file="sections/header.tpl"}

{if ($_admin['user_type']) eq 'Admin' || ($_admin['user_type']) eq 'Sales' }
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
	<div class="row">
		<div class="col-md-3 col-sm-6">
			<div class="panel panel-default mb20 mini-box panel-hovered" style="background:#3c8dbc;">
				<div class="panel-body">
					<div class="clearfix">
						<div class="info left">
							<h5 class="text-bold mb0" style="color:white;">{$_L['total_voucher']}</h5>
							<h4 class="mt0 text-primary text-bold" style="color:white;">{$voucher_no}</h4>
						</div>
						<div class="right ion ion-card icon" style="color:white;"></div>
					</div>
				</div>
				<div class="panel-footer clearfix panel-footer-sm" style="background:#3c8dbc;">
					<p class="mt0 mb0 right"><a class="text-putih" href="{$_url}reports/by-date">{$_L['View_Reports']}</a>
					</p>
				</div>
			</div>
		</div>

		<div class="col-md-3 col-sm-6">
			<div class="panel panel-default mb20 mini-box panel-hovered" style="background:#fd8849;">
				<div class="panel-body">
					<div class="clearfix">
						<div class="info left">
							<h5 class="text-bold mb0" style="color:white;">Active Hotspot</h5>
							<h4 class="mt0 text-primary text-bold" style="color:white;">{$hotspot_count}</h4>
						</div>
						<div class="right ion ion-unlocked icon" style="color:white;"></div>
					</div>
				</div>
				<div class="panel-footer clearfix panel-footer-sm" style="background:#fd8849;">
					<p class="mt0 mb0 right"><a class="text-putih" href="{$_url}reports/by-date">{$_L['View_Reports']}</a>
					</p>
				</div>
			</div>
		</div>

		<div class="col-md-3 col-sm-6">
			<div class="panel panel-default mb20 mini-box panel-hovered" style="background:#ff6b81;">
				<div class="panel-body">
					<div class="clearfix">
						<div class="info left">
							<h5 class="text-bold mb0" style="color:white;">{$_L['used_expired_voucher']}</h5>
							<h4 class="mt0 text-primary text-bold" style="color:white;">
							{$in = 0}
							{foreach $pos as $pp}
							{$in = $in + $pp['matching_codes']}
							{{/foreach}}
							{$in}
							</h4>
						</div>
						<div class="right ion ion-locked icon" style="color:white;"></div>
					</div>
				</div>
				<div class="panel-footer clearfix panel-footer-sm" style="background:#ff6b81;">
					<p class="mt0 mb0 right"><a class="text-putih" href="{$_url}reports/by-date">{$_L['View_Reports']}</a>
					</p>
				</div>
			</div>
		</div>

		<div class="col-md-3 col-sm-6">
			<div class="panel panel-default mb20 mini-box panel-hovered" style="background:#00d1b2;">
				<div class="panel-body">
					<div class="clearfix">
						<div class="info left">
							<h5 class="text-bold mb0" style="color:white; ">{$_L['damage_returned_voucher']}</h5>
							<h4 class="mt0 text-primary text-bold" style="color:white;">0000</h4>
						</div>

					</div>
				</div>
				<div class="panel-footer clearfix panel-footer-sm" style="background:#00d1b2;">
					<p class="mt0 mb0 right"><a class="text-putih" href="{$_url}reports/by-date">{$_L['View_Reports']}</a>
					</p>
				</div>
			</div>
		</div>


		<div style="height:5px; width:100%; background:#003164; margin-top:145px;">
		</div>

		<div class="col-md-3 col-sm-6">
			<div class="panel panel-default mb20 mini-box panel-hovered" style="background:#3c8dbc;">
				<div class="panel-body">
					<div class="clearfix">
						<div class="info left">
							<h5 class="text-bold mb0" style="color:white;">Total PPPOE Users</h5>
							<h4 class="mt0 text-primary text-bold" style="color:white;">{$user_no}</h4>
						</div>
						<div class="right ion ion-ios-people icon" style="color:white;"></div>
					</div>
				</div>
				<div class="panel-footer clearfix panel-footer-sm" style="background:#3c8dbc;">
					<p class="mt0 mb0 right"><a class="text-putih" href="{$_url}reports/by-date">{$_L['View_Reports']}</a>
					</p>
				</div>
			</div>
		</div>

		<div class="col-md-3 col-sm-6">
			<div class="panel panel-default mb20 mini-box panel-hovered" style="background:#fd8849;">
				<div class="panel-body">
					<div class="clearfix">
						<div class="info left">
							<h5 class="text-bold mb0" style="color:white;">Active PPPOE </h5>
							<h4 class="mt0 text-primary text-bold" style="color:white;">{$ppp_count}</h4>
						</div>
						<div class="right ion ion-ios-eye icon" style="color:white;"></div>
					</div>
				</div>
				<div class="panel-footer clearfix panel-footer-sm" style="background:#fd8849;">
					<p class="mt0 mb0 right"><a class="text-putih" href="{$_url}reports/by-date">{$_L['View_Reports']}</a>
					</p>
				</div>
			</div>
		</div>

		<div class="col-md-3 col-sm-6">
			<div class="panel panel-default mb20 mini-box panel-hovered" style="background:#ff6b81;">
				<div class="panel-body">
					<div class="clearfix">
						<div class="info left">
							<h5 class="text-bold mb0" style="color:white;">{$_L['expired_user']}</h5>
							<h4 class="mt0 text-primary text-bold" style="color:white;">0000</h4>
						</div>
						<div class="right ion ion-trash-b icon" style="color:white;"></div>
					</div>
				</div>
				<div class="panel-footer clearfix panel-footer-sm" style="background:#ff6b81;">
					<p class="mt0 mb0 right"><a class="text-putih" href="{$_url}reports/by-date">{$_L['View_Reports']}</a>
					</p>
				</div>
			</div>
		</div>

		<div class="col-md-3 col-sm-6">
			<div class="panel panel-default mb20 mini-box panel-hovered" style="background:#00d1b2;">
				<div class="panel-body">
					<div class="clearfix">
						<div class="info left">
							<h5 class="text-bold mb0" style="color:white;">{$_L['disabled_user']}</h5>
							<h4 class="mt0 text-primary text-bold" style="color:white;">0000</h4>
						</div>
						<div class="right ion ion-eye-disabled icon" style="color:white;" ></div>
					</div>
				</div>
				<div class="panel-footer clearfix panel-footer-sm" style="background:#00d1b2;">
					<p class="mt0 mb0 right"><a class="text-putih" href="{$_url}reports/by-date">{$_L['View_Reports']}</a>
					</p>
				</div>
			</div>
		</div>
	</div>
	<div class="row"><div class="col-md-12">
			<div class="panel panel-default mb20 panel-hovered project-stats table-responsive" style="border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); border: none;">
				<div class="panel-heading" style="font-size: 20px; background: linear-gradient(to right, #003164, #004b96); color: white; text-align: right; padding: 15px; font-weight: bold; border-bottom: none;">
					POS User &nbsp;&nbsp;<i class="fas fa-user-cog"></i>
				</div>

				<div class="responsive-table-wrapper" style="overflow-x: auto; width: 100%;
				-webkit-overflow-scrolling: touch; padding: 3rem 2rem;">
					<div class="panel-body" style="padding: 0; min-width: 100%;">
						<table class="table table-striped table-hover" style="margin-bottom: 0; width: 100%; min-width: 800px;">
							<thead>
							<tr style="background-color: #ececec;">
								<th style="padding: 15px; border-bottom: 2px solid #dee2e6; font-size: 1.5rem; font-weight: 600; color: #495057;">Seller</th>
								<th style="padding: 15px; border-bottom: 2px solid #dee2e6; font-size: 1.5rem; font-weight: 600; color: #495057;">Voucher</th>
								<th style="padding: 15px; border-bottom: 2px solid #dee2e6; font-size: 1.5rem; font-weight: 600; color: #495057;">Used</th>
								<th style="padding: 15px; border-bottom: 2px solid #dee2e6; font-size: 1.5rem; font-weight: 600; color: #495057;">Stock</th>
								<th style="padding: 15px; border-bottom: 2px solid #dee2e6; font-size: 1.5rem; font-weight: 600; color: #495057;">Damage/Return</th>
							</tr>
							</thead>
							<tbody style="font-weight: 500; color: #555;">
							{$no = 1}
							{foreach $pos as $ps}
								<tr style="transition: all 0.3s ease;">
									<td style="padding: 12px 15px; vertical-align: middle;">{$ps['generated_for']}</td>
									<td style="padding: 12px 15px; vertical-align: middle;">
                                <span class="badge badge-pill" style="background-color: #e3f2fd; color: #0d47a1; padding: 8px 12px; font-size: 14px; border-radius: 20px; white-space: nowrap;">
                                    {$ps['total_generated_for']}
                                </span>
									</td>
									<td style="padding: 12px 15px; vertical-align: middle;">
                                <span class="badge badge-pill" style="background-color: #e8f5e9; color: #2e7d32; padding: 8px 12px; font-size: 14px; border-radius: 20px; white-space: nowrap;">
                                    {$ps['matching_codes']}
                                </span>
									</td>
									<td style="padding: 12px 15px; vertical-align: middle;">
                                <span class="badge badge-pill" style="background-color: #fff8e1; color: #ff8f00; padding: 8px 12px; font-size: 14px; border-radius: 20px; white-space: nowrap;">
                                    {{$ps['total_generated_for']}-{$ps['matching_codes']}-{$ps['expired_codes']}}
                                </span>
									</td>
									<td style="padding: 12px 15px; vertical-align: middle;">
                                <span class="badge badge-pill" style="background-color: #ffebee; color: #c62828; padding: 8px 12px; font-size: 14px; border-radius: 20px; white-space: nowrap;">
                                    {$ps['expired_codes']}
                                </span>
									</td>
								</tr>
							{/foreach}
							</tbody>
						</table>
					</div>
				</div>
			</div>
			<div class="panel panel-default mb20 panel-hovered project-stats">
			</div>
		</div>
		<div class="col-md-12">
			<div class="panel panel-default mb20 panel-hovered project-stats table-responsive" style="border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); border: none;">
				<div class="panel-heading" style="font-size: 20px; background: linear-gradient(to right, #003164, #004b96); color: white; text-align: right; padding: 15px; font-weight: bold; border-bottom: none;">
					Voucher Allocation Summary &nbsp;&nbsp;<i class="fas fa-user-cog"></i>
				</div>
				<div class="panel-body" style=" padding: 3rem 2rem;">
					<a href="{$_url}allocate/register_voucher" class="btn" style="background: linear-gradient(to right, #003164, #004b96); color:white; font-weight:bold; font-size:16px; border-radius: 4px; padding:8px 15px; display: inline-block; margin-bottom: 15px; text-decoration: none; transition: all 0.3s ease;">
						 Allocate Voucher
					</a>

					<div class="responsive-table-wrapper" style="overflow-x: auto; width: 100%; -webkit-overflow-scrolling: touch;">
						<table class="table table-striped table-bordered" style="margin-bottom: 0; width: 100%; min-width: 900px;">
							<thead>
							<tr style="background-color: #ececec;">
								<th style="padding: 15px; border-bottom: 2px solid #dee2e6; font-weight: 600; color: #495057; text-align: center; vertical-align: middle;">
									<input type="checkbox" style="width: 18px; height: 18px;">
								</th>
								<th style="padding: 15px; border-bottom: 2px solid #dee2e6; font-weight: 600; color: #495057;">{$_L['SN']}</th>
								<th style="padding: 15px; border-bottom: 2px solid #dee2e6; font-weight: 600; color: #495057;">Voucher Collector</th>
								<th style="padding: 15px; border-bottom: 2px solid #dee2e6; font-weight: 600; color: #495057;">Total Voucher</th>
								<th style="padding: 15px; border-bottom: 2px solid #dee2e6; font-weight: 600; color: #495057;">Used Voucher</th>
								<th style="padding: 15px; border-bottom: 2px solid #dee2e6; font-weight: 600; color: #495057;">Unused Voucher</th>
								<th style="padding: 15px; border-bottom: 2px solid #dee2e6; font-weight: 600; color: #495057;">Id Start At</th>
								<th style="padding: 15px; border-bottom: 2px solid #dee2e6; font-weight: 600; color: #495057;">Id End At</th>
							</tr>
							</thead>
							<tbody style="font-weight: 500; color: #555;">
							{$no = 1}
							{foreach $allocated as $ds}
								<tr style="transition: all 0.3s ease;">
									<td style="padding: 12px; text-align: center; vertical-align: middle;">
										<input type="checkbox" name="delete_id[]" value="{$ds['id']}" style="width: 18px; height: 18px;">
									</td>
									<td style="padding: 12px 15px; vertical-align: middle;">{$no++}</td>
									<td style="padding: 12px 15px; vertical-align: middle;">{$ds['allocation']}</td>
									<td style="padding: 12px 15px; vertical-align: middle;">
                                    <span class="badge badge-pill" style="background-color: #e3f2fd; color: #0d47a1; padding: 8px 12px; font-size: 14px; border-radius: 20px; white-space: nowrap;">
                                        {$ds['count']}
                                    </span>
									</td>
									<td style="padding: 12px 15px; vertical-align: middle;">
                                    <span class="badge badge-pill" style="background-color: #e8f5e9; color: #2e7d32; padding: 8px 12px; font-size: 14px; border-radius: 20px; white-space: nowrap;">
                                        {$ds['matching_users']}
                                    </span>
									</td>
									<td style="padding: 12px 15px; vertical-align: middle;">
                                    <span class="badge badge-pill" style="background-color: #fff8e1; color: #ff8f00; padding: 8px 12px; font-size: 14px; border-radius: 20px; white-space: nowrap;">
                                        {{$ds['count']}-{$ds['matching_users']}}
                                    </span>
									</td>
									<td style="padding: 12px 15px; vertical-align: middle;">{$ds['first_id']}</td>
									<td style="padding: 12px 15px; vertical-align: middle;">{$ds['last_id']}</td>
								</tr>
							{/foreach}
							</tbody>
						</table>
					</div>
				</div>

			</div>
			<div class="panel panel-default mb20 panel-hovered project-stats">
			</div>
		</div>

		{* <div class="col-md-7">
			<div class="panel panel-default mb20 panel-hovered project-stats table-responsive">
				<div class="panel-heading" style="font-size:18px;background: #003164;color:white;  text-align:center">Batch
					Recharged</div>
				<div class="panel-body">
					<table class="table">
						<thead>
							<tr>
								<th>S.No.</th>
								<th>Batch</th>
								<th>NAS</th>
								<th>Recharged On</th>
								<th>Total vouchers</th>
							</tr>
						</thead>
						<tbody style="font-weight:bold;color:#A3A2A2">
							{$no = 1}
							{foreach $batch_recharged as $brec}
								<tr>
									<td>{$no++}</td>
									<td>{$brec['batch']}</td>
									<td>{$brec['nas']}</td>
									<td>{$brec['recharged_on']}</td>
									<td>{$brec['total_vouchers']}</td>

								</tr>
							</tbody>
						{/foreach}

					</table>
				</div>
			</div>
			<div class="panel panel-default mb20 panel-hovered project-stats table-responsive">
			</div>
		</div> *}

		<div class="col-md-5">
			<div class="panel panel-default panel-hovered mb20 activities">
				<div class="panel-heading">{$_L['Activity_Log']}</div>
				<div class="panel-body">
					<ul class="list-unstyled">
						{foreach $dlog as $dlogs}
							<li class="primary">
								<span class="point"></span>
								<span class="time small text-muted">{time_elapsed_string($dlogs['date'],true)}</span>
								<p>{$dlogs['description']}</p>
							</li>
						{/foreach}
					</ul>
				</div>
			</div>
			{* 	 <div class="panel panel-default panel-hovered mb20 activities">
								<div class="panel-heading">Nepal Airlink</div>
								<div class="panel-body">
									{$_L['Welcome_Text_Admin']}
								</div>
							</div> *}
		</div>

	</div>
{/if}



{include file="sections/footer.tpl"}