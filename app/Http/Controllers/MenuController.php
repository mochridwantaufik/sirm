<?php

namespace App\Http\Controllers;

use App\Models\Menu;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;
use Spatie\Permission\Models\Permission;

class MenuController extends Controller
{
    protected $title;
    public function __construct()
    {
        $this->title = "Menu";
    }

    public function index(Request $request)
    {
        $data["title"]       = $this->title;
        $data["menus"]       = Menu::where("parents", null)->orderBy("index")->get();
        $data["permissions"] = Permission::all();
        foreach ($data["menus"] as $menus) {
            if (isset($menus->childrens)) {
                foreach (json_decode($menus->childrens, true) as $childrens) {
                    $data["childrens"][$menus->id][] = (object) Menu::find($childrens["id"]);
                }
            }
        }
        // return ($data["childrens"]);
        return view("Menu.index", $data);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'label'    => 'required|max:25',
            'kategori' => 'required',
        ], [
            'label.max'         => 'Label maksimal 25 karakter',
            'kategori.required' => 'Pilih salah satu kategori',
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Menu Baru gagal ditambahkan",
                "error"   => $validator->errors(),
            ];
        } else {
            Menu::create([
                "icon"          => $request->icon,
                "label"         => $request->label,
                "link"          => $request->link,
                "kategori"      => $request->kategori,
                "permission_id" => $request->permission,
            ]);

            $data = [
                "success" => true,
                "message" => "Menu Baru berhasil ditambahkan",
            ];
        }

        return $data;
    }

    public function edit($id)
    {
        return response()->json(Menu::find($id));
    }

    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            'editLabel'    => 'required|max:25',
            'editKategori' => 'required',
        ], [
            'editLabel.max'         => 'Label maksimal 25 karakter',
            'editKategori.required' => 'Pilih salah satu kategori',
        ]);

        if ($validator->fails()) {
            $data = [
                "success" => false,
                "message" => "Menu gagal disimpan",
                "error"   => $validator->errors(),
            ];
        } else {
            $menu                = Menu::find($id);
            $menu->icon          = $request->editIcon;
            $menu->label         = $request->editLabel;
            $menu->link          = $request->editLink;
            $menu->kategori      = $request->editKategori;
            $menu->permission_id = $request->editPermission;
            $menu->save();

            $data = [
                "success" => true,
                "message" => "Menu Baru berhasil disimpan",
            ];
        }

        return $data;
    }

    public function setIndex(Request $request)
    {
        $index = json_decode($request->index);
        $i     = 0;
        $menu  = DB::table('menus')->update(array('index' => null, 'childrens' => null));
        foreach ($index as $index) {
            $menu = Menu::find($index->id);
            if (isset($index->children)) {
                $menu->childrens = $index->children;
                $j               = 0;
                $subMenu         = DB::table('menus')->update(array('parents' => null));
                foreach ($index->children as $children) {
                    $subMenu          = Menu::find($children->id);
                    $subMenu->index   = "$i.$j";
                    $subMenu->parents = $index->id;
                    $subMenu->save();
                    $j++;
                }
            }
            $menu->index = $i;
            $menu->save();
            $i++;
        }
        return ["success" => true, "message" => "Berhasil mengatur posisi menu"];
    }

    public function destroy($id)
    {
        Menu::destroy($id);
        return [
            "success" => true,
            "message" => "Menu berhasil dihapus",
        ];
    }
}
