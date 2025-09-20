<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Models\Category;
use App\Services\TaskManagerService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class TaskManagementController extends Controller
{

    protected $taskManagerService;
    public function __construct(TaskManagerService $taskManagerService)
    {
        $this->taskManagerService = $taskManagerService;
    }
    /**
     * Display a listing of the resource.
     */
    public function index(Request $request)
    {
        try {
            $tasks = $this->taskManagerService->Tasks($request);
            // return view('index', compact('tasks'));
            $blogs = $this->taskManagerService->Tasks($request);
            $categories = Category::all();
            // return $this->SuccessResponse('Task Created', $task);
            return view('index', compact('blogs', 'categories'));
        } catch (\Throwable $th) {
            return $this->ErrorResponse($th->getMessage(), 500);
        }
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        try {
            //code...
            $validator = Validator::make($request->all(), [
                'title' => 'required|string',
                'description' => 'required|string',
                'image' => 'required|image|mimes:png,jpg',
                'priority' => 'nullable|string',
            ]);

            if ($validator->fails()) {
                return $this->ErrorResponse($validator->errors(), 422);
            }

            if ($request->hasFile('image')) {

            }

             $image = "";
            if ($request->hasFile('image')) {
                $image = $request->file('image');
                $localFolder = 'image' . '/';
                $extension = $image->getClientOriginalExtension();
                $file  = $request->name . time() . '.' . $extension;
                if ($image->move($localFolder, $file)) {
                    $image = config('app.url') . $localFolder . $file;
                }
            }
            $data = [
                'title' => $request->title,
                'description' => $request->description,
                'due_date' => $request->due_date,
                'image' => $image,
                'user_id' => auth()->user()->id,
                'priority' => $request->priority,
            ];
            $task = $this->taskManagerService->CreateTask($data);
            return $this->SuccessResponse('Task Created', $task);
        } catch (\Throwable $th) {
            return $this->ErrorResponse($th->getMessage(), 500);
        }
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        try {
            $task = $this->taskManagerService->Task($id);
            if ($task) {
                return $this->SuccessResponse('Task', $task);
            }
            return $this->ErrorResponse('Task Not Found', 404);
        } catch (\Throwable $th) {
            return $this->ErrorResponse($th->getMessage(), 500);
        }
    }


    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        try {
            $validator = Validator::make($request->all(), [
                'title' => 'nullable|string',
                'description' => 'nullable|string',
                'due_date' => 'nullable|date',
                'image' => 'nullable|image|mimes:png,jpg',
                'priority' => 'nullable|string',
            ]);

            if ($validator->fails()) {
                return $this->ErrorResponse($validator->errors(), 422);
            }
            $task = $this->taskManagerService->Task($id);
            if (!$task) {
                return $this->ErrorResponse('Task Not Found', 404);
            }
 $image = "";
            if ($request->hasFile('image')) {
                $image = $request->file('image');
                $localFolder = 'image' . '/';
                $extension = $image->getClientOriginalExtension();
                $file  = $request->name . time() . '.' . $extension;
                if ($image->move($localFolder, $file)) {
                    $image = config('app.url') . $localFolder . $file;
                }
            }
            $data = [
                'title' => $request->title ?? $task->title,
                'description' => $request->description ?? $task->description,
                'image' => $image ?? $task->image,
                'priority' => $request->priority ?? $task->priority,
            ];
            $taskUpdated = $this->taskManagerService->UpdateTask($id, $data);
            if ($taskUpdated) {
                return $this->SuccessResponse('Task Updated', $task);
            }
            return $this->ErrorResponse('Unable to update Task', 403);
        } catch (\Throwable $th) {
            return $this->ErrorResponse($th->getMessage(), 500);
        }
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        try {

            $task = $this->taskManagerService->Task($id);
            if (!$task) {
                return $this->ErrorResponse('Task Not Found', 404);
            }
            $taskDeleted = $this->taskManagerService->DeleteTask($id);
            if ($taskDeleted) {
                return $this->SuccessResponse('Task Deleted', $task);
            }
            return $this->ErrorResponse('Unable to delete Task', 403);
        } catch (\Throwable $th) {
            return $this->ErrorResponse($th->getMessage(), 500);
        }
    }

    public function About()
    {
        return view('about');
    }

    public function Contact()
    {
        return view('contact');
    }

    public function NotFound()
    {
        return view('error');
    }

    public function Login()
    {
        return view('login');
    }

    public function Register()
    {
        return view('register');
    }
}
