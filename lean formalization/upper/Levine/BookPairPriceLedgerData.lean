import Levine.BookPairPacketTree

/-! Packed data for a single book-pair search. Larger joint ticket
tables use a balanced tree so the kernel can read a distant packet
without traversing all preceding packets. -/

namespace Levine.BookPair.PriceSearch

structure PriceLedger where
  last : Nat
  jointCount : Nat
  rootSlot : Fin 8
  singles : Array Nat
  joints : Array Nat
  bounds : Array Nat
  suffixes : Array Nat
  jointTree : Option PacketTree := none

end Levine.BookPair.PriceSearch
