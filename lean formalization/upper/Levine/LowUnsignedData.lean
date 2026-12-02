import Levine.LowUnsignedData.Records
import Levine.LowUnsignedData.Canonical
import Levine.LowUnsignedData.Action
import Levine.LowUnsignedData.Payment

/-! The first index follows the list of eligible graphs, and the second
indexes the proposed unsigned representatives. The transport and pricing
theorems check these data before using their mathematical content. -/
namespace Levine.LowUnsigned

open Levine.BookPair.PriceSearch

/-- Each integer packet contains eight consecutive fields of the same width. -/
def field (tree : PacketTree) (width i : Nat) : Nat :=
  ((tree.get (i/8)) >>> (width*(i%8))) % (2^width)

def unpackStars (z : Nat) : List Nat :=
  (List.range (z%16)).map (fun j => (z >>> (4+15*j)) % 32768)

def recordCode (r : Fin 16973) := field Archive.records 124 r.val
def canonicalCode (r : Fin 5732) := field Archive.canonical 124 r.val

def record (r : Fin 16973) : List Nat := unpackStars (recordCode r)
def canonical (r : Fin 5732) : List Nat := unpackStars (canonicalCode r)

def actionCode (r : Fin 16973) := field Archive.action 46 r.val

def target (r : Fin 16973) : Fin 5732 :=
  ⟨((actionCode r)%8192)%5732, Nat.mod_lt _ (by decide)⟩

def rotation (r : Fin 16973) : Fin 428 :=
  ⟨((actionCode r >>> 13)%512)%428, Nat.mod_lt _ (by decide)⟩

def names (r : Fin 16973) := actionCode r >>> 22

def payment (r : Fin 5732) := field Archive.payment 9 r.val

def paid (r : Fin 5732) : Bool := payment r != 0

end Levine.LowUnsigned
