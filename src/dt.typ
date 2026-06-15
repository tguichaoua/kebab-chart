#let nullish(a, b) = if a == none { b } else { a }

/// Normalize a datetime by setting `hour`, `minute` and `second` to `0` if they are missing.
///
/// -> datetime
#let normalize-dt(dt) = {
  assert(type(dt) == datetime)
  assert(dt.year() != none)

  datetime(
    year: dt.year(),
    month: dt.month(),
    day: dt.day(),
    hour: nullish(dt.hour(), 0),
    minute: nullish(dt.minute(), 0),
    second: nullish(dt.second(), 0),
  )
}

/// Returns a datetime with `hour`, `minute` and `second` set to `0`.
///
/// -> datetime
#let midnight(dt) = {
  assert(type(dt) == datetime)
  datetime(year: dt.year(), month: dt.month(), day: dt.day(), hour: 0, minute: 0, second: 0)
}

#let is-midnight(dt) = {
  assert(type(dt) == datetime)
  dt.hour() == 0 and dt.minute() == 0 and dt.second() == 0
}
