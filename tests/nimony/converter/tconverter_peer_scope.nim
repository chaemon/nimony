import std/assertions

type Foo[N: static[int]] = object
  value: int
converter from17(x: int): Foo[17] = Foo[17](value: x)
converter from19(x: int): Foo[19] = Foo[19](value: x + 100)
converter unneeded[N: static[int]](x: Foo[17]): Foo[N] = Foo[N](value: x.value + N)
proc take[N: static[int]](a, b: Foo[N]): int = a.value + b.value

let a: Foo[17] = Foo[17](value: 7)
assert take(from17(3), a) == 10
when compiles(take(3, a)):
  {.error: "peer retry changed an established converter ambiguity".}
assert take(from17(3), a) == 10
