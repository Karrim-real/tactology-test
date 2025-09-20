<?php

namespace Database\Seeders;

use App\Models\Category;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class CategorySeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $categories = [
            [
                'name' => 'Finace',
                'status' => 'active'
            ],
            [
                'name' => 'Business',
                'status' => 'active'
            ],
            [
                'name' => 'Technlogy',
                'status' => 'active'
            ],
            [
                'name' => 'Travel',
                'status' => 'inactive'
            ]
        ];
        foreach ($categories as $category) {
            Category::create($category);
        }
    }
}
