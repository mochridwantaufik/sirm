<!--begin::Add new card-->
<div class="ol-md-4">
    <!--begin::Card-->
    <div class="card h-md-100">
        <!--begin::Card body-->
        <div class="card-body d-flex flex-center">
            <!--begin::Button-->
            <button type="button" class="btn btn-clear d-flex flex-column flex-center" data-bs-toggle="modal" data-bs-target="#modalAdd">
                <!--begin::Illustration-->
                <img src="{{ asset('media/illustrations/sketchy-1/4.png') }}" alt="" class="mw-100 mh-150px mb-7" />
                <!--end::Illustration-->
                <!--begin::Label-->
                <div class="fw-bolder fs-3 text-gray-600 text-hover-primary">Add New Role</div>
                <!--end::Label-->
            </button>
            <!--begin::Button-->
        </div>
        <!--begin::Card body-->
    </div>
    <!--begin::Card-->
</div>
@foreach ($roles as $item)
    <!--begin::Col-->
    <div class="col-md-4">
        <!--begin::Card-->
        <div class="card card-flush h-md-100">
            <!--begin::Card header-->
            <div class="card-header">
                <!--begin::Card title-->
                <div class="card-title">
                    <h2>{{ $item->name }}</h2>
                </div>
                <!--end::Card title-->
            </div>
            <!--end::Card header-->
            <!--begin::Card body-->
            <div class="card-body pt-1">
                <!--begin::Users-->
                <div class="fw-bolder text-gray-600 mb-5">Total pengguna : {{ $jumlahOperator[$item->id] }}</div>
                <!--end::Users-->
                <!--begin::Permissions-->
                <div class="d-flex flex-column text-gray-600">
                    <div class="d-flex align-items-center py-2">
                    <span class="bullet bg-primary me-3"></span>All Admin Controls</div>
                    <div class="d-flex align-items-center py-2">
                    <span class="bullet bg-primary me-3"></span>View and Edit Financial Summaries</div>
                    <div class="d-flex align-items-center py-2">
                    <span class="bullet bg-primary me-3"></span>Enabled Bulk Reports</div>
                    <div class="d-flex align-items-center py-2">
                    <span class="bullet bg-primary me-3"></span>View and Edit Payouts</div>
                    <div class="d-flex align-items-center py-2">
                    <span class="bullet bg-primary me-3"></span>View and Edit Disputes</div>
                    <div class='d-flex align-items-center py-2'>
                        <span class='bullet bg-primary me-3'></span>
                        <em>and 7 more...</em>
                    </div>
                </div>
                <!--end::Permissions-->
            </div>
            <!--end::Card body-->
            <!--begin::Card footer-->
            <div class="card-footer d-flex justify-content-between pt-0">
                <a href="/roles/{{ Crypt::encrypt($item->id) }}" class="btn btn-light btn-active-primary my-1 me-2">View</a>
                <button type="button" class="btn btn-light btn-active-light-primary my-1 me-2" data-bs-toggle="modal" data-bs-target="#modalEdit" onclick="edit({{ $item->id}}, '{{ $item->name }}')">Edit</button>
                <button type="button" class="btn btn-light btn-active-light-primary my-1" onclick="destroy({{ $item->id}}, '{{ $item->name }}', 'role', null)">Hapus</button>
            </div>
            <!--end::Card footer-->
        </div>
        <!--end::Card-->
    </div>
    <!--end::Col-->
@endforeach