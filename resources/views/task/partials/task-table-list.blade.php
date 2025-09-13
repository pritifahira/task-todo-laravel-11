<section>
    <header>
        <h2 class="text-lg font-medium text-gray-900 dark:text-gray-100">
            {{ __('Table List Task') }}
        </h2>

        <p class="mt-1 text-sm text-gray-600 dark:text-gray-400">
            {{ __("Update your status Task.") }}
        </p>
    </header>

    @if (in_array(session('status'), ['task-updated','task-deleted'], true))
    <p x-data="{ show: true }" x-show="show" x-transition x-init="setTimeout(() => show = false, 2000)"
        class="text-sm text-green-600 dark:text-green-400" x-cloak>
        {{session('status') === 'task-updated' ? 'Your task updated successfully.' : 'Your task deleted successfully.' }}
    </p>
    @endif
     <div class="mt-4 bg-white dark:bg-gray-900 shadow rounded-xl overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full border-collapse text-sm text-left">
                <thead class="bg-gray-100 dark:bg-gray-700 text-gray-700 dark:text-gray-200">
                    <tr>
                        <th class="px-6 py-3 font-medium">Task</th>
                        <th class="px-6 py-3 font-medium">Start Date</th>
                        <th class="px-6 py-3 font-medium">Finish Date</th>
                        <th class="px-6 py-3 font-medium w-20 text-center">Actions</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-gray-200 dark:divide-gray-700 text-gray-800 dark:text-gray-200">
                    @forelse ($task as $t)
                        <tr class="hover:bg-gray-50 dark:hover:bg-gray-800 transition">
                            <td class="px-6 py-3">{{ $t->todo }}</td>
                            <td class="px-6 py-3">{{ $t->start_date ? $t->start_date->format('d/m/Y') : '' }}</td>
                            <td class="px-6 py-3">{{ $t->end_date ? $t->end_date->format('d/m/Y') : '-' }}</td>
                            <td class="px-6 py-3 text-center">
                                @if (is_null($t->end_date))
                                <div class="flex justify-center gap-2">
                                    <button type="button"
                                        class="px-3 py-1 text-sm rounded-md bg-gray-200 dark:bg-gray-600 text-gray-700 dark:text-gray-200 hover:bg-gray-300 dark:hover:bg-gray-500 transition"
                                        x-on:click="updateStatus('{{ route('task.update', $t) }}', '{{ $t->todo }}')">
                                        Finish
                                    </button>
                                    <button type="button"
                                        class="px-3 py-1 text-sm rounded-md bg-red-600 text-white hover:bg-red-700 transition"
                                        x-on:click="confirmDelete('{{ route('task.destroy', $t) }}', '{{ $t->todo }}')">
                                        Delete
                                    </button>
                                </div>
                                @else
                                <span class="text-green-600 dark:text-green-400 font-semibold">
                                    Finished
                                </span>
                                @endif
                            </td>
                        </tr>
                    @empty
                        <tr><td class="px-6 py-4 text-gray-500 dark:text-gray-400 text-center" colspan="4">You don't have a task</td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </div>
</section>

{{-- modal form --}}
@include('task.partials.confirm-task')

<script>
    function positionPage() {
        return {
            mode: 'finish',
            title: '',
            taskName: '',
            detail: '',
            method: 'PUT',
            action: '',
            finishDateStr: '',
            updateStatus(url, name) {
                this.mode = 'finish';
                this.title = 'Finish Your Task?';
                this.detail = 'Mark as done:';
                this.action = url;
                this.method = 'PUT';
                this.taskName = name;
                const d = new Date();
                this.finishDateStr = String(d.getDate()).padStart(2,'0') + '/' + String(d.getMonth()+1).padStart(2,'0') + '/' + d.getFullYear();
                this.$dispatch('open-modal', 'confirm-update');
            },
            confirmDelete(url, name) {
                this.mode = 'delete';
                this.title = 'Delete Your Task?';
                this.detail = 'Delete Task:';
                this.action = url;
                this.method = 'DELETE';
                this.taskName = name;
                this.$dispatch('open-modal', 'confirm-update');
            }
        }
    }
</script>
