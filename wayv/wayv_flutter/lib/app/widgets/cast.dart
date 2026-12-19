import 'package:material_ui/material_ui.dart';
import 'package:wayv_theme/wayv_theme.dart';

import '../data/seed.dart';
import 'common.dart';

/// Character next to a speech bubble: the app's narrator moments.
class CharacterSays extends StatelessWidget {
  final ToyLook look;
  final ToyPose pose;
  final String text;
  final double height;
  final bool flip;
  const CharacterSays({
    super.key,
    required this.look,
    required this.text,
    this.pose = ToyPose.wave,
    this.height = 110,
    this.flip = false,
  });

  factory CharacterSays.person(
    Person p,
    String text, {
    Key? key,
    ToyPose pose = ToyPose.wave,
    double height = 110,
  }) => CharacterSays(
    key: key,
    look: Avatar.lookFor(p),
    text: text,
    pose: pose,
    height: height,
  );

  @override
  Widget build(BuildContext context) {
    final fig = ToyFigure(look: look, pose: pose, height: height, flip: flip);
    final bubble = Flexible(
      child: Padding(
        padding: EdgeInsets.only(bottom: height * 0.45),
        child: SpeechBubble(
          tail: flip ? BubbleTail.bottomRight : BubbleTail.bottomLeft,
          child: Text(text, style: WayvText.bodyStrong),
        ),
      ),
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: flip ? [bubble, fig] : [fig, bubble],
    );
  }
}

/// A few doodles scattered in a box, behind content.
class DoodleField extends StatelessWidget {
  final List<(DoodleKind, Alignment, Color, double)> items;
  const DoodleField(this.items, {super.key});

  static const sky = [
    (DoodleKind.star, Alignment(-0.85, -0.8), WayvColors.lime, 30.0),
    (DoodleKind.spark, Alignment(0.8, -0.85), WayvColors.ink, 28.0),
    (DoodleKind.squiggle, Alignment(0.75, 0.6), WayvColors.pink, 44.0),
    (DoodleKind.plus, Alignment(-0.7, 0.75), WayvColors.cyan, 20.0),
  ];

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          for (final (k, a, c, s) in items)
            Align(
              alignment: a,
              child: Doodle(
                k,
                color:
                    (k == DoodleKind.star ||
                        k == DoodleKind.heart ||
                        k == DoodleKind.bolt ||
                        k == DoodleKind.cloud)
                    ? WayvColors.ink
                    : c,
                fill: c,
                size: s,
              ),
            ),
        ],
      ),
    );
  }
}

/// Fixed looks for the demo cast.
final lookRohit = Avatar.lookFor(personaRohit);
final lookAsha = Avatar.lookFor(personaAsha);
final lookPriya = Avatar.lookFor(personaPriya);
final lookKabir = Avatar.lookFor(personaKabir);
