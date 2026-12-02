import Levine.Terminal.Physical

namespace Levine.Terminal

open Anchor CutSpace QuotientBridge

/-- The orientation and the incident-slot masks in the published order. -/
structure Signature where
  orientation : ℕ
  stars : List ℕ
  deriving DecidableEq, BEq

def Verified.signature (v : Verified) : Signature := ⟨v.orientation, v.stars⟩

/-- The listed vertices have distinct physical positions. Mapping the two
decoded endpoints at each slot must give the two actual positions in order. -/
def Signature.Realizes {n : ℕ} (s : Signature) (i j : Point → Fin n) : Prop :=
  ∃ place : ℕ → Fin n, Set.InjOn place {k | k < s.stars.length} ∧
    ∀ t : Slot, (GraphRecord.ends s.orientation s.stars (t.val+1)).map place =
      [i (numbered t), j (numbered t)]

theorem Verified.placement {n : ℕ} (v : Verified) {i j : Point → Fin n}
    (hs : v.signature.Realizes i j) : ∃ e : Fin v.hats ↪ Fin n, v.model.realizes e i j := by
  obtain ⟨place, hinj, hends⟩ := hs
  have inRange (k : Fin v.hats) : k.val ∈ {a | a < v.signature.stars.length} := by
    change k.val < v.stars.length
    rw [v.size_eq]
    exact k.isLt
  let e : Fin v.hats ↪ Fin n := ⟨fun k => place k.val,
    fun a b hab => Fin.ext (hinj (inRange a) (inRange b) hab)⟩
  refine ⟨e, fun t => ?_⟩
  specialize hends t
  change (GraphRecord.ends v.orientation v.stars (t.val+1)).map place = _ at hends
  rw [v.edges_eq] at hends
  simp only [List.map_cons, List.map_nil, List.cons.injEq, and_true] at hends
  exact ⟨hends.1.symm, hends.2.symm⟩

end Levine.Terminal
