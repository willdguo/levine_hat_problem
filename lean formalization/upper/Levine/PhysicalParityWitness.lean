import Levine.CycleCutParity
import Levine.QuotientGradient

/-! A parity witness gives a short list of binary Eulerian rows and
cuts. Its contradiction applies to every physical graph whose cut
space contains the displayed cuts, with any number of ambient hats. -/
namespace Levine.PhysicalParityWitness

open Anchor CutSpace QuotientBridge PhysicalCutMasks PhysicalEdgeEquations
open GraphicMinor.Codes (vector)
open CycleCutParity (ModFour)
open private readCut readSum from Levine.QuotientGradient
open private vec_zero from Levine.PhysicalEdgeEquations
open scoped BigOperators

structure Witness (r : ℕ) where
  relations : Array ℕ
  comparisons : Array (Cells r × ℕ)

def slots (w : ℕ) := (List.finRange 15).filter fun v => w.testBit v.val

def Witness.row {r : ℕ} (p : Witness r) (a : Fin p.relations.size) :=
  (slots p.relations[a]).toFinset

def Witness.cut {r : ℕ} (p : Witness r) (word : Cells r → ℕ) (b : Fin p.comparisons.size)
    (v : Slot) := (word p.comparisons[b].1).testBit v.val

def Witness.compare {r : ℕ} (p : Witness r) (a : Fin p.relations.size) (b : Fin p.comparisons.size) :=
  p.comparisons[b].2.testBit a.val

def Witness.entry {r : ℕ} (p : Witness r) (word : Cells r → ℕ) :=
  CycleCutParity.entry p.row (p.cut word) p.compare

def Witness.valid {r : ℕ} (p : Witness r) (cols : Slot → Cells r) (word : Cells r → ℕ) :=
  decide (∀ a : Fin p.relations.size, combine cols (slots p.relations[a]) = 0) &&
  decide (∀ a v, (∑ b, 2*p.entry word a b v) = 0) &&
  decide (∀ b v, (∑ a, 2*p.entry word a b v) = 0) &&
  decide ((∑ a, ∑ b, ∑ v, p.entry word a b v) ≠ 0)

def Witness.present {r : ℕ} (p : Witness r) (m : ℕ) :=
  p.comparisons.all fun b => m.testBit b.1.val

theorem cut_realized {r k m n : ℕ} (i j : Point → Fin n) (rep : Represents r k m i j)
    (w : Cells r) (hw : m.testBit w.val = true) :
    ∃ x : Fin n → Bool, ∀ v : Slot, (field k w).testBit v.val =
      (x (i (numbered v)) != x (j (numbered v))) := by
  obtain ⟨y,hy⟩ := (rep w).mp hw
  refine ⟨fun v => decide (y v ≠ 0), fun v => ?_⟩
  have eq := congrFun ((field_read k w).trans hy.symm) (numbered v)
  simp only [GradientMask.signBits,GradientMask.cutBits,Equiv.symm_apply_apply] at eq
  exact (by decide : ∀ (t : Bool) (a b : Bit), (if t then 1 else 0) = a+b →
    t = (decide (a ≠ 0) != decide (b ≠ 0))) _ _ _ eq

theorem Witness.rejects {r k m n : ℕ} (p : Witness r) (i j : Point → Fin n)
    (rep : Represents r k m i j)
    (image : LinearMap.range (projected i j) = SpaceCensus.decode (SpaceCensus.Archive.basis r k))
    (verified : p.valid (PhysicalEdgeEquations.column r k) (field k) = true)
    (inside : p.present m = true) : False := by
  simp only [Witness.valid, Bool.and_eq_true, decide_eq_true_eq] at verified
  obtain ⟨⟨⟨relations, rows⟩, cols⟩, bad⟩ := verified
  let ends (v : Slot) := (i (numbered v), j (numbered v))
  have closed (a : Fin p.relations.size) : PhysicalCycleSigns.Closed ((p.row a).toList.map ends) := by
    intro x
    obtain ⟨u, eq⟩ := readCut i j image x
    have hs := readSum u (PhysicalEdgeEquations.column r k) (slots p.relations[a])
    rw [relations a, vec_zero, map_zero] at hs
    simp only [eq] at hs
    let eval (v : Slot) := x (i (numbered v)) + x (j (numbered v))
    have nd : (slots p.relations[a]).Nodup := (List.nodup_finRange 15).filter _
    have perm := (List.toFinset_toList nd).map eval
    change (((p.row a).toList.map ends).map (fun e => x e.1 + x e.2)).sum = 0
    rw [List.map_map]
    exact (show ((p.row a).toList.map eval).sum = ((slots p.relations[a]).map eval).sum
      from perm.sum_eq).trans hs.symm
  have actual (b : Fin p.comparisons.size) : ∃ x : Fin n → Bool, ∀ v,
      p.cut (field k) b v = (x (ends v).1 != x (ends v).2) := by
    apply cut_realized i j rep
    exact Array.all_eq_true.mp inside b.val b.isLt
  exact bad (CycleCutParity.physical ends p.row (p.cut (field k)) p.compare closed actual rows cols)

end Levine.PhysicalParityWitness
