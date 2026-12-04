import Levine.RankThreeExteriorCells
import Levine.RankThreeSingleTest

/-! An exterior price and its upper bounds at the 128 cuts are shared by
every hyperplane of one chart. A matrix product sums the price surplus on
all 128 kernels, including the full space at normal zero. Different
kernels may be covered by different prices. -/
namespace Levine.RankThreeExteriorCharts

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks RankThreeMasks
open GraphicMinor.Codes (Code)
open private dimension guard_read from Levine.RankThreeSingleTest
open private lookupCost lookup_eq from Levine.RankFiveMass

abbrev Price := Exterior.Certificate

private def surplus (p : Price) (x : Cells 3) : ℤ :=
  16 * (p.mass : ℤ) - 5 * p.top x

private def priceBounds (p : Price) (columns : Fin 15 → ℤ) : Bool :=
  decide (0 < p.mass) && decide (15 * p.mass < SevenProduct.Packed.marker) &&
    decide (p.upper < SevenProduct.Packed.wordBase ^ 128) &&
    ((p.upper &&& SevenProduct.Packed.guard 128) == 0) &&
    Exterior.check (r := 3) p.edge columns p.upper

private def valid (p : Price) (columns : Fin 15 → ℤ) : Bool :=
  priceBounds p columns &&
    (List.finRange 128).all (fun x => decide (|surplus p x| ≤ 16777215))

private def paid (p : Price) := budget (r := 3) (b := 128) matrix (surplus p)

private theorem price_rejects {k : ℕ} {b : Code 7} {n : ℕ} {i j : Point → Fin n}
    (rep : Represents 3 k (singleMask b) i j)
    (im : LinearMap.range (projected i j) = decode (Archive.basis 3 k))
    (rank : Module.finrank Bit (decode (Archive.basis 3 k)) = 3)
    (p : Price) (ok : valid p (edgeValues k) = true)
    (hit : (paid p).testBit (32*b.val+31) = true)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  obtain ⟨bounds, small⟩ := Bool.and_eq_true_iff.mp ok
  have h := nonnegative singleMask matrix matrix_read (surplus p) 16777215
    (by decide) (fun x => of_decide_eq_true (List.all_eq_true.mp small x (List.mem_finRange x)))
    (by decide) b hit
  have gain : 0 ≤ p.gain (r := 3) (singleMask b) := by
    have eq : p.gain (r := 3) (singleMask b) = total (singleMask b) (surplus p) := by
      simp only [Exterior.Certificate.gain, List.sum_ofFn, total]
      apply Finset.sum_congr rfl
      intro x _
      cases hx : (singleMask b).testBit x.val <;> simp [hx, surplus, switch]
    rw [eq]
    exact h
  exact p.rejects rep im rank (field k) (field_read k) (edgeValues k) (edgeValues_read k)
    (Bool.and_eq_true_iff.mpr ⟨bounds, decide_eq_true gain⟩) f

structure Row where
  chart : ℕ
  /-- Seven bits for the character defining each of the fifteen edge columns. -/
  keys : ℕ
  prices : List Price

private def Row.key (row : Row) (e : Fin 15) : Cells 3 :=
  ⟨(row.keys >>> (7*e.val)) % 128, Nat.mod_lt _ (by decide)⟩

private def Row.columns (row : Row) (e : Fin 15) : ℤ :=
  (SevenProduct.Packed.ones 128 : ℤ) - matrix (row.key e)

def Row.testWith (row : Row) (extra : ℕ) : Bool :=
  ((decide (26 ≤ lookupCost (Archive.basis 3 row.chart) 0) &&
    (List.finRange 15).all (fun e => row.key e == edgeKey (r := 3) (field row.chart) e)) &&
    row.prices.all (fun p => valid p row.columns)) &&
    ((((row.prices.map paid).foldr (· ||| ·) 0 ||| extra) &&& guard) == guard)

def Row.test (row : Row) := row.testWith 0

abbrev Verified := {row : Row // row.test = true}

private theorem bit_mem {t : ℕ} (ps : List Price)
    (hit : ((ps.map paid).foldr (· ||| ·) 0).testBit t = true) :
    ∃ p ∈ ps, (paid p).testBit t = true := by
  induction ps with
  | nil => simp at hit
  | cons p ps ih =>
    simp only [List.map_cons, List.foldr_cons, Nat.testBit_or, Bool.or_eq_true] at hit
    rcases hit with h | h
    · exact ⟨p, List.mem_cons_self, h⟩
    · obtain ⟨q, hq, hbit⟩ := ih h
      exact ⟨q, List.mem_cons_of_mem _ hq, hbit⟩

/-- Any unpriced slot retains the actual cut space, so an independent
graph obstruction for that slot can share the same chart certificate. -/
theorem Row.checkedWith (row : Row) (hk : row.chart < Archive.count 3) (extra : ℕ)
    (ok : row.testWith extra = true)
    (rest : ∀ {n : ℕ} (i j : Point → Fin n), (∀ v, i v ≠ j v) →
      LinearMap.range (projected i j) = decode (Archive.basis 3 row.chart) →
      ∀ b : Code 7, extra.testBit (32*b.val+31) = true →
      Represents 3 row.chart (singleMask b) i j →
      ∀ f : Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f → VisibleCensus.Listed i j) :
    Checked (Archive.basis 3 row.chart) := by
  obtain ⟨⟨⟨weight, keys⟩, prices⟩, cover⟩ := by
    simpa only [Row.testWith, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] using ok
  have pivots := Archive.dims3 row.chart (Nat.zero_le _) hk
  have rank := Archive.dim_of_rank pivots
  have heavy : (26 : ℤ) ≤ mass (decode (Archive.basis 3 row.chart)) := by
    rw [lookup_eq, ← Packed.cost_value] at weight
    rw [PhysicalLeaderMass.packed_mass pivots]
    exact_mod_cast weight
  have columns : row.columns = edgeValues row.chart := by
    funext e
    have equal := beq_iff_eq.mp (List.all_eq_true.mp keys e (List.mem_finRange e))
    change (SevenProduct.Packed.ones 128 : ℤ) - matrix (row.key e) =
      (SevenProduct.Packed.ones 128 : ℤ) - matrix (edgeKey (r := 3) (field row.chart) e)
    rw [equal]
  intro n i j distinct odd im f high
  obtain ⟨b, admissible, rep⟩ := SingleCutMasks.high i j distinct odd normalWord word_columns
    zero_word im rank 26 heavy dimension f high
  have good := guard_read b admissible
  have bit := congrArg (fun a : ℕ => a.testBit (32*b.val+31)) cover
  simp only [Nat.testBit_and, Nat.testBit_or, good, Bool.and_true, Bool.or_eq_true] at bit
  rcases bit with used | more
  · obtain ⟨p, hp, pass⟩ := bit_mem row.prices used
    have priceOK := List.all_eq_true.mp prices p hp
    rw [columns] at priceOK
    exact (price_rejects rep im rank p priceOK pass f high).elim
  · exact rest i j distinct im b more rep f high

theorem Row.checked (row : Row) (hk : row.chart < Archive.count 3)
    (ok : row.test = true) : Checked (Archive.basis 3 row.chart) :=
  row.checkedWith hk 0 ok (by intro n i j d im b h; simp at h)

end Levine.RankThreeExteriorCharts
