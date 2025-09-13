<?php

namespace App\Http\Requests;

use App\Models\User;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class ProfileUpdateRequest extends FormRequest
{
    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function authorize(): bool
    {
        return true;
    }
    public function rules(): array
    {
        return [
            'name' => ['required', 'string', 'max:255'],
            'username' => [
                'required','alpha_dash','min:3','max:30',
                Rule::unique('users','username')->ignore(
                    $this->user()->getKey(), $this->user()->getKeyName()
                ),
            ],
            'position' => ['nullable','uuid','exists:positions,uuid'],
            'positions.*' => ['uuid','exists:positions,uuid'],
        ];
    }
}
