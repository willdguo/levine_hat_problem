import Levine.SevenProductCubeData

/-! The thirty surviving charts have eleven distinct systems of costs and
product signs up to changes of the seven hat names and the eight slot names.
Every proposed correspondence is checked on its thirty-two frequencies. -/

namespace Levine.SevenProduct.SymmetryData
open CutSpace FiniteGame
set_option maxRecDepth 65536
set_option maxHeartbeats 60000000

def prototype : Fin 30 → Fin 30 := ![0, 0, 2, 2, 4, 4, 6, 6, 8, 8, 10, 10, 12, 12, 0, 0, 16, 16, 4, 4, 20, 20, 8, 8, 24, 24, 12, 12, 28, 28]

private def hatBits : Fin 30 → ℕ := ![
  0x1ac688,
  0x1ac688,
  0x1ac688,
  0x1ac688,
  0x1ac688,
  0x1ac688,
  0x1ac688,
  0x1ac688,
  0x1ac688,
  0x1ac688,
  0x1ac688,
  0x1ac688,
  0x1ac688,
  0x1ac688,
  0x12e688,
  0x12e688,
  0x1ac688,
  0x1ac688,
  0x12e688,
  0x12e688,
  0x1ac688,
  0x1ac688,
  0x12e688,
  0x12e688,
  0x1ac688,
  0x1ac688,
  0x12e688,
  0x12e688,
  0x1ac688,
  0x1ac688]

def hat (k : Fin 30) (i : Fin 7) : Fin 7 := Fin.ofNat 7 (((hatBits k) >>> (3*i.val))%8)

private def slotBits : Fin 30 → ℕ := ![
  0xfac688,
  0xfac688,
  0xfac688,
  0xfac688,
  0xfac688,
  0xde54c1,
  0xfac688,
  0xfac688,
  0xfac688,
  0xb3e21a,
  0xfac688,
  0xfac688,
  0xfac688,
  0xde54c1,
  0xf59d10,
  0xf59d10,
  0xfac688,
  0x688fac,
  0x7cd584,
  0xee9ca0,
  0xfac688,
  0x688fac,
  0x67d434,
  0xf59d10,
  0xfac688,
  0x688fac,
  0xecdc84,
  0x7e95a0,
  0xfac688,
  0x688fac]

def slot (k : Fin 30) (i : Fin 8) : Fin 8 := Fin.ofNat 8 (((slotBits k) >>> (3*i.val))%8)

private def frequencyBits : Fin 30 → ℕ := ![
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0x7f9bc5e9383b8ac1a828fdbb4dcb30b9aa498a20,
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0x7bbbc5ab38399ac18928ffab4dea30bd8a49c820,
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0x7f9bc5e9383b8ac1a828fdbb4dcb30b9aa498a20,
  0xfefdaee7987adca6a588bced2ac69038cc228480,
  0xfefdaee7987adca6a588bced2ac69038cc228480,
  0xf98bcd8b387b9ac5a928bdab49ca303fba41e820,
  0x7b9acd8b38398a45a928ffbbc9ca30bdab41e820,
  0x7ada9f6b98fefb97298838ca1b4a90bceb130880,
  0x38ca1f6b987ada972988bceb1b4a90fefb930880,
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0x7b9acdeb38398a45a928ffbbc9ca30bdab418820,
  0x7adcaee798fefda6a58838cc2ac690bced228480,
  0x38cc2ee7987adca6a588bced2ac690fefda28480,
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0x7b9acdeb38398a45a928ffbbc9ca30bdab418820,
  0x6a5ebf6b98ee7fb72988284e3b4a90ac6f330880,
  0x284e3f6b986a5eb72988ac6f3b4a90ee7fb30880,
  0xffbbcdeb387b9ac5a928bdab49ca30398a418820,
  0x7b9acdeb38398a45a928ffbbc9ca30bdab418820]

def frequency (k : Fin 30) (i : Fin 32) : Fin 32 := Fin.ofNat 32 (((frequencyBits k) >>> (5*i.val))%32)

theorem bijective_hat : ∀ k,Function.Bijective (hat k) := by decide +kernel
theorem bijective_slot : ∀ k,Function.Bijective (slot k) := by decide +kernel

def check (k : Fin 30) : Bool :=
  (List.finRange 32).all fun j =>
    (List.finRange 8).all (fun u => phase u (frequency k j)==phase (slot k u) j) &&
    (List.finRange 7).all (fun u => cubeCoefficient (prototype k) (frequency k j) u==cubeCoefficient k j (hat k u))

private theorem c00 : check 0=true := by decide +kernel
private theorem c01 : check 1=true := by decide +kernel
private theorem c02 : check 2=true := by decide +kernel
private theorem c03 : check 3=true := by decide +kernel
private theorem c04 : check 4=true := by decide +kernel
private theorem c05 : check 5=true := by decide +kernel
private theorem c06 : check 6=true := by decide +kernel
private theorem c07 : check 7=true := by decide +kernel
private theorem c08 : check 8=true := by decide +kernel
private theorem c09 : check 9=true := by decide +kernel
private theorem c10 : check 10=true := by decide +kernel
private theorem c11 : check 11=true := by decide +kernel
private theorem c12 : check 12=true := by decide +kernel
private theorem c13 : check 13=true := by decide +kernel
private theorem c14 : check 14=true := by decide +kernel
private theorem c15 : check 15=true := by decide +kernel
private theorem c16 : check 16=true := by decide +kernel
private theorem c17 : check 17=true := by decide +kernel
private theorem c18 : check 18=true := by decide +kernel
private theorem c19 : check 19=true := by decide +kernel
private theorem c20 : check 20=true := by decide +kernel
private theorem c21 : check 21=true := by decide +kernel
private theorem c22 : check 22=true := by decide +kernel
private theorem c23 : check 23=true := by decide +kernel
private theorem c24 : check 24=true := by decide +kernel
private theorem c25 : check 25=true := by decide +kernel
private theorem c26 : check 26=true := by decide +kernel
private theorem c27 : check 27=true := by decide +kernel
private theorem c28 : check 28=true := by decide +kernel
private theorem c29 : check 29=true := by decide +kernel

private theorem all (k : Fin 30) : check k=true := by
  fin_cases k
  · exact c00
  · exact c01
  · exact c02
  · exact c03
  · exact c04
  · exact c05
  · exact c06
  · exact c07
  · exact c08
  · exact c09
  · exact c10
  · exact c11
  · exact c12
  · exact c13
  · exact c14
  · exact c15
  · exact c16
  · exact c17
  · exact c18
  · exact c19
  · exact c20
  · exact c21
  · exact c22
  · exact c23
  · exact c24
  · exact c25
  · exact c26
  · exact c27
  · exact c28
  · exact c29

theorem preserves_sign (k : Fin 30) (u : Square) (j : State) :
    phase u (frequency k j)=phase (slot k u) j := by
  have hj := List.all_eq_true.mp (all k) j (List.mem_finRange j)
  simp only [Bool.and_eq_true] at hj
  exact beq_iff_eq.mp (List.all_eq_true.mp hj.1 u (List.mem_finRange u))

theorem preserves_coefficient (k : Fin 30) (j : State) (u : Fin 7) :
    cubeCoefficient (prototype k) (frequency k j) u=cubeCoefficient k j (hat k u) := by
  have hj := List.all_eq_true.mp (all k) j (List.mem_finRange j)
  simp only [Bool.and_eq_true] at hj
  exact beq_iff_eq.mp (List.all_eq_true.mp hj.2 u (List.mem_finRange u))

end Levine.SevenProduct.SymmetryData
