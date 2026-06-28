import 'dart:math';
import 'package:via_galactica/game_state/models/star_gate_data.dart';

import '../game_state/models/system_data.dart';
import '../game_state/models/alliance_data.dart';
import '../game_state/models/enums.dart';

/// Procedurally generates a galaxy of [SystemData] nodes and
/// [AllianceData] factions from a fixed name pool and a random seed.
class GalaxyGenerator {
  static const List<String> _allSystemNames = [
    'Kepler',
    'Lugansk',
    'Bornia',
    'Aldus',
    'Impal',
    'Indixo',
    'Io',
    'Ioruvial',
    'Harastovia',
    'Hiplon',
    'Hob',
    'Hope',
    'Hubble',
    'Persephone',
    'Xenon',
    'Xiro',
    'Yamana',
    'Yi',
    'Yoruba',
    'Zanzino',
    'Zetol',
    'Zurg',
    'Nomen',
    'Northstar',
    'Nullapor',
    'Cosateru',
    'Mu',
    'Matsak',
    'Medea',
    'Ballard',
    'Berman',
    'Berengar',
    'Blue',
    'Bollobee',
    'Bok',
    'Calinia',
    'Castellon',
    'Calafax',
    'Chester',
    'Corusant',
    'Pellubio',
    'Pindar',
    'Piridox',
    'Pol',
    'Prufrock',
    'Darrow',
    'Durbar',
    'Vitruvius',
    'Delinor',
    'Disika',
    'Dorn',
    'Duvalite',
    'Ubi',
    'Underon',
    'Unsurbis',
    'Uppinack',
    'Uyr',
    'Symphony',
    'Socrates',
    'Valiant',
    'Victoria',
    'Vilnia',
    'Fig',
    'Flute',
    'Firebird',
    'Kir',
    'Krick',
    'Kolobor',
    'Kuffin',
    'Jemic',
    'Jordaw',
    'Jux',
    'Jimbo',
    'Ea',
    'Ebola',
    'Element',
    'Elgar',
    'Emerald',
    'Marphisa',
    'Weren',
    'Wex',
    'Trop',
    'Tuna',
    'Telperin',
    'Lorca',
    'Laurelin',
    'Alt',
    'Antar',
    'Arbin',
    'Faradek',
    'Fuble',
    'Fiyol',
    'Fino',
    'Fer-de-Ran',
    'Foop',
    'Furtz',
    'Kandor',
    'Kappa',
    'Kemish',
    'Rondo',
    'Novocastria',
    'Jubilee',
    'Rex',
    'Raphael',
    'Remo',
    'Scorpio',
    'Wicket',
    'Shaw',
    'Gastroy',
    'Giro',
    'Grisk',
    'Grove',
    'Qwerty',
    'Qui',
    'Omecron',
    'Onda',
    'Orion',
    'Mamalujo',
    'Tep',
    'Therapia',
    'Tandia',
    'Trignore',
    'Tyre',
    'Mosumat',
    'Mat',
    'Mydo',
    'Zoca',
    'Zohn',
    'Zodiac',
    'Gandar',
    'Garner',
    'Colemira',
    'Herculon',
    'Terpsichore',
    'Hal',
    'Norton',
    'Nestor',
    'Arculus',
    'Atlas',
    'Spong',
    'Suguroku',
    'Palatine',
    'Pegasus',
    'Qualix',
    'Quanter',
    'Rabbinda',
    'Relent',
    'Regulas',
    'Soloxia',
    'Resilient',
    'Ilia',
    'Inchon',
    'Jafari',
    'Javal',
    'Jildor',
    'Lerimer',
    'Lipilon',
    'Lord',
    'Ludo',
    'Lunsia',
    'Aden',
    'Burido',
    'Bizingo',
    'Burgo',
    'Bydlo',
    'En',
    'Enteris',
    'Eredon',
    'Esquiline',
    'Exar',
    'Pericles',
    'Opero',
    'Mascherin',
    'Iphicles',
    'Sakor',
    'Sapeka',
    'Star Imperial',
    'Sol',
    'Sood',
    'Silurial',
    'Chive',
    'Capricorn',
    'Corlew',
    'Coda',
    'Cello',
    'Spinoza',
    'Spruditz',
    'Styrene',
    'Sibelian',
    'Zimbo',
    'Zurberon',
    'Axomis',
    'Aquarius',
    'Apollo',
    'Archon',
    'Ain',
    'Asalto',
    'Minbar',
    'Mortin',
    'Mhyrr',
    'Milos',
    'Malachi',
    'Merika',
    'Turken',
    'Tricer',
    'Forton',
    'Fantasia',
    'Fairlight',
    'Westpoint',
    'Wilbur',
    'Qe',
    'Kerator',
    'Hydra',
    'Pnyx',
    'Halma',
    'Paradise',
    'Heeb',
    'Juno',
    'Ken-Sin',
    'Oyd',
    'Wildock',
    'Garden',
    'Eden',
    'Yurtle',
    'Sedo',
  ];

