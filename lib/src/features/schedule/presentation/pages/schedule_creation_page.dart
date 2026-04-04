import '../../../../src_export.dart';

class ScheduleCreationPage extends StatefulWidget {
  final AppInfo app;
  final ScheduleModel? schedule;
  const ScheduleCreationPage({super.key, required this.app, this.schedule});

  @override
  State<ScheduleCreationPage> createState() => _ScheduleCreationPageState();
}

class _ScheduleCreationPageState extends State<ScheduleCreationPage> {
  late TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(text: widget.schedule?.label ?? '');
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final bloc = sl<ScheduleCreationBloc>();
        if (widget.schedule != null) {
          bloc.add(InitializeScheduleEdit(widget.schedule!));
        }
        return bloc;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.schedule != null ? "Edit Schedule" : "Schedule Creation",
          ),
        ),
        body: BlocConsumer<ScheduleCreationBloc, ScheduleCreationState>(
          listener: (context, state) {
            if (state is ScheduleCreated) {
              AppSnackBar.showSuccess(context, "Schedule Created Successfully");
              // refreshScheduleList(context);
              context.read<ScheduleManagementBloc>().add(LoadActiveSchedules());
              context.go(RoutesPath.scheduleManagementPath);
            } else if (state is ScheduleCreationError) {
              AppSnackBar.showError(context, state.message);
            }
          },
          builder: (context, state) {
            final bloc = context.read<ScheduleCreationBloc>();
            final formState = switch (state) {
              ScheduleCreationInitial() => state,
              ScheduleCreationError() => state.previousState,
              _ => ScheduleCreationInitial(),
            };
            final isLoading = state is ScheduleCreating;

            return Padding(
              padding: AppPadding.getPadding12H(context),
              child: SingleChildScrollView(
                child: Column(
                  spacing: 12,
                  children: [
                    AppItemWidget(app: widget.app),

                    if (formState.repeatType == RepeatType.once)
                      CustomDatePicker(
                        title: 'Select Date',
                        value: formState.date,
                        isRequired: true,
                        onChanged: (date) =>
                            bloc.add(ScheduleDateChanged(date)),
                      ),

                    // Repeat Type Selector
                    RepeatSelectorWidget(
                      selected: formState.repeatType,
                      onChanged: (type) =>
                          bloc.add(ScheduleRepeatTypeChanged(type)),
                    ),

                    // Custom হলে Day Picker দেখাবে
                    if (formState.repeatType == RepeatType.custom)
                      DayPickerWidget(
                        selectedDays: formState.selectedDays,
                        onChanged: (days) =>
                            bloc.add(ScheduleSelectedDaysChanged(days)),
                      ),

                    CustomTimePicker(
                      title: "Select Time",
                      value: formState.time,
                      isRequired: true,
                      onChanged: (time) => bloc.add(ScheduleTimeChanged(time)),
                    ),

                    CustomTextField(
                      title: "Note / Label",
                      hintText: "Add a note for this schedule",
                      maxLines: 3,
                      textEditingController: _noteController,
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
                            text: isLoading
                                ? (widget.schedule != null
                                    ? "Updating..."
                                    : "Creating...")
                                : (widget.schedule != null
                                    ? "Update Schedule"
                                    : "Save Schedule"),
                            onPressed: isLoading
                                ? () {}
                                : () => bloc.add(SaveSchedule(widget.app)),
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
