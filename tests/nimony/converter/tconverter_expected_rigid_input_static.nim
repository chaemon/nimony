import std/assertions
type Source[A: static[int]] = object
  value: int
type Dest[T] = object
  value: int
proc outer[U: static[int]](): int =
  converter bad[T](x: Source[U]): Dest[T] = Dest[T](value: x.value + U)
  converter good[A: static[int]; T](x: Source[A]): Dest[T] = Dest[T](value: x.value + A)
  let a: Dest[int] = Source[19](value: 3)
  a.value
assert outer[17]() == 22
