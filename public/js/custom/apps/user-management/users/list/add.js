"use strict";
var KTOperatorAddOperator = function() {
    const t = document.getElementById("kt_modal_add_user"),
        e = t.querySelector("#kt_modal_add_user_form"),
        n = new bootstrap.Modal(t);
    return {
        init: function() {
            (() => {
                const i = t.querySelector('[data-kt-users-modal-action="submit"]');
                i.addEventListener("click", (t => {
                    t.preventDefault(), 
                    (i.setAttribute("data-kt-indicator", "on"), i.disabled = !0, setTimeout((function() {
                        i.removeAttribute("data-kt-indicator"), i.disabled = !1, 
                        $.ajax({
                            type        : 'POST',
                            url         : '/operators',
                            processData : false,
                            contentType : false,
                            data        : new FormData($("#kt_modal_add_user_form")[0]),
                            success     : function(result){
                                if(result.success){
                                    var parameter = {message:result.message, icon:'success', button:'primary'};
                                    n.hide();
                                    tableOperator.ajax.reload();
                                }else{
                                    var parameter = {message:result.message, icon:'error', button:'danger'};
                                    $.each(result.error, function(key, value){
                                        $(`#error_${key}`).text(value);
                                        $(`#error_${key}`).addClass("text-danger");
                                    })
                                }
                                
                                sweetAlert(parameter);
                            }
                        })                            
                    }), 2e3))
                })), t.querySelector('[data-kt-users-modal-action="cancel"]').addEventListener("click", (t => {
                    t.preventDefault(), Swal.fire({
                        text: "Yakin anda mau keluar?",
                        icon: "warning",
                        showCancelButton: !0,
                        buttonsStyling: !1,
                        confirmButtonText: "Ya, Keluar saja!",
                        cancelButtonText: "Tidak, Kembali saja",
                        customClass: {
                            confirmButton: "btn btn-primary",
                            cancelButton: "btn btn-active-light"
                        }
                    }).then((function(t) {
                        t.value ? (e.reset(), n.hide()) : "cancel" === t.dismiss 
                    }))
                })), t.querySelector('[data-kt-users-modal-action="close"]').addEventListener("click", (t => {
                    t.preventDefault(), Swal.fire({
                        text: "Yakin anda mau keluar?",
                        icon: "warning",
                        showCancelButton: !0,
                        buttonsStyling: !1,
                        confirmButtonText: "Ya, Keluar saja!",
                        cancelButtonText: "Tidak, Kembali saja",
                        customClass: {
                            confirmButton: "btn btn-primary",
                            cancelButton: "btn btn-active-light"
                        }
                    }).then((function(t) {
                        t.value ? (e.reset(), n.hide()) : "cancel" === t.dismiss 
                    }))
                }))
            })()
        }
    }
}();
KTUtil.onDOMContentLoaded((function() {
    KTOperatorAddOperator.init()
}));