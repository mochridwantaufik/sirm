@extends('layout.index')
@section('content')
    <!--begin::Content-->
    <div class="content d-flex flex-column flex-column-fluid" id="kt_content">
        <!--begin::Post-->
        <div class="post d-flex flex-column-fluid" id="kt_post">
            <!--begin::Container-->
            <div id="kt_content_container" class="container-xxl">
                <!--begin::Row-->
                <div class="row row-cols-1 row-cols-md-2 row-cols-xl-3 g-5 g-xl-9" id="listRole">
                </div>
                <!--end::Row-->
                <!--begin::Modals-->
                @include('Role.create')
                @include('Role.edit')
                <!--end::Modals-->
            </div>
            <!--end::Container-->
        </div>
        <!--end::Post-->
    </div>
    <!--end::Content-->
@endsection
@section('pageScript')
    <script>
        list();

        function list(){
            $.ajax({
                url     : '/roles',
                success : function(result){
                    $("#listRole").html(result);
                }
            });
        }

        function edit(id, name){
            $("#formEdit")[0].reset();
            $("#formEdit input[name=id]").val(id);
            $("#formEdit input[name=name]").val(name);

            $.ajax({
                url     : `/roles/${id}/edit`,
                type    : 'GET',
                success : function(result){
                    $(".editPermissionCheckbox").attr('checked', false);
                    $.each(result, function(key, value){
                        $("#editPermission"+value.id).attr('checked', true);
                    });
                }
            })
        }

        $("#selectAllAdd").on('change', function(){
            var value = $(this).is(':checked');
            $(".addPermissionCheckbox").attr('checked', value);
        });

        $("#selectAllEdit").on('change', function(){
            var value = $(this).is(':checked');
            $(".editPermissionCheckbox").attr('checked', value);
        });

        $("#formAdd").on('submit', function(e){
            e.preventDefault();
            e.preventDefault();
            const buttonSubmit = $(".buttonSubmit");
            buttonSubmit.attr("data-kt-indicator", "on"); 
            buttonSubmit.attr('disabled', true);
            $.ajax({
                    type        : 'POST',
                    url         : '/roles',
                    processData : false,
                    contentType : false,
                    data        : new FormData($("#formAdd")[0]),
                    success     : function(result){
                        if(result.success){
                            var parameter = {message:result.message, icon:'success'};
                            $("#modalAdd").modal('hide');
                            $("#formAdd")[0].reset();
                            $(".addPermissionCheckbox").removeAttr('checked')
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

        $("#formEdit").on('submit', function(e){
            e.preventDefault();
            const buttonSubmit    = $(".buttonSubmit");
            const id    = $("#formEdit input[name=id]").val();
            buttonSubmit.attr("data-kt-indicator", "on");
            buttonSubmit.attr('disabled', true);
            $.ajax({
                url         : '/roles/'+id,
                type        : 'put',
                data        : $("#formEdit").serialize(),
                success     : function(result){
                    if(result.success){
                        var parameter = {message:result.message, icon:'success'};
                        $("#modalEdit").modal('hide');
                        list();
                    }else{
                        var parameter = {message:result.message, icon:'error'};
                        $.each(result.error, function(key, value){
                            $(`#error_edit_${key}`).text(value);
                            $(`#error_edit_${key}`).addClass("text-danger");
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
    </script>
@endsection