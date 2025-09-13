<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 dark:text-gray-200 leading-tight">
            {{ __('Position') }}
        </h2>
    </x-slot>

    <div class="py-12" x-data="positionPage()" x-init="
        @if ($errors->position?->any())
            openCreate();
        @endif">
        <div class="max-w-7xl mx-auto px-6 sm:px-6 lg:px-8 space-y-6">
            <div class="p-4 sm:p-8 bg-white dark:bg-gray-800 shadow rounded-lg">
                <div class="w-full">
                    @include('position.partials.position-table-list')
                </div>
            </div>
        </div>
    </div>
</x-app-layout>
