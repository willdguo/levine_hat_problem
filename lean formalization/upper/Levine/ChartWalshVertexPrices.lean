import Levine.ChartWalshVertexPlanes
import Levine.ChartWalshBasic

/-!
Turn a vertex inequality into a single Walsh price on every physical
cut space of a specified dimension. For a space of dimension d, the
profit at x is

  5 * (threshold * (d+1) - 2 * edgeSum - 1 - 2^d * loss(x)).

There are 2^d elements, so nonnegative total profit forces the strict
inequality that contradicts the weighted star budget. All choices of
the lifts can use the packed Walsh test together.
-/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Vertex

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven PhysicalCutMasks
open LocalDoubleCut SevenProduct ChartWalsh.Lanes
open WeightedStarBudget (loss edgeSum)
open private localLoss from Levine.LocalStarPrice
open private memberEquiv from Levine.PhysicalCutMaskPrice
open private total_members from Levine.PhysicalCutMaskBatch
open private syndrome_card from Levine.ChartWalshPrice
open scoped Classical BigOperators

set_option maxHeartbeats 1400000

variable {r k d n : ℕ} {i j : Point → Fin n}

private def base (d : ℕ) (z : Table) :=
  321 + 2*edgeSum z.weights - z.weights.threshold*(d+1)

def usable (d : ℕ) (z : Table) :=
  Spectrum.ready z.weights &&
    decide (z.weights.threshold*(d+1) ≤ 321 + 2*edgeSum z.weights ∧
      base d z + 2^d*z.weights.threshold < Packed.wordBase)

def code (r k d : ℕ) (z : Table) :=
  let n := 2^(r+4)
  base d z * Packed.ones n +
    2^d * (Spectrum.stars r k z.weights % Packed.wordBase^n)

def offer (x : ℕ) : Exterior.Certificate := ⟨100,x⟩

private theorem read_code (patterns : Patterns r) (rk : Archive.rankTest r k = true)
    (zero : cachedField (r:=r) k 0 = 0) (z : Table) (ok : usable d z = true)
    (x : Cells r) :
    (Packed.digit (code r k d z) x.val : ℤ) =
      base d z + ((2^d : ℕ) : ℤ) * (loss z.weights (field k x) : ℤ) := by
  obtain ⟨ready, ok⟩ := Bool.and_eq_true_iff.mp ok
  have lim := (of_decide_eq_true ok).2
  let M := 2^(r+4)
  let block := Spectrum.stars r k z.weights % Packed.wordBase^M
  let f := fun x : Cells r => (loss z.weights (field k x) : ℤ)
  have read (u : Cells r) : f u = (Packed.digit block u.val : ℤ) := by
    have h := Spectrum.read_stars patterns rk zero z.weights ready u
    rw [cachedField_eq] at h
    simp only [LocalStarPrice.value, one_mul, zero_sub, neg_inj] at h
    rw [show block = Spectrum.stars r k z.weights % 2^(32*M) by
      simp only [block, pow_mul]; rfl, digit_clip u.isLt]
    exact h
  have decode : Packed.vector f = (block : ℤ) := by
    rw [show f = fun u : Cells r => (Packed.digit block u.val : ℤ) from funext read]
    exact Packed.decode_vector M block (Nat.mod_lt _ (by unfold Packed.wordBase; positivity))
  let g := fun x : Cells r => (base d z : ℤ) + ((2^d : ℕ) : ℤ)*f x
  have vector : Packed.vector g = (code r k d z : ℤ) := by
    unfold g code
    rw [Packed.vector_add, Packed.constant, Packed.vector_mul, decode,
      Nat.cast_add, Nat.cast_mul, Nat.cast_mul]
  have small (u : Cells r) : 0 ≤ g u ∧ g u < Packed.wordBase := by
    have le : loss z.weights (field k u) ≤ z.weights.threshold := by
      unfold loss
      split <;> omega
    have bound := (Nat.add_le_add_left (Nat.mul_le_mul_left (2^d) le) (base d z)).trans_lt lim
    dsimp only [g, f]
    exact ⟨by positivity, by exact_mod_cast bound⟩
  have h := vector_digit g small x
  rw [vector, Int.toNat_natCast] at h
  exact h

private theorem profit_eq (patterns : Patterns r) (rk : Archive.rankTest r k = true)
    (zero : cachedField (r:=r) k 0 = 0) (z : Table) (ok : usable d z = true)
    (x : Cells r) :
    profit (offer (code r k d z)) x.val = 5 *
      ((z.weights.threshold:ℤ)*((d:ℤ)+1) - 2*(edgeSum z.weights:ℤ) - 1 -
        ((2^d : ℕ) : ℤ)*(loss z.weights (field k x) : ℤ)) := by
  have le := (of_decide_eq_true (Bool.and_eq_true_iff.mp ok).2).1
  have mass : (offer (code r k d z)).mass = 100 := by
    change (offer 0).mass = 100
    decide +kernel
  rw [profit, mass]
  change 16*(100:ℕ) - 5*(Packed.digit (code r k d z) x.val : ℤ) = _
  rw [read_code patterns rk zero z ok, base, Nat.cast_sub le]
  push_cast
  ring

