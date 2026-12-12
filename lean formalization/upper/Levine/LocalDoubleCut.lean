import Levine.LocalDoubleTypes
import Levine.LocalStarPrice
import Levine.DoubleMarkedCharts
import Levine.PhysicalMinorReceipt
import Levine.PhysicalCutMaskCoordinates
import Levine.SmallCutArchiveCheck

/-! A table of signed hyperplane sums prices every intersection of at most
two hyperplanes. Different intersections can use different prices or carry
a forbidden graphic minor. -/
namespace Levine.LocalDoubleCut
open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks PhysicalCutMasks RankSeven
open LocalStarPrice
open GraphicMinor.Codes (xor vector)
open private covers from Levine.DoubleCutMasks
open private high_allowed from Levine.PhysicalMaskRanks
open private total_adjusted from Levine.LocalStarPrice
open private lookupCost lookup_eq from Levine.RankFiveMass
open private combine from Levine.WeightedStarCriteria
open scoped BigOperators

structure Geometry (r : ℕ) where
  normal : Cells r → ℕ
  columns : Columns r (fun s u => normal (SingleCutMasks.normalIndex s u))
  zero : normal 0 = DoubleMarkedCharts.full r
  includesZero : ∀ b : Cells r, (normal b).testBit 0=true
  third : ∀ a b x : Cells r, (normal (xor a b)).testBit x.val =
      ((normal a).testBit x.val == (normal b).testBit x.val)
  matrix : Cells r → ℤ
  entries : ∀ x, matrix x = incidence (fun t => normal t &&& DoubleMarkedCharts.full r) x

def credit (r L p : ℕ) := (7*2^(r-1)-L)*2^(p-r)

def conditions (r L : ℕ) :=
  (List.finRange 67).all fun a =>
    let d := (FourSubspaces.basis a).length
    let p := r+4-d
    let q := credit r L p
    !PhysicalMaskRanks.allowed r L p ||
      decide (d≤2 ∧ 10≤q ∧ q%2=0 ∧ 7*2^p ≤ 2*(2^(p-r)*L+q))

def priceAccepts {r : ℕ} (p q : ℕ) (a : Cells r × Cells r) (t : Price × ℕ) :=
  decide (2*fee p q t.1 + readBudget t.2 0 ≤
    readBudget t.2 a.1.val + readBudget t.2 a.2.val + readBudget t.2 (xor a.1 a.2).val)

def paid {r : ℕ} (g : Geometry r) (w : Receipt r) (p q : ℕ) (a : Cells r × Cells r) :=
  w.prices.any (priceAccepts p q a) || w.minors.any (fun v => v.accepts (DoubleCutMasks.pairMask g.normal a))

def row {r : ℕ} (g : Geometry r) (L : ℕ) (w : Receipt r) (a : FourSubspaces.Index) :=
  let p := r+4-(FourSubspaces.basis a).length
  !PhysicalMaskRanks.allowed r L p ||
    (DoubleCutMasks.pairs r (FourSubspaces.basis a)).all (paid g w p (credit r L p))

def data {r : ℕ} (g : Geometry r) (L k : ℕ) (w : Receipt r) :=
  decide (L ≤ lookupCost (Archive.basis r k) 0) &&
  w.prices.all (fun t => rawValid t.1 && (t.2 == budget (b:=2^(r+4)) g.matrix
    (fun x => LocalStarPrice.value t.1 (field (r:=r) k x)))) &&
  w.minors.all (fun v => v.static (field (r:=r) k))

