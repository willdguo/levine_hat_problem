import Levine.RankSixSigned.Endpoint
import Levine.ChartWalsh

/-! Sum the two endpoint bounds once. Their difference has one Walsh
coefficient for every linear choice of the endpoint colour. These two
numbers recover the total for either constant offset. -/

namespace Levine.RankSixSigned

open Anchor CutSpace QuotientBridge SpaceCensus PhysicalCutMasks GradientMask
open RankEight.Fourier (pairing word_val)
open GraphicMinor.Codes (vector word vector_word word_vector)
open private total_members from Levine.PhysicalCutMaskBatch
open scoped BigOperators

set_option maxHeartbeats 1200000
set_option maxRecDepth 65536

abbrev WeightsAt := ℕ → Bit → ℤ

def agree (p : WeightsAt) (g : ColourCap) : Prop :=
  ∀ (x : Cells 6) b, p x.val b = g (signBits (field 251 x)) b

def together (m : ℕ) (p : WeightsAt) :=
  (List.ofFn fun x : Cells 6 => (p x.val 0 + p x.val 1) * switch m x.val).sum

def gap (m : ℕ) (p : WeightsAt) (x : ℕ) :=
  (p x 0 - p x 1) * switch m x

variable {m : ℕ} {p : WeightsAt} {g : ColourCap}

theorem together_eq (ok : agree p g) :
    together m p = ∑ x : Members 6 m,
      (g (signBits (field 251 x.val)) 0 + g (signBits (field 251 x.val)) 1) := by
  rw [together,List.sum_ofFn]
  exact (total_members m (fun x : Cells 6 => p x.val 0 + p x.val 1)).trans
    (Finset.sum_congr rfl (fun x _ => by rw [ok x.val 0,ok x.val 1]))

private def toCube : Cells 6 ≃ Quotient.Cube 10 :=
  ⟨GraphicMinor.Codes.vector,word,GraphicMinor.Codes.word_vector,GraphicMinor.Codes.vector_word⟩

theorem gap_eq (ok : agree p g) (a : Cells 6) :
    ChartWalsh.entry 10 (ChartWalsh.spectrum 6 (gap m p)) a.val =
    ∑ x : Members 6 m, Quotient.character (pairing (vector a) (vector x.val)) *
       (g (signBits (field 251 x.val)) 0 - g (signBits (field 251 x.val)) 1) := by
  have read (x : Cells 6) : Quotient.encode (vector x) = x.val := by
    rw [←word_val,GraphicMinor.Codes.word_vector]
  have h := ChartWalsh.spectrum_entry 6 (gap m p) (vector a)
  rw [read] at h
  rw [h, Quotient.coefficient, ←Equiv.sum_comp toCube]
  let d (x : Cells 6) := Quotient.character (pairing (vector a) (vector x)) *
    (p x.val 0 - p x.val 1)
  refine Eq.trans ?_ ((total_members m d).trans ?_)
  · apply Finset.sum_congr rfl
    intro x _
    change Quotient.character (Quotient.dot (vector a) (vector x)) *
      gap m p (Quotient.encode (vector x)) = d x * switch m x.val
    rw [read,gap,←mul_assoc]
    rfl
  · apply Finset.sum_congr rfl
    intro x _
    unfold d
    rw [ok x.val 0,ok x.val 1]

private theorem choose (u v : Bit) (f : Bit → ℤ) :
    2 * f (u + v) = f 0 + f 1 +
      Quotient.character v * (Quotient.character u * (f 0 - f 1)) := by
  rcases Quotient.bit_cases u with rfl | rfl <;> rcases Quotient.bit_cases v with rfl | rfl <;>
    simp only [show (1:Bit)+1=0 by decide,zero_add,add_zero] <;>
    norm_num [Quotient.character] <;> ring

theorem marked_eq (ok : agree p g) (a : Cells 6) (b : Bit) :
    2 * markedSum m g a b = together m p +
      Quotient.character b * ChartWalsh.entry 10 (ChartWalsh.spectrum 6 (gap m p)) a.val := by
  rw [together_eq ok,gap_eq ok,markedSum,Finset.mul_sum,Finset.mul_sum,
    ←Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun _ _ => choose _ _ _

end Levine.RankSixSigned
