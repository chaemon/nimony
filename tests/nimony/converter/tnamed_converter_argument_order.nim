import std/assertions

type Foo[N: static[int]] = object
  value: int

converter cv[I: SomeInteger](x: I): Foo[17] = Foo[17](value: int(x) + 17)

proc firstOrder(x: Foo[17]; y: string): int = x.value + y.len
proc firstOrder(y: int; x: Foo[19]): int = 999
proc secondOrder(y: int; x: Foo[19]): int = 999
proc secondOrder(x: Foo[17]; y: string): int = x.value + y.len

assert firstOrder(y = "h", x = 3) == 21
assert secondOrder(y = "h", x = 3) == 21
