class Resistance {
  String day;
  String value;

  Resistance({required this.day, required this.value});

  factory Resistance.fromJson(Map<String, dynamic> json) {
    return Resistance(
      day: json['day'],
      value: json['value'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'value': value,
    };
  }
}
class Support {
  String range;
  String support;

  Support({required this.range, required this.support});

  factory Support.fromJson(Map<String, dynamic> json) {
    return Support(
      range: json['range'],
      support: json['support'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'range': range,
      'support': support,
    };
  }
}
class RWindowItem {
  final Resistance resistance;
  final Support support;

  RWindowItem({
    required this.resistance,
    required this.support,
  });

  factory RWindowItem.fromJson(Map<String, dynamic> json) {
    return RWindowItem(
      resistance: Resistance.fromJson(json['resistance']),
      support: Support.fromJson(json['support']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'resistance': resistance.toJson(),
      'support': support.toJson(),
    };
  }
}
class RWindowEntry {
  final List<RWindowItem> items;

  RWindowEntry({required this.items});

  factory RWindowEntry.fromJson(Map<String, dynamic> json) {
    return RWindowEntry(
      items: (json['items'] as List)
          .map((e) => RWindowItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((e) => e.toJson()).toList(),
    };
  }
}
class IndicatorsEntry {
  String moving_avg; // e.g. "MA 50", "MA 200", "ATR 14"
  String value;

  IndicatorsEntry({
    required this.moving_avg,
    required this.value,
  });

  factory IndicatorsEntry.fromJson(Map<String, dynamic> json) {
    return IndicatorsEntry(
      moving_avg: json['moving_avg'],
      value: json['value'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'moving_avg': moving_avg,
      'value': value,
    };
  }
}
class Indicators {
  List<IndicatorsEntry> entries;
  String entrySignal;

  Indicators({
    required this.entries,
    required this.entrySignal,
  });

  factory Indicators.fromJson(Map<String, dynamic> json) {
    return Indicators(
      entries: (json['entries'] as List)
          .map((e) => IndicatorsEntry.fromJson(e))
          .toList(),
      entrySignal: json['entrySignal'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'entries': entries.map((e) => e.toJson()).toList(),
      'entrySignal': entrySignal,
    };
  }
}
class GraphData {
  final List<PricePoint> price;
  final List<MaPoint> ma50;
  final List<MaPoint> ma200;
  final List<CandlePoint> candles;

  GraphData({
    required this.price,
    required this.ma50,
    required this.ma200,
    required this.candles,
  });

  factory GraphData.fromJson(Map<String, dynamic> json) {
    return GraphData(
      ma200:(json['ma50'] as List)
          .map((e) => MaPoint.fromJson(e))
          .toList() ,
      price: (json['price'] as List)
          .map((e) => PricePoint.fromJson(e))
          .toList(),
      ma50: (json['ma50'] as List)
          .map((e) => MaPoint.fromJson(e))
          .toList(),
      candles: (json['candles'] as List)
          .map((e) => CandlePoint.fromJson(e))
          .toList(),
    );
  }
}
class PricePoint {
  final DateTime date;
  final double close;

  PricePoint({
    required this.date,
    required this.close,
  });

  factory PricePoint.fromJson(Map<String, dynamic> json) {
    return PricePoint(
      date: DateTime.parse(json['date']),
      close: (json['close'] as num).toDouble(),
    );
  }
}
class MaPoint {
  final DateTime date;
  final double? value;

  MaPoint({
    required this.date,
    required this.value,
  });

  factory MaPoint.fromJson(Map<String, dynamic> json) {
    return MaPoint(
      date: DateTime.parse(json['date']),
      value: json['value'] == null
          ? null
          : (json['value'] as num).toDouble(),
    );
  }
}
class CandlePoint {
  final DateTime date;
  final double open;
  final double high;
  final double low;
  final double close;

  CandlePoint({
    required this.date,
    required this.open,
    required this.high,
    required this.low,
    required this.close,
  });

  factory CandlePoint.fromJson(Map<String, dynamic> json) {
    return CandlePoint(
      date: DateTime.parse(json['date']),
      open: (json['open'] as num).toDouble(),
      high: (json['high'] as num).toDouble(),
      low: (json['low'] as num).toDouble(),
      close: (json['close'] as num).toDouble(),
    );
  }
}
