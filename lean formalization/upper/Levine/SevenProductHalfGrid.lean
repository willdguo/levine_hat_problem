import Levine.SevenProductHalfCore

/-! The bit mask for each of the 211 envelopes agrees with its explicit
list of cost rows. Only these listed rows require a packed inequality. -/
namespace Levine.SevenProduct.EnvelopeProof
open CutSpace FiniteGame Finset
open scoped BigOperators Classical
set_option maxRecDepth 65536
set_option maxHeartbeats 24000000

private theorem part00 : part 0=true := by decide +kernel
private theorem part01 : part 10=true := by decide +kernel
private theorem part02 : part 20=true := by decide +kernel
private theorem part03 : part 30=true := by decide +kernel
private theorem part04 : part 40=true := by decide +kernel
private theorem part05 : part 50=true := by decide +kernel
private theorem part06 : part 60=true := by decide +kernel
private theorem part07 : part 70=true := by decide +kernel
private theorem part08 : part 80=true := by decide +kernel
private theorem part09 : part 90=true := by decide +kernel
private theorem part10 : part 100=true := by decide +kernel
private theorem part11 : part 110=true := by decide +kernel
private theorem part12 : part 120=true := by decide +kernel
private theorem part13 : part 130=true := by decide +kernel
private theorem part14 : part 140=true := by decide +kernel
private theorem part15 : part 150=true := by decide +kernel
private theorem part16 : part 160=true := by decide +kernel
private theorem part17 : part 170=true := by decide +kernel
private theorem part18 : part 180=true := by decide +kernel
private theorem part19 : part 190=true := by decide +kernel
private theorem part20 : part 200=true := by decide +kernel
private theorem part21 : part 210=true := by decide +kernel
private theorem allRows (a : Fin 211) : rowOK a=true := by
  let d : Fin 22 := ⟨a.val/10,by have h := a.isLt;omega⟩
  have all (x : Fin 22) : part (10*x.val)=true := by
    fin_cases x
    · exact part00
    · exact part01
    · exact part02
    · exact part03
    · exact part04
    · exact part05
    · exact part06
    · exact part07
    · exact part08
    · exact part09
    · exact part10
    · exact part11
    · exact part12
    · exact part13
    · exact part14
    · exact part15
    · exact part16
    · exact part17
    · exact part18
    · exact part19
    · exact part20
    · exact part21
  have elem := List.all_eq_true.mp (all d) (a.val%10) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  have eq : 10*d.val+a.val%10=a.val := by dsimp [d]; omega
  simpa only [eq,dif_pos a.isLt] using elem

theorem cell_of_permits (a : Fin 211) (r : Fin 89) (h : permits a r=true) : cell a r=true := by
  have all := allRows a
  simp only [rowOK,Bool.and_eq_true,beq_iff_eq] at all
  apply List.all_eq_true.mp all.2 r
  apply (bit_in _ _).mp
  rw [all.1]
  exact h

end Levine.SevenProduct.EnvelopeProof
