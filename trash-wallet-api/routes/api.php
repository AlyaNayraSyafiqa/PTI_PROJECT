<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\TransactionController;

Route::post('register', [AuthController::class, 'register']);
Route::post('login', [AuthController::class, 'login']);

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});

Route::middleware('auth:sanctum')->group(function () {
    Route::get('transactions/{userId}', [TransactionController::class, 'getTransactions']);
    Route::post('transactions', [TransactionController::class, 'createTransaction']);
    Route::get('users/{id}', [UserController::class, 'getUser']);
    Route::put('users/{id}', [UserController::class, 'updateUser']);
});
