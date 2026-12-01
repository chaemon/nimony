import std/assertions

type
  Source[A] = object
    value: int
  Dest[B] = object
    value: int
converter cv[A, B](s: Source[A]): Dest[B] =
  Dest[B](value: s.value)
proc outer[U](s: Source[U]): int =
  let x: Dest[int] = cv[U, int](s)
  x.value
assert outer[int](Source[int](value: 3)) == 3
assert outer[string](Source[string](value: 4)) == 4
