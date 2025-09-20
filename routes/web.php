<?php

use App\Events\UserCreated;
use App\Http\Controllers\Api\V1\Auth\AuthController;
use App\Http\Controllers\Api\V1\TaskManagementController;
use App\Models\User;
use Illuminate\Console\View\Components\Task;
use Illuminate\Support\Facades\Route;
use Laravel\Socialite\Facades\Socialite;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "web" middleware group. Make something great!
|
*/

Route::get('/', [TaskManagementController::class, 'index'])->name('index');
Route::get('/blogs', [TaskManagementController::class, 'index'])->name('blogs');
Route::get('/blog/{id}', [TaskManagementController::class, 'SingleBlog'])->name('blog');

Route::get('/about', [TaskManagementController::class, 'about'])->name('about');
Route::get('/contact', [TaskManagementController::class, 'Contact'])->name('contact');
Route::get('/not-found', [TaskManagementController::class, 'NotFound'])->name('not-found');
Route::get('/register', [TaskManagementController::class, 'Register'])->name('register');
Route::get('/login', [TaskManagementController::class, 'Login'])->name('login');

Route::post('/register', [AuthController::class, 'Register'])->name('user.register');
Route::post('/login', [AuthController::class, 'Login'])->name('user.login');
