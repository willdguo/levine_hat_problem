import Levine.RankSixSigned.EndpointTest
import Levine.LowSignedWeights
import Levine.GraphSpanKernelRoots

/-! A row records upper bounds for the two choices of sign at each of
the four remaining edges. The same sixteen widths check all eight
entries. We extend a table on chart addresses to a function on cuts by
injectivity, so no inverse needs to be computed in the certificate. -/
namespace Levine.RankSixSigned

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalCutMasks
open GradientMask GradientMixture RankSeven.Ambient
open FixedSpaces.Bridge (options)
open GraphCutSpan.Kernel (Segment)
open LowSigned (Price)

set_option maxHeartbeats 1500000
set_option maxRecDepth 65536

structure Ledger where
  price : Price
  row : Array ℕ

def Ledger.get (t : Ledger) (x : ℕ) (u : Fin 15) (b : Bool) :=
  (t.row[x]! >>> (8 * (u.val + b.toNat))) % 256

def Ledger.cap (t : Ledger) (u : Fin 15) : WeightsAt :=
  fun x b => (t.get x u (decide (b ≠ 0)) : ℤ)

def pageWord (z : Fin 64) (c : ℕ) :=
  if c.testBit 1 then 0 else LowSigned.orientation (key64 z).val

def Ledger.priced (t : Ledger) (z : Fin 64) (x : ℕ) :=
  let c := cachedField (r:=6) 251 (Fin.ofNat 1024 x)
  let o := pageWord z c
  (options free 0).all fun y =>
    let width := t.price.width c (o ^^^ y)
    free.all fun u => decide (width ≤ t.get x u (y.testBit u.val))

def Ledger.test (t : Ledger) (m : ℕ) (u : Fin 15) :=
  forcesTest m (t.cap u) u t.price.mass

structure Ledger.Checked (t : Ledger) (z : Fin 64) : Prop where
  valid : t.price.valid = true
  pos : 0 < LowSigned.field t.price.weights 0
  covers : Segment (t.priced z) 0 1024

variable {n m : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

private theorem extend_cap (p : WeightsAt)
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6) :
    ∃ g : ColourCap, agree p g := by
  let read (x : Cells 6) := signBits (field 251 x)
  have inj : Function.Injective read := by
    intro x y h
    apply GraphicMinor.Codes.vector_injective
    apply packed_injective rank
    rw [←field_read,←field_read]
    exact h
  refine ⟨fun c => p (Function.invFun read c).val, ?_⟩
  intro x b
  change p x.val b = p (Function.invFun read (read x)).val b
  rw [Function.leftInverse_invFun inj x]

private theorem page_eq (row : Bit → Fin 64) (right : row 1 = 0) (c : ℕ) :
    LowSigned.orientation (key64 (row (signBits c hub))).val = pageWord (row 0) c := by
  have eq : signBits c hub = if c.testBit 1 then 1 else 0 := by
    simp only [signBits,cutBits,hub,numbered.symm_apply_apply] <;> rfl
  rw [eq,pageWord]
  cases h : c.testBit 1
  · rfl
  · simp only [if_true,right]
    decide

private theorem price_bound {t : Ledger} {z : Fin 64} (ok : t.Checked z)
    {u : Fin 15} (hu : u ∈ free) (x : Cells 6) (y : ℕ) (hy : y ∈ options free 0) :
    spreadBound (LowSigned.field t.price.weights) (field 251 x)
      (pageWord z (field 251 x) ^^^ y) ≤ t.cap u x.val (signBits y (numbered u)) := by
  have row := ok.covers x.val (Nat.zero_le _) x.isLt
  have fixed : Fin.ofNat 1024 x.val = x := Fin.ext (Nat.mod_eq_of_lt x.isLt)
  unfold Ledger.priced at row
  rw [fixed,cachedField_eq] at row
  have numeric := of_decide_eq_true
    (List.all_eq_true.mp (List.all_eq_true.mp row y hy) u hu)
  have bit : decide (signBits y (numbered u) ≠ 0) = y.testBit u.val := by
    simp only [signBits,cutBits,numbered.symm_apply_apply]
    cases h : y.testBit u.val <;> decide
  rw [Ledger.cap, bit]
  exact (t.price.spread_le ok.valid _ _).trans (Int.ofNat_le.mpr numeric)

theorem ledger_incident (model : PageModel i j) (rep : Represents 6 251 m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6)
    (high : GraphRelabel.High i j f) (right : model.row 1 = 0)
    (t : Ledger) (checked : t.Checked (model.row 0)) (u : Fin 15)
    (hu : u ∈ free) (test : t.test m u = true) : touchesHub i j (numbered u) := by
  obtain ⟨g,ok⟩ := extend_cap (t.cap u) rank
  have weights : (∑ v, (LowSigned.field t.price.weights v : ℤ)) = t.price.mass := by
    rw [LowSigned.Price.mass,List.sum_ofFn,Nat.cast_sum]
  have force := forces_of_check weights ok (u:=u) (m:=m) test
  apply incident_of_cap model rep chart rank high _ ⟨0,checked.pos⟩ u hu g force
  intro x y hy
  dsimp only
  rw [page_eq model.row right, ←ok x.val]
  exact price_bound checked hu x.val y hy

end Levine.RankSixSigned