section
open private sum_eq from Levine.WeightedStarCriteria

private theorem impossible (patterns : Patterns r) (rk : Archive.rankTest r k = true)
    (zero : cachedField (r:=r) k 0 = 0)
    (distinct : ∀ v, i v ≠ j v) (odd : ArchivePhysical.IsOdd i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = d)
    (z : Table) (ok : usable d z = true)
    (paid : 0 ≤ ∑ x : Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j)),
      profit (offer (code r k d z)) (Quotient.encode x.val)) : False := by
  obtain ⟨_,m,_,rep⟩ := PhysicalCutMasks.actual i j (direct r) (direct_columns r) image rank
  have scale := (of_decide_eq_true (Bool.and_eq_true_iff.mp ok).1).1
  have bound := WeightedStarBudget.bound_with_loss i j distinct odd z.weights _
    (localLoss rep image rank _ (field_read _) (field_small _) z.weights)
  dsimp only at bound
  rw [← sum_eq, scale, Nat.cast_zero, zero_mul, add_zero, dim, total_members] at bound
  let T := Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  have size : Fintype.card (Members r m) = 2^d := by
    rw [Fintype.card_congr (memberEquiv rep),
      Fintype.card_congr (RankSeven.Spectrum.charts i j image rank).toEquiv,
      Module.card_eq_pow_finrank (K:=Bit), show Fintype.card Bit = 2 by decide, dim]
  have sums := Equiv.sum_comp (memberEquiv rep) (fun x : T =>
    profit (offer (code r k d z)) (Quotient.encode x.val))
  have word (u : Members r m) : Quotient.encode ((memberEquiv rep u).val) = u.val.val := by
    change Quotient.encode (GraphicMinor.Codes.vector u.val) = u.val.val
    rw [← RankEight.Fourier.word_val, GraphicMinor.Codes.word_vector]
  rw [← sums] at paid
  simp only [word, profit_eq patterns rk zero z ok, ← Finset.mul_sum, Finset.sum_sub_distrib,
    Finset.sum_const, Finset.card_univ, size, nsmul_eq_mul] at paid
  have pos : (0:ℤ) < ((2^d:ℕ):ℤ) := by positivity
  linarith only [paid, mul_le_mul_of_nonneg_left bound pos.le, pos]

end

open PhysicalChartRanks LocalDoubleCut.Grid
open Parallel Parallel.Bundle
open private force_eq sum_eq from Levine.ChartWalshSparse
open private lookupCost lookup_eq from Levine.RankFiveMass
open private reached from Levine.ChartWalshParallelSearch

def confirm (r k d : ℕ) (tables : Array Table) (extra : List ℕ) :=
  tables.toList.all (usable d) && (tables.toList.map (code r k d) == extra)

def augment (w : Plan) (extra : List ℕ) : Plan :=
  ⟨w.lower, w.prices ++ extra.map offer⟩

variable {b : ℕ}

def test (d : ℕ) (extra : List ℕ) (rot : List (Move (r+4))) (w : Plan)
    (guard : ℕ → ℕ → Bool) (g : Guide)
    (bank : FourSubspaces.Index → Option (Sparse.Entry b)) (p : FourSubspaces.Index) :=
  match bank p with
  | none => Quick.test r w guard g p
  | some _ =>
    (r+4-(FourSubspaces.basis p).length == d) &&
    Sparse.Basic.test rot (augment w extra) guard g bank p

