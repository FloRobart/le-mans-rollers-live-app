import 'package:country_flags/country_flags.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/nationality_flag.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('NationalityFlag', () {
    /* The drawings are read where country_flags stores them: this fails if a new version moves them */
    test(
      'finds the drawing of a flag among the assets of country_flags',
      () async {
        final flagCode = FlagCode.fromCountryCode('FR')!;

        final drawing = await rootBundle.load(
          NationalityFlag.drawingAssetPath(flagCode),
        );

        expect(drawing.lengthInBytes, greaterThan(0));
      },
    );
  });
}
