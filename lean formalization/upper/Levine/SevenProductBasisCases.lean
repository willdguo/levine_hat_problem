import Levine.SevenProductBasisKey

/-! The 4,096 ordered triples are screened using the intersection key.
A residue modulo 51 picks the only published key that can match, and
the full integer key is then compared. -/

namespace Levine.SevenProduct.Bases
open Anchor CutSpace FiniteGame
open scoped BigOperators Classical

set_option maxRecDepth 65536
set_option maxHeartbeats 60000000

theorem key_correct : ∀ k : Slot, shapeKey (preferred k).oldEdges=key k := by decide +kernel

private def group (n : ℕ) : Slot := (#[7, 0, 0, 0, 0, 0, 0, 9, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 5, 0, 0, 1, 0, 0, 0, 0, 0, 8, 12, 14, 0, 0, 0, 13, 2, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0] : Array Slot)[n%51]!

private theorem representatives : ∀ k : Slot,
    key (group (key k))=key k ∧ possible (group (key k))=possible k := by decide +kernel

def tripOK (t : Triple) : Bool :=
  if tripleValid t then
    let a := fastKey t
    let k := group a
    if key k=a then (possible k).any (fun p => p.2==t) else true
  else true

def checkedBlock (a : Fin 64) : Bool :=
  (List.finRange 64).all fun b => tripOK (Fin.ofNat 4096 (64*a.val+b.val))

private theorem b00 : checkedBlock 0=true := by decide +kernel
private theorem b01 : checkedBlock 1=true := by decide +kernel
private theorem b02 : checkedBlock 2=true := by decide +kernel
private theorem b03 : checkedBlock 3=true := by decide +kernel
private theorem b04 : checkedBlock 4=true := by decide +kernel
private theorem b05 : checkedBlock 5=true := by decide +kernel
private theorem b06 : checkedBlock 6=true := by decide +kernel
private theorem b07 : checkedBlock 7=true := by decide +kernel
private theorem b08 : checkedBlock 8=true := by decide +kernel
private theorem b09 : checkedBlock 9=true := by decide +kernel
private theorem b10 : checkedBlock 10=true := by decide +kernel
private theorem b11 : checkedBlock 11=true := by decide +kernel
private theorem b12 : checkedBlock 12=true := by decide +kernel
private theorem b13 : checkedBlock 13=true := by decide +kernel
private theorem b14 : checkedBlock 14=true := by decide +kernel
private theorem b15 : checkedBlock 15=true := by decide +kernel
private theorem b16 : checkedBlock 16=true := by decide +kernel
private theorem b17 : checkedBlock 17=true := by decide +kernel
private theorem b18 : checkedBlock 18=true := by decide +kernel
private theorem b19 : checkedBlock 19=true := by decide +kernel
private theorem b20 : checkedBlock 20=true := by decide +kernel
private theorem b21 : checkedBlock 21=true := by decide +kernel
private theorem b22 : checkedBlock 22=true := by decide +kernel
private theorem b23 : checkedBlock 23=true := by decide +kernel
private theorem b24 : checkedBlock 24=true := by decide +kernel
private theorem b25 : checkedBlock 25=true := by decide +kernel
private theorem b26 : checkedBlock 26=true := by decide +kernel
private theorem b27 : checkedBlock 27=true := by decide +kernel
private theorem b28 : checkedBlock 28=true := by decide +kernel
private theorem b29 : checkedBlock 29=true := by decide +kernel
private theorem b30 : checkedBlock 30=true := by decide +kernel
private theorem b31 : checkedBlock 31=true := by decide +kernel
private theorem b32 : checkedBlock 32=true := by decide +kernel
private theorem b33 : checkedBlock 33=true := by decide +kernel
private theorem b34 : checkedBlock 34=true := by decide +kernel
private theorem b35 : checkedBlock 35=true := by decide +kernel
private theorem b36 : checkedBlock 36=true := by decide +kernel
private theorem b37 : checkedBlock 37=true := by decide +kernel
private theorem b38 : checkedBlock 38=true := by decide +kernel
private theorem b39 : checkedBlock 39=true := by decide +kernel
private theorem b40 : checkedBlock 40=true := by decide +kernel
private theorem b41 : checkedBlock 41=true := by decide +kernel
private theorem b42 : checkedBlock 42=true := by decide +kernel
private theorem b43 : checkedBlock 43=true := by decide +kernel
private theorem b44 : checkedBlock 44=true := by decide +kernel
private theorem b45 : checkedBlock 45=true := by decide +kernel
private theorem b46 : checkedBlock 46=true := by decide +kernel
private theorem b47 : checkedBlock 47=true := by decide +kernel
private theorem b48 : checkedBlock 48=true := by decide +kernel
private theorem b49 : checkedBlock 49=true := by decide +kernel
private theorem b50 : checkedBlock 50=true := by decide +kernel
private theorem b51 : checkedBlock 51=true := by decide +kernel
private theorem b52 : checkedBlock 52=true := by decide +kernel
private theorem b53 : checkedBlock 53=true := by decide +kernel
private theorem b54 : checkedBlock 54=true := by decide +kernel
private theorem b55 : checkedBlock 55=true := by decide +kernel
private theorem b56 : checkedBlock 56=true := by decide +kernel
private theorem b57 : checkedBlock 57=true := by decide +kernel
private theorem b58 : checkedBlock 58=true := by decide +kernel
private theorem b59 : checkedBlock 59=true := by decide +kernel
private theorem b60 : checkedBlock 60=true := by decide +kernel
private theorem b61 : checkedBlock 61=true := by decide +kernel
private theorem b62 : checkedBlock 62=true := by decide +kernel
private theorem b63 : checkedBlock 63=true := by decide +kernel

private theorem blocks (i : Fin 64) : checkedBlock i=true := by
  fin_cases i
  · exact b00
  · exact b01
  · exact b02
  · exact b03
  · exact b04
  · exact b05
  · exact b06
  · exact b07
  · exact b08
  · exact b09
  · exact b10
  · exact b11
  · exact b12
  · exact b13
  · exact b14
  · exact b15
  · exact b16
  · exact b17
  · exact b18
  · exact b19
  · exact b20
  · exact b21
  · exact b22
  · exact b23
  · exact b24
  · exact b25
  · exact b26
  · exact b27
  · exact b28
  · exact b29
  · exact b30
  · exact b31
  · exact b32
  · exact b33
  · exact b34
  · exact b35
  · exact b36
  · exact b37
  · exact b38
  · exact b39
  · exact b40
  · exact b41
  · exact b42
  · exact b43
  · exact b44
  · exact b45
  · exact b46
  · exact b47
  · exact b48
  · exact b49
  · exact b50
  · exact b51
  · exact b52
  · exact b53
  · exact b54
  · exact b55
  · exact b56
  · exact b57
  · exact b58
  · exact b59
  · exact b60
  · exact b61
  · exact b62
  · exact b63

theorem belongs (k : Slot) (t : Triple) (ht : tripleValid t=true)
    (same : shapeKey (tripleEdges t)=key k) : ∃ l, (l,t)∈possible k := by
  let a : Fin 64 := ⟨t.val/64,by omega⟩
  let b : Fin 64 := ⟨t.val%64,Nat.mod_lt _ (by decide)⟩
  have h0 := List.all_eq_true.mp (blocks a) b (List.mem_finRange b)
  have e : Fin.ofNat 4096 (64*a.val+b.val)=t := by
    apply Fin.ext
    change (64*(t.val/64)+t.val%64)%4096=t.val
    omega
  change tripOK (Fin.ofNat 4096 (64*a.val+b.val))=true at h0
  rw [e] at h0
  have ⟨keyRep,listRep⟩ := representatives k
  simp only [tripOK,ht,if_true,fastKey_eq,same,keyRep,listRep] at h0
  obtain ⟨⟨l,i⟩,hp,hi⟩ := List.any_eq_true.mp h0
  exact ⟨l,(beq_iff_eq.mp hi : i=t) ▸ hp⟩

end Levine.SevenProduct.Bases
