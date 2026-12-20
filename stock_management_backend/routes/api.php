<?php

use App\Http\Controllers\ProductController;
use App\Http\Controllers\StockTransactionController;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\CategoryController;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

Route::apiResource('categories', CategoryController::class);
Route::apiResource('products', ProductController::class);
Route::apiResource('transactions',StockTransactionController::class);
Route::get('product-photos/{filename}', [ProductController::class, 'photo'])
    ->where('filename', '[A-Za-z0-9]{40}\.(?:jpg|jpeg|png|webp)')
    ->name('product-photos.show');
