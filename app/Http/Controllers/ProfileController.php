<?php

namespace App\Http\Controllers;

use App\Http\Requests\ProfileUpdateRequest;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Redirect;
use Illuminate\View\View;
use Illuminate\Support\Str;
use App\Models\Position;
use Illuminate\Support\Facades\Log;

class ProfileController extends Controller
{
    /**
     * Display the user's profile form.
     */
    public function edit(Request $request): View
    {
        $allPositions = Position::orderBy('name')->get();
        return view('profile.edit', [
            'user' => $request->user(), 'allPositions' => $allPositions
        ]);
    }

    /**
     * Update the user's profile information.
     */
    public function update(ProfileUpdateRequest $request): RedirectResponse
    {
        $user = $request->user();
        $data = $request->safe()->only(['name', 'username']);
        $data['username'] = Str::lower($data['username']);

        $user->fill($data)->save();
        if ($request->filled('position')) {
            $user->positions()->sync([$request->input('position')]);
        }
        Log::info('Profile updated', [
            'username' => $user->username,
            'name' => $user->name,
        ]);

        return Redirect::route('profile.edit')->with('status', 'profile-updated');
    }

    /**
     * Delete the user's account.
     */
    public function destroy(Request $request): RedirectResponse
    {
        $request->validateWithBag('userDeletion', [
            'password' => ['required', 'current_password'],
        ]);

        $user = $request->user();

        Auth::logout();
        $user->delete();
        $request->session()->invalidate();
        $request->session()->regenerateToken();

        Log::info('Profile deleted', [
            'username' => $user->username,
            'name' => $user->name,
        ]);

        return Redirect::to('/');
    }
}
