<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\StockTransaction;
use App\Models\Product;
use Illuminate\Support\Facades\DB;

class StockTransactionController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //Get all transactions with product info (newest first)
        return response()->json(
            StockTransaction::with('product')->latest()->orderByDesc('id')->get()
        );
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //Create a stock transaction (IN = add, OUT = subtract stock)
        $request->validate([
            'product_id'=> 'required|exists:products,id',
            'type'=> 'required|in:IN,OUT',
            'qty'=> 'required|integer|min:1|max:2147483647',
            'note'=> 'nullable|string'
        ]);

        $transaction = DB::transaction(function () use ($request) {
            // Lock the product so concurrent movements check the latest stock.
            $product = Product::lockForUpdate()->findOrFail($request->product_id);
            if ($request->type === 'OUT' && $product->stock < $request->qty) {
                return null;
            }

            if ($request->type ==='IN'){
                if ($request->qty > 2147483647 - $product->stock) {
                    abort(422, 'Quantity exceeds the maximum stock.');
                }
                $product->increment('stock',$request->qty);
            }else{
                $product->decrement('stock', $request->qty);
            }

            return StockTransaction::create([
                'product_id'=>$request->product_id,
                'type'=> $request->type,
                'qty' => $request->qty,
                'note'=> $request->note,
            ]);
        });

        if ($transaction === null) {
            return response()->json(['message' => 'Insufficient stock'], 400);
        }

        return response()->json($transaction->load('product'),201);


    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
    }
}
