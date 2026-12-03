import Levine.RankSevenData.GlueEndpoints

/-! One or two added edges can be attached to the marked graph. A three-edge
cycle in the exterior projection also detects when a new-to-new edge shares
the far endpoint of an edge incident to an old hat. -/

namespace Levine.RankSeven.GlueRules

open Anchor Quotient GraphicMinor RankEight.Fourier SpaceCensus

abbrev Old (c : ℕ) := Option (Fin c)
abbrev Name (c : ℕ) := Old c ⊕ Bool

inductive Shape (t c : ℕ) where
  | one (i : Fin t) (a : Old c)
  | two (i j : Fin t) (a b : Old c)
  | path (i j middle : Fin t) (a : Old c)

def oldName {n c : ℕ} (hat : Fin c ↪ Fin n) (root : Fin n) : Old c → Fin n
  | none => root
  | some a => hat a

def mask {c : ℕ} : Old c → ℕ
  | none => 0
  | some a => 2^a.val

def name {n c : ℕ} (hat : Fin c ↪ Fin n) (root : Fin n) (fresh : Bool → Fin n) : Name c → Fin n :=
  Sum.elim (oldName hat root) fresh

def firstSlot {t c : ℕ} : Shape t c → Fin t
  | .one i _ | .two i _ _ _ | .path i _ _ _ => i

def secondSlot {t c : ℕ} : Shape t c → Fin t
  | .one i _ => i
  | .two _ j _ _ => j
  | .path _ _ k _ => k

def firstName {t c : ℕ} : Shape t c → Name c
  | .one _ a | .two _ _ a _ | .path _ _ _ a => .inl a

def secondNames {t c : ℕ} : Shape t c → Name c × Name c
  | .one _ a => (.inl a,.inr false)
  | .two _ _ _ b => (.inl b,.inr true)
  | .path .. => (.inr false,.inr true)

def onlyOne (L : List ℕ) (s i : ℕ) := s.testBit i && decide (2^i ∉ L)

def attached {t c : ℕ} (L : List ℕ) (s : ℕ) (boundary : GlueBoxes.Boundary) : Shape t c → Bool
  | .one i a => onlyOne L s i.val && decide (boundary (2^i.val) = mask a)
  | .two i j a b => (onlyOne L s i.val && decide (boundary (2^i.val) = mask a)) &&
      (onlyOne L s j.val && decide (boundary (2^j.val) = mask b))
  | .path i j k a => (onlyOne L s i.val && decide (boundary (2^i.val) = mask a)) &&
      (onlyOne L s j.val && !s.testBit k.val && decide (2^k.val ∉ L) &&
        decide ((2^i.val ^^^ 2^j.val ^^^ 2^k.val) ∈ L))

