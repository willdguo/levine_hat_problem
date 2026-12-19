import Levine.BookPairDiagramSymmetry
import Levine.BookPairCatalogue
import Levine.Quotient.CensusBoolean

namespace Levine.BookPair.PriceSearch.Symmetry.Example
open SevenProduct
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def labels : Equiv.Perm (Fin 9) :=
  (Equiv.swap (5 : Fin 9) 6).trans (Equiv.swap 7 8)

def witness : Action (catalogue 0) where
  hats := labels
  slots := Equiv.refl _
  states i := Fin.ofNat 32 (((0xf7b9cd6b18b5a9494a1073d8c5292831c8418820 : ℕ) >>> (5*i.val)) % 32)

theorem ok : witness.check = true := by kernel_check_true

theorem representative (h : Solved (catalogue 0) 9 [⟨3,0,1⟩, ⟨1,6,2⟩]) :
    Solved (catalogue 0) 9 [⟨3,0,1⟩, ⟨1,5,2⟩] := by
  apply stabilize ok labels (by unfold Extends; decide +kernel)
    (pre := [⟨3,0,1⟩]) (by rfl) (u := 1) rfl (a := 5) (b := 2)
  exact h

#print axioms representative
end Levine.BookPair.PriceSearch.Symmetry.Example
