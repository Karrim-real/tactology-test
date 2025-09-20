<?php

use App\Http\Controllers\Api\V1\Auth\AuthController;
use App\Http\Controllers\Api\V1\TaskManagementController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::group(['prefix' => 'v1'], function () {
    Route::get('test', function () {
        return response()->json(['status' => true, 'message' => "API v1 is up and running", 'data' => new stdClass, 'errors' => new stdClass,], 200);
    });

    Route::controller(AuthController::class)->group(function () {
        Route::post('/auth/register', 'Register')->name('auth.register');
        Route::post('/auth/login', 'Login')->name('auth.login');
        Route::middleware('auth:api')->group(function () {
            Route::get('/user/profile', 'profile')->name('user.profile')->middleware('throttle:1,0.30');
            Route::get('/user/logout', 'logout')->name('user.logout');
        });
    });

    Route::controller(TaskManagementController::class)->group(function () {
        Route::get('/tasks', 'index')->name('tasks.index')->middleware('throttle:1,0.30');
        Route::post('/tasks', 'store')->name('tasks.store')->middleware('throttle:1,0.30');
        Route::get('/tasks/{id}', 'show')->name('tasks.show')->middleware('throttle:1,0.30');
        Route::put('/tasks/{id}', 'update')->name('tasks.update')->middleware('throttle:1,0.30');
        Route::delete('/tasks/{id}', 'destroy')->name('tasks.destroy')->middleware('throttle:1,0.30');
    });
});
