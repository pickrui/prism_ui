import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_ui/animated_entries.dart';

void main() {
  testWidgets('a departing selection cannot be confirmed a second time', (
    tester,
  ) async {
    final focus = FocusNode();
    addTearDown(focus.dispose);
    var confirmed = 0;
    Widget row({required bool leaving}) => Directionality(
      textDirection: TextDirection.ltr,
      child: EntryTransition(
        leaving: leaving,
        animation: const AlwaysStoppedAnimation(0.9),
        child: Focus(
          focusNode: focus,
          onKeyEvent: (_, event) {
            if (event is KeyDownEvent &&
                event.logicalKey == LogicalKeyboardKey.select) {
              confirmed++;
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: const Text('Choose'),
        ),
      ),
    );

    await tester.pumpWidget(row(leaving: false));
    focus.requestFocus();
    await tester.pump();
    expect(find.semantics.byLabel('Choose'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(confirmed, 1);
    await tester.pumpWidget(row(leaving: true));
    await tester.pump();
    expect(find.text('Choose'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(confirmed, 1);
    expect(focus.canRequestFocus, isFalse);
    expect(find.semantics.byLabel('Choose'), findsNothing);

    await tester.pumpWidget(row(leaving: false));
    focus.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(confirmed, 2);
  });
}
