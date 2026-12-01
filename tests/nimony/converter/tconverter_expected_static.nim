import std/assertions

proc addValues(a, b: int): int = a + b

type Foo[N: static[int]] = object
  value: int

converter cv[N: static[int]](x: int): Foo[N] = Foo[N](value: x + N)

proc take(x: Foo[17]): int = x.value
proc pair[N: static[int]](a, b: Foo[N]): int = addValues(a.value, b.value)
proc `+`[N: static[int]](a, b: Foo[N]): int = addValues(a.value, b.value)
proc make(): Foo[17] = 3

var a: Foo[17] = 3
assert a.value == 20
assert take(3) == 20
assert make().value == 20
a = 5
assert a.value == 22
assert pair(3, Foo[17](value: 10)) == 30
assert pair(Foo[17](value: 10), 3) == 30
assert (3 + Foo[17](value: 10)) == 30
assert (Foo[17](value: 10) + 3) == 30
