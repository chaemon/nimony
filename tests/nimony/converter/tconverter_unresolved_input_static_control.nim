import std/assertions

type
  Source[A: static[int]] = object
    value: int
  Dest[B] = object
    value: int
converter cv[A: static[int], B](s: Source[A]): Dest[B] =
  Dest[B](value: s.value)
proc outer[U: static[int]](s: Source[U]): int =
  let x: Dest[int] = cv[U, int](s)
  x.value
assert outer[17](Source[17](value: 3)) == 3
assert outer[19](Source[19](value: 4)) == 4
