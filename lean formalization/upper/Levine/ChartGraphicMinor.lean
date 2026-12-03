import Levine.GraphicMinorDual
import Levine.PhysicalParityWitness

/-! Four realized cuts give a four-bit label on each edge. When the
recorded pivots determine all cuts, these labels must be the differences
of five vertex labels. This excludes a proposed physical space using
only four of its cuts and a test on its kernel at the pivots. -/
namespace Levine.ChartGraphicMinor

open Anchor CutSpace QuotientBridge PhysicalCutMasks PhysicalEdgeEquations
open GraphicMinor GraphicMinor.Codes
open RankSeven.Ambient (packed packed_range)
open private vec_zero from Levine.PhysicalEdgeEquations

structure Minor (r : ℕ) where
  rows : Fin 4 → Cells r
  axes : Fin 4 → Slot
  extra : Array Slot
  determined : ℕ

def Minor.pivot {r : ℕ} (p : Minor r) : Fin (4+p.extra.size) → Slot :=
  Fin.append p.axes (fun v : Fin p.extra.size => p.extra[v.val])

def digit (w : ℕ) (v : Slot) : Bit := if w.testBit v.val then 1 else 0

def Minor.label {r : ℕ} (p : Minor r) (field : Cells r → ℕ) (v : Slot) :=
  word (fun t : Fin 4 => digit (field (p.rows t)) v)

def Minor.valid {r : ℕ} (p : Minor r) (field : Cells r → ℕ) :=
  decide (∀ t a, (field (p.rows t)).testBit (p.pivot a).val =
    decide ((Fin.castAddEmb p.extra.size) t = a)) &&
  decide (∀ x : Cells r, p.determined.testBit x.val = true →
    x = 0 ∨ ∃ a, (field x).testBit (p.pivot a).val = true) &&
  Forbidden.roster.all (fun M => (List.finRange 15).any fun e => !M.testBit (p.label field e).val)

def Minor.applies {r : ℕ} (p : Minor r) (m : ℕ) :=
  ((m &&& p.determined) == m) && decide (∀ t, m.testBit (p.rows t).val = true)

theorem Minor.rejects {r k m n : ℕ} (p : Minor r) (i j : Point → Fin n)
    (rep : Represents r k m i j)
    (image : LinearMap.range (projected i j) = SpaceCensus.decode (SpaceCensus.Archive.basis r k))
    (field : Cells r → ℕ) (read : ∀ x, GradientMask.signBits (field x) = packed r k (vector x))
    (valid : p.valid field = true) (hit : p.applies m = true) : False := by
  simp only [Minor.valid,Bool.and_eq_true,decide_eq_true_eq] at valid
  obtain ⟨⟨systematic,determined⟩,absent⟩ := valid
  obtain ⟨subset,active⟩ := Bool.and_eq_true_iff.mp hit
  have marked := of_decide_eq_true active
  have atEdge (x : Cells r) (e : Slot) :
      digit (field x) e = packed r k (vector x) (numbered e) := by
    simpa only [digit,GradientMask.signBits,GradientMask.cutBits,Equiv.symm_apply_apply]
      using congrFun (read x) (numbered e)
  let piv := numbered ∘ p.pivot
  let select : Fin 4 ↪ Fin (4+p.extra.size) := Fin.castAddEmb p.extra.size
  let row (t : Fin 4) := packed r k (vector (p.rows t))
  have determines : Determines i j piv := by
    intro c hc hz
    obtain ⟨z,hz'⟩ := hc
    have existsWord : cutMap i j z ∈ LinearMap.range (packed r k) :=
      (packed_range _).mpr (image ▸ LinearMap.mem_range_self (projected i j) z)
    obtain ⟨u,hu⟩ := existsWord
    let x := word u
    have hx : packed r k (vector x) = c := by
      dsimp [x]
      rw [vector_word,hu,hz']
    have mem : m.testBit x.val = true := (rep x).mpr (hx.symm ▸ ⟨z,hz'⟩)
    have good := congrArg (fun v : ℕ => v.testBit x.val) (beq_iff_eq.mp subset)
    change (m &&& p.determined).testBit x.val = m.testBit x.val at good
    rw [Nat.testBit_and,mem,Bool.true_and] at good
    rcases determined x good with zero | ⟨t,one⟩
    · rw [←hx,zero,vec_zero,map_zero]
    · have e := atEdge x (p.pivot t)
      rw [hx,show c (numbered (p.pivot t))=0 from hz t] at e
      simp only [digit,one,if_true] at e
      exact (one_ne_zero e).elim
  have sys (t : Fin 4) (a : Fin (4+p.extra.size)) :
      row t (piv a) = if select t = a then 1 else 0 := by
    change packed r k (vector (p.rows t)) (numbered (p.pivot a)) = _
    rw [←atEdge,digit,systematic]
    simp only [decide_eq_true_eq,select]
  obtain ⟨B,edges⟩ := physical_minor i j piv determines select row
    (fun t => (rep (p.rows t)).mp (marked t)) sys all_placements
  let M := Forbidden.mask (word (B 0)) (word (B 1)) (word (B 2)) (word (B 3))
  have axis (a : Fin 4) : M.testBit (unit a).val = true := by
    have h := Dual.mask_pair B _ (edges (piv (select a)))
    have col : (fun t => row t (piv (select a))) = coordinate a := by
      funext t
      simp [sys,coordinate,Pi.single_apply,eq_comm]
    simpa only [col,word_coordinate,M] using h
  have units : Forbidden.units M = true := by
    simp only [Forbidden.units,Bool.and_eq_true]
    exact ⟨⟨⟨axis 0,axis 1⟩,axis 2⟩,axis 3⟩
  obtain ⟨e,_,missing⟩ := List.any_eq_true.mp
    (List.all_eq_true.mp absent M (Forbidden.covers _ _ _ _ units))
  have observed := Dual.mask_pair B _ (edges (numbered e))
  have label : word (fun t => row t (numbered e)) = p.label field e :=
    congrArg word (funext (fun t => (atEdge (p.rows t) e).symm))
  change M.testBit (word (fun t => row t (numbered e))).val = true at observed
  rw [label] at observed
  simp [observed] at missing

end Levine.ChartGraphicMinor
