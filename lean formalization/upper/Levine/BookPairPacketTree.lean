/-! A balanced tree of integer packets supports logarithmic lookup in
the Lean kernel. Only the branch containing the requested packet is read. -/

namespace Levine.BookPair.PriceSearch

inductive PacketTree where
  | leaf (value : Nat)
  | node (leftCount : Nat) (left right : PacketTree)

def PacketTree.get : PacketTree → Nat → Nat
  | .leaf z,_ => z
  | .node leftCount left right,i =>
    if i<leftCount then left.get i else right.get (i-leftCount)

end Levine.BookPair.PriceSearch
