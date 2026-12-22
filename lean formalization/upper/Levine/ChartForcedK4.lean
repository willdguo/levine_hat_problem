import Levine.TetrahedronScreen
import Levine.ChartWalshSpaces
import Levine.PhysicalCutMaskCoordinates
import Levine.PhysicalCutMaskBatch
import Levine.ChartFieldCached
import Levine.RankEightScoreLaw

/-! The forced-K4 filter in the sealed native census, generalized to any
quotient rank. A core is checked against the whole ambient chart once.
At a particular physical cut mask, an opposite-edge witness excludes
the doubled triangle. The three penalized averages then exclude every
orientation of a genuine tetrahedron. Nothing is assumed of the nine
other edges. -/
namespace Levine.ChartForcedK4

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalCutMasks
open GradientMask Finset
open private sum_eq from Levine.PhysicalCutMaskPrice
open private total_members from Levine.PhysicalCutMaskBatch
open private intersections all_code from Levine.RankEightScoreLaw
open scoped BigOperators

abbrev Slots := Fin 6 → Fin 15

def edges (slots : Slots) : Fin 6 → Point := numbered ∘ slots

private theorem field_bits {r : ℕ} (k : ℕ) (x : Cells r) :
    bits (RankSeven.Ambient.packed r k (GraphicMinor.Codes.vector x)) =
      cutBits (cachedField k x) := by
  rw [cachedField_eq, ← field_read]
  funext p
  cases h : cutBits (field k x) p <;> simp [bits, signBits, h]

private theorem doubled_same {n : ℕ} {i j : Point → Fin n} {L : Fin 6 → Point}
    (placed : Tetrahedron.Placed Tetrahedron.doubled (fun v => (i (L v), j (L v))))
    (c : Point → Bit) (hc : c ∈ LinearMap.range (cutMap i j)) :
    c (L 0) = c (L 5) := by
  obtain ⟨x,rfl⟩ := hc
  obtain ⟨p,hp⟩ := placed
  have h (v : Fin 6) :
      cutMap i j x (L v) =
        x (p (Tetrahedron.doubled v).1) + x (p (Tetrahedron.doubled v).2) := by
    change x (i (L v)) + x (j (L v)) = _
    rcases hp v with eq | eq
    · exact congrArg (fun e : Fin n × Fin n => x e.1 + x e.2) eq
    · exact (congrArg (fun e : Fin n × Fin n => x e.1 + x e.2) eq).trans (add_comm _ _)
  rw [h 0,h 5]
  rfl

/-- Mathematical K4 screen directly on the exact physical cut mask.
The opposite pair is 01,23 (slots 0 and 5 respectively). -/
theorem rejects_of_bounds {r k m n : ℕ} {i j : Point → Fin n}
    (rep : Represents r k m i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r)
    (distinct : ∀ v,i v≠j v) (L : Fin 6 → Point)
    (formal : ∀ t : Four, Tetrahedron.evenTriangles (fun v => member t (L v)))
    (triangles : ∀ x : Members r m, Tetrahedron.evenTriangles (fun v =>
      bits (RankSeven.Ambient.packed r k (GraphicMinor.Codes.vector x.val)) (L v)))
    (separated : ∃ x : Members r m,
      bits (RankSeven.Ambient.packed r k (GraphicMinor.Codes.vector x.val)) (L 0) ≠
      bits (RankSeven.Ambient.packed r k (GraphicMinor.Codes.vector x.val)) (L 5))
    (small : ∀ s : Fin 3,
      (∑ x : Members r m, Tetrahedron.penalizedMax L s
        (bits (RankSeven.Ambient.packed r k (GraphicMinor.Codes.vector x.val)))) ≤
        6*(Fintype.card (Members r m):ℤ))
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  classical
  intro high
  have allCuts (x : Word n) :
      Tetrahedron.evenTriangles (fun v => x (i (L v)) != x (j (L v))) := by
    let y := (physicalWord n).symm x
    let c : LinearMap.range (cutMap i j) :=
      ⟨cutMap i j y,LinearMap.mem_range_self _ y⟩
    obtain ⟨u,hu⟩ := (cuts rep image rank).surjective c
    have same : RankSeven.Ambient.packed r k (GraphicMinor.Codes.vector u.val) = cutMap i j y :=
      congrArg Subtype.val hu
    have h := triangles u
    rw [same,bits_cutMap] at h
    simpa only [y,Equiv.apply_symm_apply,active] using h
  rcases Tetrahedron.physical_shapes (fun v => (i (L v),j (L v)))
    (fun v => distinct (L v)) allCuts with genuine | doubled
  · obtain ⟨s,large⟩ := Tetrahedron.genuine_screen L formal i j genuine f high
    rw [←sum_eq rep image rank,←Nat.card_congr (cuts rep image rank),
      Nat.card_eq_fintype_card] at large
    exact (not_lt_of_ge (small s)) large
  · obtain ⟨x,diff⟩ := separated
    have eq := doubled_same doubled _ ((rep x.val).mp x.property)
    exact diff (congrArg (fun t : Bit => decide (t≠0)) eq)

/-- Integer implementation of the pointwise penalized maximum. The score
may use any slot assignment, not just the rank-eight canonical core. -/
def matched (slots : Slots) (s : Fin 3) (c : ℕ) (j : Fin 16) : Bool :=
  (List.finRange 6).all fun v =>
    (c.testBit (slots v).val == Tetrahedron.splitMask s v) &&
    ((Quotient.simplexMask j.val).testBit (slots v).val == Tetrahedron.splitMask s v)

