import 'dart:math';
import '../game_state/models/system_data.dart';
import '../game_state/models/alliance_data.dart';
import '../game_state/models/enums.dart';

class GalaxyGenerator {
  static const List<String> _allSystemNames = [
    'Kepler', 'Lugansk', 'Bornia', 'Aldus', 'Impal', 'Indixo', 'Io',
    'Ioruvial', 'Harastovia', 'Hiplon', 'Hob', 'Hope', 'Hubble',
    'Persephone', 'Xenon', 'Xiro', 'Yamana', 'Yi', 'Yoruba', 'Zanzino',
    'Zetol', 'Zurg', 'Nomen', 'Northstar', 'Nullapor', 'Cosateru', 'Mu',
    'Matsak', 'Medea', 'Ballard', 'Berman', 'Berengar', 'Blue', 'Bollobee',
    'Bok', 'Calinia', 'Castellon', 'Calafax', 'Chester', 'Corusant',
    'Pellubio', 'Pindar', 'Piridox', 'Pol', 'Prufrock', 'Darrow', 'Durbar',
    'Vitruvius', 'Delinor', 'Disika', 'Dorn', 'Duvalite', 'Ubi', 'Underon',
    'Unsurbis', 'Uppinack', 'Uyr', 'Symphony', 'Socrates', 'Valiant',
    'Victoria', 'Vilnia', 'Fig', 'Flute', 'Firebird', 'Kir', 'Krick',
    'Kolobor', 'Kuffin', 'Jemic', 'Jordaw', 'Jux', 'Jimbo', 'Ea', 'Ebola',
    'Element', 'Elgar', 'Emerald', 'Marphisa', 'Weren', 'Wex', 'Trop',
    'Tuna', 'Telperin', 'Lorca', 'Laurelin', 'Alt', 'Antar', 'Arbin',
    'Faradek', 'Fuble', 'Fiyol', 'Fino', 'Fer-de-Ran', 'Foop', 'Furtz',
    'Kandor', 'Kappa', 'Kemish', 'Rondo', 'Novocastria', 'Jubilee', 'Rex',
    'Raphael', 'Remo', 'Scorpio', 'Wicket', 'Shaw', 'Gastroy', 'Giro',
    'Grisk', 'Grove', 'Qwerty', 'Qui', 'Omecron', 'Onda', 'Orion',
    'Mamalujo', 'Tep', 'Therapia', 'Tandia', 'Trignore', 'Tyre', 'Mosumat',
    'Mat', 'Mydo', 'Zoca', 'Zohn', 'Zodiac', 'Gandar', 'Garner', 'Colemira',
    'Herculon', 'Terpsichore', 'Hal', 'Norton', 'Nestor', 'Arculus', 'Atlas',
    'Spong', 'Suguroku', 'Palatine', 'Pegasus', 'Qualix', 'Quanter',
    'Rabbinda', 'Relent', 'Regulas', 'Soloxia', 'Resilient', 'Ilia',
    'Inchon', 'Jafari', 'Javal', 'Jildor', 'Lerimer', 'Lipilon', 'Lord',
    'Ludo', 'Lunsia', 'Aden', 'Burido', 'Bizingo', 'Burgo', 'Bydlo', 'En',
    'Enteris', 'Eredon', 'Esquiline', 'Exar', 'Pericles', 'Opero',
    'Mascherin', 'Iphicles', 'Sakor', 'Sapeka', 'Star Imperial', 'Sol',
    'Sood', 'Silurial', 'Chive', 'Capricorn', 'Corlew', 'Coda', 'Cello',
    'Spinoza', 'Spruditz', 'Styrene', 'Sibelian', 'Zimbo', 'Zurberon',
    'Axomis', 'Aquarius', 'Apollo', 'Archon', 'Ain', 'Asalto', 'Minbar',
    'Mortin', 'Mhyrr', 'Milos', 'Malachi', 'Merika', 'Turken', 'Tricer',
    'Forton', 'Fantasia', 'Fairlight', 'Westpoint', 'Wilbur', 'Qe',
    'Kerator', 'Hydra', 'Pnyx', 'Halma', 'Paradise', 'Heeb', 'Juno',
    'Ken-Sin', 'Oyd', 'Wildock', 'Garden', 'Eden', 'Yurtle', 'Sedo',
  ];

  // Good ids that can appear in supply/demand maps
  static const List<String> _goods = [
    'food', 'water', 'medicine', 'ore', 'metals', 'chemicals', 'fuel',
    'processed_food', 'ship_parts', 'microchips', 'data', 'research_data',
    'weapons', 'explosives', 'luxury_goods', 'art_works', 'religious_texts',
  ];

  // How many systems per difficulty
  static int _systemCount(Difficulty difficulty) {
    switch (difficulty) {
      case Difficulty.easy:
        return 80;
      case Difficulty.moderate:
        return 140;
      case Difficulty.hard:
        return 200;
    }
  }

