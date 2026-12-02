import Levine.CensusOrientation

/-! The native orientation index uses the ten free edge positions in
descending order. Adding one formal character and a global reversal
puts every physical orientation in this set of 1,024 representatives. -/

namespace Levine.CensusOrientation

open Anchor CutSpace QuotientBridge Terminal
open private reversed normalize from Levine.CensusOrientation

def representative (w : ℕ) (s : Slot) : Bool := reversed w s

theorem orientation_cover (o : Slot → Bool) :
    ∃ (w : Fin 1024) (t : Four) (d : Bool), ∀ s,
      representative w.val s = (o s != (member t (numbered s) != d)) := normalize o

def bitRepresentative (w : Fin 1024) (v : Point) : Bit :=
  if representative w.val (numbered.symm v) then 1 else 0

theorem bits_cover (o : Point → Bit) :
    ∃ (w : Fin 1024) (t : Four) (d : Bit), ∀ v, bitRepresentative w v = o v + (dot t v.val + d) := by
  let obs (s : Slot) := decide (o (numbered s) ≠ 0)
  obtain ⟨w, t, flip, h⟩ := orientation_cover obs
  refine ⟨w, t, if flip then 1 else 0, fun v => ?_⟩
  simp only [bitRepresentative, h, obs, numbered.apply_symm_apply, member]
  exact (by decide : ∀ a b : Bit, ∀ d : Bool,
    (if decide (a≠0) != (decide (b≠0) != d) then (1 : Bit) else 0) = a+(b+(if d then 1 else 0))) _ _ _

end Levine.CensusOrientation
