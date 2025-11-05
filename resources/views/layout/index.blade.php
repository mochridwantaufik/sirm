<!DOCTYPE html>
<!--
Author: Keenthemes
Product Name: Metronic - Bootstrap 5 HTML, VueJS, React, Angular & Laravel Admin Dashboard Theme
Purchase: https://1.envato.market/EA4JP
Website: http://www.keenthemes.com
Contact: support@keenthemes.com
Follow: www.twitter.com/keenthemes
Dribbble: www.dribbble.com/keenthemes
Like: www.facebook.com/keenthemes
License: For each use you must have a valid license purchased only from above link in order to legally use the theme for your project.
-->
<html lang="en">
	<!--begin::Head-->
	<head><base href="../../">
		<title>SIRM - Sistem Informasi Rekam Medik Klinik Pratama UPTK Universitas Islam Bandung</title>
		<meta charset="utf-8" />
		<meta name="description" content="Klinik Pratama UPTK Universitas Islam Bandung" />
		<meta name="keywords" content="SIRM - Sistem Informasi Rekam Medik" />
		<meta name="viewport" content="width=device-width, initial-scale=1" />
		<meta property="og:locale" content="en_US" />
		<meta property="og:type" content="article" />
		<meta property="og:title" content="SIRM - Sistem Informasi Rekam Medik" />
		<meta property="og:url" content="https://sisfo.unisba.ac.id" />
		<meta property="og:site_name" content="SIRM" />
		<meta name="csrf-token" content="{{ csrf_token() }}">
		<link rel="canonical" href="https://sisfo.unisba.ac.id" />
		<link rel="shortcut icon" href="{{ asset('media/logos/favicon.ico') }}" />
		<!--begin::Fonts-->
		<link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Poppins:300,400,500,600,700" />
		<!--end::Fonts-->
		<!--begin::Page Vendor Stylesheets(used by this page)-->
		<link href="{{ asset('plugins/custom/fullcalendar/fullcalendar.bundle.css') }}" rel="stylesheet" type="text/css" />
		<link href="{{ asset('plugins/custom/datatables/datatables.bundle.css') }}" rel="stylesheet" type="text/css" />
		<!--end::Page Vendor Stylesheets-->
		<!--begin::Global Stylesheets Bundle(used by all pages)-->
		<link href="{{ asset('plugins/global/plugins.bundle.css') }}" rel="stylesheet" type="text/css" />
		<link href="{{ asset('css/style.bundle.css') }}" rel="stylesheet" type="text/css" />
		<!--end::Global Stylesheets Bundle-->
		<style>
			input[type="checkbox"][readonly] {
				pointer-events: none;
			}
		</style>
	</head>
	<!--end::Head-->
	<!--begin::Body-->
	<body id="kt_body" class="header-fixed header-tablet-and-mobile-fixed aside-enabled aside-fixed">
		<!--begin::Main-->
		<!--begin::Root-->
		<div class="d-flex flex-column flex-root">
			<!--begin::Page-->
			<div class="page d-flex flex-row flex-column-fluid">
				<!--begin::Aside-->
				@include('layout.aside')
				<!--end::Aside-->
				<!--begin::Wrapper-->
				<div class="wrapper d-flex flex-column flex-row-fluid" id="kt_wrapper">
					<!--begin::Header-->
					@include('layout.header')
					<!--end::Header-->
					@yield('content')
					<!--begin::Footer-->
					@include('layout.footer')
					<!--end::Footer-->
				</div>
				<!--end::Wrapper-->
			</div>
			<!--end::Page-->
		</div>
		<!--end::Root-->
		<!--end::Main-->
		<!--begin::Engage drawers-->
		<!--end::Engage drawers-->
		<!--begin::Scrolltop-->
		<div id="kt_scrolltop" class="scrolltop" data-kt-scrolltop="true">
			<!--begin::Svg Icon | path: icons/duotune/arrows/arr066.svg-->
			<span class="svg-icon">
				<svg xmlns="http://www.w3.org/2000/svg') }}" width="24" height="24" viewBox="0 0 24 24" fill="none">
					<rect opacity="0.5" x="13" y="6" width="13" height="2" rx="1" transform="rotate(90 13 6)" fill="currentColor" />
					<path d="M12.5657 8.56569L16.75 12.75C17.1642 13.1642 17.8358 13.1642 18.25 12.75C18.6642 12.3358 18.6642 11.6642 18.25 11.25L12.7071 5.70711C12.3166 5.31658 11.6834 5.31658 11.2929 5.70711L5.75 11.25C5.33579 11.6642 5.33579 12.3358 5.75 12.75C6.16421 13.1642 6.83579 13.1642 7.25 12.75L11.4343 8.56569C11.7467 8.25327 12.2533 8.25327 12.5657 8.56569Z" fill="currentColor" />
				</svg>
			</span>
			<!--end::Svg Icon-->
		</div>
		<!--end::Scrolltop-->
		
		<!--begin::Javascript-->
		
		<!--begin::Global Javascript Bundle(used by all pages)-->
		<script src="{{ asset('plugins/global/plugins.bundle.js') }}"></script>
		<script src="{{ asset('js/scripts.bundle.js') }}"></script>
		<!--end::Global Javascript Bundle-->
		<!--begin::Page Vendors Javascript(used by this page)-->
		<script src="{{ asset('plugins/custom/fullcalendar/fullcalendar.bundle.js') }}"></script>
		<script src="{{ asset('plugins/custom/datatables/datatables.bundle.js') }}"></script>
		<!--end::Page Vendors Javascript-->
		<!--end::Javascript-->

		<script>
			function sweetAlert(parameter){
				Swal.fire({
					text				: parameter.message,
					icon				: parameter.icon,
					buttonsStyling		: false,
					showConfirmButton	: false,
					timer				: 2000
				});
			}

			function destroy(id, name, model, table){
				Swal.fire({
					text: `Yakin anda menghapus ${model} ${name}?`,
					icon: "warning",
					showCancelButton: !0,
					buttonsStyling: !1,
					confirmButtonText: "Ya, Hapus saja!",
					cancelButtonText: "Tidak, Kembali saja",
					customClass: {
						confirmButton: "btn btn-danger",
						cancelButton: "btn btn-active-light"
					}
				}).then((function(t) {
					t.value ? ($.ajax({
						url     : `/${model}s/${id}`,
						type    : 'DELETE',
						data    : {
							_token: "{{ csrf_token() }}",
						},
						success : function(result){
							if(result.success){
								if(table != null){
									table.ajax.reload();
								}else{
									list();
								}
								var parameter = {message:result.message, icon:'success', button:'success'};
								sweetAlert(parameter);
							}
						}
					})) : t.dismiss 
				}))
			}

			$("input:not([type='checkbox']), select").on('change', function(){
				var name = $(this).attr('name');
				var attr = $(this).attr('multiple');
				if (typeof attr !== 'string' && attr !== false) {
					var labelError = $(`#error_${name}`);
					if($(this).length > 0){
						if(labelError.hasClass('text-danger')){
							labelError.removeClass('text-danger');
							labelError.text(null);
							labelError.addClass('d-none');
						}
					}else{
						labelError.addClass('text-danger');
						labelError.removeClass('d-none');
					}
				}
			});

			var datePicker = $("#datePicker").flatpickr({
				altInput: true,
				altFormat: "d/m/Y",
				dateFormat: "Y-m-d",
				allowInput: true
			});

			var datePicker2 = $("#datePicker2").flatpickr({
				altInput: true,
				altFormat: "d/m/Y",
				dateFormat: "Y-m-d",
				allowInput: true
			});

			$(document).ajaxError(function(event, jqXHR, settings, thrownError) {
				if (jqXHR.status == 401 || jqXHR.status == 419) {
					window.location.href = '/';
				}
			});

			@if(Session::get('success'))
				var parameter = {message:'{{ Session::get("message"); }}', icon:'success'};
				sweetAlert(parameter);
			@endif
			
			@if(Session::get('success') === "false")
				var parameter = {message:'{{ Session::get("message"); }}', icon:'error'};
				sweetAlert(parameter);
			@endif

		</script>
		@yield('pageScript')
	</body>
	<!--end::Body-->
</html>