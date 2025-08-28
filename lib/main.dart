import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pavan BottomNav',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const Module1(),
      const Module2Tabbed(),
      const Module3(),
    ];

    final titles = ['Módulo 1', 'Módulo 2', 'Módulo 3'];

    return Scaffold(
      appBar: AppBar(title: Text(titles[index])),
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Mód.1'),
          NavigationDestination(icon: Icon(Icons.tab_outlined), selectedIcon: Icon(Icons.tab), label: 'Mód.2'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Mód.3'),
        ],
        onDestinationSelected: (i) => setState(() => index = i),
      ),
    );
  }
}

class Module1 extends StatelessWidget {
  const Module1({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Conteúdo do Módulo 1', style: Theme.of(context).textTheme.headlineSmall));
  }
}

class Module3 extends StatelessWidget {
  const Module3({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Configurações do Módulo 3', style: Theme.of(context).textTheme.headlineSmall));
  }
}

class Module2Tabbed extends StatefulWidget {
  const Module2Tabbed({super.key});
  @override
  State<Module2Tabbed> createState() => _Module2TabbedState();
}

class _Module2TabbedState extends State<Module2Tabbed> with TickerProviderStateMixin {
  late final TabController controller = TabController(length: 3, vsync: this);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          color: Theme.of(context).colorScheme.surface,
          child: TabBar(
            controller: controller,
            tabs: const [
              Tab(icon: Icon(Icons.list), text: 'Lista'),
              Tab(icon: Icon(Icons.map), text: 'Mapa'),
              Tab(icon: Icon(Icons.person), text: 'Perfil'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: controller,
            children: const [
              Module2List(),
              Module2Map(),
              Module2Profile(),
            ],
          ),
        ),
      ],
    );
  }
}

class Module2List extends StatelessWidget {
  const Module2List({super.key});
  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (settings) {
        if (settings.name == '/details') {
          final item = settings.arguments as String? ?? 'Item';
          return MaterialPageRoute(builder: (_) => DetailsPage(item: item));
        }
        return MaterialPageRoute(builder: (_) => const ListPage());
      },
    );
  }
}

class ListPage extends StatelessWidget {
  const ListPage({super.key});
  @override
  Widget build(BuildContext context) {
    final items = List.generate(20, (i) => 'Item ${i + 1}');
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemBuilder: (_, i) => ListTile(
        title: Text(items[i]),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.of(context).pushNamed('/details', arguments: items[i]),
      ),
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemCount: items.length,
    );
  }
}

class DetailsPage extends StatelessWidget {
  final String item;
  const DetailsPage({super.key, required this.item});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item)),
      body: Center(child: Text('Detalhes de $item', style: Theme.of(context).textTheme.headlineSmall)),
    );
  }
}

class Module2Map extends StatelessWidget {
  const Module2Map({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Mapa', style: Theme.of(context).textTheme.headlineSmall));
  }
}

class Module2Profile extends StatelessWidget {
  const Module2Profile({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Perfil', style: Theme.of(context).textTheme.headlineSmall));
  }
}