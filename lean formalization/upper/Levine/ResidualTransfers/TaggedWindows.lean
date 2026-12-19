import Batteries.Tactic.OpenPrivate
import Levine.ResidualTransfers.CachedWindows

/-! Consecutive joint tickets often have the same final edges. Reducing
the remaining tag before recursing makes its value independent of the
earlier edges. The same suffix then gives the same packed partial sum.
A single ticket still goes through the ordinary column check. -/
namespace Levine.BookPair.Projected.Cached.Tagged

open PriceSearch
open private force_eq from Levine.BookPairProjectedCache
open private unpack decodeCap from Levine.BookPairNumericTicket

def digit (z : Nat) : Edge := (Fin.ofNat 8 ((z >>> 8)%8),(z >>> 4)%16,z%16)

private theorem digit_mod (z : Nat) : digit (z%2048) = digit z := by
  simp only [digit, Nat.shiftRight_eq_div_pow]
  congr 2 <;> omega

def span (n : Nat) : Nat → Nat → Nat
  | 0,_ => n
  | k+1,z =>
    if z=1 then n else
      let e := digit z
      max (max (e.2.1+1) (e.2.2+1)) (force (z >>> 11) (span n k))

def sumCode (a : Fin 3) (m : Nat) (start : Int) : Nat → Nat → Int
  | 0,_ => start
  | k+1,z =>
    if z=1 then start else
      force (z%2048) (fun d => 96*difference a m (digit d)) + force (z >>> 11) (sumCode a m start k)

private theorem span_eq (n k z : Nat) : span n k z = width n (unpack k z) := by
  induction k generalizing z with
  | zero => rfl
  | succ k ih =>
    by_cases h : z=1 <;> simp only [span, unpack, force_eq, ih, h, if_false, if_true, width, digit]

private theorem sumCode_eq (a : Fin 3) (m k z : Nat) (start : Int) :
    sumCode a m start k z = 96*((unpack k z).map (difference a m)).sum+start := by
  induction k generalizing z with
  | zero => simp [sumCode, unpack]
  | succ k ih =>
    by_cases h : z=1
    · simp [sumCode, unpack, h]
    · simp only [sumCode, unpack, force_eq, digit_mod, ih, h, if_false, List.map_cons, List.sum_cons,
        Int.mul_add, Int.add_assoc]
      rfl

private theorem unpack_length (k z : Nat) : (unpack k z).length ≤ k := by
  induction k generalizing z with
  | zero => simp [unpack]
  | succ k ih =>
    by_cases h : z=1
    · simp [unpack,h]
    · simp only [unpack,h,if_false,List.length_cons]
      exact Nat.succ_le_succ (ih _)

def tagged (n : Nat) (a : Fin 3) (base : Int) (L : PriceLedger) (j : Nat) : Bool :=
  if j < 8*L.singleWidth then test n a base (L.numericTicket j) else
    let z := L.numericCell j
    force (z >>> 35) fun tag =>
      force (span n 8 tag) fun m =>
        force ((z >>> 24)%256) fun p =>
          let plane := sumCode a m (262144*flat m+(p:Int)*extend 16 n base (m-n)) 8 tag
          decide (2≤p ∧ p≤128 ∧ m≤16) && fits m p (decodeCap z) plane

theorem tagged_eq (n : Nat) (a : Fin 3) (base : Int) (L : PriceLedger) (j : Nat) :
    tagged n a base L j = test n a base (L.numericTicket j) := by
  by_cases h : j < 8*L.singleWidth
  · simp only [tagged,if_pos h]
  · simp only [tagged,if_neg h,force_eq,span_eq,sumCode_eq,PriceLedger.numericTicket,test,
      unpack_length,true_and]
    rw [Int.add_left_comm (96 * _)]

end Levine.BookPair.Projected.Cached.Tagged

namespace Levine.BookPair.ResidualTransfers
open Lean Elab Command PriceSearch

def taggedWindows (n : Nat) (axis : Fin 3) (base : Int) (L : PriceLedger)
    (step start count : Nat) :=
  (List.range count).all fun j =>
    (List.range step).all fun i =>
      Projected.Cached.Tagged.tagged n axis base L ((step*(start+j)+i)%L.ticketCount)

theorem grow_tagged {n : Nat} {axis : Fin 3} {base : Int} {L : PriceLedger}
    {step start count : Nat} (used : Nat) (previous : Projected.batch n axis base L step start count = true)
    (scan : taggedWindows n axis base L step (start + count) used = true) :
    Projected.batch n axis base L step start (count + used) = true := by
  apply grow_cached used previous
  simpa only [taggedWindows, packageWindows, Projected.Cached.scan, Projected.Cached.Tagged.tagged_eq] using scan

elab "check_tagged_range " result:ident " (" n:num ", " axis:num ", " base:ident ", "
    ledger:ident ") " step:num start:num count:num : command => do
  let zero := mkIdent (result.getId.appendAfter "_initial")
  elabCommand (← `(private theorem $zero :
      Projected.batch $n $axis $base $ledger $step $start 0 = true := rfl))
  let mut prior := zero
  let group := if step.getNat > 16 then 1 else if n.getNat ≤ 10 then 4 else if n.getNat = 11 then 2 else 1
  for i in [:(count.getNat + group - 1) / group] do
    let j := i * group
    let use := min group (count.getNat - j)
    let width := Syntax.mkNumLit (toString use)
    let c := Syntax.mkNumLit (toString (j + use))
    let next := mkIdent (result.getId.appendAfter s!"_through{j + use}")
    elabCommand (← `(private theorem $next :
      Projected.batch $n $axis $base $ledger $step $start $c = true :=
        grow_tagged $width $prior (by kernel_check_true)))
    prior := next
  elabCommand (← `(theorem $result :
    Projected.batch $n $axis $base $ledger $step $start $count = true := $prior))

end Levine.BookPair.ResidualTransfers
