import 'player.dart';
import 'gamephase.dart';

class GameState {
  final String gameId;
  Player host;
  Player? client;
  GamePhase? currentPhase;
  int? roundNr;
  String? currentPlayerUsername;
  List<Player> players = [];

  GameState(
    this.gameId,
    this.host,
    this.client,
    this.currentPhase,
    this.roundNr,
    this.currentPlayerUsername,
  );

  GameState.fromInit(this.gameId, this.host);

  setClient(Player client) {
    this.client = client;
  }

  setHost(Player host) {
    this.host = host;
  }

  initGame(Player beginningPlayer) {
    currentPhase?.setCurrentPhase(Phase.startOfTurn);
    roundNr = 0;
    currentPlayerUsername = beginningPlayer.getUsername();
  }

  String getGameId() => gameId;
  Player getHost() => host;
  Player? getClient() => client;
  GamePhase? getCurrentPhase() => currentPhase;
  int? getRoundNr() => roundNr;
  String? getCurrentPlayerUserName() => currentPlayerUsername;

  void addPlayer(Player player) {
    players.add(player);
  }

  factory GameState.fromJson(Map<String, dynamic> json) {
    return GameState(
      json['gameid'] as String,
      Player.fromJson(json['host']),
      Player?.fromJson(json['client']),
      GamePhase?.fromJson(json['currentphase']),
      json['roundnr'] as int?,
      json['currentplayerusername'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gameid': getGameId(),
      'host': getHost().toJson(),
      'client': getClient()?.toJson(),
      'currentphase': getCurrentPhase()?.toJson(),
      'roundnr': getRoundNr(),
      'currentplayerusername': getCurrentPlayerUserName(),
    };
  }
}
