class CustomDuration {
  late num _duration;

  CustomDuration(num _duration) {
    if (_duration >= 0) {
      this._duration = _duration;
    } else {
      throw Exception("Duration shall always be greater or equal to 0");
    }
  }

  CustomDuration.fromHours(num hours) {
    this._duration = hours * 3600 * 1000;
  }
  CustomDuration.fromMinutes(num minites) {
    this._duration = minites * 60 * 1000;
  }
  CustomDuration.fromSeconds(num seconds) {
    this._duration = seconds * 1000;
  }

  num get duration => this._duration;

  bool operator >(CustomDuration other) {
    return this._duration > other._duration;
  }

  CustomDuration operator +(CustomDuration other) {
    return CustomDuration(this._duration + other._duration);
  }

  CustomDuration operator -(CustomDuration other) {
    return CustomDuration(this._duration - other._duration);
  }

  
}

void main() {
  CustomDuration d1 = CustomDuration(1000);
  CustomDuration d2 = CustomDuration.fromHours(1);
  bool isBigger = d2 > d1;
  print(isBigger);
  print((d1 + d2).duration);
  print((d2 - d1).duration);
}
