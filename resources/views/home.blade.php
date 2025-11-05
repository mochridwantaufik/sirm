@extends('layout.index')
@section('content')
	<!--begin::Content-->
	<div class="content d-flex flex-column flex-column-fluid" id="kt_content">
		<!--begin::Post-->
		<div class="post d-flex flex-column-fluid" id="kt_post">
			<!--begin::Container-->
			<div id="kt_content_container" class="container-xxl">
				<!--begin::Row-->
				<div class="row gy-5 g-xl-8">
					<!--begin::Col-->
					<div class="col-xl-4">
						<!--begin::List Widget 4-->
						<div class="card card-xl-stretch mb-5 mb-xl-8">
							<!--begin::Header-->
							<div class="card-header border-0 pt-5">
								<h3 class="card-title align-items-start flex-column">
									<span class="card-label fw-bolder text-dark">Daftar</span>
									<span class="text-muted mt-1 fw-bold fs-7">Latest tech trends</span>
								</h3>
								<div class="card-toolbar">
									<!--begin::Menu-->
									<button type="button" class="btn btn-sm btn-icon btn-color-primary btn-active-light-primary" data-kt-menu-trigger="click" data-kt-menu-placement="bottom-end">
										<!--begin::Svg Icon | path: icons/duotune/general/gen024.svg-->
										<span class="svg-icon svg-icon-2">
											<svg xmlns="http://www.w3.org/2000/svg') }}" width="24px" height="24px" viewBox="0 0 24 24">
												<g stroke="none" stroke-width="1" fill="none" fill-rule="evenodd">
													<rect x="5" y="5" width="5" height="5" rx="1" fill="currentColor" />
													<rect x="14" y="5" width="5" height="5" rx="1" fill="currentColor" opacity="0.3" />
													<rect x="5" y="14" width="5" height="5" rx="1" fill="currentColor" opacity="0.3" />
													<rect x="14" y="14" width="5" height="5" rx="1" fill="currentColor" opacity="0.3" />
												</g>
											</svg>
										</span>
										<!--end::Svg Icon-->
									</button>
									<!--begin::Menu 3-->
									<div class="menu menu-sub menu-sub-dropdown menu-column menu-rounded menu-gray-800 menu-state-bg-light-primary fw-bold w-200px py-3" data-kt-menu="true">
										<!--begin::Heading-->
										<div class="menu-item px-3">
											<div class="menu-content text-muted pb-2 px-3 fs-7 text-uppercase">Payments</div>
										</div>
										<!--end::Heading-->
										<!--begin::Menu item-->
										<div class="menu-item px-3">
											<a href="#" class="menu-link px-3">Create Invoice</a>
										</div>
										<!--end::Menu item-->
										<!--begin::Menu item-->
										<div class="menu-item px-3">
											<a href="#" class="menu-link flex-stack px-3">Create Payment
											<i class="fas fa-exclamation-circle ms-2 fs-7" data-bs-toggle="tooltip" title="Specify a target name for future usage and reference"></i></a>
										</div>
										<!--end::Menu item-->
										<!--begin::Menu item-->
										<div class="menu-item px-3">
											<a href="#" class="menu-link px-3">Generate Bill</a>
										</div>
										<!--end::Menu item-->
										<!--begin::Menu item-->
										<div class="menu-item px-3" data-kt-menu-trigger="hover" data-kt-menu-placement="right-end">
											<a href="#" class="menu-link px-3">
												<span class="menu-title">Subscription</span>
												<span class="menu-arrow"></span>
											</a>
											<!--begin::Menu sub-->
											<div class="menu-sub menu-sub-dropdown w-175px py-4">
												<!--begin::Menu item-->
												<div class="menu-item px-3">
													<a href="#" class="menu-link px-3">Plans</a>
												</div>
												<!--end::Menu item-->
												<!--begin::Menu item-->
												<div class="menu-item px-3">
													<a href="#" class="menu-link px-3">Billing</a>
												</div>
												<!--end::Menu item-->
												<!--begin::Menu item-->
												<div class="menu-item px-3">
													<a href="#" class="menu-link px-3">Statements</a>
												</div>
												<!--end::Menu item-->
												<!--begin::Menu separator-->
												<div class="separator my-2"></div>
												<!--end::Menu separator-->
												<!--begin::Menu item-->
												<div class="menu-item px-3">
													<div class="menu-content px-3">
														<!--begin::Switch-->
														<label class="form-check form-switch form-check-custom form-check-solid">
															<!--begin::Input-->
															<input class="form-check-input w-30px h-20px" type="checkbox" value="1" checked="checked" name="notifications" />
															<!--end::Input-->
															<!--end::Label-->
															<span class="form-check-label text-muted fs-6">Recuring</span>
															<!--end::Label-->
														</label>
														<!--end::Switch-->
													</div>
												</div>
												<!--end::Menu item-->
											</div>
											<!--end::Menu sub-->
										</div>
										<!--end::Menu item-->
										<!--begin::Menu item-->
										<div class="menu-item px-3 my-1">
											<a href="#" class="menu-link px-3">Settings</a>
										</div>
										<!--end::Menu item-->
									</div>
									<!--end::Menu 3-->
									<!--end::Menu-->
								</div>
							</div>
							<!--end::Header-->
							<!--begin::Body-->
							<div class="card-body pt-5">
								<!--begin::Item-->
								<div class="d-flex align-items-sm-center mb-7">
									<!--begin::Symbol-->
									<div class="symbol symbol-50px me-5">
										<span class="symbol-label">
											<img src="{{ asset('media/svg/brand-logos/plurk.svg') }}" class="h-50 align-self-center" alt="" />
										</span>
									</div>
									<!--end::Symbol-->
									<!--begin::Section-->
									<div class="d-flex align-items-center flex-row-fluid flex-wrap">
										<div class="flex-grow-1 me-2">
											<a href="#" class="text-gray-800 text-hover-primary fs-6 fw-bolder">Top Authors</a>
											<span class="text-muted fw-bold d-block fs-7">Mark, Rowling, Esther</span>
										</div>
										<span class="badge badge-light fw-bolder my-2">+82$</span>
									</div>
									<!--end::Section-->
								</div>
								<!--end::Item-->
								<!--begin::Item-->
								<div class="d-flex align-items-sm-center mb-7">
									<!--begin::Symbol-->
									<div class="symbol symbol-50px me-5">
										<span class="symbol-label">
											<img src="{{ asset('media/svg/brand-logos/telegram.svg') }}" class="h-50 align-self-center" alt="" />
										</span>
									</div>
									<!--end::Symbol-->
									<!--begin::Section-->
									<div class="d-flex align-items-center flex-row-fluid flex-wrap">
										<div class="flex-grow-1 me-2">
											<a href="#" class="text-gray-800 text-hover-primary fs-6 fw-bolder">Popular Authors</a>
											<span class="text-muted fw-bold d-block fs-7">Randy, Steve, Mike</span>
										</div>
										<span class="badge badge-light fw-bolder my-2">+280$</span>
									</div>
									<!--end::Section-->
								</div>
								<!--end::Item-->
								<!--begin::Item-->
								<div class="d-flex align-items-sm-center mb-7">
									<!--begin::Symbol-->
									<div class="symbol symbol-50px me-5">
										<span class="symbol-label">
											<img src="{{ asset('media/svg/brand-logos/vimeo.svg') }}" class="h-50 align-self-center" alt="" />
										</span>
									</div>
									<!--end::Symbol-->
									<!--begin::Section-->
									<div class="d-flex align-items-center flex-row-fluid flex-wrap">
										<div class="flex-grow-1 me-2">
											<a href="#" class="text-gray-800 text-hover-primary fs-6 fw-bolder">New Users</a>
											<span class="text-muted fw-bold d-block fs-7">John, Pat, Jimmy</span>
										</div>
										<span class="badge badge-light fw-bolder my-2">+4500$</span>
									</div>
									<!--end::Section-->
								</div>
								<!--end::Item-->
								<!--begin::Item-->
								<div class="d-flex align-items-sm-center mb-7">
									<!--begin::Symbol-->
									<div class="symbol symbol-50px me-5">
										<span class="symbol-label">
											<img src="{{ asset('media/svg/brand-logos/bebo.svg') }}" class="h-50 align-self-center" alt="" />
										</span>
									</div>
									<!--end::Symbol-->
									<!--begin::Section-->
									<div class="d-flex align-items-center flex-row-fluid flex-wrap">
										<div class="flex-grow-1 me-2">
											<a href="#" class="text-gray-800 text-hover-primary fs-6 fw-bolder">Active Customers</a>
											<span class="text-muted fw-bold d-block fs-7">Mark, Rowling, Esther</span>
										</div>
										<span class="badge badge-light fw-bolder my-2">+686$</span>
									</div>
									<!--end::Section-->
								</div>
								<!--end::Item-->
								<!--begin::Item-->
								<div class="d-flex align-items-sm-center mb-7">
									<!--begin::Symbol-->
									<div class="symbol symbol-50px me-5">
										<span class="symbol-label">
											<img src="{{ asset('media/svg/brand-logos/kickstarter.svg') }}" class="h-50 align-self-center" alt="" />
										</span>
									</div>
									<!--end::Symbol-->
									<!--begin::Section-->
									<div class="d-flex align-items-center flex-row-fluid flex-wrap">
										<div class="flex-grow-1 me-2">
											<a href="#" class="text-gray-800 text-hover-primary fs-6 fw-bolder">Bestseller Theme</a>
											<span class="text-muted fw-bold d-block fs-7">Disco, Retro, Sports</span>
										</div>
										<span class="badge badge-light fw-bolder my-2">+726$</span>
									</div>
									<!--end::Section-->
								</div>
								<!--end::Item-->
							</div>
							<!--end::Body-->
						</div>
						<!--end::List Widget 4-->
					</div>
					<!--end::Col-->
					<!--begin::Col-->
					<div class="col-xl-8">
						<!--begin::Tables Widget 9-->
						<div class="card card-xl-stretch mb-5 mb-xl-8">
							<!--begin::Header-->
							<div class="card-header border-0 pt-5">
								<h3 class="card-title align-items-start flex-column">
									<span class="card-label fw-bolder fs-3 mb-1">Pengunjung Hari ini</span>
								</h3>
							</div>
							<!--end::Header-->
							<!--begin::Body-->
							<div class="card-body py-3">
								<!--begin::Table container-->
								<div class="table-responsive">
									<!--begin::Table-->
									<table class="table table-row-dashed table-row-gray-300 align-middle gs-0 gy-4" id="tablePengunjung">
										<!--begin::Table head-->
										<thead>
											<tr class="fw-bolder text-muted">
												<th class="min-w-200px">Pasien</th>
												<th class="min-w-150px">Poli</th>
												<th class="min-w-150px">Dokter</th>
												<th class="min-w-100px">Lokasi</th>
											</tr>
										</thead>
										<!--end::Table head-->
										<!--begin::Table body-->
										<tbody>
											
										</tbody>
										<!--end::Table body-->
									</table>
									<!--end::Table-->
								</div>
								<!--end::Table container-->
							</div>
							<!--begin::Body-->
						</div>
						<!--end::Tables Widget 9-->
					</div>
					<!--end::Col-->
				</div>
				<!--end::Row-->
			</div>
			<!--end::Container-->
		</div>
		<!--end::Post-->
	</div>
	<!--end::Content-->
