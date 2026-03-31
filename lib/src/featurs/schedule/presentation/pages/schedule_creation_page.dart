import '../../../../src_export.dart';

class ScheduleCreationPage extends StatelessWidget {
  final AppInfo app;
  const ScheduleCreationPage({super.key, required this.app});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ScheduleCreationBloc>(),
      child: Scaffold(
        appBar: AppBar(title: const Text("Schedule Creation")),
        body: BlocConsumer<ScheduleCreationBloc, ScheduleCreationState>(
          listener: (context, state) {
            if (state is ScheduleCreated) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Schedule Created Successfully")),
              );
              context.pop();
            } else if (state is ScheduleCreationError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            final bloc = context.read<ScheduleCreationBloc>();
            final initialState = state is ScheduleCreationInitial
                ? state
                : ScheduleCreationInitial();

            return Padding(
              padding: AppPadding.getPadding12H(context),
              child: SingleChildScrollView(
                child: Column(
                  spacing: 12,
                  children: [
                    AppItemWidget(app: app),

                    CustomDatePicker(
                      title: "Select Date",
                      value: initialState.date,
                      isRequired: true,
                      onChanged: (date) => bloc.add(ScheduleDateChanged(date)),
                    ),

                    CustomTimePicker(
                      title: "Select Time",
                      value: initialState.time,
                      isRequired: true,
                      onChanged: (time) => bloc.add(ScheduleTimeChanged(time)),
                    ),

                    CustomTextField(
                      title: "Note / Label",
                      hintText: "Add a note for this schedule",
                      maxLines: 3,
                      onChanged: (note) => bloc.add(ScheduleNoteChanged(note)),
                    ),
                    space12H,
                    Row(
                      spacing: 8,
                      children: [
                        Expanded(
                          child: CustomButton(
                            text: "Cancel",
                            onPressed: () {
                              context.pop();
                            },
                          ),
                        ),
                        Expanded(
                          child: CustomButton(
                            text: state is ScheduleCreating
                                ? "Creating..."
                                : "Save Schedule",
                            onPressed: state is ScheduleCreating
                                ? () {}
                                : () => bloc.add(SaveSchedule(app)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
