class Data {
  Data({
      this.remainingAttempts,});

  Data.fromJson(dynamic json) {
    remainingAttempts = json['remaining_attempts'];
  }
  num? remainingAttempts;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['remaining_attempts'] = remainingAttempts;
    return map;
  }

}