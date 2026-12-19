import Levine.LocalDoubleMinorTable
import Levine.LocalDoubleFastSound
import Levine.ChartWalshColumns

/-! Each admissible pair of normal equations may use a different
exterior price or a different forbidden minor. The pairs include one
normal and the full space by taking the other normals to be zero.
A price needs just one packed table of hyperplane sums. -/
namespace Levine.LocalDoubleCut.Outer

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks PhysicalCutMasks RankSeven
open PhysicalCutMasks.Exterior ChartWalshPrice.Adaptive
open GraphicMinor.Codes (xor)
open private covers from Levine.DoubleCutMasks
open private high_allowed from Levine.PhysicalMaskRanks
open private lookup_eq from Levine.RankFiveMass
open private index from Levine.LocalDoubleRouting
open private same_pairs from Levine.LocalDoubleFastSound

abbrev Ticket := Certificate × ℕ

variable {r : ℕ} {g : Geometry r}

private def profit (t : Ticket) (x : Cells r) := ChartWalshPrice.profit t.1 x.val

def valid (r k : ℕ) (t : Ticket) :=
  ChartWalshPrice.shape r (fastColumn r k) t.1 &&
  (List.finRange (2^(r+4))).all (fun x => decide (|profit (r:=r) t x| ≤ 1048576)) &&
  (t.2 == budget (r:=r) (b:=2^(r+4)) Reuse.matrix (profit t))

private def pays (v : Cells r × Cells r) (t : Ticket) :=
  decide (readBudget t.2 0 ≤ readBudget t.2 v.1.val + readBudget t.2 v.2.val +
    readBudget t.2 (xor v.1 v.2).val)

private theorem validated {k : ℕ} (agree : Fast.Agrees g) (patterns : Patterns r)
    (fits : (2^(r+4) : ℕ)*(1048576 : ℤ) < SevenProduct.Packed.marker)
    (t : Ticket) (ok : valid r k t = true) (v : Cells r × Cells r) (paid : pays v t = true) :
    t.1.valid (r:=r) (DoubleCutMasks.pairMask g.normal v) (ChartPackedColumns.columns r k) = true := by
  simp only [valid, fastColumn_eq patterns, Bool.and_eq_true, beq_iff_eq] at ok
  obtain ⟨⟨shape, bounded⟩, sums⟩ := ok
  have columns : Reuse.matrix (r:=r) = g.matrix :=
    (Reuse.matrix_eq r).trans (funext agree.digits).symm
  rw [columns] at sums
  let ms (b : Cells r) := g.normal b &&& DoubleMarkedCharts.full r
  let u := profit (r:=r) t
  have each (b : Cells r) : readBudget t.2 b.val = total (ms b) u := by
    rw [sums]
    exact budget_at ms g.matrix g.entries u 1048576 (by decide)
      (fun x => of_decide_eq_true (List.all_eq_true.mp bounded x (List.mem_finRange x))) fits b
  have enough := of_decide_eq_true paid
  change readBudget t.2 (0 : Cells r).val ≤ _ at enough
  rw [each, each, each, each] at enough
  have twice := DoubleMarkedCharts.twice_total g.normal g.zero g.third v u
  let m := DoubleCutMasks.pairMask g.normal v
  change 2 * total m u =
    total (ms v.1) u + total (ms v.2) u + total (ms (xor v.1 v.2)) u - total (ms 0) u at twice
  have nonneg : 0 ≤ total m u := by linarith only [twice,enough]
  refine Bool.and_eq_true_iff.mpr ⟨shape,decide_eq_true (nonneg.trans_eq ?_)⟩
  unfold total Certificate.gain
  rw [List.sum_ofFn]
  apply Finset.sum_congr rfl
  intro x _
  cases h : m.testBit x.val <;> simp [u, profit, ChartWalshPrice.profit, Certificate.top, switch, h]

