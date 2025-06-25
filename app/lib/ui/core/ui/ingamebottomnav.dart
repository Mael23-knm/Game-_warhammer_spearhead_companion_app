import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';
import 'package:warhammer_spearhead_companion_app/utils/localization.dart';

class IngameButtomNav extends StatelessWidget {
  IngameButtomNav(this.opponentView, {super.key});
  final bool opponentView;

  @override
  Widget build(BuildContext context) {
    GameStateRepository gsRepo = Provider.of<GameStateRepository>(context);

    backToLocalUserInfo() {
      GoRouter.of(context).pop();
    }

    onOpponentInfo() {
      GoRouter.of(context).pushNamed(
        "ingameOpponentFactionScreen",
        pathParameters: {'gameId': gsRepo.getGameState().getGameId()},
      );
    }

    onLeaveGame() {
      // TODO add user input to leave
      GoRouter.of(context).goNamed("wiki", pathParameters: {});
    }

    onNextPhase() {
      gsRepo.getGameState().getCurrentPhase()?.advancePhase();

      GoRouter.of(context).pushNamed(
        "phaseScreen",
        pathParameters: {'gameId': gsRepo.getGameState().getGameId()},
      );
    }

    return Container(
      color: Colors.transparent,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child:
                opponentView
                    ? _navButton(
                      context.loc.back_opponent_info,
                      backToLocalUserInfo,
                      AppColors.darkerAppBgColor,
                    )
                    : _navButton(
                      context.loc.opponent_info,
                      onOpponentInfo,
                      AppColors.darkerAppBgColor,
                    ),
          ),
          Expanded(
            child: _navButton(context.loc.leave_game, onLeaveGame, Colors.red),
          ),
          Expanded(
            child: _navButton(
              context.loc.next_phase,
              onNextPhase,
              AppColors.darkerAppBgColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _navButton(String label, VoidCallback onPressed, Color bgColor) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: AppColors.textColor1,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(
            color: AppColors.highlightBorderColor1,
            width: 2,
          ),
        ),
      ),
      child: AutoSizeText(
        label,
        wrapWords: false,
        maxLines: 1,
        textAlign: TextAlign.center,
      ),
    );
  }
}
