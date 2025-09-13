<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Position;
use Illuminate\Http\RedirectResponse;
use Illuminate\Support\Facades\Redirect;
use App\Http\Requests\PositionUpdateRequest;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;

class PositionController extends Controller
{
    public function index()
    {
        $positions = Position::withCount('users')
        ->orderBy('name')
        ->paginate(10);
        // dd($positions);
        return view('position.index', [
            'positions' => $positions
        ]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'name' => ['required','string','max:100','unique:positions,name'],
        ]);

        $pos = Position::create($data);
        Log::info('Position created', [
            'username' => Auth::user()->username,
            'position_id' => $pos->uuid,
            'position_name' => $pos->name,
        ]);

        return back()->with('status', 'position-created');
    }

    public function update(PositionUpdateRequest $request, Position $position): RedirectResponse
    {
        $position->update($request->validated());
        Log::info('Position updated', [
            'username' => Auth::user()->username,
            'position_id' => $position->uuid,
            'position_name' => $position->name,
        ]);

        return Redirect::route('position.index')->with('status', 'position-updated');
    }

    public function destroy(Position $position)
    {
        $position->delete();
        Log::info('Position deleted', [
            'username' => Auth::user()->username,
            'position_id' => $position->uuid,
            'position_name' => $position->name,
        ]);
        return back()->with('status', 'position-deleted');
    }
}
