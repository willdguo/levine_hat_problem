import Mathlib.Data.Fin.Basic

/-! The 779 positive diagrams are stored in consecutive blocks of
sixteen. The last block contains the final eleven diagrams. -/
namespace Levine.BookPair.PriceDispatch

def blockSize (k : Fin 49) := min 16 (779-16*k.val)

theorem all_of_blocks {P : Fin 779 → Prop}
    (rows : ∀ (k : Fin 49) (i : Fin (blockSize k)),P (Fin.ofNat 779 (16*k.val+i.val)))
    (j : Fin 779) : P j := by
  let k : Fin 49 := ⟨j.val/16,by have := j.isLt; omega⟩
  have split : 16*k.val+j.val%16=j.val := Nat.div_add_mod _ _
  have inside : j.val%16<blockSize k :=
    lt_min (Nat.mod_lt _ (by decide)) (by have := j.isLt; omega)
  have original : Fin.ofNat 779 (16*k.val+j.val%16)=j := by
    apply Fin.ext
    change (16*k.val+j.val%16)%779=j.val
    rw [split,Nat.mod_eq_of_lt j.isLt]
  simpa only [original] using rows k ⟨j.val%16,inside⟩

end Levine.BookPair.PriceDispatch