  // Neighbour threshold — systems within this distance are connected
  static double _neighbourThreshold(Difficulty difficulty) {
    switch (difficulty) {
      case Difficulty.easy:
        return 180.0; // closer systems, easier to travel
      case Difficulty.moderate:
        return 150.0;
      case Difficulty.hard:
        return 120.0; // more spread out, harder to reach neighbours
    }
  }

  static ({
    Map<String, SystemData> systems,
    Map<String, AllianceData> alliances,
    String startingSystemId,
  }) generate(int seed, Difficulty difficulty) {
    final random = Random(seed);
    final count = _systemCount(difficulty);
    final threshold = _neighbourThreshold(difficulty);
    final names = List<String>.from(_allSystemNames)..shuffle(random);
    final selectedNames = names.take(count).toList();

    // Step 1 — assign coordinates
    // Galaxy is a 1000×1000 space
    final positions = <String, (double, double)>{};
    for (final name in selectedNames) {
      final id = name.toLowerCase().replaceAll(' ', '_');
      positions[id] = (
        random.nextDouble() * 1000,
        random.nextDouble() * 1000,
      );
    }

    // Step 2 — compute neighbours
    final ids = positions.keys.toList();
    final neighbours = <String, List<String>>{
      for (final id in ids) id: [],
    };

    for (int i = 0; i < ids.length; i++) {
      for (int j = i + 1; j < ids.length; j++) {
        final a = ids[i];
        final b = ids[j];
        final dist = _distance(positions[a]!, positions[b]!);
        if (dist <= threshold) {
          neighbours[a]!.add(b);
          neighbours[b]!.add(a);
        }
      }
    }

    // Step 3 — assign alliances
    // Divide systems roughly equally among 4 alliances
    // Some systems get no alliance
    final allianceValues = Alliance.values;
    final allianceMembers = <Alliance, List<String>>{
      for (final a in allianceValues) a: [],
    };

    for (final id in ids) {
      // 70% chance of being in an alliance
      if (random.nextDouble() < 0.7) {
        final alliance = allianceValues[random.nextInt(allianceValues.length)];
        allianceMembers[alliance]!.add(id);
      }
    }

    // Pick headquarters — most connected system per alliance
    final allianceHeadquarters = <Alliance, String>{};
    for (final alliance in allianceValues) {
      final members = allianceMembers[alliance]!;
      if (members.isEmpty) continue;
      members.sort(
        (a, b) => neighbours[b]!.length.compareTo(neighbours[a]!.length),
      );
      allianceHeadquarters[alliance] = members.first;
    }

    // Step 4 — build AllianceData
    final alliancesMap = <String, AllianceData>{};
    for (final alliance in allianceValues) {
      final members = allianceMembers[alliance]!;
      if (members.isEmpty) continue;
      alliancesMap[alliance.name] = AllianceData(
        id: alliance.name,
        name: _allianceDisplayName(alliance),
        alliance: alliance,
        memberSystemIds: members,
        headquartersId: allianceHeadquarters[alliance] ?? members.first,
      );
    }

    // Step 5 — build SystemData
    final systemsMap = <String, SystemData>{};
    for (final name in selectedNames) {
      final id = name.toLowerCase().replaceAll(' ', '_');
      final pos = positions[id]!;

      // Find which alliance this system belongs to
      String? allianceId;
      for (final entry in alliancesMap.entries) {
        if (entry.value.memberSystemIds.contains(id)) {
          allianceId = entry.key;
          break;
        }
      }

      // Randomise system status
      // Hard has more cloaked and uninhabited
      final statusRoll = random.nextDouble();
      late SystemStatus status;
      if (difficulty == Difficulty.hard) {
        if (statusRoll < 0.10) {
          status = SystemStatus.cloaked;
        } else if (statusRoll < 0.20) {
          status = SystemStatus.uninhabited;
        } else {
          status = SystemStatus.normal;
        }
      } else if (difficulty == Difficulty.moderate) {
        if (statusRoll < 0.06) {
          status = SystemStatus.cloaked;
        } else if (statusRoll < 0.12) {
          status = SystemStatus.uninhabited;
        } else {
          status = SystemStatus.normal;
        }
      } else {
        if (statusRoll < 0.03) {
          status = SystemStatus.cloaked;
        } else if (statusRoll < 0.07) {
          status = SystemStatus.uninhabited;
        } else {
          status = SystemStatus.normal;
        }
      }

      // Uninhabited and cloaked systems have no government or alliance
      final government = (status == SystemStatus.uninhabited ||
              status == SystemStatus.cloaked)
          ? Government.anarchy
          : Government
              .values[random.nextInt(Government.values.length)];

      final stormFrequency =
          StormFrequency.values[random.nextInt(StormFrequency.values.length)];

      // Generate supply and demand — each system specialises in a few goods
      final supplyMap = _generateSupplyMap(random, government, status);
      final demandMap = _generateDemandMap(random, government, status);

      systemsMap[id] = SystemData(
        id: id,
        name: name,
        x: pos.$1,
        y: pos.$2,
        wealth: random.nextDouble(),
        security: status == SystemStatus.uninhabited ? 0.0 : random.nextDouble(),
        government: government,
        status: status,
        stormFrequency: stormFrequency,
        demandMap: demandMap,
        supplyMap: supplyMap,
        neighbourIds: neighbours[id] ?? [],
        allianceId: (status == SystemStatus.uninhabited ||
                status == SystemStatus.cloaked)
            ? null
            : allianceId,
        lastVisited: null,
      );
    }

    // Step 6 — pick starting system
    // Must be normal, inhabited, with at least 2 neighbours, no pirates nearby
    final candidates = systemsMap.values
        .where(
          (s) =>
              s.status == SystemStatus.normal &&
              s.neighbourIds.length >= 2 &&
              s.security > 0.5,
        )
        .toList();

    candidates.sort((a, b) => b.security.compareTo(a.security));
    final startingSystem = candidates.isNotEmpty
        ? candidates.first
        : systemsMap.values.first;

    return (
      systems: systemsMap,
      alliances: alliancesMap,
      startingSystemId: startingSystem.id,
    );
  }

