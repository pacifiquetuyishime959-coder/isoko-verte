class IsokoCategory {
  final String id;
  final String icon;
  final String labelFr;
  final String labelRn;
  final String tipFr;
  final String tipRn;

  const IsokoCategory({
    required this.id,
    required this.icon,
    required this.labelFr,
    required this.labelRn,
    required this.tipFr,
    required this.tipRn,
  });
}

class IsokoPoint {
  final String name;
  final String acceptedFr;
  final String acceptedRn;
  final String location;
  final String hours;

  const IsokoPoint({
    required this.name,
    required this.acceptedFr,
    required this.acceptedRn,
    required this.location,
    required this.hours,
  });
}

class IsokoCampaign {
  final String id;
  final String titleFr;
  final String titleRn;
  final String location;
  final String date;
  int volunteers;
  bool joined;

  IsokoCampaign({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.location,
    required this.date,
    required this.volunteers,
    this.joined = false,
  });
}

const List<IsokoCategory> isokoCategories = [
  IsokoCategory(
    id: 'erosion',
    icon: '⛰️',
    labelFr: 'Érosion / Zone dégradée (Amont)',
    labelRn: 'Inkukura / Ahatitutse (Ku misozi)',
    tipFr: 'Signaler depuis un endroit sûr. Ne pas rester sous une pente instable ou une fissure.',
    tipRn: 'Menyesha uri ahantu h’umutekano. Ntiwegere imisozi iriko irasenyuka.',
  ),
  IsokoCategory(
    id: 'waste',
    icon: '♻️',
    labelFr: 'Déchets / Caniveau bouché',
    labelRn: 'Imicafu / Umugende uzivye',
    tipFr: 'Ne pas manipuler les déchets dangereux ou médicaux sans équipement adapté.',
    tipRn: 'Ntukore ku micafu irimwo uburozi canke y’amavuriro utafise ibikoresho.',
  ),
  IsokoCategory(
    id: 'flood',
    icon: '🌊',
    labelFr: 'Inondation / Montée des eaux (Aval)',
    labelRn: 'Imyuzure / Amazi yarenze inkombe',
    tipFr: 'S’éloigner de l’eau qui coule rapidement. Ne jamais entrer dans une zone inondée pour prendre une photo.',
    tipRn: 'Hunga amazi atemba n’inguvu. Ntiwinjire mu myuzure kugira ufate ifoto.',
  ),
];

const List<IsokoPoint> isokoPoints = [
  IsokoPoint(
    name: 'Point de tri Kajaga (Démo)',
    acceptedFr: 'Bouteilles plastiques, sachets propres',
    acceptedRn: 'Amacupa ya plastiki, amasashe asukuye',
    location: 'Kajaga, Bujumbura',
    hours: 'Lun - Sam · 08h00 - 17h00',
  ),
  IsokoPoint(
    name: 'Centre de recyclage Gatumba (Démo)',
    acceptedFr: 'Plastiques triés, carton, métal',
    acceptedRn: 'Plastiki zirobanuye, amakarito, ivyuma',
    location: 'Gatumba',
    hours: 'Lun - Ven · 08h00 - 16h30',
  ),
  IsokoPoint(
    name: 'Collecte Verte Kanyosha (Démo)',
    acceptedFr: 'Plastiques & déchets organiques (compost)',
    acceptedRn: 'Plastiki n’imicafu ibora (ifumbire)',
    location: 'Kanyosha, Bujumbura',
    hours: 'Lun - Sam · 07h30 - 16h00',
  ),
];

final List<IsokoCampaign> initialIsokoCampaigns = [
  IsokoCampaign(
    id: 'C1',
    titleFr: 'Curage caniveaux & plastiques Kajaga',
    titleRn: 'Gukura imicafu mu migende i Kajaga',
    location: 'Kajaga (Démo)',
    date: 'Samedi 08h00',
    volunteers: 28,
  ),
  IsokoCampaign(
    id: 'C2',
    titleFr: 'Reboisement bassin versant',
    titleRn: 'Gutera ibiti ku misozi y’isoko',
    location: 'Hauteurs Bujumbura Rural (Démo)',
    date: 'Dimanche 07h30',
    volunteers: 42,
  ),
  IsokoCampaign(
    id: 'C3',
    titleFr: 'Sensibilisation tri des déchets Gatumba',
    titleRn: 'Inyigisho zo kurobanura imicafu i Gatumba',
    location: 'Gatumba (Démo)',
    date: 'Mercredi 14h00',
    volunteers: 19,
  ),
];
