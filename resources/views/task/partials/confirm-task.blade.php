<x-modal name="confirm-update" :show="false" focusable>
    <div class="p-6">
        <h2 class="text-lg font-semibold text-gray-900 dark:text-gray-100 mb-1"><span x-text="title"></span></h2>
        <p class="text-sm text-gray-600 dark:text-gray-400">
            <span x-text="detail"></span>
            <span class="font-semibold" x-text="taskName"></span>.
        </p>

        {{-- ini tampil kalo untuk update status --}}
        <template x-if="mode === 'finish'">
            <p class="text-green-600 dark:text-green-400">
                Your task will be marked as completed today (<span x-text="finishDateStr"></span>).
            </p>
        </template>

        <form method="POST" :action="action" class="mt-6">
            @csrf
            <input type="hidden" name="_method" :value="method">
            <div class="flex justify-end gap-2">
                <x-primary-button x-show="mode === 'finish'" type="submit">Finish</x-primary-button>
                <x-danger-button  x-show="mode === 'delete'" type="submit">Delete</x-danger-button>
                <x-secondary-button class="ms-3" type="button" x-on:click="$dispatch('close')">Cancel</x-secondary-button>
            </div>
        </form>
    </div>
</x-modal>
