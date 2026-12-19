import Levine.LocalDoubleOneExtra
import Levine.LocalDoubleSixProjection

/-! Test a proposed pair of pivots on all lifts at once. An assignment
is excluded only if the pivots are independent on the final two bits
and the reduced columns fail every allowed four-coordinate mask.
The original columns must also be nonzero. -/

namespace Levine.LocalDoubleCut.Six

open Anchor CutSpace QuotientBridge RankEight.Fourier GraphReduction
open Quotient (Cube)
open GraphicMinor.Codes (Code vector word)
open private union union_bit full bit_full toggle toggle_bit from Levine.LocalDoubleFullMasks
open OneExtra (Matrix bit read)

set_option maxHeartbeats 1100000

variable {d n : ℕ} {i j : Point → Fin n} {x : Code d} {v : Matrix 6}

private def detBits (v : Matrix 6) (a b : Fin 15) :=
  (v a 4 &&& v b 5) ^^^ (v a 5 &&& v b 4)

private theorem det_bit (v : Matrix 6) (a b : Fin 15) (x : ℕ) :
    bit ((detBits v a b).testBit x) = det (read v x a) (read v x b) := by
  rw [detBits,Nat.testBit_xor,Nat.testBit_and,Nat.testBit_and]
  exact (by decide : ∀ f g h k : Bool,
    bit ((f && g) ^^ (h && k)) = bit f * bit g + bit h * bit k) _ _ _ _

private def plane (v : Matrix 6) (p : Pivot) (e : Fin 15) (u : Fin 4) : ℕ :=
  let j := u.castSucc.castSucc
  v e j ^^^ (detBits v e p.2 &&& v p.1 j) ^^^ (detBits v p.1 e &&& v p.2 j)

private theorem plane_bit (v : Matrix 6) (p : Pivot) (e : Fin 15) (u : Fin 4) (a : ℕ) :
    bit ((plane v p e u).testBit a) =
      project (read v a p.1) (read v a p.2) (read v a e) u := by
  have step : ∀ f g h : Bool, bit (f ^^ (g && h)) = bit f + bit g * bit h := by decide
  simp only [plane,Nat.testBit_xor,Nat.testBit_and,step,det_bit]
  rfl

private def occurs (d : ℕ) (v : Matrix 6) (p : Pivot) (s : Code 4) :=
  union (fun e => full d ^^^ union
    (fun u : Fin 4 => toggle d (plane v p e u) (s.val.testBit u.val)) (List.finRange 4))
      (List.finRange 15)

private theorem occurs_bit (v : Matrix 6) (p : Pivot) (s : Code 4)
    (h : (occurs d v p s).testBit x.val = true) :
    ∃ e, word (project (read v x.val p.1) (read v x.val p.2) (read v x.val e)) = s := by
  obtain ⟨e,_,yes⟩ := (union_bit _ _ _).mp h
  refine ⟨e,GraphicMinor.Codes.vector_injective ?_⟩
  rw [GraphicMinor.Codes.vector_word]
  funext u
  rw [←plane_bit]
  suffices same : (plane v p e u).testBit x.val = s.val.testBit u.val by
    rw [same]; rfl
  by_contra ne
  have bad : (toggle d (plane v p e u) (s.val.testBit u.val)).testBit x.val = true := by
    rw [toggle_bit]
    revert ne
    cases (plane v p e u).testBit x.val <;> cases s.val.testBit u.val <;> decide
  have hit := (union_bit (fun a : Fin 4 => toggle d (plane v p e a) (s.val.testBit a.val))
    (List.finRange 4) x.val).mpr ⟨u,List.mem_finRange _,bad⟩
  rw [Nat.testBit_xor,bit_full,hit] at yes
  contradiction

private def conflict (d : ℕ) (v : Matrix 6) (p : Pivot) (m : ℕ) : ℕ :=
  union (fun s : Code 4 => if m.testBit s.val then 0 else occurs d v p s) (List.finRange 16)

private def bad (d : ℕ) (v : Matrix 6) (p : Pivot) :=
  let ok := union (fun m => full d ^^^ conflict d v p m) Full.Roster.masks
  detBits v p.1 p.2 &&& (full d ^^^ ok)

private theorem not_bad
    (rank : Module.finrank Bit (LinearMap.range (cutMap i j)) = 6)
    (fit : ∀ X, ∃ y, ∀ e, cutMap i j X (numbered e) = pairing (read v x.val e) y)
    (p : Pivot) :
    (bad d v p).testBit x.val ≠ true := by
  intro h
  rw [bad,Nat.testBit_and,Nat.testBit_xor,bit_full] at h
  obtain ⟨on,off⟩ := Bool.and_eq_true_iff.mp h
  have one : det (read v x.val p.1) (read v x.val p.2) = 1 := by
    rw [← det_bit,on]; rfl
  obtain ⟨m,mem,ok⟩ := graphic rank fit p one
  have clear : (conflict d v p m).testBit x.val = false := by
    apply Bool.eq_false_iff.mpr
    intro blocked
    obtain ⟨s,_,hit⟩ := (union_bit _ _ _).mp blocked
    split at hit
    · simp at hit
    · rename_i fail
      obtain ⟨e,rfl⟩ := occurs_bit _ _ _ hit
      exact fail (ok e)
  have seen := (union_bit (fun z => full d ^^^ conflict d v p z) Full.Roster.masks x.val).mpr
    ⟨m,mem,by rw [Nat.testBit_xor,bit_full,clear];rfl⟩
  rw [seen] at off
  contradiction

private def loops (d : ℕ) (v : Matrix 6) :=
  union (fun e => full d ^^^ union (v e) (List.finRange 6)) (List.finRange 15)

private theorem no_loops (distinct : ∀ a, i a ≠ j a)
    (fit : ∀ X, ∃ y, ∀ e, cutMap i j X (numbered e) = pairing (read v x.val e) y) :
    (loops d v).testBit x.val ≠ true := by
  intro h
  obtain ⟨e,_,hit⟩ := (union_bit _ _ _).mp h
  have zero : read v x.val e = 0 := by
    funext a
    cases ha : (v e a).testBit x.val
    · change bit ((v e a).testBit x.val) = 0
      rw [ha]
      rfl
    · have yes := (union_bit (v e) (List.finRange 6) x.val).mpr ⟨a,List.mem_finRange _,ha⟩
      rw [Nat.testBit_xor,bit_full,yes] at hit
      contradiction
  obtain ⟨y,hy⟩ := fit (vertex (i (numbered e)))
  have he := hy e
  rw [zero, star_value] at he
  simp [distinct, pairing, Quotient.dot] at he

def permitted (d : ℕ) (v : Matrix 6) (ps : List Pivot) :=
  full d ^^^ (loops d v ||| union (bad d v) ps)

theorem permitted_of_fits (distinct : ∀ a, i a ≠ j a)
    (rank : Module.finrank Bit (LinearMap.range (cutMap i j)) = 6)
    (fit : ∀ X, ∃ y, ∀ e, cutMap i j X (numbered e) = pairing (read v x.val e) y)
    (ps : List Pivot) : (permitted d v ps).testBit x.val = true := by
  have pivots : (union (bad d v) ps).testBit x.val = false := by
    apply Bool.eq_false_iff.mpr
    intro h
    obtain ⟨p,_,fails⟩ := (union_bit _ _ _).mp h
    exact not_bad rank fit p fails
  rw [permitted,Nat.testBit_xor,Nat.testBit_or,bit_full,pivots,
    Bool.eq_false_iff.mpr (no_loops (x:=x) distinct fit)]
  rfl

end Levine.LocalDoubleCut.Six