  static const List<String> _goods = [
    'food',
    'water',
    'medicine',
    'ore',
    'metals',
    'chemicals',
    'fuel',
    'processed_food',
    'ship_parts',
    'microchips',
    'data',
    'research_data',
    'weapons',
    'explosives',
    'luxury_goods',
    'art_works',
    'religious_texts',
  ];

  static int _systemCount(Difficulty d) {
    switch (d) {
      case Difficulty.easy:
        return 80;
      case Difficulty.moderate:
        return 140;
      case Difficulty.hard:
        return 200;
    }
  }

  static double _neighbourThreshold(Difficulty d) {
    switch (d) {
      case Difficulty.easy:
        return 180.0;
      case Difficulty.moderate:
        return 150.0;
      case Difficulty.hard:
        return 120.0;
    }
  }

  /// Generates a full galaxy. Returns systems, alliances, and the
  /// id of the starting system.
  static ({
    Map<String, SystemData> systems,
    Map<String, AllianceData> alliances,
    String startingSystemId,
  })
  generate(int seed, Difficulty difficulty) {
    final random = Random(seed);
    final count = _systemCount(difficulty);
    final threshold = _neighbourThreshold(difficulty);
    final names = List<String>.from(_allSystemNames)..shuffle(random);
    final selected = names.take(count).toList();

    // Assign coordinates in a 1000×1000 space
    final positions = <String, (double, double)>{};
    for (final name in selected) {
      final id = _toId(name);
      positions[id] = (random.nextDouble() * 1000, random.nextDouble() * 1000);
    }

    // Compute neighbours by distance threshold
    final ids = positions.keys.toList();
    final neighbours = <String, List<String>>{for (final id in ids) id: []};
    for (int i = 0; i < ids.length; i++) {
      for (int j = i + 1; j < ids.length; j++) {
        final a = ids[i];
        final b = ids[j];
        if (_dist(positions[a]!, positions[b]!) <= threshold) {
          neighbours[a]!.add(b);
          neighbours[b]!.add(a);
        }
      }
    }

    // Assign alliances — 70% of systems join one
    final allianceValues = Alliance.values;
    final allianceMembers = <Alliance, List<String>>{
      for (final a in allianceValues) a: [],
    };
    for (final id in ids) {
      if (random.nextDouble() < 0.7) {
        final alliance = allianceValues[random.nextInt(allianceValues.length)];
        allianceMembers[alliance]!.add(id);
      }
    }

    // Headquarters = most connected member per alliance
    final headquarters = <Alliance, String>{};
    for (final alliance in allianceValues) {
      final members = allianceMembers[alliance]!;
      if (members.isEmpty) continue;
      members.sort(
        (a, b) => neighbours[b]!.length.compareTo(neighbours[a]!.length),
      );
      headquarters[alliance] = members.first;
    }

    // Build AllianceData
    final alliancesMap = <String, AllianceData>{};
    for (final alliance in allianceValues) {
      final members = allianceMembers[alliance]!;
      if (members.isEmpty) continue;
      alliancesMap[alliance.name] = AllianceData(
        id: alliance.name,
        name: _allianceName(alliance),
        alliance: alliance,
        memberSystemIds: members,
        headquartersId: headquarters[alliance] ?? members.first,
      );
    }

    // Build SystemData
    final systemsMap = <String, SystemData>{};
    for (final name in selected) {
      final id = _toId(name);
      final pos = positions[id]!;

      // Find alliance membership
      String? allianceId;
      for (final entry in alliancesMap.entries) {
        if (entry.value.memberSystemIds.contains(id)) {
          allianceId = entry.key;
          break;
        }
      }

      // Status — hard has more cloaked/uninhabited
      final statusRoll = random.nextDouble();
      final SystemStatus status;
      if (difficulty == Difficulty.hard) {
        status =
            statusRoll < 0.10
                ? SystemStatus.cloaked
                : statusRoll < 0.20
                ? SystemStatus.uninhabited
                : SystemStatus.normal;
      } else if (difficulty == Difficulty.moderate) {
        status =
            statusRoll < 0.06
                ? SystemStatus.cloaked
                : statusRoll < 0.12
                ? SystemStatus.uninhabited
                : SystemStatus.normal;
      } else {
        status =
            statusRoll < 0.03
                ? SystemStatus.cloaked
                : statusRoll < 0.07
                ? SystemStatus.uninhabited
                : SystemStatus.normal;
      }

      final isUnreachable =
          status == SystemStatus.uninhabited || status == SystemStatus.cloaked;

      final government =
          isUnreachable
              ? Government.anarchy
              : Government.values[random.nextInt(Government.values.length)];

      final storm =
          StormFrequency.values[random.nextInt(StormFrequency.values.length)];

      systemsMap[id] = SystemData(
        id: id,
        name: name,
        x: pos.$1,
        y: pos.$2,
        wealth: random.nextDouble(),
        security: isUnreachable ? 0.0 : random.nextDouble(),
        government: government,
        status: status,
        stormFrequency: storm,
        demandMap: _generateDemand(random, government, status),
        supplyMap: _generateSupply(random, government, status),
        neighbourIds: neighbours[id] ?? [],
        allianceId: isUnreachable ? null : allianceId,
        lastVisited: null,
        offersTraining: !isUnreachable && random.nextDouble() < 0.2,
        starGate:
            !isUnreachable && random.nextDouble() < 0.05
                ? _generateStarGate(random, ids, id)
                : null,
      );
    }

    // Pick starting system — safest, most connected, normal status
    final candidates =
        systemsMap.values
            .where(
              (s) =>
                  s.status == SystemStatus.normal &&
                  s.neighbourIds.length >= 2 &&
                  s.security > 0.5,
            )
            .toList()
          ..sort((a, b) => b.security.compareTo(a.security));

    final startingId =
        candidates.isNotEmpty ? candidates.first.id : systemsMap.keys.first;

    return (
      systems: systemsMap,
      alliances: alliancesMap,
      startingSystemId: startingId,
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────

  static String _toId(String name) => name.toLowerCase().replaceAll(' ', '_');

  static double _dist((double, double) a, (double, double) b) {
    final dx = a.$1 - b.$1;
    final dy = a.$2 - b.$2;
    return sqrt(dx * dx + dy * dy);
  }

  static String _allianceName(Alliance a) {
    switch (a) {
      case Alliance.federation:
        return 'The Federation';
      case Alliance.syndicate:
        return 'The Syndicate';
      case Alliance.league:
        return 'The League';
      case Alliance.guild:
        return 'The Guild';
    }
  }

  static StarGateData? _generateStarGate(
    Random random,
    List<String> allIds,
    String sourceId,
  ) {
    final others = allIds.where((id) => id != sourceId).toList();
    if (others.isEmpty) return null;
    final dest = others[random.nextInt(others.length)];
    final distance = 200.0 + random.nextDouble() * 600;
    return StarGateData(
      destinationSystemId: dest,
      distance: distance,
      tollFee: (distance * 15).round(),
      isOpen: true,
    );
  }

  static Map<String, double> _generateSupply(
    Random random,
    Government government,
    SystemStatus status,
  ) {
    if (status == SystemStatus.uninhabited) return {};
    final supply = <String, double>{};
    final shuffled = List<String>.from(_goods)..shuffle(random);
    for (int i = 0; i < 2 + random.nextInt(3); i++) {
      supply[shuffled[i]] = 1.2 + random.nextDouble() * 0.8;
    }
    switch (government) {
      case Government.fascist:
        supply['weapons'] = (supply['weapons'] ?? 1.0) + 0.5;
        break;
      case Government.ascetic:
        supply['religious_texts'] = (supply['religious_texts'] ?? 1.0) + 0.8;
        break;
      case Government.corporate:
        supply['microchips'] = (supply['microchips'] ?? 1.0) + 0.5;
        break;
      case Government.democratic:
        supply['food'] = (supply['food'] ?? 1.0) + 0.3;
        break;
      case Government.anarchy:
        supply['contraband'] = 1.5 + random.nextDouble();
        break;
    }
    return supply;
  }

  static Map<String, double> _generateDemand(
    Random random,
    Government government,
    SystemStatus status,
  ) {
    if (status == SystemStatus.uninhabited) return {};
    final demand = <String, double>{};
    final shuffled = List<String>.from(_goods)..shuffle(random);
    for (int i = 0; i < 2 + random.nextInt(3); i++) {
      demand[shuffled[i]] = 1.2 + random.nextDouble() * 0.8;
    }
    switch (government) {
      case Government.fascist:
        demand['ore'] = (demand['ore'] ?? 1.0) + 0.4;
        break;
      case Government.ascetic:
        demand['medicine'] = (demand['medicine'] ?? 1.0) + 0.3;
        break;
      case Government.corporate:
        demand['luxury_goods'] = (demand['luxury_goods'] ?? 1.0) + 0.5;
        break;
      case Government.democratic:
        demand['art_works'] = (demand['art_works'] ?? 1.0) + 0.3;
        break;
      case Government.anarchy:
        demand['weapons'] = (demand['weapons'] ?? 1.0) + 0.5;
        break;
    }
    return demand;
  }
}
