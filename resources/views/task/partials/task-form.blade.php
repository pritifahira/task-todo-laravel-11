<section>
    <header>
        <h2 class="text-lg font-medium text-gray-900 dark:text-gray-100">
            {{ __('Detail Task') }}
        </h2>

        <p class="mt-1 text-sm text-gray-600 dark:text-gray-400">
            {{ __("Add New and Update your task's here.") }}
        </p>
    </header>

    <form method="post" action="{{ route('task.store') }}" class="mt-6 space-y-6">
        @csrf @method('post')

        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
                <x-input-label for="todo" :value="__('Your Task')"/>
                <x-text-input id="todo" name="todo" type="text" class="mt-1 block w-full" required autofocus autocomplete="todo"/>
                <x-input-error class="mt-2" :messages="$errors->get('todo')"/>
            </div>

            <div>
                <x-input-label for="start_date" :value="__('Start Date')"/>
                <x-text-input id="start_date" name="start_date" type="date" class="mt-1 block w-full"
                    value="{{ old('start_date', now()->format('Y-m-d')) }}" required autofocus autocomplete="start_date"/>
                <x-input-error class="mt-2" :messages="$errors->get('start_date')"/>
            </div>
        </div>

        <div class="flex items-center gap-4">
            <x-primary-button>{{ __('Save') }}</x-primary-button>

            @if (session('status') === 'task-created')
                <p x-data="{ show: true }" x-show="show" x-transition x-init="setTimeout(() => show = false, 2000)"
                    class="text-sm text-green-600 dark:text-green-400">{{ __('Your task created successfully.') }}</p>
            @endif
        </div>
    </form>
</section>
