import Levine.LocalDoubleFullSplit

/-! Separate packed price calculations for the full four-dimensional
image. Each calculation can release the large intermediate words before
the next calculation starts. Only their marker bits are combined. -/

namespace Levine.LocalDoubleCut.Full.Prices

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven LocalDoubleCut.Grid PhysicalCutMasks PhysicalCutMasks.Exterior
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse

variable {d : ℕ}

private theorem gather_or (d a b : ℕ) :
    gather d (a ||| b) = gather d a ||| gather d b := by
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_or]
  by_cases h : i < 2^d
  · let x : GraphicMinor.Codes.Code d := ⟨i,h⟩
    rw [gather_bit _ x,gather_bit a x,gather_bit b x,Nat.testBit_or]
  · simp [gather,Nat.testBit_mod_two_pow,h]

private theorem union_append (rot : List (Move (4+4))) (sc : Scheme d)
    (xs ys : List Certificate) :
    Bundle.union rot sc (xs ++ ys) = Bundle.union rot sc xs ||| Bundle.union rot sc ys := by
  induction xs with
  | nil => simp [Bundle.union]
  | cons x xs ih => rw [List.cons_append,Bundle.union,Bundle.union,ih,Nat.or_assoc]

def ready (rot : List (Move (4+4))) (sc : Scheme d) (w : Plan) (indices : List ℕ) (v : ℕ) :=
  gather d (Bundle.union rot sc (indices.filterMap (fun i => w.prices[i]?))) == v

theorem append {rot : List (Move (4+4))} {sc : Scheme d} {w : Plan}
    {left right : List ℕ} {a b : ℕ}
    (ha : ready rot sc w left a = true) (hb : ready rot sc w right b = true) :
    ready rot sc w (left ++ right) (a ||| b) = true := by
  rw [ready,List.filterMap_append,union_append,gather_or,beq_iff_eq.mp ha,beq_iff_eq.mp hb]
  exact beq_iff_eq.mpr rfl

/-- Change the presentation of the index list without asking the elaborator
to unfold the price computation during unification. -/
theorem reindex {rot : List (Move (4+4))} {sc : Scheme d} {w : Plan}
    {indices : List ℕ} {v : ℕ} (proof : ready rot sc w indices v = true)
    (target : List ℕ) (same : indices = target) : ready rot sc w target v = true := by
  rw [← same]
  exact proof

def balance (k : ℕ) (t : Table 4 d) (e : Entry d) (p : FourSubspaces.Index) (v z : ℕ) :=
  t.valid k e.scheme.basis && e.scheme.valid 4 p &&
    ((permitted t ^^^ (permitted t &&& v)) == z)

theorem residual_of_balance {rot : List (Move (4+4))} {k : ℕ} {t : Table 4 d} {e : Entry d}
    {w : Plan} {p : FourSubspaces.Index} {v z : ℕ}
    (paid : ready rot e.scheme w e.indices v = true) (ok : balance k t e p v z = true) :
    residual rot k t e w p z = true := by
  rw [←beq_iff_eq.mp paid] at ok
  exact ok

end Levine.LocalDoubleCut.Full.Prices