@endsection
@section('pageScript')
	<script>
		var tablePengunjung = $('#tablePengunjung').DataTable({
            serverSide  : true,
            processing  : false,
            lengthChange: false,
            info        : false,
            sorting     : false,
            ajax        : { url : '/home' },
            columns     : [
                { 
					data  : null, 
					name  : 'pasiens.nama_pasien', 
					render: function(data, type, full, meta){
						var rowz = meta.row;
						var color = ["primary", "success", "info", "warning", "danger"];
						var pilihColor = color[rowz%5];
						return `
							<div class="d-flex align-items-center">
								<div class="symbol symbol-45px me-5">
									<span class="symbol-label bg-light-${pilihColor} text-${pilihColor} fw-bold">${ data.nama_pasien.substring(0,1) }</span>
								</div>
								<div class="d-flex justify-content-start flex-column">
									<a href="#" class="text-dark fw-bolder text-hover-primary fs-6">${ data.nama_pasien }</a>
									<span class="text-muted fw-bold text-muted d-block fs-7">${ data.no_rm }</span>
								</div>
							</div>
						`;
					}
				},
				{ 
					data  : null, 
					name  : 'poli', 
					render: function(data){
						return `
							<a href="#" class="text-dark fw-bolder text-hover-primary d-block fs-6">${ data.layanan }</a>
							<span class="text-muted fw-bold text-muted d-block fs-7">${ data.poli }</span>
						`;
					}
				},
				{ 
					data  : null, 
					name  : 'dokter_id', 
					render: function(data){
						return `
							<a href="#" class="text-dark fw-bolder text-hover-primary d-block fs-6">${ data.dokter }</a>
						`;
					}
				},
				{ 
					data  : null, 
					name  : 'lokasi', 
					render: function(data){
						return `
							<a href="#" class="text-dark fw-bolder text-hover-primary d-block fs-6">${ data.lokasi }</a>
						`;
					}
				},
            ],
            language    : {
                processing  : 'Sedang proses...',
                lengthMenu  : 'Tampilan _MENU_ entri',
                zeroRecords : 'Data tidak ditemukan',
                info        : 'Tampilan _START_ sampai _END_ dari _TOTAL_ entri',
                infoEmpty   : 'Tampilan 0 sampai 0 dari 0 entri',
                infoFiltered: '(tersaring dari _MAX_ entri keseluruhan)',
                search      : 'Cari:',
                paginate    : {
                    previous: '&nbsp;',
                    next    : '&nbsp;'
                }
            },
        });
	</script>
@endsection