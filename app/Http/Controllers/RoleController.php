<?php

namespace App\Http\Controllers;

use App\Models\Operator;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Validator;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;

class RoleController extends Controller
{
    protected $title;

    public function __construct()
    {
        $this->title = "Roles";
    }

    public function index(Request $request)
    {
        if ($request->ajax()) {
            $data['roles'] = Role::orderBy('id')->get();
            foreach ($data['roles'] as $item) {
                $data['jumlahOperator'][$item->id] = Operator::role($item->name)->count();
            }
            return view('Role.listRole', $data);
        }
        $data["permissionsGroup"] = Permission::all()->groupBy(function ($item, $key) {
            $group = explode('_', $item->name);
            return $group[0];
        });
        $data["title"]      = "Role";
        $data['breadcrumb'] = [
            [
                "label"  => "Operator Management",
                "link"   => false,
                "active" => false,
            ],
            [
                "label"  => "Roles",
                "link"   => '/roles',
                "active" => true,
            ],
        ];
        return view('Role.index', $data);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name'       => 'required|unique:roles',
            'permission' => 'required',
        ], [
            'name.required'       => 'Nama Role tidak boleh kosong',
            'name.unique'         => 'Role sudah terdaftar',
            'permission.required' => 'Pilih salah satu permission',
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Role Baru gagal ditambahkan",
                "error"   => $validator->errors(),
            ];
        } else {
            $role = Role::create([
                "name" => $request->name,
            ]);
            $role->givePermissionTo($request->permission);

            $data = [
                "success" => true,
                "message" => "Role Baru berhasil ditambahkan",
            ];
        }

        return $data;
    }

    public function show($id)
    {
        $decryptId        = Crypt::decrypt($id);
        $data['role']     = Role::find($decryptId);
        $data['operator'] = Operator::role($data['role']->name)->get();
        foreach ($data['operator'] as $item) {
            $karyawan                     = $this->getDataSibika($item->nik);
            $data["karyawan"][$item->nik] = $karyawan["data"] ?? null;
        }
        $data['title']      = $this->title;
        $data['breadcrumb'] = [
            [
                "label"  => "Operator Management",
                "link"   => false,
                "active" => false,
            ],
            [
                "label"  => "Roles",
                "link"   => false,
                "active" => false,
            ],
            [
                "label"  => $data['role']->name,
                "link"   => "roles/$id",
                "active" => true,
            ],
        ];
        return view('Role.view', $data);
    }

    public function edit($id)
    {
        $role       = Role::find($id);
        $permission = $role->getAllPermissions();
        return $permission;
    }

    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            'name'       => 'required',
            'permission' => 'required',
        ], [
            'name.required'       => 'Nama Role tidak boleh kosong',
            'name.unique'         => 'Role sudah terdaftar',
            'permission.required' => 'Pilih salah satu permission',
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Role gagal disimpan",
                "error"   => $validator->errors(),
            ];
        } else {
            $role       = Role::find($id);
            $role->name = $request->name;
            $role->save();
            $role->syncPermissions([]);
            $role->givePermissionTo($request->permission);

            $data = [
                "success" => true,
                "message" => "Role berhasil disimpan",
            ];
        }

        return $data;
    }

    public function destroy($id)
    {
        Role::destroy($id);

        return [
            "success" => true,
            "message" => "Role berhasil dihapus",
        ];
    }
}