private theorem matched_iff (slots : Slots) (s : Fin 3) (c : ℕ) (j : Fin 16) :
    matched slots s c j = true ↔
      ∀ v : Fin 6, c.testBit (slots v).val = Tetrahedron.splitMask s v ∧
        (Quotient.simplexMask j.val).testBit (slots v).val = Tetrahedron.splitMask s v := by
  simp only [matched,List.all_eq_true,Bool.and_eq_true,beq_iff_eq]
  exact ⟨fun h v => h v (List.mem_finRange v),fun h v _ => h v⟩

def term (slots : Slots) (s : Fin 3) (c : ℕ) (j : Fin 16) : ℤ :=
  (Quotient.pop15 (c &&& Quotient.simplexMask j.val) : ℤ) -
    if matched slots s c j then 2 else 0

def score (slots : Slots) (s : Fin 3) (c : ℕ) : ℤ :=
  (List.finRange 16).foldl (fun best j => max best (term slots s c j)) 0

private theorem fold_start {I : Type} (a : ℤ) (xs : List I) (f : I → ℤ) :
    a ≤ xs.foldl (fun best j=>max best (f j)) a := by
  induction xs generalizing a with
  | nil => rfl
  | cons h t ih => exact (le_max_left _ _).trans (ih _)

private theorem fold_entry {I : Type} {j : I} (a : ℤ) (xs : List I) (f : I → ℤ)
    (hj : j∈xs) : f j≤xs.foldl (fun best k=>max best (f k)) a := by
  induction xs generalizing a with
  | nil => simp at hj
  | cons h t ih =>
    rcases List.mem_cons.mp hj with rfl|mem
    · exact (le_max_right _ _).trans (fold_start _ _ _)
    · exact ih _ mem

theorem score_upper (slots : Slots) (s : Fin 3) (c : ℕ) :
    Tetrahedron.penalizedMax (edges slots) s (cutBits c) ≤ score slots s c := by
  apply sup'_le
  intro t _
  obtain ⟨j,rfl⟩ := all_code t
  have equal : Tetrahedron.penalized (edges slots) s (cutBits c) (pointOfNat j.val) =
      term slots s c j := by
    rw [Tetrahedron.penalized,term,intersections]
    simp only [edges,Function.comp_apply,cutBits,numbered.symm_apply_apply,simplex_bit,matched_iff]
  rw [equal]
  exact fold_entry 0 _ _ (List.mem_finRange j)

def triangleTest (x : Fin 6 → Bool) : Bool :=
  !(x 0 ^^ x 1 ^^ x 3) && !(x 0 ^^ x 2 ^^ x 4) &&
    !(x 1 ^^ x 2 ^^ x 5) && !(x 3 ^^ x 4 ^^ x 5)

theorem triangleTest_iff (x : Fin 6 → Bool) :
    triangleTest x = true ↔ Tetrahedron.evenTriangles x := by
  simp [triangleTest,Tetrahedron.evenTriangles,Bool.and_eq_true,Bool.not_eq_true', and_assoc]

def coreValid (r k : ℕ) (slots : Slots) : Bool :=
  (List.finRange (2^(r+4))).all fun x =>
    triangleTest (fun v => cutBits (cachedField (r:=r) k x) (edges slots v))

def separates (r k : ℕ) (slots : Slots) (m : ℕ) : Bool :=
  (List.finRange (2^(r+4))).any fun x => m.testBit x.val &&
    (cutBits (cachedField (r:=r) k x) (edges slots 0) !=
      cutBits (cachedField (r:=r) k x) (edges slots 5))

def paid (r k : ℕ) (slots : Slots) (m : ℕ) : Bool :=
  separates r k slots m &&
    (List.finRange 3).all (fun s => decide (0 ≤
      total m (fun x : Cells r => 6 - score slots s (cachedField k x))))

/-- The mask guard is independent of how the search reached the mask.
A wrong native hint cannot discard a lift. -/
theorem paid_rejects {r k m n : ℕ} {i j : Point → Fin n}
    (rep : Represents r k m i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r)
    (distinct : ∀ v,i v≠j v) (slots : Slots)
    (formal : ∀ t : Four,Tetrahedron.evenTriangles (fun v => member t (edges slots v)))
    (core : coreValid r k slots = true) (ok : paid r k slots m = true)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  classical
  obtain ⟨sep,budget⟩ := Bool.and_eq_true_iff.mp ok
  refine rejects_of_bounds rep image rank distinct (edges slots) formal ?_ ?_ ?_ f
  · intro x
    simp only [field_bits]
    exact (triangleTest_iff _).mp (List.all_eq_true.mp core x.val (List.mem_finRange _))
  · obtain ⟨x,_,h⟩ := List.any_eq_true.mp sep
    obtain ⟨mem,ne⟩ := Bool.and_eq_true_iff.mp h
    exact ⟨⟨x,mem⟩, by simpa only [field_bits, bne_iff_ne] using ne⟩
  · intro s
    have pay := of_decide_eq_true (List.all_eq_true.mp budget s (List.mem_finRange s))
    rw [total_members] at pay
    simp only [sum_sub_distrib,sum_const,card_univ,nsmul_eq_mul] at pay
    have cap := sum_le_sum (s:=univ) (fun (x : Members r m) _ => score_upper slots s (cachedField k x.val))
    simp only [field_bits]
    linarith only [cap,pay]

theorem safe {r k : ℕ} (slots : Slots)
    (formal : ∀ t : Four,Tetrahedron.evenTriangles (fun v => member t (edges slots v)))
    (core : coreValid r k slots = true) :
    ChartWalshPrice.Adaptive.Pivot.Spaces.Safe r k (fun _ m => paid r k slots m) := by
  intro n i j distinct _ image rank a m rep ok f high
  exact (paid_rejects rep image rank distinct slots formal core ok f high).elim

end Levine.ChartForcedK4
