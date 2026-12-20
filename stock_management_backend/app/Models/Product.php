<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    protected $fillable = ['category_id', 'name', 'description', 'price', 'stock', 'image_url'];

    // Many-to-One: A product belongs to one category
    public function category()
    {
        return $this->belongsTo(Category::class);
    }

    // One-to-Many: A product has many stock transactions
    public function transactions()
    {
        return $this->hasMany(StockTransaction::class);
    }
}

