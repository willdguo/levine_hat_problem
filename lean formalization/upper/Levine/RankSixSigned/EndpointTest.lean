import Levine.RankSixSigned.PageKeys
import Levine.RankSixSigned.ColourSpectrum

/-! A fast test of all possible endpoint colours. A Walsh coefficient
can survive the score comparison only if it vanishes as a binary
functional on cuts missing both selected edges. -/
namespace Levine.RankSixSigned

open Anchor CutSpace QuotientBridge SpaceCensus PhysicalCutMasks GradientMask
open GradientMixture ChartWalsh
open private pop_eq from Levine.RankSixSigned.PageKeys
open RankEight.Fourier (pairing)
open GraphicMinor.Codes (vector)

set_option maxHeartbeats 1200000
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096

def inactive (m : ℕ) (u : Fin 15) (a : Cells 6) :=
  (List.finRange 1024).all fun x =>
    let c := cachedField (r:=6) 251 x
    !m.testBit x.val || c.testBit 1 || c.testBit u.val ||
      decide (pairing (vector a) (GraphicMinor.Codes.vector (k:=10) x) = 0)

def forcesTest (m : ℕ) (p : WeightsAt) (u : Fin 15) (mass : ℕ) :=
  let t := spectrum 6 (gap m p)
  let base := together m p
  let budget := 32 * (pop m : ℤ) * mass
  decide (5 * base ≤ budget) &&
    (List.finRange 1024).all fun a =>
      decide (5 * (base + |ChartWalsh.entry 10 t a.val|) ≤ budget) || inactive m u a

private theorem inactive_read {m : ℕ} {u : Fin 15} {a : Cells 6}
    (ok : inactive m u a = true) (x : Members 6 m)
    (h : signBits (field 251 x.val) hub = 0)
    (e : signBits (field 251 x.val) (numbered u) = 0) :
    pairing (vector a) (vector x.val) = 0 := by
  have yes := List.all_eq_true.mp ok x.val (List.mem_finRange _)
  have off (b : Bool) : (if b then (1:Bit) else 0) = 0 → b = false := by
    cases b <;> decide
  have left : (field 251 x.val).testBit 1 = false := by
    apply off
    simpa only [hub,signBits,cutBits,numbered.symm_apply_apply] using h
  have right : (field 251 x.val).testBit u.val = false := by
    apply off
    simpa only [signBits,cutBits,numbered.symm_apply_apply] using e
  simp only [cachedField_eq,x.property,Bool.not_true,left,right,Bool.false_or,decide_eq_true_eq] at yes
  exact yes

theorem forces_of_check {m : ℕ} {p : WeightsAt} {g : ColourCap}
    {w : Weights} {u : Fin 15} {mass : ℕ} (weights : (∑ v, (w v : ℤ)) = mass)
    (ok : agree p g) (test : forcesTest m p u mass = true) :
    forcesHub m w (numbered u) g := by
  simp only [forcesTest,Bool.and_eq_true,decide_eq_true_eq] at test
  constructor
  · unfold exceeds
    rw [weights, ←pop_eq, ←together_eq ok]
    exact not_lt.mpr test.1
  intro a b high
  have enough : 32*(pop m:ℤ)*mass <
      5*(together m p + |ChartWalsh.entry 10 (spectrum 6 (gap m p)) a.val|) := by
    have eq := marked_eq (m:=m) ok a b
    have bound (z : ℤ) : Quotient.character b * z ≤ |z| := by
      unfold Quotient.character
      split
      · simpa using le_abs_self z
      · simpa using neg_le_abs z
    have hh := bound (ChartWalsh.entry 10 (spectrum 6 (gap m p)) a.val)
    rw [weights,←pop_eq] at high
    linarith only [eq,high,hh]
  have bit := List.all_eq_true.mp test.2 a (List.mem_finRange _)
  apply inactive_read
  exact (Bool.or_eq_true_iff.mp bit).resolve_left fun h => (not_le.mpr enough) (of_decide_eq_true h)

end Levine.RankSixSigned
