import Levine.PhysicalMinorReceipt
import Levine.PhysicalCutMaskPrice
import Levine.ChartEdgeColumns

/-! A set of pivot edges determines every represented cut when its edge
columns cover the membership mask except for the origin. This replaces
a separate implication at every cut by one integer comparison. -/
namespace Levine.PhysicalMinorReceipt.Witness

open Anchor CutSpace QuotientBridge SpaceCensus PhysicalCutMasks
open private normal_reads from Levine.ChartEdgeColumns

def touches (columns : Fin 15 → ℕ) : List (Fin 15) → ℕ
  | [] => 1
  | e::es => columns e ||| touches columns es

private theorem covered_bit (columns : Fin 15 → ℕ) (es : List (Fin 15)) (i : ℕ)
    (hit : (touches columns es).testBit i = true)
    (miss : ∀ e ∈ es, (columns e).testBit i = false) : i = 0 := by
  induction es with
  | nil =>
    change (2^0 : ℕ).testBit i = true at hit
    rw [Nat.testBit_two_pow, decide_eq_true_eq] at hit
    omega
  | cons e es ih =>
    rw [touches, Nat.testBit_or, miss e (by simp), Bool.false_or] at hit
    exact ih hit (fun a ha => miss a (List.mem_cons_of_mem _ ha))

def packedTest {r : ℕ} (w : Witness r) (fields : Cells r → ℕ)
    (columns : Fin 15 → ℕ) (m : ℕ) :=
  decide (∀ t, m.testBit (w.rows t).val = true) &&
  decide (∀ t a, (fields (w.rows t)).testBit (w.piv a).val = decide (w.selected t=a)) &&
  ((m &&& touches columns (List.ofFn w.piv)) == m) && (fields 0 == 0) &&
  GraphicMinor.Forbidden.roster.all fun M =>
    (List.finRange 15).any fun v => !M.testBit (w.column fields v).val

theorem verified_of_packedTest {r : ℕ} (w : Witness r) (fields : Cells r → ℕ)
    (columns : Fin 15 → ℕ)
    (read : ∀ e (x : Cells r), (columns e).testBit x.val = (fields x).testBit e.val)
    (m : ℕ) (ok : w.packedTest fields columns m = true) : w.verified fields m = true := by
  simp only [packedTest, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at ok
  obtain ⟨⟨⟨⟨active, sys⟩, all⟩, zero⟩, conflict⟩ := ok
  simp only [verified, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨⟨⟨active, sys⟩, ?_⟩, conflict⟩
  intro x hx misses
  have hit := congrArg (fun m : ℕ => m.testBit x.val) all
  simp only [Nat.testBit_and, hx, Bool.true_and] at hit
  have eq : x = 0 := Fin.ext (covered_bit columns _ _ hit (by
    intro e he
    obtain ⟨a,rfl⟩ := List.mem_ofFn.mp he
    rw [read]
    exact misses a))
  rw [eq, zero]

def chartColumns (r k : ℕ) : Fin 15 → ℕ :=
  edgeColumn (ChartPackedColumns.normal r) (field (r:=r) k)

theorem chartColumns_read (r k : ℕ) (e : Fin 15) (x : Cells r) :
    (chartColumns r k e).testBit x.val = (field k x).testBit e.val := by
  rw [chartColumns, edgeColumn_read _ (normal_reads r) (field k) (field_read k), ← field_read k x]
  cases h : (field (r:=r) k x).testBit e.val <;>
    simp [GradientMask.signBits, GradientMask.cutBits, h]

theorem impossible {r k m n : ℕ} {i j : Point → Fin n}
    (rep : Represents r k m i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (w : Witness r) (ok : w.packedTest (field k) (chartColumns r k) m = true) : False := by
  apply w.excludes i j (field (r:=r) k) _ _
    (w.verified_of_packedTest _ _ (chartColumns_read r k) m ok)
  · intro c hc
    let e := cuts rep image rank
    let x := e.symm ⟨c,hc⟩
    exact ⟨x.val,x.property,(field_read k x.val).trans (congrArg Subtype.val (e.apply_symm_apply ⟨c,hc⟩))⟩
  · intro x hx
    rw [field_read]
    exact (rep x).mp hx

end Levine.PhysicalMinorReceipt.Witness
