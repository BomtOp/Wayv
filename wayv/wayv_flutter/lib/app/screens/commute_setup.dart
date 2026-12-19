import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:wayv_matching/wayv_matching.dart';
import 'package:wayv_theme/wayv_theme.dart';

import '../data/seed.dart';
import '../data/store.dart';
import '../widgets/common.dart';
import '../widgets/route_canvas.dart';
import 'matching.dart';
import 'shell.dart';

/// Create a commute once: places, time window, days, vehicle, limits.
class CommuteSetupScreen extends StatelessWidget {
  final bool firstRun;
  const CommuteSetupScreen({super.key, this.firstRun = false});

  Future<void> _find(BuildContext context) async {
    final nav = Navigator.of(context);
    if (firstRun) {
      nav.pushAndRemoveUntil(
        fadeRoute(const AppShell(initialTab: 1)),
        (_) => false,
      );
      nav.push(fadeRoute(const MatchingScreen()));
    } else {
      nav.pushReplacement(fadeRoute(const MatchingScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final c = store.commute;
    return PageScaffold(
      title: firstRun ? null : 'Your commute',
      showBack: !firstRun,
      bottom: WayvButton(
        label: 'Find my ride',
        icon: Icons.auto_awesome_rounded,
        onPressed: c.pickup.id == c.drop.id ? null : () => _find(context),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WayvSpace.page,
          WayvSpace.md,
          WayvSpace.page,
          WayvSpace.xxl,
        ),
        children: [
          if (firstRun) ...[
            Text('Set your commute', style: WayvText.displayM),
            const SizedBox(height: WayvSpace.xs),
            Text(
              'Once. $kAppName reuses it every day.',
              style: WayvText.secondary,
            ),
            const SizedBox(height: WayvSpace.lg),
          ],
          Container(
            height: 170,
            margin: const EdgeInsets.only(right: 4, bottom: 4),
            decoration: BoxDecoration(
              borderRadius: WayvRadius.lgAll,
              border: Border.all(
                color: WayvColors.ink,
                width: WayvStroke.regular,
              ),
              boxShadow: WayvShadows.card,
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(
                Radius.circular(WayvRadius.lg - 2),
              ),
              child: ColoredBox(
                color: WayvColors.surface,
                child: RouteCanvas(
                  streetMap: store.useStreetMap,
                  interactive: true,
                  showPlaceLabels: false,
                  padding: const EdgeInsets.all(16),
                  layers: [
                    RouteLayer(
                      store.roadGeometryFor([c.pickup.point, c.drop.point]),
                      color: WayvColors.lime,
                      dashed: true,
                      width: 3,
                    ),
                  ],
                  markers: [
                    MapMarker(
                      c.pickup.point,
                      color: WayvColors.lime,
                      label: c.pickup.area,
                    ),
                    MapMarker(
                      c.drop.point,
                      color: WayvColors.cyan,
                      label: c.drop.area,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: WayvSpace.md),
          WayvCard(
            padding: const EdgeInsets.symmetric(
              horizontal: WayvSpace.md,
              vertical: WayvSpace.xs,
            ),
            child: Column(
              children: [
                _PlaceRow(
                  dot: WayvColors.lime,
                  label: 'Pickup',
                  place: c.pickup,
                  onTap: () => _pickPlace(context, true),
                ),
                const Divider(),
                _PlaceRow(
                  dot: WayvColors.cyan,
                  label: 'Drop',
                  place: c.drop,
                  onTap: () => _pickPlace(context, false),
                ),
              ],
            ),
          ),
          const SectionHeader('Pickup window'),
          WayvCard(
            child: Row(
              children: [
                Expanded(
                  child: _TimeStepper(
                    label: 'Earliest',
                    value: c.earliest,
                    onChanged: (t) {
                      store.updateCommute((c) {
                        c.earliest = t;
                        if (_mins(c.latest) <= _mins(t)) c.latest = _add(t, 15);
                      });
                    },
                  ),
                ),
                Container(width: 1, height: 56, color: WayvColors.border),
                Expanded(
                  child: _TimeStepper(
                    label: 'Latest',
                    value: c.latest,
                    onChanged: (t) {
                      if (_mins(t) > _mins(c.earliest)) {
                        store.updateCommute((c) => c.latest = t);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: WayvSpace.xs),
          Text(
            '${_mins(c.latest) - _mins(c.earliest)} min of flexibility. Wider windows find more matches.',
            style: WayvText.caption,
          ),
          const SectionHeader('Repeat'),
          Row(
            children: [
              for (var d = 1; d <= 7; d++) ...[
                Expanded(
                  child: _DayChip(
                    label: const ['M', 'T', 'W', 'T', 'F', 'S', 'S'][d - 1],
                    on: c.days.contains(d),
                    onTap: () => store.updateCommute(
                      (c) =>
                          c.days.contains(d) ? c.days.remove(d) : c.days.add(d),
                    ),
                  ),
                ),
                if (d < 7) const SizedBox(width: 6),
              ],
            ],
          ),
          const SizedBox(height: WayvSpace.xs),
          Text(
            c.recurring
                ? 'Recurring: we keep the same partners where we can.'
                : 'One-time trip.',
            style: WayvText.caption,
          ),
          const SectionHeader('Ride type'),
          Row(
            children: [
              Expanded(
                child: _Segment(
                  icon: Icons.directions_car_rounded,
                  label: 'Car pool',
                  on: c.vehicle == VehicleType.car,
                  onTap: () =>
                      store.updateCommute((c) => c.vehicle = VehicleType.car),
                ),
              ),
              const SizedBox(width: WayvSpace.xs),
              Expanded(
                child: _Segment(
                  icon: Icons.two_wheeler_rounded,
                  label: 'Bike pool',
                  on: c.vehicle == VehicleType.bike,
                  onTap: () =>
                      store.updateCommute((c) => c.vehicle = VehicleType.bike),
                ),
              ),
            ],
          ),
          const SectionHeader('Preferences'),
          WayvCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Walk to a meeting point',
                        style: WayvText.body,
                      ),
                    ),
                    Text(
                      'up to ${c.maxWalkMeters.round()} m',
                      style: WayvText.numberS,
                    ),
                  ],
                ),
                Slider(
                  value: c.maxWalkMeters,
                  min: 0,
                  max: 800,
                  divisions: 8,
                  onChanged: (v) =>
                      store.updateCommute((c) => c.maxWalkMeters = v),
                ),
                const Divider(),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Women-only rides', style: WayvText.body),
                          Text(
                            'Only match with women drivers',
                            style: WayvText.caption,
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: c.womenOnly,
                      onChanged: store.me.gender == Gender.female
                          ? (v) => store.updateCommute((c) => c.womenOnly = v)
                          : null,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static int _mins(TimeOfDay t) => t.hour * 60 + t.minute;
  static TimeOfDay _add(TimeOfDay t, int m) {
    final v = (_mins(t) + m).clamp(0, 23 * 60 + 55);
    return TimeOfDay(hour: v ~/ 60, minute: v % 60);
  }

  void _pickPlace(BuildContext context, bool pickup) {
    final store = StoreScope.read(context);
    final query = TextEditingController();
    var searching = false;
    var remote = <Place>[];
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          Future<void> runSearch(String q) async {
            final text = q.trim();
            if (text.length < 2) {
              setSheet(() => remote = []);
              return;
            }
            setSheet(() => searching = true);
            try {
              final uri = Uri.https('nominatim.openstreetmap.org', '/search', {
                'q': '$text, Hyderabad, Telangana',
                'viewbox': '78.20,17.60,78.65,17.25',
                'bounded': '1',
                'format': 'json',
                'limit': '6',
              });
              final resp = await http
                  .get(
                    uri,
                    headers: {
                      'User-Agent': 'Wayv-Hyderabad-Demo/1.0',
                    },
                  )
                  .timeout(const Duration(seconds: 4));
              if (resp.statusCode == 200) {
                final list = jsonDecode(resp.body) as List<dynamic>;
                final parsed = <Place>[];
                for (var i = 0; i < list.length; i++) {
                  final item = list[i] as Map<String, dynamic>;
                  final lat = double.tryParse('${item['lat']}');
                  final lng = double.tryParse('${item['lon']}');
                  if (lat == null || lng == null) continue;
                  final display = '${item['display_name'] ?? text}';
                  final parts = display
                      .split(',')
                      .map((s) => s.trim())
                      .toList();
                  parsed.add(
                    Place(
                      'custom_${lat.toStringAsFixed(4)}_${lng.toStringAsFixed(4)}',
                      parts.first,
                      parts.length > 1 ? parts[1] : 'Hyderabad',
                      GeoPoint(lat, lng),
                    ),
                  );
                }
                setSheet(() => remote = parsed);
              }
            } catch (_) {
              // Offline fallback: local Hyderabad presets still show below.
            } finally {
              setSheet(() => searching = false);
            }
          }

          return SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                WayvSpace.page,
                0,
                WayvSpace.page,
                WayvSpace.lg + MediaQuery.viewInsetsOf(ctx).bottom,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.sizeOf(ctx).height * 0.72,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pickup
                          ? 'Pickup from (Hyderabad)'
                          : 'Drop at (Hyderabad)',
                      style: WayvText.heading,
                    ),
                    const SizedBox(height: WayvSpace.sm),
                    TextField(
                      controller: query,
                      textInputAction: TextInputAction.search,
                      onSubmitted: runSearch,
                      decoration: InputDecoration(
                        labelText: 'Search any Hyderabad landmark or street',
                        hintText:
                            'e.g. IIIT Hyderabad, Mindspace, Inorbit Mall',
                        suffixIcon: IconButton(
                          icon: searching
                              ? const SizedBox.square(
                                  dimension: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.search_rounded),
                          onPressed: () => runSearch(query.text),
                        ),
                      ),
                    ),
                    const SizedBox(height: WayvSpace.sm),
                    Flexible(
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          if (remote.isNotEmpty) ...[
                            Text('SEARCH RESULTS', style: WayvText.overline),
                            for (final p in remote)
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: const Icon(
                                  Icons.public_rounded,
                                  color: WayvColors.cyanInk,
                                ),
                                title: Text(p.name, style: WayvText.bodyStrong),
                                subtitle: Text(p.area, style: WayvText.caption),
                                onTap: () {
                                  store.updateCommute(
                                    (c) => pickup ? c.pickup = p : c.drop = p,
                                  );
                                  Navigator.of(ctx).pop();
                                },
                              ),
                            const Divider(),
                          ],
                          Text(
                            'POPULAR HYDERABAD CORRIDORS',
                            style: WayvText.overline,
                          ),
                          for (final p in places)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: Icon(
                                p.id == 'campus'
                                    ? Icons.school_rounded
                                    : Icons.place_rounded,
                                color: pickup
                                    ? WayvColors.lime
                                    : WayvColors.cyan,
                              ),
                              title: Text(p.name, style: WayvText.body),
                              subtitle: Text(p.area, style: WayvText.caption),
                              trailing:
                                  (pickup
                                              ? store.commute.pickup
                                              : store.commute.drop)
                                          .id ==
                                      p.id
                                  ? const Icon(
                                      Icons.check_rounded,
                                      color: WayvColors.cyanInk,
                                    )
                                  : null,
                              onTap: () {
                                store.updateCommute(
                                  (c) => pickup ? c.pickup = p : c.drop = p,
                                );
                                Navigator.of(ctx).pop();
                              },
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _PlaceRow extends StatelessWidget {
  final Color dot;
  final String label;
  final Place place;
  final VoidCallback onTap;
  const _PlaceRow({
    required this.dot,
    required this.label,
    required this.place,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: WayvSpace.sm),
        child: Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
            ),
            const SizedBox(width: WayvSpace.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label.toUpperCase(), style: WayvText.overline),
                  const SizedBox(height: 2),
                  Text(
                    place.name,
                    style: WayvText.bodyStrong,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: WayvColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}

class _TimeStepper extends StatelessWidget {
  final String label;
  final TimeOfDay value;
  final ValueChanged<TimeOfDay> onChanged;
  const _TimeStepper({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    void step(int m) => onChanged(CommuteSetupScreen._add(value, m));
    return Column(
      children: [
        Text(label.toUpperCase(), style: WayvText.overline),
        const SizedBox(height: WayvSpace.xs),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _round(Icons.remove_rounded, 'Earlier', () => step(-5)),
            Flexible(
              child: SizedBox(
                width: 76,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '${value.hour.toString().padLeft(2, '0')}:${value.minute.toString().padLeft(2, '0')}',
                    textAlign: TextAlign.center,
                    style: WayvText.numberL.copyWith(fontSize: 24),
                  ),
                ),
              ),
            ),
            _round(Icons.add_rounded, 'Later', () => step(5)),
          ],
        ),
      ],
    );
  }

  Widget _round(IconData i, String label, VoidCallback onTap) => Semantics(
    button: true,
    label: label,
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: WayvColors.cardRaised,
          shape: BoxShape.circle,
          border: Border.all(color: WayvColors.ink, width: WayvStroke.regular),
        ),
        child: Icon(i, size: 18, color: WayvColors.textSecondary),
      ),
    ),
  );
}

class _DayChip extends StatelessWidget {
  final String label;
  final bool on;
  final VoidCallback onTap;
  const _DayChip({required this.label, required this.on, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: WayvMotion.of(context, WayvMotion.fast),
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: on ? WayvColors.cyan : WayvColors.card,
          borderRadius: WayvRadius.mdAll,
          border: Border.all(
            color: WayvColors.ink,
            width: on ? WayvStroke.regular : WayvStroke.thin,
          ),
        ),
        child: Text(
          label,
          style: WayvText.bodyStrong.copyWith(
            color: on ? WayvColors.onAccent : WayvColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool on;
  final VoidCallback onTap;
  const _Segment({
    required this.icon,
    required this.label,
    required this.on,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return WayvCard(
      highlighted: on,
      onTap: onTap,
      padding: const EdgeInsets.symmetric(vertical: WayvSpace.md),
      child: Column(
        children: [
          Icon(icon, color: on ? WayvColors.ink : WayvColors.textSecondary),
          const SizedBox(height: WayvSpace.xs),
          Text(
            label,
            style: WayvText.bodyStrong.copyWith(
              color: on ? WayvColors.textPrimary : WayvColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
