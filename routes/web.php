<?php

use App\Http\Controllers\ProfileController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\CatalogController;
use App\Http\Controllers\DetailController;
use Illuminate\Support\Facades\Route;

// Halaman Utama (Home Landing Page)
Route::get('/', [ProductController::class, 'home'], function () {
    return view('home');
});

// Halaman Catalog
Route::get('/catalog-page', [ProductController::class, 'user'], function () {
    return view('catalog');
});

// Halaman Detail
Route::get('/detail-product{id}', [ProductController::class, 'detail'])->name('product.detail');


// HALAMAN ADMIN //

    // Halaman Dashboard Admin
    Route::get('/dashboard', function () {
        return view('dashboard');
    })->middleware(['auth', 'verified'])->name('dashboard');

    Route::middleware('auth')->group(function () {
        Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
        Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
        Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
    });

    // Halaman Content Product Admin
    Route::get('/content-product', [ProductController::class, 'index'], function () {
        return view('/admin/contentProduct');
    })->middleware(['auth', 'verified'])->name('contentProduct.index');

    Route::post('/content-product', [ProductController::class, 'store'], function () {
        return view('/admin/contentProduct');
    })->middleware(['auth', 'verified'])->name('contentProduct.store'); //Storage Product

// END HALAMAN ADMIN //

// PROSES ADMIN //

    // CREATE //

        // Tambah Baru Product
        Route::get('/add-new-product', function () {
            return view('/admin/process/addProduct');
        })->middleware(['auth', 'verified'])->name('addProduct');

    // END CREATE //

    // UPDATE //

        // Update Product
        Route::get('/update-product{id}', [ProductController::class, 'update'], function () {
            return view('/admin/updateProduct');
        })->middleware(['auth', 'verified'])->name('updateProduct.update');

        Route::post('/update-product{id}', [ProductController::class, 'updated'], function () {
            return view('/admin/updateProduct');
        })->middleware(['auth', 'verified'])->name('updateProduct.updated');

    // END UPDATE //

    // DELETE //

        // Hapus Data Product
        Route::delete('/delete-product{id}', [ProductController::class, 'delete'], function () {
            return view('/admin/deleteProduct');
        })->middleware(['auth', 'verified'])->name('deleteProduct.delete');

    // END DELETE //

// END PROSES ADMIN //

require __DIR__.'/auth.php';
