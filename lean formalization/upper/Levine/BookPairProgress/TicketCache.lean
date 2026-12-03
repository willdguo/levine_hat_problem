import Levine.BookPairProjectedMachine

/-! The dense arithmetic only depends on a ticket's particular arrows
through their signed columns. A checked table can keep those columns
and the fixed word masks in numerical form across an entire ledger. -/
namespace Levine.BookPair.TicketCache

open PriceSearch Projected

structure Columns where
  offset : Int
  high : Nat
  wordMask : Nat
  column : Fin 8 → Nat → Int

def ordinary (a : Fin 3) (m : Nat) : Columns :=
  ⟨262144*Projected.flat m,Projected.hi m,1048575*Projected.sparseUnit 16 m,
    fun u j=>Projected.column 16 (Projected.maskSign a u) m j⟩

structure Valid (a : Fin 3) (m : Nat) (C : Columns) : Prop where
  offset : C.offset=(ordinary a m).offset
  high : C.high=(ordinary a m).high
  wordMask : C.wordMask=(ordinary a m).wordMask
  column : ∀ u (j : Fin m),C.column u j.val=(ordinary a m).column u j.val

theorem valid_ordinary (a : Fin 3) (m : Nat) : Valid a m (ordinary a m) :=
  ⟨rfl,rfl,rfl,fun _ _=>rfl⟩

theorem mask_axis (a : Fin 3) (u : Fin 8) : Projected.maskSign a u=Projected.maskSign 0 u :=
  (by decide +kernel : ∀ (k : Fin 3) (s : Fin 8),Projected.maskSign k s=Projected.maskSign 0 s) a u

def calculate (C : Columns) (base : Int) (m p : Nat) (terms : List Projected.Edge) : Int :=
  let edges := (terms.map fun t=>C.column t.1 (t.2.1%m)-C.column t.1 (t.2.2%m)).sum
  C.offset+(96*edges+(p:Int)*base)

def envelope (high raw : Nat) : Nat :=
  let merge := fun v s=>Projected.mix high v (v >>> (32*s))
  merge (merge (merge (merge raw 1) 2) 4) 8

def result (C : Columns) (m p : Nat) (c v : Int) : Bool :=
  let N : Nat := 2^m
  let peak := envelope C.high v.toNat &&& C.wordMask
  let delta := (Projected.fill16 peak:Int)-v
  (decide (0≤delta) && ((delta.toNat &&& C.high)==0)) &&
    decide ((1048576:Int)*(5*((Projected.fold m peak:Int)-262144*N)-1344*(p:Int)*N)≤c*N)

def ticket (n : Nat) (a : Fin 3) (base : Int) (tables : Nat → Columns) (planes : Nat → Int)
    (t : NumericTicket) : Bool :=
  let m := Projected.width n t.terms
  if m=0 then Projected.ticket n a base t else
    decide (2≤t.price ∧ t.price≤128 ∧ t.terms.length≤8 ∧ m≤16) &&
      result (tables m) m t.price t.ceiling (calculate (tables m) (planes m) m t.price t.terms)

theorem ticket_eq (n : Nat) (a : Fin 3) (base : Int) (tables : Nat → Columns) (planes : Nat → Int)
    (checked : ∀ m,Valid a m (tables m)) (exactPlane : ∀ m,planes m=Projected.extend 16 n base (m-n))
    (t : NumericTicket) : ticket n a base tables planes t=Projected.ticket n a base t := by
  let m := Projected.width n t.terms
  by_cases zero : m=0
  · simp [ticket,show Projected.width n t.terms=0 from zero]
  · have positive := Nat.zero_lt_of_ne_zero zero
    let C := tables m
    have ok := checked m
    have col (u : Fin 8) (j : Nat) : C.column u (j%m)=Projected.column 16 (Projected.maskSign a u) m (j%m) :=
      ok.column u ⟨_,Nat.mod_lt _ positive⟩
    have value_eq : calculate C (planes m) m t.price t.terms=Projected.data n a base t.terms t.price := by
      change C.offset+(96*(t.terms.map (fun u=>C.column u.1 (u.2.1%m)-C.column u.1 (u.2.2%m))).sum+
        (t.price:Int)*planes m)=262144*Projected.flat m+
        (96*(t.terms.map (fun u=>Projected.column 16 (Projected.maskSign a u.1) m (u.2.1%m)-
          Projected.column 16 (Projected.maskSign a u.1) m (u.2.2%m))).sum+
          (t.price:Int)*Projected.extend 16 n base (m-n))
      rw [show C.offset=262144*Projected.flat m from ok.offset,exactPlane]
      simp only [col]
    change (if m=0 then _ else _) = _
    rw [if_neg zero]
    change (_ && result C m t.price t.ceiling (calculate C (planes m) m t.price t.terms))=_
    rw [value_eq]
    change (_ && result C m t.price t.ceiling _)=(_ && Projected.fits m t.price t.ceiling _)
    unfold result Projected.fits Projected.dominates Projected.maximum envelope
    rw [show C.high=Projected.hi m from ok.high,
      show C.wordMask=1048575*Projected.sparseUnit 16 m from ok.wordMask]

end Levine.BookPair.TicketCache
