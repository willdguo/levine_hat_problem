import Levine.ResidualTransfers.CachedTree

/-! At each pending prefix a packet proposes the next slot, followed by
one record for each expensive extension in rank order. Each record
contains a ticket index and a pointer to the next packet. Missing or
incorrect records cannot make an unpaid branch pass. -/
namespace Levine.BookPair.PriceSearch.Guided
open Program Projected.Cached
open private force_eq from Levine.BookPairProjectedCache

def work (n m : Nat) (limit : Int) : List Rank → List Step
  | [] => []
  | a::xs =>
    if a.fee ≤ limit then []
    else Program.expansions n m a.term ++ work n m limit xs

def visit (test : Step → Nat → Bool) : Nat → List Step → Bool
  | _,[] => true
  | packet,f::xs =>
    force (packet % 68719476736) (test f) &&
      force (packet >>> 36) (fun next => visit test next xs)

theorem visited {test : Step → Nat → Bool} {packet : Nat} {fs : List Step}
    {f : Step} (ok : visit test packet fs = true) (member : f ∈ fs) :
    ∃ code, test f code = true := by
  induction fs generalizing packet with
  | nil => contradiction
  | cons head tail ih =>
    simp only [visit,force_eq,Bool.and_eq_true] at ok
    rcases List.mem_cons.mp member with rfl|other
    · exact ⟨_,ok.1⟩
    · exact ih ok.2 other

def check (L : PriceLedger) (data : Array Nat) (book : PacketTree) (saved : SearchPosition → Bool) :
    Nat → Nat → Nat → List Edge → List (Fin 8) → Int → Bool
  | 0,_,_,_,todo,spent => decide (spent + L.rawTail todo ≤ Program.target)
  | fuel+1,pos,m,pre,todo,spent =>
    if spent + L.rawTail todo ≤ Program.target then true else
    if saved ⟨fuel+1,m,pre,todo,spent⟩ then true else
    force (book.get pos) fun packet =>
      force (packet%8) fun slot =>
      force m fun count =>
        let u := Fin.ofNat 8 slot
        let rest := todo.erase u
        if u ∈ todo ∧ 0 < count then
          let rows := work L.count count (Program.target - L.rawTail rest - spent) (L.rawOrder data u)
          visit (fun f code =>
            let p := pre ++ [f.edge u]
            force (code%262144) fun j =>
              decide (j < L.ticketCount) && L.rawTermsAgree j p &&
                check L data book saved fuel (code >>> 18) f.count p rest (L.numericTicket j).ceiling)
            (packet >>> 3) rows
        else false

end Levine.BookPair.PriceSearch.Guided
