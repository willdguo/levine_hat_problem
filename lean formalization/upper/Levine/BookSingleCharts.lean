import Levine.BookRotationCodes

/-! A row for a single normalized book records its vertex names, the
permutation of pairs, and the physical hat at each new vertex. The
finite comparison below proves the corresponding physical placement. -/

namespace Levine.BookPair

open Anchor CutSpace GraphRelabel
open scoped Classical

structure SingleChart where
  last : ℕ
  chart : Chart
  hats : ℕ
  deriving DecidableEq, Repr

def SingleChart.hat (s : SingleChart) (k : Books.Kind) (i : Fin (s.last+1)) : Sites k :=
  ⟨((s.hats >>> (5*i.val))%32) % (OldProfile.coreScreen (Books.core k)).size,
    Nat.mod_lt _ ((by decide : ∀ j : Books.Kind,0<(OldProfile.coreScreen (Books.core j)).size) k)⟩

def SingleChart.test (s : SingleChart) (k : Books.Kind) (r : RotationCode) : Bool :=
  decide (Function.Injective (s.hat k)) && (List.finRange 7).all (fun t =>
    (Books.pairWeight k t == s.chart.weight (r.pair t)) && [false,true].all (fun b =>
      physicalEdge k t b == (s.chart.testEdge s.last (r.pair t) b).map (s.hat k) (s.hat k)))

theorem SingleChart.injective {s : SingleChart} {k : Books.Kind} {r : RotationCode} (test : s.test k r=true) :
    Function.Injective (s.hat k) := of_decide_eq_true (Bool.and_eq_true_iff.mp test).1

/-- All physical charts described by a single row give the same
directed edges and weights, including charts using different bases. -/
noncomputable def SingleChart.places {s : SingleChart} {k : Books.Kind} {r : RotationCode}
    (hr : r.Valid) (test : s.test k r=true) {m : ℕ} (a : Sites k ↪ Fin m) (c : Change) :
    ChartMatch k c (c.basis.symm.trans (Books.rotatePairs (r.equiv hr))) a s.chart s.last
      ((Function.Embedding.mk (s.hat k) (s.injective test)).trans a) := by
  let p := rotateIndex (r.equiv hr)
  have row (t : Fin 7) := Bool.and_eq_true_iff.mp (List.all_eq_true.mp (Bool.and_eq_true_iff.mp test).2 t (List.mem_finRange t))
  refine ⟨p.symm,fun t => ?_,fun t b => ?_,fun t b => ?_⟩
  · have h := beq_iff_eq.mp (row (p.symm t)).1
    rwa [r.pair_eq hr,show rotateIndex (r.equiv hr)=p by rfl,p.apply_symm_apply] at h
  · simp only [LinearEquiv.trans_apply,LinearEquiv.symm_apply_apply,rotate_dir,
      show rotateIndex (r.equiv hr)=p by rfl,p.apply_symm_apply]
  · have h := beq_iff_eq.mp (List.all_eq_true.mp (row (p.symm t)).2 b (by cases b <;> simp))
    rw [r.pair_eq hr,show rotateIndex (r.equiv hr)=p by rfl,p.apply_symm_apply] at h
    exact congrArg (Prod.map a a) h

end Levine.BookPair
