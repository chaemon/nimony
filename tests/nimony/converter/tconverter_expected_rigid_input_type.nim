import std/assertions
type Source[A] = object
  value: int
type Dest[T] = object
  value: int
proc outer[U](): int =
  converter bad[T](x: Source[U]): Dest[T] = Dest[T](value: x.value + 200)
  converter good[A, T](x: Source[A]): Dest[T] =
    when A is string:
      Dest[T](value: x.value + 100)
    else:
      Dest[T](value: x.value + 300)
  let a: Dest[int] = Source[string](value: 3)
  a.value
assert outer[int]() == 103
