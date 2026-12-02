import Levine.FiveHatJointData

/-! A common physical anchor has seven ordered arrows. Its four old
physical hats can be recognized from their incidence with those seven
arrows. This reduces the enumeration over arbitrary old bases and
physical hat permutations to four basis choices per template pair. -/

namespace Levine.FiveHats.Joint.Old

open Finset
open Distinct (Label)
open Exclusions (Slot)
open scoped BigOperators

abbrev Base := Fin 10
abbrev OldPoint := Fin 7
abbrev BasisNumber := Fin 168

def chart (c : Base) : Bool := decide (5 ≤ c.val)
def anchor (c : Base) : Fin 5 := ⟨c.val%5, Nat.mod_lt _ (by decide)⟩
def base (c : Base) : View := Checked.view ⟨c.val, by omega⟩

def formal (basis : Fin 3 → Label) (p : OldPoint) : ℕ :=
  let n := p.val+1
  (if n.testBit 0 then (basis 0).val else 0) ^^^
    (if n.testBit 1 then (basis 1).val else 0) ^^^ (if n.testBit 2 then (basis 2).val else 0)

def Valid (a : Fin 5) (f : Fin 3 → Label) : Prop := ∀ p, formal f p ≠ 0 ∧
  SevenHat.oddDot (Paired.mergedNormal a).val (formal f p) = false

instance (a : Fin 5) (f : Fin 3 → Label) : Decidable (Valid a f) :=
  inferInstanceAs (Decidable (∀ p, _ ∧ _))

def rawEnds (s : Bool) (basis : Fin 3 → Label) (p : OldPoint) : Head × Head :=
  Exclusions.edge (if s then 1 else 0) ⟨(formal basis p - 1)%15, Nat.mod_lt _ (by decide)⟩

def arrow (d : View) (p : OldPoint) : Head × Head :=
  let e := rawEnds d.second d.basis p
  let a := d.position e.1
  let b := d.position e.2
  if d.reverse.xor (SevenHat.oddDot (p.val+1) d.shift.val) then (b,a) else (a,b)

def SameArrows (d e : View) : Prop := ∀ p, arrow d p = arrow e p
instance (d e : View) : Decidable (SameArrows d e) := inferInstanceAs (Decidable (∀ p, _ = _))

def mask (edges : OldPoint → Head × Head) (i : Head) : ℕ :=
  ∑ p, if (edges p).1 = i ∨ (edges p).2 = i then 2^p.val else 0

theorem mask_physical (d : View) (inj : Function.Injective d.position) (i : Head) :
    mask (rawEnds d.second d.basis) i = mask (arrow d) (d.position i) := by
  unfold mask
  apply sum_congr rfl
  intro p _
  cases h : d.reverse.xor (SevenHat.oddDot (p.val+1) d.shift.val) <;>
    simp [arrow,h,inj.eq_iff,or_comm]

theorem mask_of_same {d e : View} (inj : Function.Injective d.position) (h : SameArrows d e) (i : Head) :
    mask (rawEnds d.second d.basis) i = mask (arrow e) (d.position i) := by
  rw [mask_physical d inj, show arrow d = arrow e from funext h]

def fingerprint (f : Head → ℕ) : ℕ := ∑ i, 2^(f i)

theorem fingerprint_of_same {d e : View} (bij : Function.Bijective d.position) (h : SameArrows d e) :
    fingerprint (mask (rawEnds d.second d.basis)) = fingerprint (mask (arrow e)) := by
  unfold fingerprint
  simp only [mask_of_same bij.1 h]
  exact (Equiv.ofBijective d.position bij).sum_comp (fun j : Head => 2^(mask (arrow e) j))

end Levine.FiveHats.Joint.Old
