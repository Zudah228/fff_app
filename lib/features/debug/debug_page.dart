import 'package:fff_app/core/app/components/route_animations/route_animations.dart';
import 'package:fff_app/core/app/components/separator.dart';
import 'package:fff_app/features/debug/debug_color_page.dart';
import 'package:fff_app/features/debug/debug_components_page.dart';
import 'package:fff_app/features/debug_form/pages/debug_form_page.dart';
import 'package:material_ui/material_ui.dart';

class DebugPage extends StatelessWidget {
  const DebugPage._();

  static const routeName = '/debug';

  static Route<void> route() {
    return RouteAnimations.swipeBack<void>(
      settings: const RouteSettings(name: routeName),
      builder: (_) => const DebugPage._(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DebugPage'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16).copyWith(top: 16),
        children: [
          _ListTile(
            leading: const Icon(Icons.widgets),
            title: const Text('コンポーネント一覧'),
            onTap: () {
              Navigator.push(context, DebugComponentsPage.route());
            },
          ),
          _ListTile(
            leading: const Icon(Icons.edit_document),
            title: const Text('フォーム'),
            onTap: () {
              Navigator.push(context, DebugFormPage.route());
            },
          ),
          _ListTile(
            leading: const Icon(Icons.color_lens),
            title: const Text('カラー'),
            onTap: () {
              Navigator.push(context, DebugColorPage.route());
            },
          ),
        ].separatedWith(const SizedBox(height: 16)),
      ),
    );
  }
}

class _ListTile extends StatelessWidget {
  const _ListTile({required this.title, required this.onTap, this.leading});

  final Widget title;
  final Widget? leading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        minVerticalPadding: 16,
        title: title,
        leading: leading,
        onTap: onTap,
      ),
    );
  }
}
