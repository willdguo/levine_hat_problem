import Levine.ChartWalshHybrid

/-! A cut that satisfies the basis equations satisfies all their sums.
The shortcut checks that every position used by a route also has a
singleton route. If an input lacks one, use the full list. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Sparse.Basic

open Anchor CutSpace Quotient QuotientBridge RankSeven RankEight.Fourier
open PhysicalCutMasks LocalDoubleCut.Grid SpaceCensus PhysicalChartRanks
open GraphicMinor.Codes (Code vector fromNat)
open ChartWalsh ChartWalsh.Lanes
open private zeroSet zero_read from Levine.ChartWalshPivotMinor
open private intersection_read from Levine.ChartWalshMasks
open private cell_val from Levine.LocalDoubleGrid
open private force from Levine.ChartWalshSparse
open private scan from Levine.LocalDoubleGridTest
open scoped Classical

variable {r d : ℕ}

def slots (sc : Scheme d) :=
  (sc.routes.map Route.blocks).flatten.dedup

def enough (sc : Scheme d) :=
  (slots sc).all fun j => (sc.routes.map Route.blocks).contains [j]

def normal (r : ℕ) (sc : Scheme d) (i : Code d) (j : ℕ) :=
  cell (labelAt sc.basis j) (fromNat r (i.val >>> (j*r)))

def reduced (r : ℕ) (sc : Scheme d) (i : Code d) :=
  if enough sc then intersectWords r zeroSet ((slots sc).map (normal r sc i))
  else maskAt r sc i

private theorem vanish (xs : List (Cells r)) {b : ℕ} (hb : ¬ b < 2^(r+4)) :
    (intersectWords r zeroSet xs).testBit b = false := by
  induction xs with
  | nil => simp [intersectWords,Nat.testBit_two_pow_sub_one,hb]
  | cons a xs ih => simp [intersectWords, Nat.testBit_and, ih]

private theorem read (patterns : Patterns r) (x z : Cells r) :
    (zeroSet (r:=r) z).testBit x.val = true ↔ pairing (vector x) (vector z) = 0 := by
  have h := zero_read patterns z (vector x)
  rw [← word_val, GraphicMinor.Codes.word_vector] at h
  rw [h, decide_eq_true_eq, show pairing (vector z) (vector x) = pairing (vector x) (vector z)
    from by simp [pairing, Quotient.dot, mul_comm]]

private theorem zero (r : ℕ) :
    vector (cell (fromNat 4 0) (fromNat r 0)) = 0 := by
  funext j
  simp [GraphicMinor.Codes.vector, cell_val, fromNat]

theorem reduced_eq (patterns : Patterns r) (sc : Scheme d) (i : Code d) :
    reduced r sc i = maskAt r sc i := by
  unfold reduced
  split
  · rename_i ok
    apply Nat.eq_of_testBit_eq
    intro b
    unfold maskAt
    by_cases hb : b < 2^(r+4)
    · let x : Cells r := ⟨b,hb⟩
      apply Bool.eq_iff_iff.mpr
      rw [intersection_read _ _ x,intersection_read _ _ x]
      constructor
      · intro h a ha
        obtain ⟨q,hq,rfl⟩ := List.mem_map.mp ha
        rw [read patterns]
        have sum (js : List ℕ) (all : ∀ j ∈ js, j ∈ slots sc) :
            pairing (vector x) (vector (cell (labelSum sc.basis js) (combine r i js))) = 0 := by
          induction js with
          | nil => rw [labelSum,combine,zero,map_zero]
          | cons j js ih =>
            have first := (read patterns x (normal r sc i j)).mp
              (h _ (List.mem_map.mpr ⟨j,all j List.mem_cons_self,rfl⟩))
            rw [labelSum,combine,← xor_cell, GraphicMinor.Codes.vector_xor,map_add,
              ih (fun k hk => all k (List.mem_cons_of_mem _ hk)), add_zero]
            exact first
        apply sum
        intro j hj
        exact List.mem_dedup.mpr (List.mem_flatten.mpr
          ⟨_,List.mem_map.mpr ⟨q,hq,rfl⟩,hj⟩)
      · intro h a ha
        obtain ⟨j,hj,rfl⟩ := List.mem_map.mp ha
        have m := List.contains_iff_mem.mp (List.all_eq_true.mp ok j hj)
        obtain ⟨q,hq,he⟩ := List.mem_map.mp m
        have f := h _ (List.mem_map.mpr ⟨q,hq,rfl⟩)
        rw [read patterns, he, labelSum,combine,← xor_cell, GraphicMinor.Codes.vector_xor,
          labelSum,combine,zero,add_zero] at f
        exact (read patterns x _).mpr f
    · rw [vanish _ hb,vanish _ hb]
  · rfl

def test (rot : List (Move (r+4))) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (bank : FourSubspaces.Index → Option (Entry d)) (p : FourSubspaces.Index) :=
  match bank p with
  | none => Quick.test r w guard g p
  | some e =>
    let allBits := tile 5 SevenProduct.Packed.marker d
    let cs := e.indices.filterMap (fun i => w.prices[i]?)
    e.scheme.valid r p &&
      scan (fun j => force (reduced r e.scheme (fromNat d j)) (guard (e.address j))) d 0
        (allBits ^^^ (union rot e.scheme cs &&& allBits))

theorem checked_of_tests {k : ℕ} (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (guard : ℕ → ℕ → Bool) (g : Guide)
    (hv : fastValid r k w = true) (valid : Spaces.Safe r k guard)
    {rot : List (Move (r+4))} (ok : Rotates rot)
    (bank : FourSubspaces.Index → Option (Entry d))
    (ht : ∀ p, test rot w guard g bank p = true) :
    Checked (Archive.basis r k) := by
  apply Sparse.checked_of_tests rank patterns w guard g hv valid ok bank
  intro p
  cases eq : bank p <;>
    simpa only [test, Sparse.test, eq, verify, inspect, reduced_eq patterns] using ht p

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Sparse.Basic
