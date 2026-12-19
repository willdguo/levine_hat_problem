import Levine.BookPairDiagramSymmetry

/-! Generate composite diagram symmetries using just a small list of
independently checked generators. The state maps need not be bijective. -/
namespace Levine.BookPair.PriceSearch.Symmetry
open SevenProduct

def nibble (last data : ℕ) (i : Fin (last+1)) : Fin (last+1) :=
  Fin.ofNat (last+1) ((data >>> (4*i.val)) % 16)

def packed (last f g : ℕ)
    (l : ∀ i, nibble last g (nibble last f i) = i)
    (r : ∀ i, nibble last f (nibble last g i) = i) : Equiv.Perm (Fin (last+1)) where
  toFun := nibble last f
  invFun := nibble last g
  left_inv := l
  right_inv := r

namespace Action
variable {D : Diagram}

def compose (a b : Action D) : Action D where
  hats := a.hats.trans b.hats
  slots := a.slots.trans b.slots
  states := fun i => b.states (a.states i)

theorem compose_check {a b : Action D} (left : a.check = true) (right : b.check = true) :
    (a.compose b).check = true := by
  apply List.all_eq_true.mpr
  intro i hi
  have x := Bool.and_eq_true_iff.mp (List.all_eq_true.mp left i hi)
  have y := Bool.and_eq_true_iff.mp (List.all_eq_true.mp right (a.states i) (List.mem_finRange _))
  apply Bool.and_eq_true_iff.mpr
  constructor
  · apply List.all_eq_true.mpr
    intro u hu
    exact decide_eq_true ((of_decide_eq_true (List.all_eq_true.mp x.1 u hu)).trans
      (of_decide_eq_true (List.all_eq_true.mp y.1 (a.slots u) (List.mem_finRange _))))
  · apply List.all_eq_true.mpr
    intro j hj
    exact decide_eq_true ((of_decide_eq_true (List.all_eq_true.mp x.2 j hj)).trans
      (of_decide_eq_true (List.all_eq_true.mp y.2 (a.hats j) (List.mem_finRange _))))

def identity (D : Diagram) : {a : Action D // a.check = true} :=
  ⟨⟨Equiv.refl _, Equiv.refl _, id⟩, by simp [check]⟩

def multiply (a b : {a : Action D // a.check = true}) : {a : Action D // a.check = true} :=
  ⟨a.val.compose b.val, compose_check a.property b.property⟩

end Action
end Levine.BookPair.PriceSearch.Symmetry
