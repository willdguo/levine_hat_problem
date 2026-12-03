import Levine.MixedDoubleCharts

/-! If the mass already excludes a dimension, there are no normals of
that dimension to test. This retains the actual dimension witness in
the mixed price and parity check. -/
namespace Levine.MixedDoubleCharts

open Anchor CutSpace FiniteGame QuotientBridge PhysicalCutMasks PhysicalChartRanks SpaceCensus
open GraphicMinor.Codes (xor)
open PhysicalParityWitness
open private geometry purchased from Levine.MixedDoubleCharts
open private covers from Levine.DoubleCutMasks

def coversAt {r : ℕ} (lower : ℕ) (normal : Cells r → ℕ) (edges : Fin 15 → ℕ)
    (allEdges : Option (Cells r)) (ws : List (Witness r)) (prices : List (Exterior.Certificate × ℕ)) :=
  (List.finRange 67).all fun a =>
    !PhysicalMaskRanks.allowed r lower (r+4-(FourSubspaces.basis a).length) ||
    (DoubleCutMasks.pairs r (FourSubspaces.basis a)).all fun q =>
      prices.any (fun p => DoubleMarkedCharts.pays p.2 q) ||
      obstructed (DoubleCutMasks.pairMask normal q) edges allEdges ws

theorem checkedAt {r k : ℕ} (normal : Cells r → ℕ)
    (columns : Columns r (fun s u => normal (SingleCutMasks.normalIndex s u)))
    (zero : normal 0 = DoubleMarkedCharts.full r) (nr : NormalReads normal)
    (third : ∀ a b x : Cells r, (normal (xor a b)).testBit x.val =
      ((normal a).testBit x.val == (normal b).testBit x.val))
    (matrix : Cells r → ℤ)
    (entries : ∀ x, matrix x = incidence (fun b => normal b &&& DoubleMarkedCharts.full r) x)
    (word : Cells r → ℕ) (fields : word = field k) (edges : Fin 15 → ℕ)
    (edgeRead : ∀ e (x : Cells r), (edges e).testBit x.val = (word x).testBit e.val)
    (allEdges : Option (Cells r)) (fullRead : ∀ x, allEdges = some x → word x = 32767)
    (ws : List (Witness r)) (parity : ∀ p ∈ ws, p.valid (PhysicalEdgeEquations.column r k) word = true)
    (prices : List (Exterior.Certificate × ℕ)) (valid : prices.all (validPrice matrix word) = true)
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r) (lower : ℕ)
    (enough : (lower : ℤ) ≤ mass (decode (Archive.basis r k)))
    (dimension : ∀ a : FourSubspaces.Index,
      PhysicalMaskRanks.allowed r lower (r+4-(FourSubspaces.basis a).length) = true →
      (FourSubspaces.basis a).length ≤ 2)
    (fits : (2^(r+4) : ℕ)*(10000 : ℤ) < SevenProduct.Packed.marker)
    (pass : coversAt lower normal edges allEdges ws prices = true) : Checked (Archive.basis r k) := by
  intro n i j distinct odd image f large
  obtain ⟨a,dim,m,hm,rep⟩ := PhysicalMaskRanks.high_mask i j distinct odd _ columns image rank lower enough f large
  obtain ⟨q,hq,eq⟩ := covers normal zero _ (dimension a dim) m hm
  subst m
  have row := List.all_eq_true.mp pass a (List.mem_finRange a)
  simp only [dim,Bool.not_true,Bool.false_or] at row
  have h := List.all_eq_true.mp row q hq
  rcases Bool.or_eq_true_iff.mp h with paid | impossible
  · obtain ⟨p,hp,yes⟩ := List.any_eq_true.mp paid
    exact (purchased normal zero third nr matrix entries word (fields ▸ field_read k) fits image rank
      q rep p (List.all_eq_true.mp valid p hp) yes f large).elim
  · exact (geometry rep distinct odd image rank word fields edges edgeRead allEdges fullRead ws parity impossible).elim

end Levine.MixedDoubleCharts
