<?php

namespace App\Http\Controllers\Api\V1\Auth;

use App\Http\Controllers\Controller;
use App\Models\Category;
use App\Services\TaskManagerService;
use App\Services\UserAuthService;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class AuthController extends Controller
{
    use ApiResponseTrait;

    protected $userAuthService;
    protected $taskManagerService;

    public function __construct(UserAuthService $userAuthService, TaskManagerService $taskManagerService)
    {
        $this->userAuthService = $userAuthService;
        $this->taskManagerService = $taskManagerService;
    }
    // Ping Api
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        return $this->SuccessResponse('Api is Working');
    }


   public function Register(Request $request)
    {

        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:50',
            'email' => 'required|email|unique:users,email',
            'password' => 'required|string|max:40|confirmed',
        ]);

        if ($validator->fails()) {
            return $this->ErrorResponse($validator->errors(), 422);
        }

        $data = [
            'name' => $request->name,
            'email' => $request->email,
            'password' => bcrypt($request->password),
        ];

        if ($this->userAuthService->register($data)) {
            return response()->json([
                'status' => 1,
                'message' => 'User Register Successfully,Please use email and password to login, Thanks',
            ]);
        }
        return response()->json([
            'status' => 0,
            'message' => 'An error occurred while register user, Please check and try again'
        ], 501);
    }

      public function Login(Request $request)
    {

        $validator = Validator::make($request->all(), [
            'email' => 'required|email',
            'password' => 'required|string|max:40',
        ]);

        if ($validator->fails()) {
            return $this->ErrorResponse($validator->errors(), 422);
        }

        $data = [
            'email' => $request->email,
            'password' => $request->password,
        ];
        if (!$this->userAuthService->UserByEmail($data['email'])) {

            return response()->json([
                'status' => 0,
                'message' => 'User Not Found, Please check and try again'
            ], 404);
        }
        if ($this->userAuthService->login($data)) {

            $user = $this->userAuthService->userInfo(auth()->id());
            // return env('TOKEN_KEY');
            $token = $user->createToken("auth_key")->accessToken;
            return response()->json([
                'status' => 1,
                'message' => 'Login Successfully',
                'access_token' => $token,
                'user' => auth()->user()
            ], 200);
        }
        return response()->json([
            'status' => 0,
            'message' => 'Invalid email and password'
        ], 404);
    }

     public function Profile()
    {

        $user = auth()->user();

        return response()->json([
            'status' => 1,
            'message' => 'Login Successfully',
            'data' => $this->userAuthService->profile($user->id)
        ], 200);
    }

    public function logout()
    {

        auth()->user()->tokens()->delete();

        return response()->json([
            'status' => 1,
            'message' => 'User Logged Out Successfully'
        ]);
    }
}
