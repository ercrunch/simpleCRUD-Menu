<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Product;
use App\Models\Detail;
use Illuminate\Support\Facades\Session;

class ProductController extends Controller
{
    // Halaman Awal User
    public function home() {
        $products = Product::all();

        return view('home', compact('products'));
    }

    // Halaman Catalog Product User
    public function user() {
        $products = Product::all();

        return view('catalog', compact('products'));
    }
  
    public function detail(Request $request,$id){
        $products = Product::find($id);
        $details = Detail::find($id);

        return view('detail', compact('products', 'details'));
    }
    
    // Halaman Content Product Admin
    public function index() {
        $items = Product::all();

        return view('admin.contentProduct', [
            'products' => $items
        ]);
    }

    // Menyimpan gambar
    public function store(Request $request) {
        // Ambil semua data dari form
        $data = $request->all();
    
        // Menangani file gambar yang di-upload
        if ($request->hasFile('image')) {
            $data['image'] = $request->file('image')->store('product', 'public');
        } else {
            $data['image'] = ''; // Jika tidak ada gambar, kosongkan nilai image
        }
    
        // Menambahkan kategori ke data produk
        $data['category'] = $request->category;
    
        unset($data['updated_at']);
    
        // simpan produk baru
        Product::create($data);
    
        // Redirect ke halaman produk
        return redirect()->route('contentProduct.index');
    }
    

    public function update(Request $request, $id) {
        // get data berdasarkan id
        $data = Product::find($id);

        if (!$data) {
            return redirect()->route('contentProduct.index')->withErrors('Product not found.');
        }

        $categories = Product::select('category')->distinct()->get();

        return view('admin.process.updateProduct', compact('data', 'categories'));
    }
    

    public function updated(Request $request, $id) {
        $data = Product::find($id);

        if (!$data) {
            return redirect()->route('contentProduct.index')->withErrors('Product not found.');
        }

        $updatedData = $request->except('_token');

        if ($request->hasFile('image')) {
            $updatedData['image'] = $request->file('image')->store('product', 'public');
        } else {
            $updatedData['image'] = $data->image; 
        }

        // add kategori
        $updatedData['category'] = $request->category;

        unset($updatedData['updated_at']);

        $data->update($updatedData);

        return redirect()->route('contentProduct.index');
    }

    public function delete(Request $request,$id){
        $data = Product::find($id);

        if($data){
            $data->delete();
        }

        return redirect()->route('contentProduct.index');
    }
    
}
