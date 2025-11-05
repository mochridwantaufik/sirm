<?php

namespace App\Http\Controllers;

use App\Models\Operator;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Session;
use Illuminate\Support\Facades\Validator;
use Spatie\Permission\Models\Role;
use Yajra\DataTables\Facades\DataTables;

class OperatorController extends Controller
{
    protected $title;

    public function __construct()
    {
        $this->title = "Operator";
    }

    public function index(Request $request)
    {
        if ($request->ajax()) {
            $operators = Operator::orderBy('nik');

            if ($keyword = $request->get('search')['value']) {
                $operators->where('nik', 'LIKE', "%$keyword%");
            }

            return DataTables::of($operators)
                ->addIndexColumn()
                ->addColumn('roles', function ($operators) {
                    return $operators->getRoleNames()->first();
                })
                ->addColumn('nama', function ($operators) {
                    $karyawan = $this->getDataSibika($operators->nik);
                    return $karyawan["data"]["nama"] ?? $operators->nama;
                })
                ->addColumn('foto', function ($operators) {
                    $karyawan = $this->getDataSibika($operators->nik);
                    return $karyawan["data"]["foto"] ?? asset('images/health-check.png');
                })
                ->make(true);
        }
        $data['role']       = Role::all();
        $data['title']      = $this->title;
        $data['breadcrumb'] = [
            [
                "label"  => "Operator Management",
                "link"   => false,
                "active" => false,
            ],
            [
                "label"  => "Operators",
                "link"   => '/operator',
                "active" => true,
            ],
        ];
        return view('Operator.index', $data);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'nik'  => 'required|max:7|unique:operators',
            'role' => 'required',
        ], [
            'nik.required'  => 'NIK tidak boleh kosong',
            'nik.max'       => 'NIK maksimal 7 karakter',
            'nik.unique'    => 'NIK sudah terdaftar',
            'role.required' => 'Pilih salah satu role',
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Operator Baru gagal ditambahkan",
                "error"   => $validator->errors(),
            ];
        } else {
            $operator = Operator::create([
                "nik" => $request->nik,
            ]);
            $operator->assignRole($request->role);
            $data = [
                "success" => true,
                "message" => "Operator Baru berhasil ditambahkan",
            ];
        }

        return $data;
    }

    public function show($id)
    {
        $data['breadcrumb'] = [
            [
                "label"  => "Operator Management",
                "link"   => false,
                "active" => false,
            ],
            [
                "label"  => "Operators",
                "link"   => '/operators',
                "active" => false,
            ],
            [
                "label"  => "Emma Smith",
                "link"   => '/operators/1',
                "active" => true,
            ],
        ];
        $data['title'] = $this->title;
        return view('Operator.view', $data);
    }

    public function edit($id)
    {
        $data         = Operator::find($id);
        $data['role'] = ($data->getRoleNames()->first() !== null) ? $data->getRoleNames()->first() : null;
        if ($data) {
            return [
                "success" => true,
                "data"    => $data,
            ];
        } else {
            return [
                "success" => false,
                "data"    => "Data tidak ditemukan",
            ];
        }
    }

    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            'nik'  => 'required|max:7',
            'role' => 'required',
        ], [
            'nik.required'  => 'NIK tidak boleh kosong',
            'nik.max'       => 'NIK maksimal 7 karakter',
            'nik.unique'    => 'NIK sudah terdaftar',
            'role.required' => 'Pilih salah satu role',
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Operator gagal disimpan",
                "error"   => $validator->errors(),
            ];
        } else {
            $operator      = Operator::find($id);
            $operator->nik = $request->nik;
            $operator->save();
            $operator->syncRoles([$request->role]);

            $data = [
                "success" => true,
                "message" => "Operator berhasil disimpan",
            ];
        }

        return $data;
    }

    public function destroy($id)
    {
        Operator::destroy($id);

        return [
            "success" => true,
            "message" => "Operator berhasil dihapus",
        ];
    }

    public function gantiPassword()
    {
        $data['title']      = "Ganti Password";
        $data['breadcrumb'] = [
            [
                "label"  => "Ganti Password",
                "link"   => false,
                "active" => true,
            ],
        ];
        return view("$this->title.gantiPassword", $data);
    }

    public function gantiPasswords(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'passwordLama' => 'required',
            'password'     => 'required|confirmed',
        ], [
            'passwordLama.required' => 'Password Lama tidak boleh kosong',
            'password.required'     => 'Password Baru tidak boleh kosong',
            'password.confirmed'    => 'Password tidak sama',
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Password baru gagal diganti",
                "error"   => $validator->errors(),
            ];
        } else {
            $operator = Operator::find(Session::get('id'));
            if (Hash::check($request->passwordLama, $operator->password)) {
                $operator->password = Hash::make($request->password);
                $operator->save();
                $data = [
                    "success" => true,
                    "message" => "Password baru berhasil diganti",
                ];
            } else {
                $data = [
                    "success" => false,
                    "message" => "Password baru gagal diganti",
                    "error"   => ["passwordLama" => ["Password Lama tidak sesuai"]],
                ];
            }
        }

        return $data;
    }
}
