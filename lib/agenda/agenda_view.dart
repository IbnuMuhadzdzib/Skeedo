part of 'agenda_controller.dart';

class _AgendaView extends GetView<AgendaController> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: _buildSearchBar(theme),
            ),
          ),
          Obx(() {
            final grouped = controller.groupedAgendas;

            if (controller.agendas.isEmpty) {
              return SliverFillRemaining(
                hasScrollBody: false,
                child: _buildEmptyState(theme),
              );
            }

            if (grouped.isEmpty) {
              return SliverFillRemaining(
                hasScrollBody: false,
                child: _buildNoResultState(theme),
              );
            }

            return SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final dateKey = grouped.keys.elementAt(index);
                  final items = grouped[dateKey]!;
                  final date = DateTime.parse(dateKey);

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                        child: Text(
                          DateFormat('EEEE, dd MMM').format(date),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ...items.map((agenda) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _AgendaCard(
                            agenda: agenda,
                            isUpcoming:
                                controller.isUpcoming(agenda['dateTime']),
                            onTap: () => controller.showEditAgendaSheet(
                                context, agenda),
                            onDelete: () =>
                                controller.deleteAgenda(agenda['id']),
                          ),
                        );
                      }),
                    ],
                  );
                },
                childCount: grouped.length,
              ),
            );
          }),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => controller.showAddAgendaSheet(context),
        icon: const Icon(Icons.add),
        label: const Text("Add Agenda"),
      ),
    );
  }

  Widget _buildSearchBar(ThemeData theme) {
    return TextField(
      controller: controller.searchController,
      onChanged: controller.onSearchChanged,
      decoration: InputDecoration(
        hintText: "Search agenda...",
        prefixIcon: const Icon(Icons.search),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return const Center(
      child: Text("No agenda yet"),
    );
  }

  Widget _buildNoResultState(ThemeData theme) {
    return const Center(
      child: Text("No matching agenda"),
    );
  }
}

class _AgendaCard extends StatelessWidget {
  final Map<String, dynamic> agenda;
  final bool isUpcoming;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _AgendaCard({
    required this.agenda,
    required this.isUpcoming,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AgendaController>();

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        title: Text(agenda['title']),
        subtitle: Text(controller.formatTime(agenda['dateTime'])),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: onDelete,
        ),
      ),
    );
  }
}

class _AgendaFormSheet extends GetView<AgendaController> {
  final bool isEdit;

  const _AgendaFormSheet({required this.isEdit});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      margin: EdgeInsets.only(bottom: bottomPadding),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isEdit ? "Edit Agenda" : "Add Agenda",
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: controller.titleController,
              decoration: const InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller.descriptionController,
              decoration: const InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Obx(() => TextButton(
                        onPressed: () => controller.pickDate(context),
                        child: Text(DateFormat('dd MMM yyyy')
                            .format(controller.selectedDate.value)),
                      )),
                ),
                Expanded(
                  child: Obx(() => TextButton(
                        onPressed: () => controller.pickTime(context),
                        child: Text(controller.selectedTime.value
                            .format(context)),
                      )),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.saveAgenda,
                child: Text(isEdit ? "Update" : "Save"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
