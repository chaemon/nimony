import std/assertions

proc addValues(a, b: int): int = a + b

type Foo[T] = object
  value: int

converter cv[T](x: int): Foo[T] =
  when T is int:
    Foo[T](value: x + 100)
  else:
    Foo[T](value: x + 200)

proc pair[T](a, b: Foo[T]): int = addValues(a.value, b.value)

let a: Foo[int] = 3
let b: Foo[string] = 3
assert a.value == 103
assert b.value == 203
assert pair(3, Foo[int](value: 10)) == 113
assert pair(Foo[string](value: 10), 3) == 213
