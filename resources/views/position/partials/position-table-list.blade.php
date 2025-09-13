<section>
    <header>
        <h2 class="text-lg font-medium text-gray-900 dark:text-gray-100">
            {{ __('Table List Position') }}
        </h2>

        <p class="mt-1 text-sm text-gray-600 dark:text-gray-400">
            {{ __("Select positions for Update or Delete.") }}
        </p>
    </header>

    <x-primary-button x-on:click="openCreate()" class="my-3">{{ __('+ Add Position') }}</x-primary-button>
    @if (in_array(session('status'), ['position-created','position-updated','position-deleted'], true))
    <p x-data="{ show: true }" x-show="show" x-transition x-init="setTimeout(() => show = false, 2000)"
        class="text-sm text-green-600 dark:text-green-400" x-cloak>
        {{ session('status') === 'position-created' ? 'Position created successfully.' :
        (session('status') === 'position-updated' ? 'Position updated successfully.' : 'Position deleted successfully.') }}
    </p>
    @endif

     <div class="mt-4 bg-white dark:bg-gray-900 shadow rounded-xl overflow-hidden">
        <div class="overflow-x-auto">
            <table class="w-full border-collapse text-sm text-left">
                <thead class="bg-gray-100 dark:bg-gray-700 text-gray-700 dark:text-gray-200">
                    <tr>
                        <th class="px-6 py-3 font-medium">Name</th>
                        <th class="px-6 py-3 font-medium w-40 text-center">Actions</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-gray-200 dark:divide-gray-700 text-gray-800 dark:text-gray-200">
                    @forelse ($positions as $p)
                        <tr class="hover:bg-gray-50 dark:hover:bg-gray-800 transition">
                            <td class="px-6 py-3">{{ $p->name }}</td>
                            <td class="px-6 py-3 text-center">
                                <div class="flex justify-center gap-2">
                                    <button type="button"
                                        class="px-3 py-1 text-sm rounded-md bg-gray-200 dark:bg-gray-600 text-gray-700 dark:text-gray-200 hover:bg-gray-300 dark:hover:bg-gray-500 transition"
                                        x-on:click="openEdit('{{ route('position.update', $p) }}', '{{ $p->name }}')">
                                        Edit
                                    </button>
                                    <button type="button"
                                        class="px-3 py-1 text-sm rounded-md bg-red-600 text-white hover:bg-red-700 transition"
                                        x-on:click="confirmDelete('{{ route('position.destroy', $p) }}', '{{ $p->name }}', {{ $p->users_count }})">
                                        Delete
                                    </button>
                                </div>
                            </td>
                        </tr>
                    @empty
                        <tr><td class="px-6 py-4 text-gray-500 dark:text-gray-400 text-center" colspan="2">No positions yet.</td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </div>

    {{-- modal form --}}
    @include('position.partials.position-form')
    @include('position.partials.confirm-delete-position')
</section>

<script>
    function positionPage() {
        return {
            mode: 'create',
            title: 'Create Position',
            submitText: 'Save',
            action: '',
            itemName: '',
            relatedCount: 0,
            name: @json(old('name', '')),

            openCreate() {
                this.mode = 'create';
                this.title = 'Create Position';
                this.submitText = 'Save';
                this.action = '{{ route('position.store') }}';
                this.name = ''; // reset supaya tidak ada sisa data
                this.$dispatch('open-modal', 'position-form');
            },
            openEdit(updateUrl, currentName) {
                this.mode = 'edit';
                this.title = 'Update Position';
                this.submitText = 'Update';
                this.action = updateUrl;
                this.name = currentName ?? '';
                this.$dispatch('open-modal', 'position-form');
            },
            confirmDelete(url, name, count) {
                this.action = url;
                this.itemName = name;
                this.relatedCount = Number(count) || 0;
                this.$dispatch('open-modal', 'confirm-delete');
            }
        }
    }
</script>
