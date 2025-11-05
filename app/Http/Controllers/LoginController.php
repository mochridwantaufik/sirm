<?php

namespace App\Http\Controllers;

use App\Models\Operator;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Session;
use Illuminate\Support\Facades\Validator;

class LoginController extends Controller
{
    public function index()
    {
        return view('login');
    }

    public function login(Request $request)
    {
        $credentials = $request->validate([
            'nik'      => ['required'],
            'password' => ['required'],
        ]);
        // dd(1);
        // dd(Hash::make('P@ssw0rd'));
        if (Auth::attempt($credentials)) {
            $request->session()->regenerate();
            $karyawan = $this->getDataSibika($request->nik)->json();
            Session::put('id', Auth::user()->id);
            Session::put('nik', $request->nik);
            Session::put('nama', $karyawan["data"]["nama"] ?? Auth::user()->nama);
            Session::put('email', $karyawan["data"]["email_unisba"] ?? null);
            Session::put('foto', $karyawan["data"]["foto"] ?? asset('images/health-check.png'));

            return redirect()->intended('/home');
        }

        return back()->withErrors([
            'nik' => 'NIK atau Password keliru',
        ])->onlyInput('nik');
    }

    public function loginSisfo(Request $request)
    {
        $validator = Validator::make($request->all(), [
            "username" => 'required',
            "session"  => 'required',
        ]);
        if ($validator->fails()) {
            return back();
        } else {

            $curl       = curl_init();
            $postFields = "username=$request->username&jenis=kar&session=$request->session";
            curl_setopt_array($curl, array(
                CURLOPT_URL            => 'https://sisfo.unisba.ac.id/api/login',
                CURLOPT_RETURNTRANSFER => true,
                CURLOPT_ENCODING       => '',
                CURLOPT_MAXREDIRS      => 10,
                CURLOPT_TIMEOUT        => 0,
                CURLOPT_FOLLOWLOCATION => true,
                CURLOPT_HTTP_VERSION   => CURL_HTTP_VERSION_1_1,
                CURLOPT_CUSTOMREQUEST  => 'POST',
                CURLOPT_POSTFIELDS     => $postFields,
                CURLOPT_SSL_VERIFYPEER => false,
                CURLOPT_HTTPHEADER     => array(
                    'sisfo-key: unisbapsitek@2022',
                    'Content-Type: application/x-www-form-urlencoded',
                ),
            ));

            $response = curl_exec($curl);

            curl_close($curl);

            $response = json_decode($response);
            if ($response->status) {
                $id = Operator::where('nik', $response->data->NIK)->first();
                if (Auth::loginUsingId($id->id)) {
                    $karyawan = $this->getDataSibika($response->data->NIK)->json();
                    Session::put('id', Auth::user()->id);
                    Session::put('nik', $request->nik);
                    Session::put('nama', $karyawan["data"]["nama"] ?? Auth::user()->nama);
                    Session::put('email', $karyawan["data"]["email_unisba"] ?? null);
                    Session::put('foto', $karyawan["data"]["foto"] ?? asset('images/health-check.png'));

                    return redirect()->intended('/home');
                }
            } else {
                return back()->with(['status' => false, 'message' => 'Login gagal dilakukan']);
            }
        }
    }

    public function logout(Request $request)
    {
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();
        return redirect('/');
    }
}
