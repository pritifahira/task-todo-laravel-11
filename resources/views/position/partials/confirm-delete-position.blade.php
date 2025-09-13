<x-modal name="confirm-delete" :show="false" focusable>
    <div class="p-6">
        <h2 class="text-lg font-semibold text-gray-900 dark:text-gray-100 mb-1">Delete Position?</h2>
        <p class="text-sm text-gray-600 dark:text-gray-400">
            You are about to delete: <span class="font-semibold" x-text="itemName"></span>.
        </p>

        <template x-if="relatedCount > 0">
            <p class="mt-3 text-sm text-amber-600 dark:text-amber-400">
            Warning: This position is linked to <span class="font-semibold" x-text="relatedCount"></span> user.
            Please detach the related user(s) first before deleting this position.
            </p>
        </template>

        <form method="POST" :action="action" class="mt-6">
            @csrf @method('DELETE')
            <div class="flex justify-end gap-2">
                <x-danger-button type="sumbit" x-bind:disabled="relatedCount > 0">
                    <span x-text="relatedCount > 0 ? 'Cant Delete' : 'Delete'"></span>
                </x-danger-button>
                <x-secondary-button class="ms-3" type="button" x-on:click="$dispatch('close')">Cancel</x-secondary-button>
            </div>
        </form>
    </div>
</x-modal>
