import Levine.PhysicalStarCircuits
import Levine.PhysicalLeafWitness

/-! A checked circuit removes every possible vertex mask containing
all its edges. Searching the surviving masks retains the full physical
cut space, including the contributions of repeated vertex stars. -/
namespace Levine.PhysicalStarCircuits
open Anchor CutSpace QuotientBridge PhysicalCutMasks PhysicalStarSections PhysicalStarPatterns
open RankSeven.Ambient (packed)
open GraphicMinor.Codes (Code vector)
open SpaceCensus
open private stars_actual from Levine.PhysicalCutMaskStars

def allPresent (r : ℕ) (column : Fin 15 → ℕ) (l : List (Fin 15)) :=
  (l.map column).foldr (· &&& ·) (2^(2^(r+4))-1)

def forbidden (r : ℕ) (column : Fin 15 → ℕ) (tests : List Relation) :=
  (tests.map fun w => allPresent r column (w.first::w.rest)).foldr (· ||| ·) 0

private theorem allPresent_bit {r : ℕ} (column : Fin 15 → ℕ) (es : List (Fin 15)) (x : Code (r+4)) :
    (allPresent r column es).testBit x.val = es.all (fun e => (column e).testBit x.val) := by
  induction es with
  | nil => simp only [allPresent,List.map_nil,List.foldr_nil,Nat.testBit_two_pow_sub_one,decide_eq_true x.isLt,List.all_nil]
  | cons a es ih =>
    simpa only [allPresent,List.map_cons,List.foldr_cons,Nat.testBit_and,List.all_cons] using
      (congrArg (fun b : Bool => (column a).testBit x.val && b) ih)

private theorem forbidden_has {r : ℕ} (column : Fin 15 → ℕ) (tests : List Relation) (x : Code (r+4)) :
    (forbidden r column tests).testBit x.val=true →
    ∃ w∈tests,(w.first::w.rest).all (fun e => (column e).testBit x.val)=true := by
  induction tests with
  | nil => simp [forbidden]
  | cons w tests ih =>
    intro hit
    change ((allPresent r column (w.first::w.rest)) ||| forbidden r column tests).testBit x.val=true at hit
    rw [Nat.testBit_or,Bool.or_eq_true] at hit
    rcases hit with yes|next
    · exact ⟨w,List.mem_cons_self,(allPresent_bit column _ x).symm ▸ yes⟩
    · obtain ⟨p,member,found⟩ := ih next
      exact ⟨p,List.mem_cons_of_mem _ member,found⟩

def allowedBits (r m forbidden : ℕ) := m &&& ((2^(2^(r+4))-1) ^^^ forbidden)

theorem constrained {r k m n : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (small : m<2^(2^(r+4))) (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r)
    (field : Code (r+4) → ℕ) (fieldRead : ∀ x,GradientMask.signBits (field x)=packed r k (vector x))
    (column : Fin 15 → ℕ) (read : ∀ e (x : Code (r+4)),(column e).testBit x.val=decide (packed r k (vector x) (numbered e)≠0))
    (tests : List Relation) (verified : tests.all (fun w => w.valid m column)=true) (t : ℕ) (mem : t∈starWords m field)
    (admissible : Admissible (LinearMap.range (cutMap i j)) (LowStarChart.star t)) :
    t∈starWords (allowedBits r m (forbidden r column tests)) field := by
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp mem
  have active := (List.mem_filter.mp hx).2
  have rows (e : Fin 15) : (column e).testBit x.val=(field x).testBit e.val := by
    rw [read,←fieldRead]
    cases eq : (field x).testBit e.val <;> simp [GradientMask.signBits,GradientMask.cutBits,numbered.symm_apply_apply,eq]
  have clear : (forbidden r column tests).testBit x.val=false := by
    cases h : (forbidden r column tests).testBit x.val
    · rfl
    · obtain ⟨w,member,hit⟩ := forbidden_has column tests x h
      have inside : w.inside (field x)=true := by simpa only [Relation.inside,List.all_cons,rows] using hit
      exact (excludes rep small image rank column read w (List.all_eq_true.mp verified w member) _ inside admissible).elim
  apply List.mem_map.mpr
  refine ⟨x,List.mem_filter.mpr ⟨List.mem_finRange _,?_⟩,rfl⟩
  simp only [allowedBits,Nat.testBit_and,Nat.testBit_xor,Nat.testBit_two_pow_sub_one,decide_eq_true x.isLt,clear,active]
  rfl

/-- The accepted physical leaf retains the complete star list and its span. -/
theorem search {r k m n : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (small : m<2^(2^(r+4))) (distinct : ∀ v,i v≠j v)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r)
    (field : Code (r+4) → ℕ) (fieldRead : ∀ x,GradientMask.signBits (field x)=packed r k (vector x))
    (size : ∀ x,field x<2^15) (column : Fin 15 → ℕ)
    (read : ∀ e (x : Code (r+4)),(column e).testBit x.val=decide (packed r k (vector x) (numbered e)≠0))
    (tests : List Relation) (verified : tests.all (fun w => w.valid m column)=true) (family : ℕ → List ℕ)
    (cover : ∀ t∈starWords (allowedBits r m (forbidden r column tests)) field,∀ e<15,
      t.testBit e=true → t &&& (2^e-1)=0 → t∈family e)
    (accept : List ℕ → Bool) (pass : LowStarSearch.visit family accept 30 0 0 15 0 []=true) :
    ∃ s,accept s=true ∧ Nonempty (LowStarChart.Pattern i j s) ∧ LinearMap.range (cutMap i j)=spanOf s := by
  apply reconstructed i j distinct (starWords m field) _ (stars_actual rep image rank field fieldRead) family _ accept pass
  · intro t ht
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp ht
    exact size x
  · intro t ht h
    exact cover t (constrained rep small image rank field fieldRead column read tests verified t ht h)

end Levine.PhysicalStarCircuits
