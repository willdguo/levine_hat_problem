import Levine.RankSevenData.MarkedCycles

/-! The chart columns only need to be computed once per row. All subsequent
cycle tests use fifteen-bit intersections and ordinary Boolean parity. -/

namespace Levine.RankSeven.CycleBits

open Anchor Quotient GraphicMinor RankEight.Fourier SpaceCensus MarkedCycles Finset
open scoped BigOperators Classical

def odd (v : ℕ) := ((List.finRange 15).map (fun j=>v.testBit j.val)).foldr Bool.xor false

private def flag (b : Bool) : Bit := if b then 1 else 0

private theorem fold (L : List Bool) : (L.map flag).sum=flag (L.foldr Bool.xor false) := by
  induction L with
  | nil => rfl
  | cons v l ih =>
    simp only [List.map_cons,List.sum_cons,List.foldr_cons,ih]
    exact (by decide : ∀ x y : Bool,flag x+flag y=flag (x ^^ y)) _ _

theorem parity (t g : ℕ) : onStar t g=flag (odd (t &&& g)) := by
  rw [odd,←fold,List.map_map,←List.ofFn_eq_map,List.sum_ofFn]
  apply sum_congr rfl
  intro j _
  simp only [Function.comp_apply,Nat.testBit_and,flag]

def projected (columns : Fin 11→ℕ) (w : MarkedCycles.Witness) :=
  (List.finRange 11).all (fun i=>w.frequency.val.testBit i.val == odd (w.selected &&& columns i))

theorem confirms (k : Fin 37) (loc : Fin 15→CutSpace.Point) (columns : Fin 11→ℕ)
    (read : ∀ i,Cores.tagAt loc (Ambient.packed 7 k.val (coordinate i))=columns i)
    (w : MarkedCycles.Witness) (yes : projected columns w=true) : MarkedCycles.projection k loc w := by
  intro i
  rw [pairing_coordinate,star_eval,read,parity]
  have tested:=beq_iff_eq.mp (List.all_eq_true.mp yes i (List.mem_finRange _))
  exact congrArg flag tested

theorem vanishes (t g : ℕ) (h : (!(odd (t &&& g)))=true) : onStar t g=0 := by
  cases b : odd (t &&& g) <;> simp_all [parity,flag]

end Levine.RankSeven.CycleBits
