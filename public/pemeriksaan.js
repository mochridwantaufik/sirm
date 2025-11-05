$("#edukasiLainLain").on('change', function(){
    if($(this).is(":checked")){
        $("#edukasiDeskripsiLainLain").removeAttr("disabled");
    }else{
        $("#edukasiDeskripsiLainLain").attr("disabled", true);
    }
})

var jumlahMedikamentosaPasien = 0;
$("#rencanaMedikamentosa").on("change", function(){
    if($(this).is(":checked")){
        $.ajax({
            url     : '/kunjungans/'+kunjunganId+'/edit',
            method  : 'get',
            success : function(result){
                if(result.medikamentosa_pasiens.length > 0){
                    $("#resepObatTersimpan").removeClass("d-none");
                    medikamentosaPasiens(result.id);
                    jumlahMedikamentosaPasien = result.medikamentosa_pasiens.length;

                    setTimeout(() => {
                        $.each(result.medikamentosa_pasiens, function(i, value){
                            var $namaObat = $(`#namaObat${value.id}`);
                            $namaObat.select2({
                                placeholder : "Pilih obat",
                                allowClear  : true,
                            });
                            $namaObat.val(value.medikamentosa_id).trigger('change');
                        })
                    }, 500);
                }
                $("#tanggal").val(moment(result.tanggal_kunjungan).locale('id').format('L'));
                $("#unitPelayanan").val(result.poli.poli);
                $("#kunjunganId").val(result.id);
                $("#pro").val(result.pasien.nama_pasien);
                $("#usia").val(moment(result.pasien.tanggal_lahir).locale('id').startOf('day').fromNow(true));
                $("#alamat").val(result.pasien.alamat);
                $("#status").val(result.pasien.pekerjaan.pekerjaan);
                $("#layanan").val(result.layanan.layanan);
                $("#rencanaMedikamentosaPasienDiagnosa").val(result.diagnosaPasien ? result.diagnosaPasien : null).val();

                $("#dokter").val(result.dokter.nama);
                $("#rencanaMedikamentosaForm input:radio[name=alergi]").filter(`[value=${result.alergi}]`).prop('checked', true);
                $("#rencanaMedikamentosaForm input:radio[name=hamil]").filter(`[value=${result.hamil}]`).prop('checked', true);
                $("#rencanaMedikamentosaForm input:radio[name=menyusui]").filter(`[value=${result.menyusui}]`).prop('checked', true);
            }
        })
        $("#rencanaMedikamentosaModal").modal('show');
    }
})

$("#rencanaTindakan").on("change", function(){
    var isChecked = $(this).is(":checked");
    $("#tindakan").attr("disabled", !isChecked);
})

$('#resepObat').repeater({
    initEmpty: false,
    defaultValues: {
        'text-input': 'foo'
    },
    show: function () {
        $(this).slideDown();
    },
    hide: function (deleteElement) {
        $(this).slideUp(deleteElement);
    }
});

$("#addForm").on('click', function(){
    setTimeout(() => {
        $(".selek2").select2({
            placeholder: "Pilih obat",
            allowClear: true
        }); 
    }, 100);
})

$("#rencanaMedikamentosaForm").on('submit', function(e){
    e.preventDefault();
    const buttonSubmit = $(".buttonSubmit");
    buttonSubmit.attr("data-kt-indicator", "on"); 
    buttonSubmit.attr('disabled', true);
    if(jumlahMedikamentosaPasien == 0){
        $.ajax({
            url         : "/medikamentosaPasiens",
            type        : "POST",
            processData : false,
            contentType : false,
            data        : new FormData($("#rencanaMedikamentosaForm")[0]),
            success     : function(result){
                if(result.success){
                    var parameter = {message:result.message, icon:'success'};
                    $("#rencanaMedikamentosaModal").modal('hide');
                    $("#rencanaMedikamentosa").attr('onclick', 'return false');
                    $(".labelError").addClass("d-none");
                    $('[data-repeater-list]').empty();
                }else{
                    var parameter = {message:result.message, icon:'error'};
                    $.each(result.error, function(key, value){
                        $(`#error_${key}`).text(value);
                        $(`#error_${key}`).removeClass("d-none");
                        $(`#error_${key}`).addClass("text-danger");
                    })
                }
                
                sweetAlert(parameter);
            },
            complete    : function(){
                buttonSubmit.removeAttr("data-kt-indicator");
                buttonSubmit.attr('disabled', false);
            }
        });
    }else{
        $.ajax({
            url         : "/medikamentosaPasiens/"+kunjunganId,
            type        : "PUT",
            data        : $("#rencanaMedikamentosaForm").serialize(),
            success     : function(result){
                if(result.success){
                    var parameter = {message:result.message, icon:'success'};
                    $("#rencanaMedikamentosaModal").modal('hide');
                    $(".labelError").addClass("d-none");
                    $('[data-repeater-list]').empty();
                    setTimeout(() => {
                        location.reload();
                    }, 1000);
                }else{
                    var parameter = {message:result.message, icon:'error'};
                    $.each(result.error, function(key, value){
                        $(`#error_${key}`).text(value);
                        $(`#error_${key}`).removeClass("d-none");
                        $(`#error_${key}`).addClass("text-danger");
                    })
                }
                
                sweetAlert(parameter);
            },
            complete    : function(){
                buttonSubmit.removeAttr("data-kt-indicator");
                buttonSubmit.attr('disabled', false);
            }
        });
    }
})

$("#rencanaMedikamentosaModal").on('hide.bs.modal', function(){
    baruBuka = 0;
});

function deleteMedikamentosaPasien(id) {
    // if(baruBuka < jumlahMedikamentosaPasien){
    //     baruBuka++;
    // }else{
    // }
    $("#medikamentosaPasien"+id).slideUp("2000", function() { 
        $(this).remove(); } 
    );
}

function pilihObat(item){
    var $index = $(item).closest("[data-repeater-item]").index();
    $.ajax({
        url     : `/medikamentosas/${item.value}/edit`,
        type    : "GET",
        success : function(result){
            var $namaElement = `resepObat[${$index}][sediaan]`;
            $(`input[name="${$namaElement}"]`).val(result.satuan.nama);
        }
    })
}

function pilihObatTersimpan(id, value){
    if(baruBuka < jumlahMedikamentosaPasien){
        baruBuka++;
    }else{
        $.ajax({
            url     : `/medikamentosas/${value}/edit`,
            type    : "GET",
            success : function(result){
                $(`#sediaan${id}`).val(result.satuan.nama);
            }
        })
    }
}

function medikamentosaPasiens(id){
    $.ajax({
        url     : "/medikamentosaPasiens/"+id,
        type    : "get",
        success : function(result){
            $("#medikamentosaPasiens").html(result);
        }
    })
}