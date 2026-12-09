<?php

use App\Http\Controllers\ProductController;
use Illuminate\Support\Facades\Route;



Route::get('/', [ProductController::class, 'index'])->name('products.index');
Route::get('/products/{product}/history/{providerSlug}', [ProductController::class, 'history'])->name('products.history');
Route::get('/products/{product}', [ProductController::class, 'show'])->name('products.show');
