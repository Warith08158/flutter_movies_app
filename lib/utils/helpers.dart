int parseInt(dynamic value) {
  if (value is int) return value;

  if (value is String) return int.parse(value);

  if (value is num) return value.toInt();

  return 0;
}
