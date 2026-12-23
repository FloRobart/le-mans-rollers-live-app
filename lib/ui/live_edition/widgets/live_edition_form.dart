import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:le_mans_rollers_live_app/domain/models/live_edition/live_edition.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/live_edition/view_models/live_edition_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Matches the identifiers accepted by the API.
final _eventIdPattern = RegExp(r'^[A-Za-z0-9_-]{1,64}$');

/// Number of a RaceResult event, alone or in the address of its page.
final _raceresultNumberPattern = RegExp(
  r'^(?:.*raceresult\.com/)?(\d{1,10})(?:[/?#].*)?$',
);

const _raceresultDomain = 'raceresult.com';
const _fieldSpacing = SizedBox(height: 16);

/// First edition whose results are kept.
const _firstEditionYear = 2026;

/// Form changing the live edition for every user of the application.
class LiveEditionForm extends ConsumerStatefulWidget {
  const LiveEditionForm({super.key, required this.settings});

  /// Settings currently used by the API.
  final LiveEditionSettings settings;

  @override
  ConsumerState<LiveEditionForm> createState() => _LiveEditionFormState();
}

class _LiveEditionFormState extends ConsumerState<LiveEditionForm> {
  final _formKey = GlobalKey<FormState>();
  final _raceresultNumberController = TextEditingController();
  late final _eventNameController = TextEditingController(
    text: widget.settings.eventName,
  );
  late final _eventIdController = TextEditingController(
    text: widget.settings.eventId,
  );
  late final _rankingUrlController = TextEditingController(
    text: widget.settings.rankingUrl,
  );
  late final _lapsUrlController = TextEditingController(
    text: widget.settings.lapsUrl,
  );
  late DateTime _raceDate = widget.settings.raceDate;
  bool _isBusy = false;

  @override
  void dispose() {
    _raceresultNumberController.dispose();
    _eventNameController.dispose();
    _eventIdController.dispose();
    _rankingUrlController.dispose();
    _lapsUrlController.dispose();
    super.dispose();
  }

  /*=========*/
  /* Actions */
  /*=========*/
  Future<void> _fillUrls() async {
    final eventNumber = _raceresultNumberPattern
        .firstMatch(_raceresultNumberController.text.trim())
        ?.group(1);
    if (eventNumber == null) {
      _showMessage(context.l10n.liveEditionListsNotFound);
      return;
    }

    setState(() => _isBusy = true);
    final lists = await ref
        .read(liveEditionViewModelProvider.notifier)
        .findRaceresultLists(eventNumber);
    if (!mounted) {
      return;
    }
    setState(() => _isBusy = false);

    if (lists == null) {
      _showMessage(context.l10n.liveEditionListsNotFound);
      return;
    }

    _rankingUrlController.text = lists.rankingUrl;
    _lapsUrlController.text = lists.lapsUrl;

    final raceDate = lists.raceDate;
    if (raceDate != null) {
      _changeRaceDate(raceDate);
    }

    _showMessage(
      raceDate == null
          ? context.l10n.liveEditionUrlsFilledWithoutDate(lists.eventName)
          : context.l10n.liveEditionUrlsFilled(lists.eventName),
    );
  }