theorem realizes {n t c : ℕ} (hat : Fin c ↪ Fin n) (root : Fin n) (apart : ∀ j,hat j≠root)
    (p q : Fin t → Fin n) (different : ∀ j,p j≠q j)
    (L : List ℕ) (rep : ∀ u,u∈L ↔ ∃ x∈GlueParity.projected p q (GluePhysical.oldSet hat root),encode x=u)
    (g : Shape t c) :
    let O := GluePhysical.oldSet hat root
    let s := encode (GlueParity.singles p q O)
    let labels (j : Fin t) := GlueLabels.label hat (p j) ^^^ GlueLabels.label hat (q j)
    attached L s (GlueEncoding.applyBits labels) g = true →
    ∃ f : Bool → Fin n,
      GlueThreeEdges.Ends (p (firstSlot g)) (q (firstSlot g)) (name hat root f (firstName g)) (f false) ∧
      GlueThreeEdges.Ends (p (secondSlot g)) (q (secondSlot g))
        (name hat root f (secondNames g).1) (name hat root f (secondNames g).2) := by
  dsimp only
  let O := GluePhysical.oldSet hat root
  let s := encode (GlueParity.singles p q O)
  let labels (j : Fin t) := GlueLabels.label hat (p j) ^^^ GlueLabels.label hat (q j)
  have old_mem (a : Old c) : oldName hat root a ∈ O := by
    cases a <;> simp [O,oldName,GluePhysical.oldSet]
  have key (a : Old c) : GlueLabels.label hat (oldName hat root a) = mask a := by
    cases a with
    | none => exact GlueLabels.absent hat root (fun ⟨j,h⟩=>apart j h)
    | some j => exact GlueLabels.at_hat hat j
  have counts (j : Fin t) := GlueAssignments.capacity_eq p q O different L rep j
  have one (j : Fin t) (hj : onlyOne L s j.val=true) : GlueParity.oldCount p q O j = 1 := by
    obtain ⟨single,unit⟩:=Bool.and_eq_true_iff.mp hj
    rw [←counts j]
    simp [GlueAssignments.capacity,of_decide_eq_true unit,single,s]
  have read (j : Fin t) (a : Old c)
      (ok : (onlyOne L s j.val && decide (GlueEncoding.applyBits labels (2^j.val) = mask a))=true) :
      ∃ b,GlueThreeEdges.Ends (p j) (q j) (oldName hat root a) b := by
    obtain ⟨sing,word⟩:=Bool.and_eq_true_iff.mp ok
    apply GlueEndpoints.old_endpoint hat root apart p q j _ (old_mem a) (one j sing)
    have got := of_decide_eq_true word
    simpa only [GlueEndpoints.single_bit,labels, key] using got
  cases g with
  | one i a =>
    intro h
    obtain ⟨b,ends⟩ := read i a h
    exact ⟨fun _=>b,ends,ends⟩
  | two i j a b =>
    intro h
    obtain ⟨hi,hj⟩ := Bool.and_eq_true_iff.mp h
    obtain ⟨x,left⟩ := read i a hi
    obtain ⟨y,right⟩ := read j b hj
    exact ⟨fun flag=>if flag then y else x,left,right⟩
  | path i j k a =>
    intro h
    obtain ⟨hi,others⟩ := Bool.and_eq_true_iff.mp h
    obtain ⟨joins,word⟩ := Bool.and_eq_true_iff.mp others
    obtain ⟨both,noUnit⟩ := Bool.and_eq_true_iff.mp joins
    obtain ⟨single,noSingle⟩ := Bool.and_eq_true_iff.mp both
    obtain ⟨x,edge⟩ := read i a hi
    have jone := one j single
    have kzero : GlueParity.oldCount p q O k = 0 := by
      rw [←counts k]
      change (if 2^k.val ∈ L then 2 else if s.testBit k.val then 1 else 0) = 0
      simp [of_decide_eq_true noUnit,Bool.not_eq_true'.mp noSingle]
    have endpoints : p k∉O ∧ q k∉O := by
      by_cases h₁:p k∈O <;> by_cases h₂:q k∈O <;> simp_all only [GlueParity.oldCount,if_pos,if_neg,not_false_eq_true,and_self]
    have far : ∃ u∈O,∃ y,GlueThreeEdges.Ends (p j) (q j) u y := by
      by_cases h₁:p j∈O
      · exact ⟨p j,h₁,q j,Or.inl rfl⟩
      by_cases h₂:q j∈O
      · exact ⟨q j,h₂,p j,Or.inr rfl⟩
      simp [GlueParity.oldCount,h₁,h₂] at jone
    obtain ⟨u,hu,y,other⟩ := far
    have unit (v : Fin t) : encode (coordinate v)=2^v.val := by
      simpa only [←word_val] using congrArg Fin.val (Codes.word_coordinate v)
    obtain ⟨z,hz,eq⟩ := (rep _).mp (of_decide_eq_true word)
    have eq' : z = coordinate i + coordinate j + coordinate k := by
      apply_fun GlueProjected.cube t at eq
      simpa only [←unit,←encode_add,GlueProjected.decode_encode] using eq
    have joined := GlueThreeEdges.path p q O i j k (oldName hat root a) u x y (p k) (q k)
      edge other (Or.inl rfl) (different k) (old_mem a) hu endpoints.1 endpoints.2 (eq' ▸ hz)
    refine ⟨fun flag=>if flag then y else x,edge,?_⟩
    rcases joined with direct|rev
    · exact Or.inl direct.symm
    · exact Or.inr (Prod.ext (Prod.mk.inj rev).2.symm (Prod.mk.inj rev).1.symm)

end Levine.RankSeven.GlueRules
