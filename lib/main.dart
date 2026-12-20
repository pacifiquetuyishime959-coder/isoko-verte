import 'package:flutter/material.dart';
import 'data/isoko_data.dart';

void main() {
  runApp(const IsokoApp());
}

class IsokoReport {
  final String category;
  final String location;
  final String description;

  const IsokoReport({
    required this.category,
    required this.location,
    required this.description,
  });
}

class IsokoApp extends StatefulWidget {
  const IsokoApp({super.key});

  @override
  State<IsokoApp> createState() => _IsokoAppState();
}

class _IsokoAppState extends State<IsokoApp> {
  bool _isKirundi = false;
  bool _entered = false;
  final List<IsokoCampaign> _campaigns = initialIsokoCampaigns
      .map((c) => IsokoCampaign(
            id: c.id,
            titleFr: c.titleFr,
            titleRn: c.titleRn,
            location: c.location,
            date: c.date,
            volunteers: c.volunteers,
            joined: c.joined,
          ))
      .toList();
  final List<IsokoReport> _reports = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Isoko Verte',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00695C),
          primary: const Color(0xFF00695C),
          secondary: const Color(0xFF2E7D32),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF1F8F6),
      ),
      home: !_entered
          ? IsokoWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: () => setState(() => _entered = true),
            )
          : IsokoMainShell(
              isKirundi: _isKirundi,
              campaigns: _campaigns,
              reports: _reports,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onToggleJoin: (i) {
                setState(() {
                  final c = _campaigns[i];
                  c.joined = !c.joined;
                  c.volunteers += c.joined ? 1 : -1;
                });
              },
              onAddReport: (category, location, description) {
                setState(() {
                  _reports.insert(
                    0,
                    IsokoReport(
                      category: category,
                      location: location,
                      description: description,
                    ),
                  );
                });
              },
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class IsokoWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onEnter;

  const IsokoWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF004D40), Color(0xFF2E7D32)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ISOKO VERTE',
                    style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? '« Imisozi ikingiwe, inzuzi zisukuye, imiryango irinzwe imyuzure. »'
                        : '« Des montagnes protégées, des rivières propres, des communautés à l’abri des inondations. »',
                    style: const TextStyle(color: Color(0xFFFFE082), fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? 'Menyesha inkukura, imicafu canke imyuzure; itabe ibikorwa vyo gutera ibiti n’ugukura plastiki.'
                        : 'Signalez l’érosion, les déchets ou les inondations ; rejoignez les campagnes de reboisement et les points de tri.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.water_drop),
                label: Text(
                  rn ? 'TANGURA ISOKO VERTE' : 'COMMENCER',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IsokoMainShell extends StatefulWidget {
  final bool isKirundi;
  final List<IsokoCampaign> campaigns;
  final List<IsokoReport> reports;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<int> onToggleJoin;
  final void Function(String category, String location, String description) onAddReport;
  final VoidCallback onBackHome;

  const IsokoMainShell({
    super.key,
    required this.isKirundi,
    required this.campaigns,
    required this.reports,
    required this.onLanguageChanged,
    required this.onToggleJoin,
    required this.onAddReport,
    required this.onBackHome,
  });

  @override
  State<IsokoMainShell> createState() => _IsokoMainShellState();
}

class _IsokoMainShellState extends State<IsokoMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      IsokoReportScreen(
        isKirundi: rn,
        onAddReport: widget.onAddReport,
      ),
      IsokoPointsScreen(isKirundi: rn),
      IsokoCampaignsScreen(
        isKirundi: rn,
        campaigns: widget.campaigns,
        onToggleJoin: widget.onToggleJoin,
      ),
      IsokoImpactScreen(
        isKirundi: rn,
        campaigns: widget.campaigns,
        reports: widget.reports,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        title: const Text('Isoko Verte', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF00695C), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.warning_amber_outlined),
            selectedIcon: const Icon(Icons.warning_amber),
            label: rn ? 'Menyesha' : 'Signaler',
          ),
          NavigationDestination(
            icon: const Icon(Icons.recycling_outlined),
            selectedIcon: const Icon(Icons.recycling),
            label: rn ? 'Gukusanya' : 'Points tri',
          ),
          NavigationDestination(
            icon: const Icon(Icons.groups_outlined),
            selectedIcon: const Icon(Icons.groups),
            label: rn ? 'Ibikorwa' : 'Campagnes',
          ),
          NavigationDestination(
            icon: const Icon(Icons.insights_outlined),
            selectedIcon: const Icon(Icons.insights),
            label: rn ? 'Ibikorwa vyanje' : 'Impact',
          ),
        ],
      ),
    );
  }
}

class IsokoReportScreen extends StatefulWidget {
  final bool isKirundi;
  final void Function(String category, String location, String description) onAddReport;

  const IsokoReportScreen({
    super.key,
    required this.isKirundi,
    required this.onAddReport,
  });

