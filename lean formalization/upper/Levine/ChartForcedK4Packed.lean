import Levine.ChartForcedK4
import Levine.GraphSpanPrices
import Levine.GraphSpanFlatPop4

/-! Check the three per-chart score planes just once. Every reached
rank-four mask is then paid using twelve popcounts, rather than
recomputing the maxima of sixteen characters on every cut. -/
namespace Levine.ChartForcedK4

open Anchor CutSpace QuotientBridge PhysicalCutMasks SpaceCensus FiniteGame Finset
open GraphCutSpan
open private total_members from Levine.PhysicalCutMaskBatch
open private field_bits from Levine.ChartForcedK4
open scoped BigOperators

structure Packed4 where
  slots : Slots
  sep : ℕ
  planes : Fin 3 → Peaks

def Packed4.sepValid (q : Packed4) (k : ℕ) : Bool :=
  (List.finRange 256).all fun x =>
    !(q.sep.testBit x.val) ||
    (GradientMask.cutBits (cachedField (r:=4) k x) (edges q.slots 0) !=
      GradientMask.cutBits (cachedField (r:=4) k x) (edges q.slots 5))

def Packed4.scoreValid (q : Packed4) (k : ℕ) : Bool :=
  (List.finRange 3).all fun s =>
    (List.finRange 256).all fun x =>
      decide (score q.slots s (cachedField (r:=4) k x) ≤ (q.planes s).atCut x.val)

def packedSum4 (p : Peaks) (m : ℕ) :=
  ByteSum.pop256 (m &&& p.one) + 2*ByteSum.pop256 (m &&& p.two) +
    4*ByteSum.pop256 (m &&& p.four) + 8*ByteSum.pop256 (m &&& p.eight)

def Packed4.paid (q : Packed4) (m : ℕ) : Bool :=
  ((List.finRange 256).any fun x => m.testBit x.val && q.sep.testBit x.val) &&
  (List.finRange 3).all fun s =>
    decide (packedSum4 (q.planes s) m ≤ 6 * ByteSum.pop256 m)

private theorem sum_total (p : Peaks) (m : ℕ) :
    (packedSum4 p m:ℤ) = total m (fun x : Cells 4 => (p.atCut x.val:ℤ)) := by
  simp only [packedSum4,ByteSum.pop256_eq]
  change (p.sumOver 32 m:ℤ) = _
  rw [Peaks.sum_eq]
  simp only [Nat.cast_sum,Nat.cast_mul,total]
  apply sum_congr rfl
  intro x _
  cases h : m.testBit x.val <;> simp [GraphCutSpan.bit,switch,h]

private theorem count_total (m : ℕ) :
    (ByteSum.pop256 m:ℤ) = total m (fun _ : Cells 4 => (1:ℤ)) := by
  rw [ByteSum.pop256_eq,pop_fin]
  simp only [Nat.cast_sum,total]
  apply sum_congr rfl
  intro x _
  cases h : m.testBit x.val <;> simp [GraphCutSpan.bit,switch,h]

theorem Packed4.safe (q : Packed4) (k : ℕ)
    (formal : ∀ t : Four,Tetrahedron.evenTriangles (fun v => member t (edges q.slots v)))
    (core : coreValid 4 k q.slots = true)
    (sepOK : q.sepValid k = true) (scoreOK : q.scoreValid k = true) :
    ChartWalshPrice.Adaptive.Pivot.Spaces.Safe 4 k (fun _ m => q.paid m) := by
  classical
  intro n i j distinct _ image rank a m rep ok f high
  obtain ⟨sep,pay⟩ := Bool.and_eq_true_iff.mp ok
  refine (rejects_of_bounds rep image rank distinct (edges q.slots) formal ?_ ?_ ?_ f high).elim
  · intro x
    simp only [field_bits]
    exact (triangleTest_iff _).mp (List.all_eq_true.mp core x.val (List.mem_finRange _))
  · obtain ⟨x,_,got⟩ := List.any_eq_true.mp sep
    obtain ⟨mem,seen⟩ := Bool.and_eq_true_iff.mp got
    have found := List.all_eq_true.mp sepOK x (List.mem_finRange x)
    simp only [seen,Bool.not_true,Bool.false_or,bne_iff_ne] at found
    exact ⟨⟨x,mem⟩,by simpa only [field_bits] using found⟩
  · intro s
    have h : packedSum4 (q.planes s) m ≤ 6 * ByteSum.pop256 m :=
      of_decide_eq_true (List.all_eq_true.mp pay s (List.mem_finRange s))
    have z : (packedSum4 (q.planes s) m:ℤ) ≤ 6*(ByteSum.pop256 m:ℤ) := by exact_mod_cast h
    rw [sum_total,count_total,total_members,total_members] at z
    simp only [sum_const,card_univ,nsmul_eq_mul,mul_one] at z
    have one := List.all_eq_true.mp scoreOK s (List.mem_finRange s)
    simp only [field_bits]
    apply le_trans _ z
    apply sum_le_sum
    intro x _
    exact (score_upper q.slots s (cachedField k x.val)).trans
      (of_decide_eq_true (List.all_eq_true.mp one x.val (List.mem_finRange x.val)))

end Levine.ChartForcedK4