  Future<void> _pickRaceDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _raceDate,
      firstDate: DateTime(_firstEditionYear),
      lastDate: DateTime(DateTime.now().year + 1, DateTime.december, 31),
    );
    if (pickedDate == null || !mounted) {
      return;
    }

    _changeRaceDate(pickedDate);
  }

  void _changeRaceDate(DateTime raceDate) {
    /* The identifier usually contains the year: it follows the new one */
    _eventIdController.text = _eventIdController.text.replaceAll(
      '${_raceDate.year}',
      '${raceDate.year}',
    );
    setState(() => _raceDate = raceDate);
  }

  Future<void> _submit() async {
    if (_isBusy || !_formKey.currentState!.validate()) {
      return;
    }

    final settings = LiveEditionSettings(
      eventId: _eventIdController.text.trim(),
      eventName: _eventNameController.text.trim(),
      raceDate: _raceDate,
      rankingUrl: _rankingUrlController.text.trim(),
      lapsUrl: _lapsUrlController.text.trim(),
    );

    final isYearChanged =
        settings.raceDate.year != widget.settings.raceDate.year;
    if (isYearChanged && !await _confirmYearChange(settings)) {
      return;
    }
    if (!mounted) {
      return;
    }

    setState(() => _isBusy = true);
    final isSaved = await ref
        .read(liveEditionViewModelProvider.notifier)
        .save(settings);
    if (!mounted) {
      return;
    }
    setState(() => _isBusy = false);

    _showMessage(
      isSaved
          ? context.l10n.liveEditionSaved
          : context.l10n.liveEditionSaveError,
    );
  }

  /// Asks for a confirmation, because every user is affected.
  ///
  /// Forgetting to replace an address would save the results of the previous edition under the new year.
  Future<bool> _confirmYearChange(LiveEditionSettings settings) async {
    final previousSettings = widget.settings;
    final previousYear = '${previousSettings.raceDate.year}';
    final isLapsUrlUnchanged =
        settings.lapsUrl.isNotEmpty &&
        settings.lapsUrl == previousSettings.lapsUrl;
    final unchangedFields = [
      if (settings.eventId == previousSettings.eventId)
        context.l10n.liveEditionEventId,
      if (settings.rankingUrl == previousSettings.rankingUrl)
        context.l10n.liveEditionRankingUrl,
      if (isLapsUrlUnchanged) context.l10n.liveEditionLapsUrl,
    ];

    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          context.l10n.liveEditionYearChangeTitle('${settings.raceDate.year}'),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.liveEditionYearChangeBody(previousYear)),
            if (unchangedFields.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                context.l10n.liveEditionYearChangeUnchanged(
                  previousYear,
                  unchangedFields.join(', '),
                ),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.l10n.confirm),
          ),
        ],
      ),
    );

    return isConfirmed ?? false;
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  /*============*/
  /* Validation */
  /*============*/
  String? _validateRequired(String? value) {
    final isEmpty = value == null || value.trim().isEmpty;

    return isEmpty ? context.l10n.liveEditionRequired : null;
  }

  String? _validateEventId(String? value) {
    final isValid = _eventIdPattern.hasMatch(value?.trim() ?? '');

    return isValid ? null : context.l10n.liveEditionInvalidId;
  }

  String? _validateRankingUrl(String? value) {
    return _validateRequired(value) ?? _validateRaceresultUrl(value);
  }

  String? _validateRaceresultUrl(String? value) {
    final url = value?.trim() ?? '';
    if (url.isEmpty) {
      return null;
    }

    final uri = Uri.tryParse(url);
    final host = uri?.host ?? '';
    final isRaceresultHost =
        host == _raceresultDomain || host.endsWith('.$_raceresultDomain');

    return uri?.scheme == 'https' && isRaceresultHost
        ? null
        : context.l10n.liveEditionInvalidUrl;
  }

  /*=========*/
  /* Display */
  /*=========*/
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _raceresultNumberController,
            enabled: !_isBusy,
            keyboardType: TextInputType.url,
            onFieldSubmitted: (_) => _fillUrls(),
            decoration: InputDecoration(
              labelText: context.l10n.liveEditionRaceresultNumber,
              helperText: context.l10n.liveEditionRaceresultNumberHint,
              helperMaxLines: 2,
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _isBusy ? null : _fillUrls,
            icon: const Icon(Icons.auto_fix_high_rounded),
            label: Text(context.l10n.liveEditionFillUrls),
          ),
          _fieldSpacing,
          _buildUrlField(
            controller: _rankingUrlController,
            label: context.l10n.liveEditionRankingUrl,
            validator: _validateRankingUrl,
          ),
          _fieldSpacing,
          _buildUrlField(
            controller: _lapsUrlController,
            label: context.l10n.liveEditionLapsUrl,
            validator: _validateRaceresultUrl,
          ),
          _fieldSpacing,
          _buildRaceDateField(),
          _fieldSpacing,
          TextFormField(
            controller: _eventNameController,
            enabled: !_isBusy,
            maxLength: 100,
            validator: _validateRequired,
            decoration: InputDecoration(
              labelText: context.l10n.liveEditionEventName,
              counterText: '',
            ),
          ),
          _fieldSpacing,
          TextFormField(
            controller: _eventIdController,
            enabled: !_isBusy,
            autocorrect: false,
            validator: _validateEventId,
            decoration: InputDecoration(
              labelText: context.l10n.liveEditionEventId,
              helperText: context.l10n.liveEditionEventIdHint,
              helperMaxLines: 3,
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _isBusy ? null : _submit,
            child: _isBusy
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2.5),
                  )
                : Text(context.l10n.liveEditionSave),
          ),
        ],
      ),
    );
  }

  Widget _buildUrlField({
    required TextEditingController controller,
    required String label,
    required FormFieldValidator<String> validator,
  }) {
    return TextFormField(
      controller: controller,
      enabled: !_isBusy,
      keyboardType: TextInputType.url,
      autocorrect: false,
      minLines: 1,
      maxLines: 4,
      validator: validator,
      decoration: InputDecoration(labelText: label),
    );
  }

  Widget _buildRaceDateField() {
    final languageCode = Localizations.localeOf(context).languageCode;

    return InkWell(
      onTap: _isBusy ? null : _pickRaceDate,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: context.l10n.liveEditionRaceDate,
          suffixIcon: const Icon(Icons.calendar_today_rounded),
        ),
        child: Text(DateFormat.yMMMMEEEEd(languageCode).format(_raceDate)),
      ),
    );
  }
}
