import std/assertions

proc addValues(a, b: int): int = a + b

type Foo[N: static[int]] = object
  value: int

converter cv[N: static[int]](x: int): Foo[N] = Foo[N](value: x + N)
converter perturb[N: static[int]](x: Foo[17]): Foo[N] = Foo[N](value: 999)

proc concrete(a, b: Foo[17]): int = addValues(a.value, b.value)
proc genericPair[N: static[int]](a, b: Foo[N]): int = addValues(a.value, b.value)

assert concrete(Foo[17](value: 10), 3) == 30
assert genericPair(Foo[17](value: 10), 3) == 30
assert genericPair(3, Foo[17](value: 10)) == 30
