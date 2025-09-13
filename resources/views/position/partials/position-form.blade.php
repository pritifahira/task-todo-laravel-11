<x-modal name="position-form" :show="false" focusable>
    <div class="p-6">
        <h2 class="text-lg font-medium text-gray-900 dark:text-gray-100" x-text="title"></h2>

        <p class="mt-1 text-sm text-gray-600 dark:text-gray-400">
            {{ __('Create new or Update position.') }}
        </p>

        <form method="POST" :action="action" class="mt-3">
            @csrf
            <template x-if="mode === 'edit'">
                @method('PUT')
            </template>

            <div>
                <x-input-label for="name" :value="__('Position Name')"/>
                <x-text-input id="name" name="name" type="text" class="mt-1 block w-full" x-model="name" value="{{ old('name') }}" required/>
                <x-input-error class="mt-2" :messages="$errors->position?->get('name')"/>
            </div>

            <div class="mt-6 flex justify-end">
                <x-primary-button x-text="submitText"></x-primary-button>
                <x-secondary-button class="ms-3" type="button" x-on:click="$dispatch('close')">Cancel</x-secondary-button>
            </div>
        </form>
    </div>
</x-modal>

