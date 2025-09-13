<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Task;
use App\Http\Requests\TaskUpdateRequest;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;

class TaskController extends Controller
{
    public function index(Request $request)
    {
        $task = Task::where('user_id', Auth::id())
                    ->orderBy('start_date')
                    ->paginate(10);

        return view('task.index', [
            'task' => $task
        ]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'todo' => ['required','string','max:100'],
            'start_date' => ['required','date'],
        ]);
        $data['user_id'] = Auth::id();

        $task = Task::create($data);

        Log::info('Task created', [
            'username' => Auth::user()->username,
            'task_id' => $task->uuid,
            'todo' => $task->todo,
            'start_date'    => $task->start_date,
        ]);

        return back()->with('status', 'task-created');
    }

    public function update(Task $task)
    {
        $task->update(['end_date' => now()]);
        Log::info('Task finished', [
            'username' => Auth::user()->username,
            'task_id' => $task->uuid,
            'todo' => $task->todo,
            'end_date' => $task->end_date,
        ]);
        return back()->with('status', 'task-updated');
    }

    public function destroy(Task $task)
    {
        $task->delete();
        Log::info('Task deleted', [
            'username' => Auth::user()->username,
            'task_id' => $task->uuid,
            'todo' => $task->todo,
        ]);
        return back()->with('status','task-deleted');
    }
}
