@extends('layout.index')
@section('content')
    <!--begin::Content-->
    <div class="content d-flex flex-column flex-column-fluid" id="kt_content">
        <!--begin::Post-->
        <div class="post d-flex flex-column-fluid" id="kt_post">
            <!--begin::Container-->
            <div id="kt_content_container" class="container-xxl">
                <!--begin::Card-->
                <div class="card card-flush">
                    <!--begin::Card header-->
                    <div class="card-header mt-6">
                        <!--begin::Card title-->
                        <div class="card-title">
                        </div>
                        <!--end::Card title-->
                        <!--begin::Card toolbar-->
                        <div class="card-toolbar">
                            <!--begin::Button-->
                            <button type="button" class="btn btn-light-primary" data-bs-toggle="modal" data-bs-target="#addModal">
                            <!--begin::Svg Icon | path: icons/duotune/general/gen035.svg-->
                            <span class="svg-icon svg-icon-3">
                                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none">
                                    <rect opacity="0.3" x="2" y="2" width="20" height="20" rx="5" fill="currentColor" />
                                    <rect x="10.8891" y="17.8033" width="12" height="2" rx="1" transform="rotate(-90 10.8891 17.8033)" fill="currentColor" />
                                    <rect x="6.01041" y="10.9247" width="12" height="2" rx="1" fill="currentColor" />
                                </svg>
                            </span>
                            <!--end::Svg Icon-->Tambah {{ $title }}</button>
                            <!--end::Button-->
                        </div>
                        <!--end::Card toolbar-->
                    </div>
                    <!--end::Card header-->
                    <!--begin::Card body-->
                    <div class="card-body pt-0">
                        <style>
                            /**
                            * Nestable
                            */
                            .dd { position: relative; display: block; margin: 0; padding: 0; list-style: none; font-size: 13px; line-height: 20px; }

                            .dd-list { display: block; position: relative; margin: 0; padding: 0; list-style: none; }
                            .dd-list .dd-list { padding-left: 100px; }
                            .dd-collapsed .dd-list { display: none; }
                            .dd-handle:hover { color: #2ea8e5; background: #fff; }

                            .dd-item > button { display: block; position: relative; cursor: pointer; float: left; padding: 0; overflow: hidden;}
                            .dd-item > button:before { display: block; position: absolute; }

                            .dd-placeholder,
                            .dd-empty { margin: 5px 0; padding: 0; min-height: 30px; background: #f2fbff; border: 1px dashed #b6bcbf; box-sizing: border-box; -moz-box-sizing: border-box; }
                            .dd-empty { border: 1px dashed #bbb; min-height: 100px; background-color: #e5e5e5;
                                background-image: -webkit-linear-gradient(45deg, #fff 25%, transparent 25%, transparent 75%, #fff 75%, #fff),
                                                -webkit-linear-gradient(45deg, #fff 25%, transparent 25%, transparent 75%, #fff 75%, #fff);
                                background-image:    -moz-linear-gradient(45deg, #fff 25%, transparent 25%, transparent 75%, #fff 75%, #fff),
                                                    -moz-linear-gradient(45deg, #fff 25%, transparent 25%, transparent 75%, #fff 75%, #fff);
                                background-image:         linear-gradient(45deg, #fff 25%, transparent 25%, transparent 75%, #fff 75%, #fff),
                                                        linear-gradient(45deg, #fff 25%, transparent 25%, transparent 75%, #fff 75%, #fff);
                                background-size: 60px 60px;
                                background-position: 0 0, 30px 30px;
                            }

                            .dd-dragel { position: absolute; pointer-events: none; z-index: 9999; }
                            .dd-dragel > .dd-item .dd-handle { margin-top: 0; }
                            .dd-dragel .dd-handle {
                                -webkit-box-shadow: 2px 4px 6px 0 rgba(0,0,0,.1);
                                        box-shadow: 2px 4px 6px 0 rgba(0,0,0,.1);
                            }

                            /**
                            * Nestable Extras
                            */

                            .nestable-lists { display: block; clear: both; padding: 30px 0; width: 100%; border: 0; }

                            /**
                            * Nestable Draggable Handles
                            */

                            .dd3-content { display: block; height: 30px; margin: 5px 0; padding: 5px 10px 5px 40px; color: #333; text-decoration: none; font-weight: bold; border: 1px solid #ccc;
                                background: #fafafa;
                                background: -webkit-linear-gradient(top, #fafafa 0%, #eee 100%);
                                background:    -moz-linear-gradient(top, #fafafa 0%, #eee 100%);
                                background:         linear-gradient(top, #fafafa 0%, #eee 100%);
                                -webkit-border-radius: 3px;
                                        border-radius: 3px;
                                box-sizing: border-box; -moz-box-sizing: border-box;
                            }
                            .dd3-content:hover { color: #2ea8e5; background: #fff; }

                            .dd-dragel > .dd3-item > .dd3-content { margin: 0; }

                            .dd3-item > button { margin-left: 30px; }

                            .dd3-handle { position: absolute; margin: 0; left: 0; top: 0; cursor: pointer; width: 30px; text-indent: 100%; white-space: nowrap; overflow: hidden;
                                border: 1px solid #aaa;
                                background: #ddd;
                                background: -webkit-linear-gradient(top, #ddd 0%, #bbb 100%);
                                background:    -moz-linear-gradient(top, #ddd 0%, #bbb 100%);
                                background:         linear-gradient(top, #ddd 0%, #bbb 100%);
                                border-top-right-radius: 0;
                                border-bottom-right-radius: 0;
                            }
                            .dd3-handle:before { content: '≡'; display: block; position: absolute; left: 0; top: 3px; width: 100%; text-align: center; text-indent: 0; color: #fff; font-size: 20px; font-weight: normal; }
                            .dd3-handle:hover { background: #ddd; }
                        </style>
                        <div class="cf nestable-lists">
                            <div class="dd" id="nestable">
                                <ol class="dd-list">
                                    @foreach ($menus as $item)
                                        @if(isset($item->childrens))
                                            <li class="dd-item" data-id="{{ $item->id }}">
                                                <div class="d-flex bd-highlight">
                                                    <div class="dd-handle card card-bordered my-1 flex-grow-1 bd-highlight">
                                                        <div class="card-header" style="min-height: 10px !important">
                                                            <h3 class="card-title grip">{{ $item->label }}</h3>
                                                        </div>
                                                    </div>
                                                    <button type="button" class="btn btn-sm btn-light btn-success bd-highlight m-2" onclick="edit({{ $item->id }})">Edit</button>
                                                    <button type="button" class="btn btn-sm btn-light btn-danger bd-highlight m-2" onclick="destroy({{ $item->id }}, '{{ $item->label }}', 'menu', null)">Hapus</button>
                                                </div>
                                                <ol class="dd-list">
                                                    @foreach($childrens[$item->id] as $children)
                                                        <li class="dd-item" data-id="{{ $children->id }}">
                                                            <div class="d-flex bd-highlight">
                                                                <div class="dd-handle card card-bordered my-1 flex-grow-1 bd-highlight">
                                                                    <div class="card-header" style="min-height: 10px !important">
                                                                        <h3 class="card-title grip">{{ $children->label }}</h3>
                                                                    </div>
                                                                </div>
                                                                <button type="button" class="btn btn-sm btn-light btn-success bd-highlight m-2" onclick="edit({{ $children->id }})">Edit</button>
                                                                <button type="button" class="btn btn-sm btn-light btn-danger bd-highlight m-2" onclick="destroy({{ $children->id }}, '{{ $children->label }}', 'menu', null)">Hapus</button>
                                                            </div>
                                                        </li>
                                                    @endforeach
                                                </ol>
                                            </li>
                                        @else
                                            <li class="dd-item" data-id="{{ $item->id }}">
                                                <div class="d-flex bd-highlight">
                                                    <div class="dd-handle card card-bordered my-1 flex-grow-1 bd-highlight">
                                                        <div class="card-header" style="min-height: 10px !important">
                                                            <h3 class="card-title grip">{{ $item->label }}</h3>
                                                        </div>
                                                    </div>
                                                    <button type="button" class="btn btn-sm btn-light btn-success bd-highlight m-2" onclick="edit({{ $item->id }})">Edit</button>
                                                    <button type="button" class="btn btn-sm btn-light btn-danger bd-highlight m-2" onclick="destroy({{ $item->id }}, '{{ $item->label }}', 'menu', null)">Hapus</button>
                                                </div>
                                            </li>
                                        @endif
                                    @endforeach
                                </ol>
                            </div>
                            <textarea id="nestable-output" class="form-control d-none"></textarea>
                        </div>
                    </div>
                    <!--end::Card body-->
                </div>
                <!--end::Card-->
                <!--begin::Modals-->
                @include($title.'.create')
                @include($title.'.edit')                
                <!--end::Modals-->
            </div>
            <!--end::Container-->
        </div>
        <!--end::Post-->
    </div>
    <!--end::Content-->
@endsection
@section('pageScript')
    <script src="{{ asset('/js/jquery.nestable.js') }}"></script>
    <script>
        $(document).ready(function()
        {
            var updateOutput = function(e)
            {
                var list   = e.length ? e : $(e.target), output = list.data('output');
                if (window.JSON) {
                    output.val(window.JSON.stringify(list.nestable('serialize')));//, null, 2));
                } else {
                    output.val('JSON browser support required for this demo.');
                }
            };
        
            // activate Nestable for list 1
            $('#nestable').nestable({
                group: 1
            }).on('change', updateOutput);
                
            // output initial serialised data
            updateOutput($('#nestable').data('output', $('#nestable-output')));      
        });
    </script>
    <script type="text/javascript">
        var _gaq = _gaq || [];
        _gaq.push(['_setAccount', 'UA-36251023-1']);
        _gaq.push(['_setDomainName', 'jqueryscript.net']);
        _gaq.push(['_trackPageview']);
        
        (function() {
          var ga = document.createElement('script'); ga.type = 'text/javascript'; ga.async = true;
          ga.src = ('https:' == document.location.protocol ? 'https://ssl' : 'http://www') + '.google-analytics.com/ga.js';
          var s = document.getElementsByTagName('script')[0]; s.parentNode.insertBefore(ga, s);
        })();
    </script>
        
    <script>
        function edit(id){
            $.ajax({
                url     : '/menus/'+id+'/edit',
                method  : 'GET',
                success : function (result) {
                    $("#editForm input[name=editLabel]").val(result.label);
                    $("#editForm input[name=editLink]").val(result.link);
                    $("#editForm input[name=editIcon]").val(result.icon);
                    $("#editForm select[name=editKategori]").val(result.kategori).change();
                    $("#editForm select[name=editPermission]").val(result.permission_id).trigger('change');
                    $("#editModal").modal('show');
                }
            })
            $("#editForm input[name=id]").val(id);
        }

        function list(){
            setTimeout(() => {
                location.reload();
            }, 2500);
        }

        $("#addForm").on('submit', function(e){
            e.preventDefault();
            e.preventDefault();
            const buttonSubmit = $(".buttonSubmit");
            buttonSubmit.attr("data-kt-indicator", "on"); 
            buttonSubmit.attr('disabled', true);
            $.ajax({
                    type        : 'POST',
                    url         : '/menus',
                    processData : false,
                    contentType : false,
                    data        : new FormData($("#addForm")[0]),
                    success     : function(result){
                        if(result.success){
                            var parameter = {message:result.message, icon:'success'};
                            $("#addModal").modal('hide');
                            list();
                        }else{
                            var parameter = {message:result.message, icon:'error'};
                            $.each(result.error, function(key, value){
                                $(`#error_${key}`).text(value);
                                $(`#error_${key}`).addClass("text-danger");
                            })
                        }
                        
                        sweetAlert(parameter);
                    },
                    complete    : function(){
                        buttonSubmit.removeAttr("data-kt-indicator");
                        buttonSubmit.attr('disabled', false);
                    }
                }) 
        });

        $("#editForm").on('submit', function(e){
            e.preventDefault();
            const buttonSubmit    = $(".buttonSubmit");
            const id    = $("#editForm input[name=id]").val();
            buttonSubmit.attr("data-kt-indicator", "on");
            buttonSubmit.attr('disabled', true);
            $.ajax({
                url         : '/menus/'+id,
                type        : 'put',
                data        : $("#editForm").serialize(),
                success     : function(result){
                    if(result.success){
                        var parameter = {message:result.message, icon:'success'};
                        $("#editModal").modal('hide');
                    }else{
                        var parameter = {message:result.message, icon:'error'};
                        $.each(result.error, function(key, value){
                            $(`#error_edit${key}`).text(value);
                            $(`#error_edit${key}`).addClass("text-danger");
                        })
                    }
                    sweetAlert(parameter);
                },
                complete    : function(){
                    buttonSubmit.removeAttr("data-kt-indicator"); 
                    buttonSubmit.attr('disabled', false);
                }
            });  
        });

        $("#nestable").on('change', function(){
            setTimeout(() => {
                var index = $("#nestable-output").val();
                $.ajax({
                    url     : '/menus/set-index',
                    method  : 'POST',
                    data    : {index:index, _token:'{{ csrf_token() }}'},
                    success : function(result){
                        console.log(result.success);
                    }
                })
            }, 2000);
        })
    </script>
@endsection