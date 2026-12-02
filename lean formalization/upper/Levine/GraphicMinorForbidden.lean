import Levine.GraphicMinorCodes

/-! Once all four unit columns occur, four further labels together with
zero have exactly 25 possible maximal pair-difference masks. Each
mask is represented by one explicit four-tuple, and all 65,536 ordered
four-tuples are checked. None contains the seven dual-Fano columns. -/

namespace Levine.GraphicMinor.Forbidden

open Codes

set_option maxRecDepth 32768
set_option maxHeartbeats 32000000

def mask (a b c d : Code 4) : ℕ :=
  1 ||| 2^a.val ||| 2^b.val ||| 2^c.val ||| 2^d.val |||
    2^(a.val ^^^ b.val) ||| 2^(a.val ^^^ c.val) ||| 2^(a.val ^^^ d.val) |||
    2^(b.val ^^^ c.val) ||| 2^(b.val ^^^ d.val) ||| 2^(c.val ^^^ d.val)

def units (m : ℕ) := m.testBit 1 && m.testBit 2 && m.testBit 4 && m.testBit 8

def seven (m : ℕ) := units m && m.testBit 7 && m.testBit 11 && m.testBit 13

def roster : List ℕ :=
  [0x177f, 0x1bbf, 0x1ddf, 0x27bf, 0x2b7f, 0x35f7, 0x3f57, 0x47df, 0x4d7f, 0x53f7, 0x5f37, 0x717f, 0x771f, 0x8bdf, 0x8dbf, 0xa3f7, 0xaf37, 0xb1bf, 0xbb1f, 0xc5f7, 0xcf57, 0xd1df, 0xdd1f, 0xf357, 0xf537]

def examples : List (Fin 4 → Code 4) :=
  [![1, 2, 4, 8],
   ![1, 2, 5, 9],
   ![1, 2, 6, 10],
   ![1, 2, 5, 8],
   ![1, 2, 4, 9],
   ![1, 4, 6, 12],
   ![1, 8, 10, 12],
   ![1, 2, 6, 8],
   ![1, 2, 4, 10],
   ![1, 4, 6, 8],
   ![1, 4, 8, 10],
   ![1, 2, 4, 12],
   ![1, 2, 8, 12],
   ![1, 2, 6, 9],
   ![1, 2, 5, 10],
   ![1, 4, 6, 9],
   ![1, 4, 9, 11],
   ![1, 2, 5, 13],
   ![1, 2, 9, 13],
   ![1, 4, 6, 14],
   ![1, 8, 10, 14],
   ![1, 2, 6, 14],
   ![1, 2, 10, 14],
   ![1, 8, 12, 14],
   ![1, 4, 12, 14]]

theorem realized : examples.map (fun b => mask (b 0) (b 1) (b 2) (b 3)) = roster := by decide

theorem count : roster.length = 25 := by decide

theorem distinct : roster.Nodup := by decide

def accepted (m : ℕ) := !units m || roster.contains m

private theorem part0 : ∀ b c d : Code 4, accepted (mask 0 b c d) = true := by decide

private theorem part1 : ∀ b c d : Code 4, accepted (mask 1 b c d) = true := by decide

private theorem part2 : ∀ b c d : Code 4, accepted (mask 2 b c d) = true := by decide

private theorem part3 : ∀ b c d : Code 4, accepted (mask 3 b c d) = true := by decide

private theorem part4 : ∀ b c d : Code 4, accepted (mask 4 b c d) = true := by decide

private theorem part5 : ∀ b c d : Code 4, accepted (mask 5 b c d) = true := by decide

private theorem part6 : ∀ b c d : Code 4, accepted (mask 6 b c d) = true := by decide

private theorem part7 : ∀ b c d : Code 4, accepted (mask 7 b c d) = true := by decide

private theorem part8 : ∀ b c d : Code 4, accepted (mask 8 b c d) = true := by decide

private theorem part9 : ∀ b c d : Code 4, accepted (mask 9 b c d) = true := by decide

private theorem part10 : ∀ b c d : Code 4, accepted (mask 10 b c d) = true := by decide

private theorem part11 : ∀ b c d : Code 4, accepted (mask 11 b c d) = true := by decide

private theorem part12 : ∀ b c d : Code 4, accepted (mask 12 b c d) = true := by decide

private theorem part13 : ∀ b c d : Code 4, accepted (mask 13 b c d) = true := by decide

private theorem part14 : ∀ b c d : Code 4, accepted (mask 14 b c d) = true := by decide

private theorem part15 : ∀ b c d : Code 4, accepted (mask 15 b c d) = true := by decide

theorem checked (a b c d : Code 4) : accepted (mask a b c d) = true := by
  fin_cases a
  · exact part0 b c d
  · exact part1 b c d
  · exact part2 b c d
  · exact part3 b c d
  · exact part4 b c d
  · exact part5 b c d
  · exact part6 b c d
  · exact part7 b c d
  · exact part8 b c d
  · exact part9 b c d
  · exact part10 b c d
  · exact part11 b c d
  · exact part12 b c d
  · exact part13 b c d
  · exact part14 b c d
  · exact part15 b c d

theorem covers (a b c d : Code 4) (hu : units (mask a b c d) = true) : mask a b c d ∈ roster := by
  have h := checked a b c d
  simpa [accepted, hu] using h

theorem roster_no_seven {m : ℕ} (hm : m ∈ roster) : seven m = false := by
  have h : roster.all (fun x => !seven x) = true := by decide
  have hh := List.all_eq_true.mp h m hm
  cases e : seven m <;> simp_all

theorem impossible (a b c d : Code 4) : seven (mask a b c d) = false := by
  by_contra he
  have h : seven (mask a b c d) = true := by cases z : seven (mask a b c d) <;> simp_all
  have u := (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp h).1).1).1
  exact he (roster_no_seven (covers a b c d u))

end Levine.GraphicMinor.Forbidden