  static double _distance((double, double) a, (double, double) b) {
    final dx = a.$1 - b.$1;
    final dy = a.$2 - b.$2;
    return sqrt(dx * dx + dy * dy);
  }

  static String _allianceDisplayName(Alliance alliance) {
    switch (alliance) {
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

  static Map<String, double> _generateSupplyMap(
    Random random,
    Government government,
    SystemStatus status,
  ) {
    if (status == SystemStatus.uninhabited) return {};

    final supply = <String, double>{};

    // Each system specialises in 2–4 goods
    final goodsCopy = List<String>.from(_goods)..shuffle(random);
    final specialisationCount = 2 + random.nextInt(3);

    for (int i = 0; i < specialisationCount; i++) {
      supply[goodsCopy[i]] = 1.2 + random.nextDouble() * 0.8; // 1.2 to 2.0
    }

    // Government flavour
    switch (government) {
      case Government.fascist:
        supply['weapons'] = (supply['weapons'] ?? 1.0) + 0.5;
        supply['combat_drugs'] = (supply['combat_drugs'] ?? 1.0) + 0.3;
        break;
      case Government.ascetic:
        supply['religious_texts'] = (supply['religious_texts'] ?? 1.0) + 0.8;
        supply['food'] = (supply['food'] ?? 1.0) + 0.3;
        break;
      case Government.corporate:
        supply['microchips'] = (supply['microchips'] ?? 1.0) + 0.5;
        supply['data'] = (supply['data'] ?? 1.0) + 0.4;
        break;
      case Government.democratic:
        supply['food'] = (supply['food'] ?? 1.0) + 0.3;
        supply['medicine'] = (supply['medicine'] ?? 1.0) + 0.3;
        break;
      case Government.anarchy:
        supply['contraband'] = 1.5 + random.nextDouble();
        supply['narcotics'] = 1.2 + random.nextDouble() * 0.5;
        break;
    }

    return supply;
  }

  static Map<String, double> _generateDemandMap(
    Random random,
    Government government,
    SystemStatus status,
  ) {
    if (status == SystemStatus.uninhabited) return {};

    final demand = <String, double>{};

    // Each system demands 2–4 goods it doesn't produce
    final goodsCopy = List<String>.from(_goods)..shuffle(random);
    final demandCount = 2 + random.nextInt(3);

    for (int i = 0; i < demandCount; i++) {
      demand[goodsCopy[i]] = 1.2 + random.nextDouble() * 0.8;
    }

    // Government flavour
    switch (government) {
      case Government.fascist:
        demand['food'] = (demand['food'] ?? 1.0) + 0.3;
        demand['ore'] = (demand['ore'] ?? 1.0) + 0.4;
        break;
      case Government.ascetic:
        demand['food'] = (demand['food'] ?? 1.0) + 0.5;
        demand['medicine'] = (demand['medicine'] ?? 1.0) + 0.3;
        break;
      case Government.corporate:
        demand['luxury_goods'] = (demand['luxury_goods'] ?? 1.0) + 0.5;
        demand['ship_parts'] = (demand['ship_parts'] ?? 1.0) + 0.4;
        break;
      case Government.democratic:
        demand['luxury_goods'] = (demand['luxury_goods'] ?? 1.0) + 0.3;
        demand['art_works'] = (demand['art_works'] ?? 1.0) + 0.3;
        break;
      case Government.anarchy:
        demand['weapons'] = (demand['weapons'] ?? 1.0) + 0.5;
        demand['fuel'] = (demand['fuel'] ?? 1.0) + 0.3;
        break;
    }

    return demand;
  }
}