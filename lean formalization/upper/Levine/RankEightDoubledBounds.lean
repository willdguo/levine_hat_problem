import Levine.RankEightDoubledTransform

namespace Levine.RankEight.Doubled

set_option maxHeartbeats 40000000
set_option maxRecDepth 32768

def BoundAt (z : ℕ) : Prop := 0 < exterior .doubled z → 0 < syndrome .doubled z →
  spectrum z ≤ upper .doubled (syndrome .doubled z) (exterior .doubled z)

instance (z) : Decidable (BoundAt z) := by unfold BoundAt; infer_instance

private def entry (z : ℕ) : Bool := decide (BoundAt z)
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

private theorem blocks : ∀ b : Fin 32, block b.val=true := by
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

theorem bounds (z : Fin 2048) : BoundAt z := by
  let b : Fin 32 := ⟨z.val/64,by have := z.isLt; omega⟩
  have h := List.all_eq_true.mp (blocks b) (z.val%64) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  have eq : 64*b.val+z.val%64=z.val := by dsimp [b]; omega
  rw [eq] at h
  exact of_decide_eq_true h

end Levine.RankEight.Doubled