  @override
  State<IsokoReportScreen> createState() => _IsokoReportScreenState();
}

class _IsokoReportScreenState extends State<IsokoReportScreen> {
  int _selectedIdx = 0;
  final _locCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _locCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final cat = isokoCategories[_selectedIdx];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'MENYESHA IKIZA (AMONT / AVAL)' : 'SIGNALER UN RISQUE OU DÉCHET',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF004D40)),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<int>(
          value: _selectedIdx,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: List.generate(
            isokoCategories.length,
            (i) => DropdownMenuItem(
              value: i,
              child: Text('${isokoCategories[i].icon} ${rn ? isokoCategories[i].labelRn : isokoCategories[i].labelFr}'),
            ),
          ),
          onChanged: (v) {
            if (v != null) setState(() => _selectedIdx = v);
          },
        ),
        const SizedBox(height: 10),
        Card(
          color: const Color(0xFFFFF8E1),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              rn ? cat.tipRn : cat.tipFr,
              style: const TextStyle(fontSize: 12.5, color: Color(0xFFE65100), fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _locCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Aho biri (Kajaga, Gatumba, Umusozi...)' : 'Localisation (Quartier / Colline)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _descCtrl,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: rn ? 'Sigura ivyo wabonye' : 'Description de la situation',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 14),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00695C),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
          icon: const Icon(Icons.send),
          label: Text(rn ? 'BIKA RAPORO (HORS-LIGNE)' : 'ENREGISTRER LE SIGNALEMENT'),
          onPressed: () {
            final loc = _locCtrl.text.trim();
            final desc = _descCtrl.text.trim();
            if (desc.isEmpty) return;
            widget.onAddReport(
              rn ? cat.labelRn : cat.labelFr,
              loc.isEmpty ? (rn ? 'Ntitwamenyekanye' : 'Non précisée') : loc,
              desc,
            );
            _locCtrl.clear();
            _descCtrl.clear();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  rn
                      ? 'Raporo yabitswe (irindiriye interineti).'
                      : 'Signalement enregistré localement (en attente de connexion).',
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class IsokoPointsScreen extends StatelessWidget {
  final bool isKirundi;
  const IsokoPointsScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'AHANTU HO GUKUSANYA IMICAFU (DEMO)' : 'POINTS DE COLLECTE & RECYCLAGE (DÉMO)',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF004D40)),
        ),
        const SizedBox(height: 10),
        ...isokoPoints.map((p) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE0F2F1),
                  child: Icon(Icons.recycling, color: Color(0xFF00695C)),
                ),
                title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${rn ? p.acceptedRn : p.acceptedFr}\n📍 ${p.location} · ${p.hours}'),
                isThreeLine: true,
              ),
            )),
      ],
    );
  }
}

class IsokoCampaignsScreen extends StatelessWidget {
  final bool isKirundi;
  final List<IsokoCampaign> campaigns;
  final ValueChanged<int> onToggleJoin;

  const IsokoCampaignsScreen({
    super.key,
    required this.isKirundi,
    required this.campaigns,
    required this.onToggleJoin,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: campaigns.length,
      itemBuilder: (context, i) {
        final c = campaigns[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? c.titleRn : c.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
                const SizedBox(height: 4),
                Text('📍 ${c.location} · ${c.date}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text('${c.volunteers} ${rn ? 'abitavye' : 'volontaires'}', style: const TextStyle(fontWeight: FontWeight.w600)),
                    const Spacer(),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: c.joined ? Colors.grey.shade700 : const Color(0xFF00695C),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => onToggleJoin(i),
                      child: Text(c.joined ? (rn ? 'Uraryitabiriye ✓' : 'Inscrit ✓') : (rn ? 'Kwitaba' : 'Participer')),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class IsokoImpactScreen extends StatelessWidget {
  final bool isKirundi;
  final List<IsokoCampaign> campaigns;
  final List<IsokoReport> reports;

  const IsokoImpactScreen({
    super.key,
    required this.isKirundi,
    required this.campaigns,
    required this.reports,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    final joinedCount = campaigns.where((c) => c.joined).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE0F2F1),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? 'IBIHARURO VYANJE (DEMO)' : 'MON IMPACT (DÉMO)', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF004D40))),
                const SizedBox(height: 6),
                Text('${reports.length} ${rn ? 'raporo zabitswe' : 'signalement(s) enregistré(s)'}'),
                Text('$joinedCount ${rn ? 'ibikorwa witavye' : 'campagne(s) rejointe(s)'}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (reports.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                rn ? 'Nta raporo irabikwa.' : 'Aucun signalement enregistré pour le moment.',
                style: const TextStyle(color: Colors.black54),
              ),
            ),
          )
        else
          ...reports.map((r) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.report_problem, color: Color(0xFF00695C)),
                  title: Text(r.category, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  subtitle: Text('📍 ${r.location}\n${r.description}'),
                  isThreeLine: true,
                ),
              )),
      ],
    );
  }
}
