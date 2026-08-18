import 'package:core_foundation/src/entities/status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(const AppState());
}

  

/*


class TicketStore extends ChangeNotifier {
  final List<HelpTicket> tickets = <HelpTicket>[
    HelpTicket(
      code: 'LVR-2026-000123',
      sector: 'Barrio San Carlos',
      reference: 'Cerca al parque principal',
      description:
          'Familia afectada por daños en la vivienda. Hay dos menores y un adulto mayor.',
      urgency: Urgency.critical,
      status: TicketStatus.partial,
      people: 6,
      x: .28,
      y: .38,
      created: DateTime.now().subtract(const Duration(hours: 2)),
      needs: <Need>[
        Need('Colchonetas', 'Alojamiento', 6, delivered: 2),
        Need('Agua potable', 'Alimentos', 12, committed: 6),
      ],
      history: <String>[
        'Solicitud verificada por coordinación',
        'Entrega parcial: 2 colchonetas',
      ],
    ),
    HelpTicket(
      code: 'LVR-2026-000124',
      sector: 'El Progreso',
      reference: 'Sector de la cancha',
      description:
          'Se requieren alimentos y elementos de aseo para cuatro personas.',
      urgency: Urgency.high,
      status: TicketStatus.pending,
      people: 4,
      x: .67,
      y: .30,
      created: DateTime.now().subtract(const Duration(hours: 5)),
      needs: <Need>[
        Need('Mercados familiares', 'Alimentos', 2),
        Need('Kits de aseo', 'Aseo', 4),
      ],
      history: <String>['Solicitud creada', 'Ubicación verificada'],
    ),
    HelpTicket(
      code: 'LVR-2026-000125',
      sector: 'La Playa',
      reference: 'Zona aproximada protegida',
      description: 'Adultos mayores necesitan cobijas y valoración médica.',
      urgency: Urgency.medium,
      status: TicketStatus.committed,
      people: 3,
      x: .55,
      y: .68,
      created: DateTime.now().subtract(const Duration(days: 1)),
      needs: <Need>[
        Need('Cobijas', 'Alojamiento', 3, committed: 3),
        Need('Valoración médica', 'Salud', 1, committed: 1),
      ],
      history: <String>['Solicitud creada', 'Fundación Manos Unidas asumió la ayuda'],
    ),
  ];

  void add(HelpTicket ticket) {
    tickets.insert(0, ticket);
    notifyListeners();
  }

  void commit(HelpTicket ticket) {
    for (final Need n in ticket.needs) {
      n.committed = n.missing;
    }
    ticket.status = TicketStatus.committed;
    ticket.history = <String>[
      ...ticket.history,
      'Ayuda comprometida por Voluntario demo',
    ];
    notifyListeners();
  }

  void deliver(HelpTicket ticket) {
    for (final Need n in ticket.needs) {
      if (n.missing > 0) n.delivered += 1;
    }
    ticket.status = ticket.needs.every((Need n) => n.missing == 0)
        ? TicketStatus.attended
        : TicketStatus.partial;
    ticket.history = <String>[
      ...ticket.history,
      'Entrega registrada con cantidades verificables',
    ];
    notifyListeners();
  }
}


 */