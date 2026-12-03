import Levine.PhysicalParityWitness
import Levine.HyperplaneExteriorPrices
import Levine.DoubleMarkedCharts
import Levine.RankThreeLayoutEligibility
import Levine.PhysicalCutMaskStars

/-! Every cut space of codimension at most two has a pair of normals.
Each pair can be priced or excluded by an endpoint, a bipartite coloring,
or a parity witness. The same numerical test applies to every realization
of the quotient chart. -/
namespace Levine.MixedDoubleCharts

open Anchor CutSpace FiniteGame QuotientBridge PhysicalCutMasks PhysicalChartRanks
open SpaceCensus PhysicalParityWitness
open GraphicMinor.Codes (xor vector)
open RankSeven.Ambient (packed)
open private gain_total of_gain from Levine.HyperplaneExteriorPrices
open private stars_actual from Levine.PhysicalCutMaskStars
open scoped BigOperators

def validPrice {r : ℕ} (matrix : Cells r → ℤ) (word : Cells r → ℕ) (p : Exterior.Certificate × ℕ) :=
  p.1.valid (r:=r) 0 (packedEdgeColumn matrix word) &&
  (List.finRange (2^(r+4))).all (fun x => decide (|Exterior.margin (r:=r) p.1 x| ≤ 10000)) &&
  (p.2 == budget (b:=2^(r+4)) matrix (Exterior.margin (r:=r) p.1))

def obstructed {r : ℕ} (m : ℕ) (edges : Fin 15 → ℕ) (allEdges : Option (Cells r))
    (ws : List (Witness r)) :=
  (List.finRange 15).any (fun e => (m &&& edges e) == 0) ||
  allEdges.any (fun x => m.testBit x.val) || ws.any (fun p => p.present m)

def covers {r : ℕ} (normal : Cells r → ℕ) (edges : Fin 15 → ℕ) (allEdges : Option (Cells r))
    (ws : List (Witness r)) (prices : List (Exterior.Certificate × ℕ)) :=
  (List.finRange 67).all fun a => (DoubleCutMasks.pairs r (FourSubspaces.basis a)).all
    fun q => prices.any (fun p => DoubleMarkedCharts.pays p.2 q) ||
      obstructed (DoubleCutMasks.pairMask normal q) edges allEdges ws

