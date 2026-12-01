import std/assertions

type Pair[A, B] = object
  value: int

proc typeResult[U](): int =
  converter bad[T](x: int): Pair[U, T] = Pair[U, T](value: x + 200)
  converter good[A, B](x: int): Pair[A, B] = Pair[A, B](value: x + 100)
  let a: Pair[string, int] = 3
  a.value

type StaticPair[A: static[int]; B] = object
  value: int

proc staticResult[N: static[int]](): int =
  converter bad[T](x: int): StaticPair[N, T] = StaticPair[N, T](value: x + N)
  converter good[M: static[int]; T](x: int): StaticPair[M, T] = StaticPair[M, T](value: x + M)
  let a: StaticPair[19, int] = 3
  a.value

assert typeResult[int]() == 103
assert staticResult[17]() == 22
