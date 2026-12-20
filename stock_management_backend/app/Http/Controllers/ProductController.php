<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Product;
use Illuminate\Support\Facades\Storage;
use RuntimeException;
use Throwable;

class ProductController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //Get all products with their category
        return response()->json(Product::with('category')->get());
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //Create a new product
        $request->validate([
            //check if category_id exists in categories table
            'category_id' => 'required|exists:categories,id',
            'name' => 'required|string|max:255',
            'description' => 'nullable|string',
            'price' => 'required|numeric|min:0',
            'stock' => 'nullable|integer|min:0',
            'image_url' => 'nullable|string|max:500',
            'image' => 'nullable|image|mimes:jpg,jpeg,png,webp|max:2048',
        ]);
        $product = new Product([
            //get category from validate to put in table one by one
            'category_id' => $request->category_id,
            'name' => $request->name,
            'description' => $request->description,
            'price' => $request->price,
            'stock' => $request->stock ?? 0,
            'image_url' => $request->image_url,
        ]);
        $this->saveProduct($request, $product);

        return response()->json($product, 201);
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //Get one product with it's category
        $product = Product::with('category')->findOrFail($id);
        return response()->json($product);

    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //Update a product by ID
        $request->validate([
            //check if category_id exists in categories table
            'category_id' => 'required|exists:categories,id',
            'name' => 'required|string|max:255',
            'description' => 'nullable|string',
            'price' => 'required|numeric|min:0',
            'stock' => 'nullable|integer|min:0',
            'image_url' => 'nullable|string|max:500',
            'image' => 'nullable|image|mimes:jpg,jpeg,png,webp|max:2048',
        ]);
        $product = Product::findOrFail($id);
        $product->fill([
            //get category from validate to put in table one by one
            'category_id' => $request->category_id,
            'name' => $request->name,
            'description' => $request->exists('description') ? $request->description : $product->description,
            'price' => $request->price,
            'stock' => $request->stock ?? $product->stock,
            'image_url' => $request->image_url ?? $product->image_url,
        ]);
        $this->saveProduct($request, $product);

        return response()->json($product);
    }

    public function photo(string $filename)
    {
        $disk = Storage::disk('local');
        $path = 'product-photos/'.$filename;
        abort_unless($disk->exists($path), 404);

        return $disk->response($path, null, ['X-Content-Type-Options' => 'nosniff']);
    }

    private function saveProduct(Request $request, Product $product): void
    {
        $image = $request->file('image');
        if ($image === null) {
            $product->save();
            return;
        }

        $path = $image->store('product-photos', 'local');
        if ($path === false) {
            throw new RuntimeException('Could not store the product photo.');
        }

        try {
            // A relative URL works from the emulator and desktop API hosts.
            $product->image_url = route('product-photos.show', ['filename' => basename($path)], false);
            $product->save();
        } catch (Throwable $error) {
            Storage::disk('local')->delete($path);
            throw $error;
        }
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //Delete a product by ID
        $product = Product::findOrFail($id);
        $product->delete();

        return response()->json(['message' => 'Product deleted successfully']);
    }
}
