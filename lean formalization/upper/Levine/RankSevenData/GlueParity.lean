import Levine.RankEightFourier

/-! The projected noncore stars determine which exterior slots can use two
core hats. The parity of the number of noncore endpoints determines which
of the remaining slots use one core hat. This lets a certificate range over
a small cube of edge subsets, independently of the ambient number of hats. -/

namespace Levine.RankSeven.GlueParity

open Anchor Quotient GraphicMinor RankEight.Fourier Finset
open scoped BigOperators Classical

def star {t n : ℕ} (left right : Fin t → Fin n) (a : Fin n) : Cube t :=
  fun j => (if a=left j then 1 else 0) + (if a=right j then 1 else 0)

def projected {t n : ℕ} (left right : Fin t → Fin n) (old : Finset (Fin n)) : Submodule Bit (Cube t) where
  carrier := {u | ∀ a, a∉old → pairing (star left right a) u=0}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy a ha
    rw [map_add,hx a ha,hy a ha,add_zero]
  smul_mem' := by
    intro r x hx a ha
    rw [map_smul,hx a ha,smul_zero]

def singles {t n : ℕ} (left right : Fin t → Fin n) (old : Finset (Fin n)) : Cube t :=
  fun j => if decide (left j∈old) != decide (right j∈old) then 1 else 0

theorem units {t n : ℕ} (left right : Fin t → Fin n) (old : Finset (Fin n))
    (different : ∀ j,left j≠right j) (j : Fin t) :
    coordinate j ∈ projected left right old ↔ left j∈old ∧ right j∈old := by
  change (∀ a, a∉old → pairing (star left right a) (coordinate j)=0) ↔ _
  simp only [pairing_coordinate]
  constructor
  · intro zero
    constructor
    · by_contra absent
      have h:=zero (left j) absent
      simp [star,different] at h
    · by_contra absent
      have h:=zero (right j) absent
      simp [star,(different j).symm] at h
  · rintro ⟨a,b⟩ x outside
    have l : x≠left j := fun e=>outside (e ▸ a)
    have r : x≠right j := fun e=>outside (e ▸ b)
    simp [star,l,r]

private theorem sum_stars {t n : ℕ} (left right : Fin t → Fin n) (old : Finset (Fin n)) :
    (∑ a ∈ univ.filter (fun a=>a∉old), star left right a)=singles left right old := by
  funext j
  simp only [Finset.sum_apply,star,Finset.sum_add_distrib]
  by_cases h:left j∈old <;> by_cases g:right j∈old <;> simp [singles,h,g] <;> decide

theorem even {t n : ℕ} (left right : Fin t → Fin n) (old : Finset (Fin n))
    (u : Cube t) (member : u∈projected left right old) :
    dot (singles left right old) u=0 := by
  rw [←sum_stars]
  change dual (∑ a∈univ.filter (fun a=>a∉old),star left right a) u=0
  rw [map_sum,LinearMap.sum_apply]
  apply sum_eq_zero
  intro a ha
  exact member a (mem_filter.mp ha).2

def oldCount {t n : ℕ} (left right : Fin t → Fin n) (old : Finset (Fin n)) (j : Fin t) : ℕ :=
  (if left j∈old then 1 else 0)+(if right j∈old then 1 else 0)

theorem capacity {t n : ℕ} (left right : Fin t → Fin n) (old : Finset (Fin n))
    (different : ∀ j,left j≠right j) (j : Fin t) :
    oldCount left right old j =
      if coordinate j∈projected left right old then 2 else if singles left right old j=1 then 1 else 0 := by
  rw [show (coordinate j∈projected left right old) = (left j∈old ∧ right j∈old) by
    exact propext (units left right old different j)]
  by_cases a:left j∈old <;> by_cases b:right j∈old <;> simp [oldCount,singles,a,b]

end Levine.RankSeven.GlueParity
