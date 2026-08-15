import 'package:ayudas_la_virginia/src/feature/app/presentation/page/app.dart';
import 'package:flutter/material.dart';
import 'src/feature/app/injection_container.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeContainer();
  runApp(const AyudasApp());
}


/*


const Color green = Color(0xFF087A4B);
const Color yellow = Color(0xFFF4C542);
const Color ink = Color(0xFF183229);
const Color paper = Color(0xFFF5F7F3);

enum TicketStatus { pending, committed, partial, attended }

enum Urgency { critical, high, medium, low }

class Need {
  Need(
    this.name,
    this.category,
    this.requested, {
    this.committed = 0,
    this.delivered = 0,
    this.unit = 'unidades',
  });
  final String name;
  final String category;
  final int requested;
  int committed;
  int delivered;
  final String unit;

  /// Returns the number of units that are still needed to fulfill the request.
  int get missing => math.max(0, requested - delivered);
}

class HelpTicket {
  HelpTicket({
    required this.code,
    required this.sector,
    required this.reference,
    required this.description,
    required this.urgency,
    required this.status,
    required this.people,
    required this.x,
    required this.y,
    required this.needs,
    required this.created,
    this.history = const <String>[],
  });
  final String code;
  final String sector;
  final String reference;
  final String description;
  final Urgency urgency;
  TicketStatus status;
  final int people;
  final double x;
  final double y;
  final List<Need> needs;
  final DateTime created;
  List<String> history;
}

class AyudasApp extends StatefulWidget {
  const AyudasApp({super.key});
  @override
  State<AyudasApp> createState() => _AyudasAppState();
}

class _AyudasAppState extends State<AyudasApp> {
  late final AppRouter _router;
  @override
  void initState() {
    super.initState();
    _router = AppRouter();
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: 'Ayudas La Virginia',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: green,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: paper,
      fontFamily: 'sans',
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide.none,
        ),
      ),
    ),
    routerConfig: _router.router,
  );
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = <Widget>[
      Dashboard(),
      MapScreen(store: widget.store),
      TicketList(store: widget.store),
      ProfileScreen(store: widget.store),
    ];
    return Scaffold(
      body: SafeArea(child: pages[index]),
      floatingActionButton: index == 3
          ? null
          : FloatingActionButton.extended(
              backgroundColor: yellow,
              foregroundColor: ink,
              icon: const Icon(Icons.add_location_alt_outlined),
              label: const Text(
                'Pedir ayuda',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => NewTicketScreen(store: widget.store),
                ),
              ),
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (int i) => setState(() => index = i),
        destinations: const <Widget>[
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: 'Mapa',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Solicitudes',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Mi cuenta',
          ),
        ],
      ),
    );
  }
}

class PageHeader extends StatelessWidget {
  const PageHeader(this.title, {super.key, this.subtitle});
  final String title;
  final String? subtitle;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
    child: Row(
      children: <Widget>[
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: green,
            borderRadius: BorderRadius.circular(13),
          ),
          child: const Icon(Icons.favorite, color: yellow),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: ink,
                ),
              ),
              if (subtitle != null)
                Text(subtitle!, style: TextStyle(color: Colors.grey.shade700)),
            ],
          ),
        ),
      ],
    ),
  );
}

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _animation,
    builder: (_, __) => ListView(
      children: <Widget>[
        const PageHeader(
          'Ayudas La Virginia',
          subtitle: 'Juntos nos levantamos',
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: <Color>[green, Color(0xFF0B9B61)],
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Row(
                children: <Widget>[
                  Icon(Icons.warning_amber_rounded, color: yellow),
                  SizedBox(width: 8),
                  Text(
                    '¿Estás en peligro inmediato?',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 17,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Esta plataforma coordina ayudas; no reemplaza a los organismos de emergencia.',
                style: TextStyle(color: Colors.white, height: 1.35),
              ),
              const SizedBox(height: 14),
              FilledButton.tonalIcon(
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => const AlertDialog(
                    title: Text('Líneas de emergencia'),
                    content: Text(
                      'Llama al 123 para una emergencia inmediata.\n\nLos números locales deben ser confirmados por la coordinación municipal.',
                    ),
                  ),
                ),
                icon: const Icon(Icons.phone),
                label: const Text('Ver líneas de emergencia'),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 24, 20, 12),
          child: Text(
            'Situación actual',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w900,
              color: ink,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: <Widget>[
              Expanded(
                child: StatCard(
                  '${store.tickets.length}',
                  'Solicitudes',
                  Icons.assignment_outlined,
                  green,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatCard(
                  '${store.tickets.where((HelpTicket t) => t.status == TicketStatus.partial).length}',
                  'En proceso',
                  Icons.sync,
                  Colors.orange,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: StatCard(
                  '${store.tickets.where((HelpTicket t) => t.status == TicketStatus.attended).length}',
                  'Atendidas',
                  Icons.check_circle_outline,
                  Colors.blue,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              const Text(
                'Ayudas prioritarias',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                  color: ink,
                ),
              ),
              TextButton(onPressed: openList, child: const Text('Ver todas')),
            ],
          ),
        ),
        ...store.tickets
            .take(2)
            .map((HelpTicket t) => TicketCard(ticket: t, store: store)),
        const SizedBox(height: 100),
      ],
    ),
  );
}

class StatCard extends StatelessWidget {
  const StatCard(this.value, this.label, this.icon, this.color, {super.key});
  final String value, label;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Icon(icon, color: color),
        const SizedBox(height: 10),
        Text(
          value,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
        ),
      ],
    ),
  );
}

class TicketList extends StatefulWidget {
  const TicketList({super.key, required this.store});
  final TicketStore store;
  @override
  State<TicketList> createState() => _TicketListState();
}

class _TicketListState extends State<TicketList> {
  String query = '';
  String filter = 'Todas';
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: widget.store,
    builder: (_, __) {
      final List<HelpTicket> data = widget.store.tickets
          .where(
            (HelpTicket t) =>
                (t.sector.toLowerCase().contains(query.toLowerCase()) ||
                    t.code.toLowerCase().contains(query.toLowerCase())) &&
                (filter == 'Todas' || statusText(t.status) == filter),
          )
          .toList();
      return Column(
        children: <Widget>[
          const PageHeader('Solicitudes', subtitle: 'Necesidades registradas'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onChanged: (String v) => setState(() => query = v),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Buscar código o sector…',
              ),
            ),
          ),
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children:
                  <String>[
                        'Todas',
                        'Pendiente',
                        'Comprometida',
                        'Atención parcial',
                        'Atendida',
                      ]
                      .map(
                        (String x) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: ChoiceChip(
                            label: Text(x),
                            selected: filter == x,
                            onSelected: (_) => setState(() => filter = x),
                          ),
                        ),
                      )
                      .toList(),
            ),
          ),
          Expanded(
            child: data.isEmpty
                ? const Center(
                    child: Text(
                      'No encontramos solicitudes con estos filtros.',
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.only(bottom: 100),
                    children: data
                        .map(
                          (HelpTicket t) =>
                              TicketCard(ticket: t, store: widget.store),
                        )
                        .toList(),
                  ),
          ),
        ],
      );
    },
  );
}

class TicketCard extends StatelessWidget {
  const TicketCard({super.key, required this.ticket, required this.store});
  final HelpTicket ticket;
  final TicketStore store;
  @override
  Widget build(BuildContext context) {
    final Color color = urgencyColor(ticket.urgency);
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 5, 16, 7),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)),
      child: InkWell(
        borderRadius: BorderRadius.circular(19),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailScreen(ticket: ticket, store: store),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: .13),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      urgencyText(ticket.urgency),
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    ticket.code,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                ticket.sector,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 17,
                  color: ink,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                ticket.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.grey.shade700),
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  const Icon(Icons.people_outline, size: 17),
                  const SizedBox(width: 5),
                  Text('${ticket.people} personas'),
                  const Spacer(),
                  StatusPill(ticket.status),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StatusPill extends StatelessWidget {
  const StatusPill(this.status, {super.key});
  final TicketStatus status;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      Icon(
        status == TicketStatus.attended ? Icons.check_circle : Icons.timelapse,
        size: 16,
        color: status == TicketStatus.attended ? green : Colors.orange,
      ),
      const SizedBox(width: 4),
      Text(
        statusText(status),
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
      ),
    ],
  );
}

class MapScreen extends StatelessWidget {
  const MapScreen({super.key, required this.store});
  final TicketStore store;
  @override
  Widget build(BuildContext context) => Column(
    children: <Widget>[
      const PageHeader(
        'Mapa de ayudas',
        subtitle: 'Ubicaciones públicas aproximadas',
      ),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: TextField(
          readOnly: true,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Buscar sector o necesidad',
          ),
        ),
      ),
      const SizedBox(height: 12),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 90),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints size) {
                final Iterable<Positioned> pins = store.tickets.map(
                  (HelpTicket t) => Positioned(
                    left: t.x * (size.maxWidth - 52),
                    top: t.y * (size.maxHeight - 60),
                    child: Semantics(
                      label: '${t.code}, ${t.sector}',
                      button: true,
                      child: GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                DetailScreen(ticket: t, store: store),
                          ),
                        ),
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: urgencyColor(t.urgency),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 4),
                            boxShadow: const <BoxShadow>[
                              BoxShadow(blurRadius: 8, color: Colors.black26),
                            ],
                          ),
                          child: const Icon(
                            Icons.volunteer_activism,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
                return Stack(
                  children: <Widget>[
                    CustomPaint(
                      size: Size(size.maxWidth, size.maxHeight),
                      painter: MapPainter(),
                    ),
                    ...pins,
                    Positioned(
                      left: 12,
                      right: 12,
                      bottom: 12,
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: <Widget>[
                              const Icon(
                                Icons.privacy_tip_outlined,
                                color: green,
                              ),
                              const SizedBox(width: 9),
                              Expanded(
                                child: Text(
                                  'Mostramos zonas aproximadas para proteger a las familias.',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    ],
  );
}

class MapPainter extends CustomPainter {
  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFE6EEE5));
    final Paint road = Paint()
      ..color = Colors.white
      ..strokeWidth = 13
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    c.drawPath(
      Path()
        ..moveTo(-10, s.height * .25)
        ..cubicTo(
          s.width * .25,
          s.height * .15,
          s.width * .65,
          s.height * .45,
          s.width + 20,
          s.height * .25,
        ),
      road,
    );
    c.drawPath(
      Path()
        ..moveTo(s.width * .2, -10)
        ..cubicTo(
          s.width * .15,
          s.height * .35,
          s.width * .75,
          s.height * .6,
          s.width * .7,
          s.height + 10,
        ),
      road,
    );
    final Paint river = Paint()
      ..color = const Color(0xFF9FD9E8)
      ..strokeWidth = 35
      ..style = PaintingStyle.stroke;
    c.drawPath(
      Path()
        ..moveTo(s.width * .9, -10)
        ..cubicTo(
          s.width * .7,
          s.height * .3,
          s.width,
          s.height * .7,
          s.width * .75,
          s.height + 10,
        ),
      river,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.ticket, required this.store});
  final HelpTicket ticket;
  final TicketStore store;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(ticket.code),
      actions: <Widget>[
        IconButton(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Enlace listo para compartir.')),
          ),
          icon: const Icon(Icons.share_outlined),
        ),
      ],
    ),
    body: AnimatedBuilder(
      animation: store,
      builder: (_, __) => ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
        children: <Widget>[
          Row(
            children: <Widget>[
              StatusPill(ticket.status),
              const Spacer(),
              Text(
                urgencyText(ticket.urgency),
                style: TextStyle(
                  color: urgencyColor(ticket.urgency),
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            ticket.sector,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: ink,
            ),
          ),
          Text(ticket.reference, style: TextStyle(color: Colors.grey.shade700)),
          const SizedBox(height: 16),
          Text(
            ticket.description,
            style: const TextStyle(fontSize: 16, height: 1.45),
          ),
          const SizedBox(height: 22),
          const SectionTitle('Ayuda solicitada'),
          ...ticket.needs.map(
            (Need n) => Card(
              elevation: 0,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            n.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          'Faltan ${n.missing}',
                          style: const TextStyle(
                            color: green,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 9),
                    LinearProgressIndicator(
                      value: n.requested == 0 ? 0 : n.delivered / n.requested,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      '${n.delivered} entregadas · ${n.committed} comprometidas · ${n.requested} solicitadas',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          const SectionTitle('Información del grupo'),
          InfoRow(Icons.people_outline, '${ticket.people} personas afectadas'),
          const InfoRow(
            Icons.location_on_outlined,
            'Dirección exacta protegida',
          ),
          const SizedBox(height: 18),
          const SectionTitle('Historial'),
          ...ticket.history.reversed.map(
            (String h) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFE2F1E9),
                child: Icon(Icons.check, color: green, size: 18),
              ),
              title: Text(h),
              subtitle: const Text('Registro de demostración'),
            ),
          ),
          TextButton.icon(
            onPressed: () => showDialog(
              context: context,
              builder: (_) => const AlertDialog(
                title: Text('Reportar solicitud'),
                content: Text('El reporte será revisado por coordinación.'),
              ),
            ),
            icon: const Icon(Icons.flag_outlined),
            label: const Text('Reportar información incorrecta'),
          ),
        ],
      ),
    ),
    bottomNavigationBar: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: <Widget>[
            Expanded(
              child: OutlinedButton.icon(
                onPressed: ticket.status == TicketStatus.attended
                    ? null
                    : () {
                        store.deliver(ticket);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Entrega parcial registrada.'),
                          ),
                        );
                      },
                icon: const Icon(Icons.inventory_2_outlined),
                label: const Text('Registrar entrega'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FilledButton.icon(
                onPressed: ticket.status == TicketStatus.attended
                    ? null
                    : () {
                        store.commit(ticket);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Tu compromiso quedó registrado.'),
                          ),
                        );
                      },
                icon: const Icon(Icons.volunteer_activism),
                label: const Text('Ofrecer ayuda'),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class NewTicketScreen extends StatefulWidget {
  const NewTicketScreen({super.key, required this.store});
  final TicketStore store;
  @override
  State<NewTicketScreen> createState() => _NewTicketScreenState();
}

class _NewTicketScreenState extends State<NewTicketScreen> {
  final GlobalKey<FormState> form = GlobalKey<FormState>();
  final TextEditingController name = TextEditingController(),
      phone = TextEditingController(),
      sector = TextEditingController(),
      reference = TextEditingController(),
      description = TextEditingController(),
      product = TextEditingController();
  int people = 1, quantity = 1;
  Urgency urgency = Urgency.medium;
  bool consent = false;
  int step = 0;
  @override
  void dispose() {
    for (final TextEditingController c in <TextEditingController>[
      name,
      phone,
      sector,
      reference,
      description,
      product,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? required(String? v) =>
      v == null || v.trim().isEmpty ? 'Este campo es obligatorio' : null;
  void save() {
    if (!form.currentState!.validate()) return;
    if (!consent) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes autorizar el tratamiento de datos.'),
        ),
      );
      return;
    }
    final String id = (widget.store.tickets.length + 126).toString().padLeft(
      6,
      '0',
    );
    widget.store.add(
      HelpTicket(
        code: 'LVR-2026-$id',
        sector: sector.text,
        reference: reference.text,
        description: description.text,
        urgency: urgency,
        status: TicketStatus.pending,
        people: people,
        x: .42,
        y: .52,
        created: DateTime.now(),
        needs: <Need>[Need(product.text, 'Otros', quantity)],
        history: <String>['Solicitud creada y pendiente de verificación'],
      ),
    );
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Solicitud LVR-2026-$id creada correctamente.')),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Nueva solicitud')),
    body: Form(
      key: form,
      child: Stepper(
        currentStep: step,
        onStepTapped: (int i) => setState(() => step = i),
        onStepContinue: step < 2 ? () => setState(() => step++) : save,
        onStepCancel: step > 0 ? () => setState(() => step--) : null,
        controlsBuilder: (BuildContext c, ControlsDetails d) => Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Row(
            children: <Widget>[
              FilledButton(
                onPressed: d.onStepContinue,
                child: Text(step == 2 ? 'Crear solicitud' : 'Continuar'),
              ),
              const SizedBox(width: 10),
              if (step > 0)
                TextButton(
                  onPressed: d.onStepCancel,
                  child: const Text('Atrás'),
                ),
            ],
          ),
        ),
        steps: <Step>[
          Step(
            title: const Text('Contacto y familia'),
            isActive: step >= 0,
            content: Column(
              children: <Widget>[
                TextFormField(
                  controller: name,
                  validator: required,
                  decoration: const InputDecoration(
                    labelText: 'Nombre del responsable',
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: phone,
                  validator: required,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Teléfono privado',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  initialValue: people,
                  decoration: const InputDecoration(
                    labelText: 'Personas afectadas',
                  ),
                  items: List.generate(
                    15,
                    (int i) =>
                        DropdownMenuItem(value: i + 1, child: Text('${i + 1}')),
                  ),
                  onChanged: (int? v) => people = v!,
                ),
              ],
            ),
          ),
          Step(
            title: const Text('Ubicación y situación'),
            isActive: step >= 1,
            content: Column(
              children: <Widget>[
                TextFormField(
                  controller: sector,
                  validator: required,
                  decoration: const InputDecoration(
                    labelText: 'Barrio, vereda o sector',
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: reference,
                  validator: required,
                  decoration: const InputDecoration(
                    labelText: 'Punto de referencia',
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  height: 130,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6EEE5),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(Icons.location_pin, color: green, size: 38),
                        Text('Ubicación aproximada seleccionada'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: description,
                  validator: required,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Describe la situación',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<Urgency>(
                  initialValue: urgency,
                  decoration: const InputDecoration(labelText: 'Urgencia'),
                  items: Urgency.values
                      .map(
                        (Urgency u) => DropdownMenuItem(
                          value: u,
                          child: Text(urgencyText(u)),
                        ),
                      )
                      .toList(),
                  onChanged: (Urgency? v) => urgency = v!,
                ),
              ],
            ),
          ),
          Step(
            title: const Text('Necesidad y autorización'),
            isActive: step >= 2,
            content: Column(
              children: <Widget>[
                TextFormField(
                  controller: product,
                  validator: required,
                  decoration: const InputDecoration(
                    labelText: 'Producto o servicio requerido',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  initialValue: quantity,
                  decoration: const InputDecoration(labelText: 'Cantidad'),
                  items: List.generate(
                    30,
                    (int i) =>
                        DropdownMenuItem(value: i + 1, child: Text('${i + 1}')),
                  ),
                  onChanged: (int? v) => quantity = v!,
                ),
                const SizedBox(height: 12),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: consent,
                  onChanged: (bool? v) => setState(() => consent = v!),
                  title: const Text('Autorizo el tratamiento de datos'),
                  subtitle: const Text(
                    'Mi información personal no se mostrará públicamente.',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.store});
  final TicketStore store;
  @override
  Widget build(BuildContext context) => ListView(
    children: <Widget>[
      const PageHeader('Mi cuenta', subtitle: 'Modo demostración'),
      Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: <Widget>[
            const CircleAvatar(
              radius: 42,
              backgroundColor: green,
              child: Icon(Icons.person, color: Colors.white, size: 42),
            ),
            const SizedBox(height: 12),
            const Text(
              'Voluntario demo',
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
            ),
            const Text('Rol: Voluntario / donante'),
            const SizedBox(height: 24),
            Card(
              elevation: 0,
              child: Column(
                children: <Widget>[
                  ListTile(
                    leading: const Icon(Icons.business_outlined),
                    title: const Text('Cambiar perfil'),
                    subtitle: const Text(
                      'Ciudadano, organización o coordinación',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Selector de roles disponible al conectar autenticación.',
                        ),
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.admin_panel_settings_outlined),
                    title: const Text('Resumen de coordinación'),
                    subtitle: Text(
                      '${store.tickets.length} solicitudes · ${store.tickets.where((HelpTicket t) => t.urgency == Urgency.critical).length} críticas',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                  const Divider(height: 1),
                  const ListTile(
                    leading: Icon(Icons.privacy_tip_outlined),
                    title: Text('Privacidad y tratamiento de datos'),
                  ),
                  const Divider(height: 1),
                  const ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text('Acerca de la plataforma'),
                    subtitle: Text('Versión 1.0.0'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.w900,
        fontSize: 18,
        color: ink,
      ),
    ),
  );
}

class InfoRow extends StatelessWidget {
  const InfoRow(this.icon, this.text, {super.key});
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: <Widget>[
        Icon(icon, color: green),
        const SizedBox(width: 10),
        Text(text),
      ],
    ),
  );
}

String statusText(TicketStatus s) => switch (s) {
  TicketStatus.pending => 'Pendiente',
  TicketStatus.committed => 'Comprometida',
  TicketStatus.partial => 'Atención parcial',
  TicketStatus.attended => 'Atendida',
};
String urgencyText(Urgency u) => switch (u) {
  Urgency.critical => 'Crítica',
  Urgency.high => 'Alta',
  Urgency.medium => 'Media',
  Urgency.low => 'Baja',
};
Color urgencyColor(Urgency u) => switch (u) {
  Urgency.critical => const Color(0xFFC62828),
  Urgency.high => const Color(0xFFEF6C00),
  Urgency.medium => const Color(0xFF1565C0),
  Urgency.low => green,
};

*/