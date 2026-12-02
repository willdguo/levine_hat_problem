import Levine.BookPairPriceViews
import Levine.BookEdgeSearch
import Levine.SevenProductPartition

/-! An individual certificate names an ordered list of product slots and
the two endpoints of each slot. The first labels belong to the diagram.
Taking a uniform sum on any larger physical hat list preserves its
certified allowance. -/

namespace Levine.BookPair.PriceSearch

open Anchor CutSpace FiniteGame SevenProduct Finset
open Books.EdgeSearch (PrefixEdge Located)
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

def unit : ℤ := 1048576

def width (D : Diagram) : List PrefixEdge → ℕ
  | [] => D.count
  | t::ts => max (max (t.head+1) (t.tail+1)) (width D ts)

theorem core_le (D : Diagram) (ts : List PrefixEdge) : D.count≤width D ts := by
  induction ts with
  | nil => exact le_rfl
  | cons t ts ih => exact ih.trans (le_max_right _ _)

private theorem sizes {D : Diagram} {ts : List PrefixEdge} {t : PrefixEdge} (h : t∈ts) :
    t.head<width D ts ∧ t.tail<width D ts := by
  induction ts with
  | nil => simp at h
  | cons s ts ih =>
    simp only [List.mem_cons] at h
    simp only [width]
    rcases h with rfl|hs
    · omega
    · obtain ⟨a,b⟩ := ih hs
      omega

def position (D : Diagram) (ts : List PrefixEdge) (a : ℕ) : Fin (width D ts) :=
  ⟨a%width D ts,Nat.mod_lt _ ((Nat.zero_lt_succ D.last).trans_le (core_le D ts))⟩

def core (D : Diagram) (ts : List PrefixEdge) : Fin D.count ↪ Fin (width D ts) :=
  Fin.castLEEmb (core_le D ts)

def localScore (D : Diagram) (ts : List PrefixEdge) (p : ℕ) (w : Word (width D ts)) (i : State) : ℤ :=
  96*(ts.map (fun t =>
    (indicator (w (position D ts t.head))-indicator (w (position D ts t.tail)))*sign D.axis t.slot i)).sum +
    (p:ℤ)*D.raw (SevenProduct.restrict (core D ts) w) i

def localSupport (D : Diagram) (ts : List PrefixEdge) (p : ℕ) (w : Word (width D ts)) : ℤ :=
  univ.sup' univ_nonempty (localScore D ts p w)

def Supported (D : Diagram) (ts : List PrefixEdge) (p : ℕ) (ceiling : ℤ) : Prop :=
  2≤p ∧ unit*(5*(∑ w,localSupport D ts p w)-1344*(p:ℤ)*inputCount (width D ts)) ≤
    ceiling*inputCount (width D ts)

def listedScore (D : Diagram) {m : ℕ} (c : Fin D.count ↪ Fin m)
    (ed : Square → Fin m × Fin m) (slots : List Square) (p : ℕ) (w : Word m) (i : State) : ℤ :=
  96*(slots.map (fun u => (indicator (w (ed u).1)-indicator (w (ed u).2))*sign D.axis u i)).sum +
    (p:ℤ)*D.raw (SevenProduct.restrict c w) i

def listedSupport (D : Diagram) {m : ℕ} (c : Fin D.count ↪ Fin m)
    (ed : Square → Fin m × Fin m) (slots : List Square) (p : ℕ) (w : Word m) : ℤ :=
  univ.sup' univ_nonempty (listedScore D c ed slots p w)

structure Offer (D : Diagram) {m : ℕ} (c : Fin D.count ↪ Fin m) (ed : Square → Fin m × Fin m) where
  slots : List Square
  price : ℕ
  ceiling : ℤ
  mass : 2≤price
  budget : unit*(5*(∑ w,listedSupport D c ed slots price w)-1344*(price:ℤ)*inputCount m) ≤
    ceiling*inputCount m

