<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class TaskManagerSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $bllogs = [
            [
                'title' => 'A Love So Strong Walks Together Through The Mild Fall In High Park',
                'description' => 'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.',
                'due_date' => '2023-12-31',
                'priority' => 'high',
                'category_id' => 1,
                'image' => 'images/post/travel-post-4.jpg'
            ],
            [
                'title' => 'A Love So Strong Walks Together Through The Mild Fall In High Park 2',
                'description' => 'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.',
                'due_date' => '2023-12-31',
                'priority' => 'high',
                'category_id' => 1,
                'image' => 'images/post/travel-post-3.jpg'
            ],
            [
                'title' => 'A Love So Strong Walks Together Through The Mild Fall In High Park 3',
                'description' => 'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.',
                'due_date' => '2023-12-31',
                'priority' => 'high',
                'category_id' => 1,
                'image' => 'images/post/travel-post-2.jpg'
            ],
            [
                'title' => 'A Love So Strong Walks Together Through The Mild Fall In High Park 4',
                'description' => 'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.',
                'due_date' => '2023-12-31',
                'priority' => 'high',
                'category_id' => 1,
                'image' => 'images/post/travel-post-1.jpg'
            ],
        ];

        foreach ($bllogs as $blog) {
            \App\Models\TaskManager::create($blog);
        }
    }
}