/-- The witnesses may vary with the syndrome image. The cut dimension
is recovered below from the cardinality of the actual image. -/
theorem checked_of_choices (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (zero : cachedField (r:=r) k 0 = 0)
    (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (hv : fastValid r k w = true) (valid : Spaces.Safe r k guard)
    {rot : List (Move (r+4))} (ok : Rotates rot)
    (ht : ∀ p, ∃ (d b : ℕ) (tables : Array Table) (extra : List ℕ)
        (bank : FourSubspaces.Index → Option (Sparse.Entry b)),
      confirm r k d tables extra = true ∧ test d extra rot w guard g bank p = true) :
    Checked (Archive.basis r k) := by
  obtain ⟨cost, shapes⟩ := Bool.and_eq_true_iff.mp (valid_of_fast patterns hv)
  have bound := of_decide_eq_true cost
  rw [lookup_eq, ← SpaceCensus.Packed.cost_value] at bound
  have lower : (w.lower : ℤ) ≤ mass (decode (Archive.basis r k)) := by
    rw [PhysicalLeaderMass.packed_mass rank]
    exact_mod_cast bound
  intro n i j distinct odd image f high
  have dim := Archive.dim_of_rank rank
  obtain ⟨p, hp, admissible⟩ := admissible_image distinct odd image dim _ lower high
  let T := Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  have full := Ambient.covers i j image dim
  obtain ⟨d,b,tables,extra,bank,extra_ok,h⟩ := ht p
  cases eq : bank p with
  | some e =>
    simp only [test, eq, Sparse.Basic.test, Sparse.Basic.reduced_eq patterns] at h
    obtain ⟨hd, all⟩ := Bool.and_eq_true_iff.mp h
    let cs := e.indices.filterMap (fun a => (augment w extra).prices[a]?)
    rcases Sparse.dichotomy ok patterns full hp e.scheme cs guard e.address all with
      ⟨c,mem,paid⟩ | ⟨a,m,repr,accepted⟩
    · obtain ⟨idx,_,entry⟩ := List.mem_filterMap.mp mem
      rcases List.mem_append.mp (List.mem_of_getElem? entry) with original | more
      · exact (rejects_of_sum image dim c _ (ChartPackedColumns.columns_read r k)
          (List.all_eq_true.mp shapes c original) paid f high).elim
      obtain ⟨usable_all, equal⟩ := Bool.and_eq_true_iff.mp extra_ok
      rw [← beq_iff_eq.mp equal, List.map_map] at more
      obtain ⟨z,member,rfl⟩ := List.mem_map.mp more
      have dimension : Module.finrank Bit (LinearMap.range (cutMap i j)) = d := by
        have card := PhysicalFourierBounds.card T full p hp
        have count : Fintype.card T =
            2^Module.finrank Bit (LinearMap.range (cutMap i j)) := by
          rw [Fintype.card_congr (RankSeven.Spectrum.charts i j image dim).toEquiv,
            Module.card_eq_pow_finrank (K:=Bit), show Fintype.card Bit = 2 by decide]
        rw [count, syndrome_card, ← pow_add] at card
        have dimensions := Nat.pow_right_injective (a:=2) (by decide) card
        rw [← beq_iff_eq.mp hd]
        omega
      exact (impossible patterns rank zero distinct odd image dim dimension z
        (List.all_eq_true.mp usable_all z member) paid).elim
    · exact valid i j distinct odd image dim a m repr accepted f high
  | none =>
    simp only [test,eq,Quick.test,admissible,Bool.not_true,Bool.false_or,Quick.walk_eq] at h
    obtain ⟨u,keep,idx,hu,hk,paid⟩ :=
      reached patterns w (.spaces guard) g T full p hp r _ _ _ (initial T) (first T full) h
    unfold leaf at paid
    split at paid
    · unfold price at paid
      cases e : w.prices[idx]? with
      | none => simp [e] at paid
      | some c =>
        simp only [e, Option.any_some, Bool.and_eq_true, decide_eq_true_eq, sum_eq,
          sumFloors_eq] at paid
        have total := PhysicalFourierBounds.nonnegative_on T full p hp
          (fun x => profit c (Quotient.encode x)) (lowerAt r c keep)
          (fun z => lowerAt_le paid.1 z.val (hk z)) paid.2
        exact (rejects_of_sum image dim c _ (ChartPackedColumns.columns_read r k)
          (List.all_eq_true.mp shapes c (List.mem_of_getElem? e)) total f high).elim
    · rw [Alternative.test, Bool.and_eq_true, force_eq] at paid
      exact valid i j distinct odd image dim _ _
        (represents_of_resolved patterns hp hu paid.1) paid.2 f high

theorem checked_of_tests (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (zero : cachedField (r:=r) k 0 = 0)
    {tables : Array Table} {extra : List ℕ} (extra_ok : confirm r k d tables extra = true)
    (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (hv : fastValid r k w = true) (valid : Spaces.Safe r k guard)
    {rot : List (Move (r+4))} (ok : Rotates rot)
    (bank : FourSubspaces.Index → Option (Sparse.Entry b))
    (ht : ∀ p, test d extra rot w guard g bank p = true) :
    Checked (Archive.basis r k) := by
  apply checked_of_choices rank patterns zero w guard g hv valid ok
  exact fun p => ⟨d,b,tables,extra,bank,extra_ok,ht p⟩

/-- Choose the price table separately on two intervals of images. -/
def splitTest (cut : ℕ) (first last : FourSubspaces.Index → Bool)
    (p : FourSubspaces.Index) : Bool :=
  if p.val < cut then first p else last p

theorem checked_of_split {a c e : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (zero : cachedField (r:=r) k 0 = 0)
    {tables : Array Table} {front back : List ℕ}
    (front_ok : confirm r k d tables front = true)
    (back_ok : confirm r k e tables back = true)
    (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (hv : fastValid r k w = true) (valid : Spaces.Safe r k guard)
    {rot : List (Move (r+4))} (ok : Rotates rot)
    (bank1 : FourSubspaces.Index → Option (Sparse.Entry a))
    (bank2 : FourSubspaces.Index → Option (Sparse.Entry b))
    (ht : ∀ p, splitTest c (test d front rot w guard g bank1)
      (test e back rot w guard g bank2) p = true) :
    Checked (Archive.basis r k) := by
  apply checked_of_choices rank patterns zero w guard g hv valid ok
  intro p
  have h := ht p
  unfold splitTest at h
  split at h
  · exact ⟨d,a,tables,front,bank1,front_ok,h⟩
  · exact ⟨e,b,tables,back,bank2,back_ok,h⟩

end Levine.ChartWalshPrice.Adaptive.Pivot.Vertex
