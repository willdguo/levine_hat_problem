import Levine.RankEightTetrahedronTransform

namespace Levine.RankEight.Tetrahedron

set_option maxHeartbeats 40000000
set_option maxRecDepth 32768

def BoundAt (z : ℕ) : Prop := 0 < exterior .tetrahedron z → 0 < syndrome .tetrahedron z →
  spectrum z ≤ upper .tetrahedron (syndrome .tetrahedron z) (exterior .tetrahedron z)

instance (z) : Decidable (BoundAt z) := by unfold BoundAt; infer_instance

def PairsAt (z : ℕ) : Prop :=
  ∀ c ∈ [9,10,13,14], let s := syndrome .tetrahedron z; let b := exterior .tetrahedron z
    0 < b → pairedSyndrome s = true → 0 < exterior .tetrahedron (z ^^^ c) →
    let p := spectrum z + spectrum (z ^^^ c)
    p ≤ (if s=3 then 86 else 82) ∧ (60 < p → exceptional b = true)

instance (z) : Decidable (PairsAt z) := by unfold PairsAt; infer_instance

private def entry (z : ℕ) : Bool := decide (BoundAt z ∧ PairsAt z)
private def block (b : ℕ) : Bool := (List.range 64).all (fun i => entry (64*b+i))

private theorem check0 : block 0=true := by decide +kernel
private theorem check1 : block 1=true := by decide +kernel
private theorem check2 : block 2=true := by decide +kernel
private theorem check3 : block 3=true := by decide +kernel
private theorem check4 : block 4=true := by decide +kernel
private theorem check5 : block 5=true := by decide +kernel
private theorem check6 : block 6=true := by decide +kernel
private theorem check7 : block 7=true := by decide +kernel
private theorem check8 : block 8=true := by decide +kernel
private theorem check9 : block 9=true := by decide +kernel
private theorem check10 : block 10=true := by decide +kernel
private theorem check11 : block 11=true := by decide +kernel
private theorem check12 : block 12=true := by decide +kernel
private theorem check13 : block 13=true := by decide +kernel
private theorem check14 : block 14=true := by decide +kernel
private theorem check15 : block 15=true := by decide +kernel
private theorem check16 : block 16=true := by decide +kernel
private theorem check17 : block 17=true := by decide +kernel
private theorem check18 : block 18=true := by decide +kernel
private theorem check19 : block 19=true := by decide +kernel
private theorem check20 : block 20=true := by decide +kernel
private theorem check21 : block 21=true := by decide +kernel
private theorem check22 : block 22=true := by decide +kernel
private theorem check23 : block 23=true := by decide +kernel
private theorem check24 : block 24=true := by decide +kernel
private theorem check25 : block 25=true := by decide +kernel
private theorem check26 : block 26=true := by decide +kernel
private theorem check27 : block 27=true := by decide +kernel
private theorem check28 : block 28=true := by decide +kernel
private theorem check29 : block 29=true := by decide +kernel
private theorem check30 : block 30=true := by decide +kernel
private theorem check31 : block 31=true := by decide +kernel
private theorem check32 : block 32=true := by decide +kernel
private theorem check33 : block 33=true := by decide +kernel
private theorem check34 : block 34=true := by decide +kernel
private theorem check35 : block 35=true := by decide +kernel
private theorem check36 : block 36=true := by decide +kernel
private theorem check37 : block 37=true := by decide +kernel
private theorem check38 : block 38=true := by decide +kernel
private theorem check39 : block 39=true := by decide +kernel
private theorem check40 : block 40=true := by decide +kernel
private theorem check41 : block 41=true := by decide +kernel
private theorem check42 : block 42=true := by decide +kernel
private theorem check43 : block 43=true := by decide +kernel
private theorem check44 : block 44=true := by decide +kernel
private theorem check45 : block 45=true := by decide +kernel
private theorem check46 : block 46=true := by decide +kernel
private theorem check47 : block 47=true := by decide +kernel
private theorem check48 : block 48=true := by decide +kernel
private theorem check49 : block 49=true := by decide +kernel
private theorem check50 : block 50=true := by decide +kernel
private theorem check51 : block 51=true := by decide +kernel
private theorem check52 : block 52=true := by decide +kernel
private theorem check53 : block 53=true := by decide +kernel
private theorem check54 : block 54=true := by decide +kernel
private theorem check55 : block 55=true := by decide +kernel
private theorem check56 : block 56=true := by decide +kernel
private theorem check57 : block 57=true := by decide +kernel
private theorem check58 : block 58=true := by decide +kernel
private theorem check59 : block 59=true := by decide +kernel
private theorem check60 : block 60=true := by decide +kernel
private theorem check61 : block 61=true := by decide +kernel
private theorem check62 : block 62=true := by decide +kernel
private theorem check63 : block 63=true := by decide +kernel

private theorem blocks : ∀ b : Fin 64, block b.val=true := by
  intro b
  fin_cases b
  · exact check0
  · exact check1
  · exact check2
  · exact check3
  · exact check4
  · exact check5
  · exact check6
  · exact check7
  · exact check8
  · exact check9
  · exact check10
  · exact check11
  · exact check12
  · exact check13
  · exact check14
  · exact check15
  · exact check16
  · exact check17
  · exact check18
  · exact check19
  · exact check20
  · exact check21
  · exact check22
  · exact check23
  · exact check24
  · exact check25
  · exact check26
  · exact check27
  · exact check28
  · exact check29
  · exact check30
  · exact check31
  · exact check32
  · exact check33
  · exact check34
  · exact check35
  · exact check36
  · exact check37
  · exact check38
  · exact check39
  · exact check40
  · exact check41
  · exact check42
  · exact check43
  · exact check44
  · exact check45
  · exact check46
  · exact check47
  · exact check48
  · exact check49
  · exact check50
  · exact check51
  · exact check52
  · exact check53
  · exact check54
  · exact check55
  · exact check56
  · exact check57
  · exact check58
  · exact check59
  · exact check60
  · exact check61
  · exact check62
  · exact check63

theorem bounds (z : Fin 4096) : BoundAt z ∧ PairsAt z := by
  let b : Fin 64 := ⟨z.val/64,by have := z.isLt; omega⟩
  have h := List.all_eq_true.mp (blocks b) (z.val%64) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  have eq : 64*b.val+z.val%64=z.val := by dsimp [b]; omega
  rw [eq] at h
  exact of_decide_eq_true h

end Levine.RankEight.Tetrahedron
