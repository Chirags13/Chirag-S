import 'package:flutter_test/flutter_test.dart';
import 'package:safety_dashboard_app/main.dart';

void main() {
  testWidgets('dashboard renders key tools', (tester) async {
    await tester.pumpWidget(const SafetyDashboardApp());

    expect(find.text('Safety-Critical Delivery Dashboard'), findsOneWidget);
    expect(find.text('LDRA'), findsOneWidget);
    expect(find.text('VectorCAST'), findsOneWidget);
    expect(find.text('Flutter CI'), findsOneWidget);
  });
}
