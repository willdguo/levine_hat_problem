import Levine.Quotient.CensusCode

/-! A decreasing path of verified basis changes proves coverage without
checking an entire orbit independently at every candidate. Boundary nodes
carry an ordinary orbit witness or fail a necessary test. -/

namespace Levine.SpaceCensus

open Anchor Quotient QuotientBridge QuotientRankOne QuotientSymmetry Finset
open scoped BigOperators Classical

def seed (r : Fin 12) : Code :=
  ⟨representative r,(by decide : ∀ r : Fin 12, representative r < 2048) r⟩

def seedBases : List Basis := (List.finRange 12).map fun r => [seed r]

theorem mem_line (s : Code) (q : Q) : q∈decode [s] ↔ q=0 ∨ q=vector s := by
  simp [decode,mem_extend,Submodule.mem_bot]

theorem seed_rank (r : Fin 12) : Module.finrank Bit (decode [seed r]) = 1 := by
  have hn : vector (seed r) ≠ 0 := by
    rw [← vector_zero]
    exact wordEquiv.injective.ne ((by decide : ∀ r : Fin 12, seed r≠0) r)
  rw [decode,decode,rank_extend _ _ (by simpa using hn)]
  simp

theorem seed_cover : Covers 1 (seedBases.map decode) := by
  intro W hr ha
  have hm : 2*(∑ q : W, leader q.val) < 7*(Fintype.card W : ℤ) := by
    simpa only [Admissible,mass,Nat.card_eq_fintype_card] using ha
  obtain ⟨s,hs,E,hE⟩ := cover_space W hr hm
  have he : QuotientOrbitData.representatives = List.ofFn representative := by decide
  rw [he] at hs
  obtain ⟨r,rfl⟩ := List.mem_ofFn.mp hs
  refine ⟨decode [seed r],List.mem_map.mpr ⟨_,List.mem_map.mpr ⟨r,List.mem_finRange _,rfl⟩,rfl⟩,E,?_⟩
  ext q
  rw [hE]
  constructor
  · rintro ⟨v,hv,rfl⟩
    rcases (mem_line _ _).mp hv with rfl | rfl
    · exact Or.inl (map_zero _)
    · exact Or.inr rfl
  · rintro (rfl | rfl)
    · exact Submodule.zero_mem _
    · exact ⟨vector (seed r),(mem_line _ _).mpr (Or.inr rfl),rfl⟩

theorem expanded_rank_two : Covers 2 ((nextAll seedBases).map decode) :=
  layer_sound seed_cover (nextAll_step _)

theorem move_inverse (e : BasisChange) (U : Space) : move e.symm (move e U) = U := by
  ext q
  constructor
  · rintro ⟨y,⟨x,hx,rfl⟩,rfl⟩
    simpa only [action_inverse] using hx
  · intro h
    exact ⟨action e q,⟨q,h,rfl⟩,action_inverse _ _⟩

theorem orbit_symm {U V : Space} (h : Orbit U V) : Orbit V U := by
  obtain ⟨e,rfl⟩ := h
  exact ⟨e.symm,move_inverse e U⟩

theorem rank_move (e : BasisChange) (U : Space) :
    Module.finrank Bit (move e U) = Module.finrank Bit U :=
  (Submodule.equivMapOfInjective (action e) (actionEquiv e).injective U).finrank_eq.symm

def CoveredAt (d : ℕ) (targets : List Basis) (W : Space) : Prop :=
  Module.finrank Bit W=d → Admissible W → ∃ V∈targets.map decode, Orbit V W

theorem covered_orbit {d : ℕ} {targets : List Basis} {U W : Space}
    (c : CoveredAt d targets U) (h : Orbit U W) : CoveredAt d targets W := by
  obtain ⟨e,rfl⟩ := h
  intro hr hm
  obtain ⟨V,hv,ho⟩ := c ((rank_move e U).symm.trans hr) ((admissible_move e U).mp hm)
  exact ⟨V,hv,orbit_trans ho ⟨e,rfl⟩⟩

theorem forest_sound {S : Type*} (d : ℕ) (targets : List Basis) (node : S → Space)
    (height : S → ℕ) (parent : S → S)
    (steps : ∀ s, CoveredAt d targets (node s) ∨
      (height (parent s) < height s ∧ Orbit (node (parent s)) (node s)))
    (s : S) : CoveredAt d targets (node s) := by
  rcases steps s with hs | ⟨hl,ho⟩
  · exact hs
  · exact covered_orbit (forest_sound d targets node height parent steps (parent s)) ho
