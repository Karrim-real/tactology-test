<?php

namespace App\Services;

use App\Models\TaskManager;
use Illuminate\Console\View\Components\Task;

class TaskManagerService
{
    protected $taskManager;
    public function __construct(TaskManager $TaskManager)
    {
        $this->taskManager = $TaskManager;
    }

    public function CreateTask(array $data)
    {
        return $this->taskManager->create($data);
    }

    public function Tasks($request)
    {
        $task = $this->taskManager;
        if ($request->has('priority')) {
            $task->where('priority', $request->priority);
        }
        if ($request->has('due_date')) {
            $task->where('due_date', $request->due_date);
        }
        if ($request->has('title')) {
            $task->where('title', $request->title);
        }
        if ($request->has('description')) {
            $task->where('description', $request->description);
        }
        if ($request->has('sort')) {
            $task->orderBy('due_date', $request->sort);
        }
        return $task->latest()->get();
        // return $tasks;
    }

    public function Task(int $task)
    {
        return $this->taskManager->find($task);
    }

    public function UpdateTask(int $string, array $data)
    {
        return $this->taskManager->find($string)->update($data);
    }

    public function DeleteTask($task)
    {
        return $this->taskManager->find($task)->delete();
    }

    public function AllTask()
    {
        return $this->taskManager->latest()->get();
    }
}
