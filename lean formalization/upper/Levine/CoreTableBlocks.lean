import Levine.CoreScoreTable

/-! Check sixteen input words at a time so the kernel can release each
score calculation before reading the next part of a large table. -/

namespace Levine.CorePrices.Tables

open Terminal OldProfile

def wordChecks (k : Fin 10) (data : Array ℕ) (x : ℕ) : Bool :=
  let b := data[x]!
  decide (unpack b = tableAt _ (corePrice k).m.coeff zeros (fun i => x.testBit i.val)) &&
    decide (digit b 16 = maximum 4 (unpack b))

def wordBlock (k : Fin 10) (data : Array ℕ) (b : ℕ) : Bool :=
  (List.range 16).all fun j => wordChecks k data (16*b+j)

def ofWordBlocks (k : Fin 10) (data : Array ℕ) (b : ℕ) (size : 2^(coreScreen k).size≤16*b)
    (h : ∀ i : Fin b, wordBlock k data i.val=true) : ScoreTable k := by
  have checked (w : Fin (2^(coreScreen k).size)) : wordChecks k data w.val=true := by
    let i : Fin b := ⟨w.val/16,by omega⟩
    have hw := List.all_eq_true.mp (h i) (w.val%16) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
    change wordChecks k data (16*(w.val/16)+w.val%16)=true at hw
    rwa [show 16*(w.val/16)+w.val%16=w.val by omega] at hw
  exact {
    data := fun w => data[w.val]!
    correct := fun w => of_decide_eq_true (Bool.and_eq_true_iff.mp (checked w)).1
    top := fun w => of_decide_eq_true (Bool.and_eq_true_iff.mp (checked w)).2 }

end Levine.CorePrices.Tables