private theorem geometry {r k m n : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (distinct : ∀ v, i v ≠ j v) (odd : ArchivePhysical.IsOdd i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (word : Cells r → ℕ) (fields : word = field k) (edges : Fin 15 → ℕ)
    (edgeRead : ∀ e (x : Cells r), (edges e).testBit x.val = (word x).testBit e.val)
    (allEdges : Option (Cells r)) (fullRead : ∀ x, allEdges = some x → word x = 32767)
    (ws : List (Witness r))
    (parity : ∀ p ∈ ws, p.valid (PhysicalEdgeEquations.column r k) word = true)
    (hit : obstructed m edges allEdges ws = true) : False := by
  subst word
  simp only [obstructed, Bool.or_eq_true] at hit
  rcases hit with (missing | bi) | forbidden
  · obtain ⟨e,_,empty⟩ := List.any_eq_true.mp missing
    obtain ⟨t,ht,reads⟩ := stars_actual rep image rank (field k) (field_read k) (i (numbered e))
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ht
    have hx := (List.mem_filter.mp hx).2
    have active : (field k x).testBit e.val = true := by
      simpa [distinct (numbered e)] using reads e
    have h := congrArg (fun t : ℕ => t.testBit x.val) (beq_iff_eq.mp empty)
    change (m &&& edges e).testBit x.val = (0 : ℕ).testBit x.val at h
    simp only [Nat.testBit_and, hx, edgeRead, active, Bool.and_true, Nat.zero_testBit] at h
    contradiction
  · obtain ⟨x,hx,inside⟩ := (Option.any_eq_true _ _).mp bi
    exact RankThreePhysical.no_full rep odd x inside
      ((field_read _ _).symm.trans (congrArg GradientMask.signBits (fullRead x hx)))
  · obtain ⟨p,hp,inside⟩ := List.any_eq_true.mp forbidden
    exact p.rejects i j rep image (parity p hp) inside

private theorem purchased {r k n : ℕ} {i j : Point → Fin n}
    (normal : Cells r → ℕ) (zero : normal 0 = DoubleMarkedCharts.full r)
    (third : ∀ a b x : Cells r, (normal (xor a b)).testBit x.val =
      ((normal a).testBit x.val == (normal b).testBit x.val)) (nr : NormalReads normal)
    (matrix : Cells r → ℤ)
    (entries : ∀ x, matrix x = incidence (fun b => normal b &&& DoubleMarkedCharts.full r) x)
    (word : Cells r → ℕ) (read : ∀ x, GradientMask.signBits (word x) = packed r k (vector x))
    (fits : (2^(r+4) : ℕ)*(10000 : ℤ) < SevenProduct.Packed.marker)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (q : Cells r × Cells r) (rep : Represents r k (DoubleCutMasks.pairMask normal q) i j)
    (p : Exterior.Certificate × ℕ) (ok : validPrice matrix word p = true)
    (paid : DoubleMarkedCharts.pays p.2 q = true)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j f := by
  simp only [validPrice, Bool.and_eq_true, beq_iff_eq] at ok
  obtain ⟨⟨base,lim⟩,table⟩ := ok
  let ms (a : Cells r) := normal a &&& DoubleMarkedCharts.full r
  let u := Exterior.margin (r:=r) p.1
  have atWord (b : Cells r) : readBudget p.2 b.val = total (ms b) u := by
    rw [table]
    exact budget_at ms matrix entries u 10000 (by decide)
      (fun x => of_decide_eq_true (List.all_eq_true.mp lim x (List.mem_finRange x))) fits b
  have ineq := of_decide_eq_true paid
  change readBudget p.2 (0 : Cells r).val ≤ _ at ineq
  rw [atWord, atWord, atWord, atWord] at ineq
  have top (x : Cells r) : (DoubleMarkedCharts.full r).testBit x.val = true := by
    simp [DoubleMarkedCharts.full, Nat.testBit_two_pow_sub_one, x.isLt]
  have plain (a x : Cells r) : (ms a).testBit x.val = (normal a).testBit x.val := by
    simp only [ms, Nat.testBit_and, top, Bool.and_true]
  have twice := TwoCutTotals.intersection (ms q.1) (ms q.2) (ms (xor q.1 q.2)) (ms 0) u
    (fun x => by simpa only [plain] using third q.1 q.2 x) (fun x => by rw [plain,zero,top])
  have eq : DoubleCutMasks.pairMask normal q = ms q.1 &&& ms q.2 := by
    change normal q.1 &&& (normal q.2 &&& DoubleMarkedCharts.full r) =
      (normal q.1 &&& DoubleMarkedCharts.full r) &&& (normal q.2 &&& DoubleMarkedCharts.full r)
    apply Nat.eq_of_testBit_eq
    intro t
    simp only [Nat.testBit_and]
    cases (DoubleMarkedCharts.full r).testBit t <;> simp
  have gain : 0 ≤ total (DoubleCutMasks.pairMask normal q) u := by
    rw [eq]
    linarith only [ineq,twice]
  exact p.1.rejects rep image rank word read (packedEdgeColumn matrix word)
    (packedEdgeColumn_read normal nr matrix entries word read)
    (of_gain base (by rw [gain_total]; exact gain)) f

theorem checked {r k : ℕ} (normal : Cells r → ℕ)
    (columns : Columns r (fun s u => normal (SingleCutMasks.normalIndex s u)))
    (zero : normal 0 = DoubleMarkedCharts.full r) (nr : NormalReads normal)
    (third : ∀ a b x : Cells r, (normal (xor a b)).testBit x.val =
      ((normal a).testBit x.val == (normal b).testBit x.val))
    (matrix : Cells r → ℤ)
    (entries : ∀ x, matrix x = incidence (fun b => normal b &&& DoubleMarkedCharts.full r) x)
    (word : Cells r → ℕ) (fields : word = field k) (edges : Fin 15 → ℕ)
    (edgeRead : ∀ e (x : Cells r), (edges e).testBit x.val = (word x).testBit e.val)
    (allEdges : Option (Cells r)) (fullRead : ∀ x, allEdges = some x → word x = 32767)
    (ws : List (Witness r))
    (parity : ∀ p ∈ ws, p.valid (PhysicalEdgeEquations.column r k) word = true)
    (prices : List (Exterior.Certificate × ℕ)) (valid : prices.all (validPrice matrix word) = true)
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r) (lower : ℕ)
    (enough : (lower : ℤ) ≤ mass (decode (Archive.basis r k)))
    (dimension : ∀ a : FourSubspaces.Index,
      PhysicalMaskRanks.allowed r lower (r+4-(FourSubspaces.basis a).length) = true →
      (FourSubspaces.basis a).length ≤ 2)
    (fits : (2^(r+4) : ℕ)*(10000 : ℤ) < SevenProduct.Packed.marker)
    (pass : covers normal edges allEdges ws prices = true) : Checked (Archive.basis r k) := by
  intro n i j distinct odd image f large
  obtain ⟨a,q,hq,rep⟩ := DoubleCutMasks.high i j distinct odd normal columns zero image rank lower enough dimension f large
  have h := List.all_eq_true.mp (List.all_eq_true.mp pass a (List.mem_finRange a)) q hq
  simp only [Bool.or_eq_true] at h
  rcases h with paid | impossible
  · obtain ⟨p,hp,yes⟩ := List.any_eq_true.mp paid
    exact (purchased normal zero third nr matrix entries word (fields ▸ field_read k)
      fits image rank q rep p (List.all_eq_true.mp valid p hp) yes f large).elim
  · exact (geometry rep distinct odd image rank word fields edges edgeRead allEdges fullRead ws parity impossible).elim

end Levine.MixedDoubleCharts