theorem checked {r k L : ℕ} (g : Geometry r) (rk : Archive.rankTest r k=true)
    (fits : (2^(r+4) : ℕ)*(4096:ℤ) < SevenProduct.Packed.marker) (bound : conditions r L = true)
    (words : CensusTable.Holds MarkedCutTable.verifiedTest 0 32768)
    (w : Receipt r) (valid : data g L k w=true)
    (rows : ∀ a, row g L w a = true) : Checked (Archive.basis r k) := by
  intro n i j nonloop odd image f high
  exfalso
  simp only [data, Bool.and_eq_true, decide_eq_true_eq] at valid
  obtain ⟨⟨number, prices⟩, minors⟩ := valid
  rw [lookup_eq, ← Packed.cost_value] at number
  have lower : (L:ℤ) ≤ mass (decode (Archive.basis r k)) := by
    rw [PhysicalLeaderMass.packed_mass rk]
    exact_mod_cast number
  have rank := Archive.dim_of_rank rk
  obtain ⟨a, size, m, mem, rep⟩ := PhysicalMaskRanks.actual i j _ g.columns image rank
  let d := (FourSubspaces.basis a).length
  let p := r+4-d
  let q := credit r L p
  have dim : Module.finrank Bit (LinearMap.range (cutMap i j))=p := by
    change Module.finrank Bit (LinearMap.range (cutMap i j)) + d = r+4 at size
    dsimp only [p]
    omega
  have allowed := high_allowed i j nonloop odd image rank L lower f high
  rw [dim] at allowed
  have numeric := List.all_eq_true.mp bound a (List.mem_finRange _)
  change (!PhysicalMaskRanks.allowed r L p || decide (d≤2 ∧ 10≤q ∧ q%2=0 ∧ _)) = true at numeric
  simp only [allowed, Bool.not_true, Bool.false_or, decide_eq_true_eq] at numeric
  obtain ⟨len,qmin,qeven,arithmetic⟩ := numeric
  obtain ⟨v, belongs, eq⟩ := covers g.normal g.zero _ len m mem
  subst m
  have seen := rows a
  change (!PhysicalMaskRanks.allowed r L p || _) = true at seen
  simp only [allowed, Bool.not_true, Bool.false_or] at seen
  have h := List.all_eq_true.mp seen v belongs
  rcases Bool.or_eq_true_iff.mp h with fast|graphic
  · obtain ⟨t, ht, paid⟩ := List.any_eq_true.mp fast
    obtain ⟨ok, priceEq⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp prices t ht)
    let z := t.1
    let u (x : Cells r) := LocalStarPrice.value z (field k x)
    let ms (b : Cells r) := g.normal b &&& DoubleMarkedCharts.full r
    have each (b : Cells r) : readBudget t.2 b.val = total (ms b) u := by
      rw [beq_iff_eq.mp priceEq]
      exact budget_at ms g.matrix g.entries u 4096 (by decide) (fun x => bounded_value z ok _) fits b
    have nh := of_decide_eq_true paid
    change 2*fee p q z + readBudget t.2 (0 : Cells r).val ≤ _ at nh
    rw [each,each,each,each] at nh
    have twice := DoubleMarkedCharts.twice_total g.normal g.zero g.third v u
    change 2*total (DoubleCutMasks.pairMask g.normal v) u =
      total (ms v.1) u + total (ms v.2) u + total (ms (xor v.1 v.2)) u - total (ms 0) u at twice
    have atZero : (DoubleCutMasks.pairMask g.normal v).testBit 0=true := by
      simp only [DoubleCutMasks.pairMask, Nat.testBit_and, g.includesZero, Nat.testBit_two_pow_sub_one,
        decide_eq_true (Nat.two_pow_pos _), Bool.and_self]
    have price : 0≤total (DoubleCutMasks.pairMask g.normal v) (adjusted p q z (field (r:=r) k)) := by
      rw [total_adjusted atZero]
      change 0 ≤ total _ u - _
      linarith only [twice,nh]
    have lo := LocalStarPrice.sound rep nonloop odd image rank _ (field_read _) (field_small _)
      words p q dim qmin qeven atZero z price f high
    have hi := strict_cost i j f (FullCutCharts.high_total high)
    dsimp only at hi
    rw [image,rank,dim] at hi
    have target : 7*((2^p:ℕ):ℤ) ≤ 2*(((2^(p-r):ℕ):ℤ)*(L:ℤ)+(q:ℤ)) := by exact_mod_cast arithmetic
    exact combine (fun y : LinearMap.range (cutMap i j) => penalty (bits y.val)) _ _ _ _ _ _ _
      lo hi lower (by positivity) target
  · obtain ⟨t, member, hit⟩ := List.any_eq_true.mp graphic
    have valid := t.verified_of_accepts _ (List.all_eq_true.mp minors t member) hit
    apply t.witness.excludes i j (field (r:=r) k) _ _ valid
    · intro c hc
      let e := cuts rep image rank
      let x := e.symm ⟨c,hc⟩
      exact ⟨x.val,x.property,(field_read k x.val).trans (congrArg Subtype.val (e.apply_symm_apply ⟨c,hc⟩))⟩
    · intro x hx
      rw [field_read]
      exact (rep x).mp hx

end Levine.LocalDoubleCut
