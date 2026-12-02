import Levine.BookPairNumericTicket

/-! Larger tables store a proposed index for each ordered group. The
caller compares the full decoded list of slots and endpoints before
accepting the proposed price. -/

namespace Levine.BookPair.PriceSearch

private def limit : Nat := 18446744073709551616
private def step : Nat := 11400714819323198485

private def mix (x : Nat) : Nat :=
  let x := ((x ^^^ (x >>> 30))*0xbf58476d1ce4e5b9)%limit
  let x := ((x ^^^ (x >>> 27))*0x94d049bb133111eb)%limit
  x ^^^ (x >>> 31)

private def startKey (key : Nat) : Nat :=
  mix ((key%limit+(key >>> 64)*0xd6e8feb86659fd93+step)%limit)

private def field (tree : PacketTree) (base width j : Nat) : Nat :=
  (tree.get (base+j/64) >>> (width*(j%64)))%2^width

def PriceLedger.hashReady (L : PriceLedger) : Bool := L.jointTree.isSome && (L.joints.size==2)

def PriceLedger.hashJoint (L : PriceLedger) (key : Nat) : Option Nat := do
  let tree ← L.jointTree
  let numBuckets := L.joints[0]!
  let numSlots := L.joints[1]!
  let head := (L.jointCount+15)/16
  let h := startKey key
  let seed := field tree head 32 (h%numBuckets)
  if seed=0 then none else if 16777216≤seed then some (seed-16777216) else
    let slot := mix ((h+seed*step)%limit)%numSlots
    let row := field tree (head+(numBuckets+63)/64) 24 slot
    if row=0 then none else some (row-1)

end Levine.BookPair.PriceSearch
