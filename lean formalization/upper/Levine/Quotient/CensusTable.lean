import Levine.Quotient.CensusCode

/-! Binary lookup trees and half-open intervals used to divide large finite
checks into independent kernel reductions. -/

namespace Levine.SpaceCensus.CensusTable

inductive Tree (α : Type*) where
  | leaf (value : α)
  | fork (bit : ℕ) (zero one : Tree α)

def Tree.get {α : Type*} : Tree α → ℕ → α
  | .leaf a,_ => a
  | .fork j l r,i => if i.testBit j then r.get i else l.get i

def Holds (f : ℕ → Bool) (a b : ℕ) : Prop := ∀ i : ℕ, (a ≤ i) → (i < b) → f i = true

theorem tile {f : ℕ → Bool} {a n : ℕ} (h : (List.range n).all (fun i => f (a+i))=true) : Holds f a (a+n) := by
  intro i hlo hhi
  have hh := List.all_eq_true.mp h (i-a) (List.mem_range.mpr (by omega))
  simpa only [show a+(i-a)=i by omega] using hh

theorem join {f : ℕ → Bool} {a b c : ℕ} (l : Holds f a b) (r : Holds f b c) : Holds f a c := by
  intro i ha hc
  by_cases hi : i < b
  · exact l i ha hi
  · exact r i (by omega) hc

structure RowWitnesses where
  members : ℕ
  entries : List ℕ

end Levine.SpaceCensus.CensusTable