private def hit (w : Receipt r) (ts : List Ticket) (id : ℕ) (v : Cells r × Cells r) :=
  if id % 2 = 0 then (ts[id/2]?).any (pays v)
  else (w.minors[id/2]?).any (fun a => a.accepts (DoubleCutMasks.pairMask Fast.normal v))

def test (L : ℕ) (w : Receipt r) (ts : List Ticket) (t : Routing) (a : FourSubspaces.Index) :=
  let bs := FourSubspaces.basis a
  !PhysicalMaskRanks.allowed r L (r+4-bs.length) ||
    (decide (bs.length ≤ 2) && (Fast.pairs r bs).all fun v => hit w ts (index t a v) v)

set_option maxHeartbeats 1000000 in
theorem checked {k L : ℕ} (agree : Fast.Agrees g) (patterns : Patterns r)
    (rk : Archive.rankTest r k = true)
    (fits : (2^(r+4) : ℕ)*(1048576 : ℤ) < SevenProduct.Packed.marker)
    (w : Receipt r) (ts : List Ticket) (t : Routing) (localOK : Fast.data L k w = true)
    (outerOK : ts.all (valid r k) = true) (rows : ∀ a, test L w ts t a = true) :
    Checked (Archive.basis r k) := by
  intro n i j nonloop odd image f high
  exfalso
  rw [Fast.data_eq agree] at localOK
  simp only [LocalDoubleCut.data, Bool.and_eq_true, decide_eq_true_eq] at localOK
  obtain ⟨⟨number, _⟩, minors⟩ := localOK
  rw [lookup_eq, ← Packed.cost_value] at number
  have lower : (L:ℤ) ≤ mass (decode (Archive.basis r k)) := by
    rw [PhysicalLeaderMass.packed_mass rk]
    exact_mod_cast number
  have rank := Archive.dim_of_rank rk
  obtain ⟨a, size, m, mem, rep⟩ := PhysicalMaskRanks.actual i j _ g.columns image rank
  let d := (FourSubspaces.basis a).length
  have dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = r+4-d := by
    change Module.finrank Bit (LinearMap.range (cutMap i j)) + d = r+4 at size
    omega
  have allowed := high_allowed i j nonloop odd image rank L lower f high
  rw [dim] at allowed
  have seen := rows a
  simp only [test, same_pairs, show PhysicalMaskRanks.allowed r L
    (r+4-(FourSubspaces.basis a).length) = true from allowed, Bool.not_true, Bool.false_or,
    Bool.and_eq_true, decide_eq_true_eq] at seen
  obtain ⟨v, belongs, eq⟩ := covers g.normal g.zero _ seen.1 m mem
  subst m
  have h := List.all_eq_true.mp seen.2 v belongs
  let id := index t a v
  change hit w ts id v = true at h
  unfold hit at h
  split at h
  · cases eq : ts[id/2]? with
    | none => simp [eq] at h
    | some z =>
      have paid : pays v z = true := by simpa [eq] using h
      have verified := validated agree patterns fits z (List.all_eq_true.mp outerOK z
        (List.mem_of_getElem? eq)) v paid
      exact z.1.rejects rep image rank (field k) (field_read k) _
        (ChartPackedColumns.columns_read r k) verified f high
  · cases eq : w.minors[id/2]? with
    | none => simp [eq] at h
    | some z =>
      have accepted : z.accepts (DoubleCutMasks.pairMask g.normal v) = true := by
        simpa only [eq, Option.any_some, funext agree.bits] using h
      have verified := z.verified_of_accepts _ (List.all_eq_true.mp minors z
        (List.mem_of_getElem? eq)) accepted
      apply z.witness.excludes i j (field (r:=r) k) _ _ verified
      · intro c hc
        let e := cuts rep image rank
        let x := e.symm ⟨c,hc⟩
        exact ⟨x.val,x.property,(field_read k x.val).trans (congrArg Subtype.val (e.apply_symm_apply ⟨c,hc⟩))⟩
      · intro x hx
        rw [field_read]
        exact (rep x).mp hx

end Levine.LocalDoubleCut.Outer