private theorem width_le {D : Diagram} {m n : ℕ} {c : Fin D.count ↪ Fin n}
    {e : Fin m ↪ Fin n} {ed : Square → Fin n × Fin n} {ts : List PrefixEdge}
    (loc : Located c e ed ts) : width D ts≤m := by
  induction ts with
  | nil =>
    obtain ⟨v,h,_⟩ := loc.1 (Fin.last D.last)
    change v.val=D.last at h
    change D.last+1≤m
    omega
  | cons t ts ih =>
    obtain ⟨i,j,h,k,_,_⟩ := loc.2 t (by simp)
    exact max_le (max_le (h ▸ i.isLt) (k ▸ j.isLt))
      (ih ⟨loc.1,fun s hs => loc.2 s (List.mem_cons_of_mem _ hs)⟩)

/-- A certified local allowance supplies its exact list of slots for
every compatible physical assignment, regardless of the other hats. -/
theorem offer_of_supported {D : Diagram} {m n : ℕ} {c : Fin D.count ↪ Fin n}
    {e : Fin m ↪ Fin n} {ed : Square → Fin n × Fin n} {ts : List PrefixEdge} {p : ℕ} {h : ℤ}
    (loc : Located c e ed ts) (checked : Supported D ts p h) :
    ∃ a : Offer D c ed,a.slots=ts.map PrefixEdge.slot ∧ a.ceiling=h := by
  let embed := (Fin.castLEEmb (width_le loc)).trans e
  have cp (t : Fin D.count) : embed (core D ts t)=c t := by
    obtain ⟨j,hj,he⟩ := loc.1 t
    exact (congrArg e (Fin.ext hj.symm)).trans he
  have ep (t : PrefixEdge) (ht : t∈ts) :
      embed (position D ts t.head)=(ed t.slot).1 ∧ embed (position D ts t.tail)=(ed t.slot).2 := by
    obtain ⟨i,j,hi,hj,a,b⟩ := loc.2 t ht
    obtain ⟨h₁,h₂⟩ := sizes (D:=D) ht
    exact ⟨(congrArg e (Fin.ext ((Nat.mod_eq_of_lt h₁).trans hi.symm))).trans a,
      (congrArg e (Fin.ext ((Nat.mod_eq_of_lt h₂).trans hj.symm))).trans b⟩
  have point (w : Word n) (i : State) : listedScore D c ed (ts.map PrefixEdge.slot) p w i =
      localScore D ts p (SevenProduct.restrict embed w) i := by
    have bitEq : SevenProduct.restrict c w=
        SevenProduct.restrict (core D ts) (SevenProduct.restrict embed w) := by
      funext t
      exact congrArg w (cp t).symm
    simp only [listedScore,localScore,List.map_map,bitEq]
    congr 3
    apply List.map_congr_left
    intro t ht
    simp only [Function.comp_apply,SevenProduct.restrict,(ep t ht).1,(ep t ht).2]
  have eq (w : Word n) : listedSupport D c ed (ts.map PrefixEdge.slot) p w=
      localSupport D ts p (SevenProduct.restrict embed w) := by
    unfold listedSupport localSupport
    rw [funext (point w)]
  have integrate :
      (∑ w,listedSupport D c ed (ts.map PrefixEdge.slot) p w)*(inputCount (width D ts):ℤ)=
        (∑ w,localSupport D ts p w)*(inputCount n:ℤ) := by
    simp only [eq]
    exact sum_visible embed false (localSupport D ts p)
  refine ⟨⟨ts.map PrefixEdge.slot,p,h,checked.1,?_⟩,rfl,rfl⟩
  have pos : (0:ℤ) < inputCount (width D ts) := by unfold inputCount; positivity
  apply (le_of_mul_le_mul_right ?_ pos)
  have scaled := mul_le_mul_of_nonneg_right checked.2 (Int.natCast_nonneg (inputCount n))
  linear_combination scaled+5*unit*integrate

end Levine.BookPair.PriceSearch