termination_by height s

theorem move_decode (gs : List Generator) (b : Basis) :
    move (basisWord gs) (decode b) = decode (b.map (symWord gs)) := by
  induction b with
  | nil => simp [decode,move]
  | cons g b ih => simp only [List.map_cons,decode,move_extend,ih,vector_word]

theorem extend_inside (U : Space) (q : Q) (hq : q∈U) : extend U q = U := by
  apply sup_eq_left.mpr
  exact Submodule.span_le.mpr (by simpa using hq)

theorem xor_rebase (s w : Code) : decode [wordXor w s,s] = decode [w,s] := by
  let U := decode [s]
  have hs : vector s∈U := (mem_line _ _).mpr (Or.inr rfl)
  have le (a b : Code) (h : vector a=vector b+vector s) : extend U (vector a) ≤ extend U (vector b) := by
    apply sup_le (le_sup_left : U≤extend U (vector b))
    apply Submodule.span_le.mpr
    apply Set.singleton_subset_iff.mpr
    rw [h]
    exact Submodule.add_mem _ ((mem_extend U _ _).mpr (Or.inr ⟨0,U.zero_mem,(zero_add _).symm⟩))
      ((le_sup_left : U≤extend U (vector b)) hs)
  apply le_antisymm (le _ _ (vector_xor _ _))
  apply le
  rw [vector_xor,add_assoc]
  have hh : vector s + vector s=0 := by
    funext j
    exact (by decide : ∀ b : Bit, b+b=0) _
  rw [hh,add_zero]

theorem symWord_xor (s : List Generator) (x y : Code) :
    symWord s (wordXor x y) = wordXor (symWord s x) (symWord s y) := by
  apply wordEquiv.injective
  change vector _ = vector _
  simp only [vector_word,vector_xor,map_add]

def lowNibble (w : Code) : Fin 16 := ⟨w.val%16,Nat.mod_lt _ (by decide)⟩
def middleNibble (w : Code) : Fin 16 := ⟨w.val/16%16,Nat.mod_lt _ (by decide)⟩
def highNibble (w : Code) : Fin 8 := ⟨w.val/256,by have h:=w.isLt; omega⟩

def lowWord (j : Fin 16) : Code := ⟨j.val,j.isLt.trans_le (by decide)⟩
def middleWord (j : Fin 16) : Code := ⟨j.val*16,by have h:=j.isLt; omega⟩
def highWord (j : Fin 8) : Code := ⟨j.val*256,by have h:=j.isLt; omega⟩

set_option maxRecDepth 8192 in
private theorem split_word : ∀ w : Code, wordXor (wordXor (lowWord (lowNibble w))
    (middleWord (middleNibble w))) (highWord (highNibble w)) = w := by decide

structure FastAction where
  moves : List Generator
  low : Fin 16 → Code
  middle : Fin 16 → Code
  high : Fin 8 → Code
  low_checked : ∀ i, low i=symWord moves (lowWord i)
  middle_checked : ∀ i, middle i=symWord moves (middleWord i)
  high_checked : ∀ i, high i=symWord moves (highWord i)

def FastAction.apply (A : FastAction) (w : Code) : Code :=
  wordXor (wordXor (A.low (lowNibble w)) (A.middle (middleNibble w))) (A.high (highNibble w))

theorem FastAction.apply_eq (A : FastAction) (w : Code) : A.apply w = symWord A.moves w := by
  simp only [FastAction.apply,A.low_checked,A.middle_checked,A.high_checked,← symWord_xor,split_word]

structure Fixes (s : Code) extends FastAction where
  fixed : symWord moves s=s

def identityFix (s : Code) : Fixes s where
  moves := []
  low := lowWord
  middle := middleWord
  high := highWord
  low_checked _ := rfl
  middle_checked _ := rfl
  high_checked _ := rfl
  fixed := rfl

theorem fix_rebase (s w : Code) (A : Fixes s) :
    Orbit (decode [A.apply w,s]) (decode [w,s]) := by
  apply orbit_symm
  refine ⟨basisWord A.moves,?_⟩
  simp only [move_decode,List.map_cons,List.map_nil,A.fixed,A.apply_eq]

end Levine.SpaceCensus
