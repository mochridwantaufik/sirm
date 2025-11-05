<?php

namespace App\Http\Controllers;

use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Spatie\Permission\Models\Permission;
use Yajra\DataTables\Facades\DataTables;

class PermissionController extends Controller
{

    protected $title;

    public function __construct()
    {
        $this->title = "Permissions";
    }

    public function index(Request $request)
    {
        if ($request->ajax()) {
            $permissions = Permission::orderBy('name');

            if ($keyword = $request->get('search')['value']) {
                $permissions->where('name', 'LIKE', "%$keyword%");
            }

            return DataTables::of($permissions)
                ->editColumn('created_at', function ($permissions) {
                    return Carbon::parse($permissions->created_at)->translatedFormat('d M Y H:i:s');
                })
                ->addColumn('roles', function ($permissions) {
                    return (array) $permissions->getRoleNames();
                })
                ->make(true);
        }
        $data["title"]      = "Permission";
        $data['breadcrumb'] = [
            [
                "label"  => "Operator Management",
                "link"   => false,
                "active" => false,
            ],
            [
                "label"  => "Permissions",
                "link"   => '/permissions',
                "active" => true,
            ],
        ];
        return view('Permission.index', $data);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'required|unique:permissions',
        ], [
            'name.required' => 'Nama Permission tidak boleh kosong',
            'name.unique'   => 'Permission sudah terdaftar',
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Permission Baru gagal ditambahkan",
                "error"   => $validator->errors(),
            ];
        } else {
            Permission::create([
                "name" => $request->name,
                "inti" => isset($request->permissions_core) ? true : false,
            ]);

            $data = [
                "success" => true,
                "message" => "Permission Baru berhasil ditambahkan",
            ];
        }

        return $data;
    }

    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'required',
        ], [
            'name.required' => 'Nama Permission tidak boleh kosong',
            'name.unique'   => 'Permission sudah terdaftar',
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Permission gagal disimpan",
                "error"   => $validator->errors(),
            ];
        } else {
            $permission       = Permission::find($id);
            $permission->name = $request->name;
            $permission->save();

            $data = [
                "success" => true,
                "message" => "Permission berhasil disimpan",
            ];
        }

        return $data;
    }

    public function destroy($id)
    {
        Permission::destroy($id);

        return [
            "success" => true,
            "message" => "Operator berhasil dihapus",
        ];
    }
}
