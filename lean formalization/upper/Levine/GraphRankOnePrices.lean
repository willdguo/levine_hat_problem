import Levine.GraphRankOneCanonical
import Levine.GraphRankOneUnsigned
import Levine.GraphRankOnePlacement

/-! Local unsigned prices on fourteen graph shapes and the normal weights
used for the two signed checks. The table bounds each cut for all sixteen
formal labels; the cutoff is checked with integer arithmetic. -/

namespace Levine.GraphRankOne

open GraphPrice Anchor CutSpace FiniteGame
open scoped BigOperators

structure Priced (s : List ℕ) where
  row : Row s.length
  positive : 0 < row.normalSum
  correct : row.correct
  names : GraphRankOne.names s row

def Covered (s : List ℕ) : Prop := ∀ {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit),
  Carries s i j → ¬GraphRelabel.High i j f

structure Unsigned {k : ℕ} (R : Row k) where
  cap : Fin (2^k) → ℕ
  wordBound : ∀ (x : Fin (2^k)) t, R.hits (fun i => x.val.testBit i.val) t ≤ cap x
  budget : 5*(∑ x, cap x) ≤ 16*R.normalSum*(2^k)

theorem Unsigned.excludes {s : List ℕ} (P : Priced s) (u : Unsigned P.row) : Covered s := by
  intro n i j f hs
  obtain ⟨e,o,hp⟩ := realize P.row P.names hs
  let cap := u.cap ∘ visible s.length
  have hcap (x : Word s.length) (t) : P.row.hits x t ≤ cap x := by
    have hh := u.wordBound (visible _ x) t
    simpa only [visible,binary_bit,Function.comp_apply,cap,Equiv.coe_fn_mk] using hh
  have hb : 5*(∑ x, cap x) ≤ 16*P.row.normalSum*wordCount s.length := by
    rw [show (∑ x, cap x) = ∑ z, u.cap z from (visible s.length).sum_comp u.cap]
    simpa [wordCount,Word] using u.budget
  exact not_high_of_unsigned P.row P.positive P.correct cap hcap hb e i j o hp f

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

def price0 : Priced (canonical 0) where
  row := (⟨![(2,3),(2,3),(0,1),(2,3),(0,1),(0,1),(2,3),(2,4),(3,4),(3,4),(2,4),(3,4),(2,4),(2,4),(3,4)],
    ![1,1,1,0,0,0,0,0,0,0,0,0,0,0,0],
    ![2,2,2,0,2,2,2,0,2,2,2,0,2,2,2]⟩ : Row 5)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap0 : Fin 32 → ℕ := ![0,4,4,0,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,0,4,4,0]
private theorem table0 : ∀ (x : Fin 32) t, price0.row.hits (fun i => x.val.testBit i.val) t ≤ cap0 x := by decide
theorem shape0 : Covered (canonical 0) :=
  Unsigned.excludes price0 ⟨cap0,table0,by decide⟩

def price1 : Priced (canonical 1) where
  row := (⟨![(1,2),(1,2),(0,3),(1,2),(0,3),(0,3),(1,2),(1,3),(2,3),(2,3),(1,3),(2,3),(1,3),(1,3),(2,3)],
    ![1,1,1,0,0,0,0,0,0,0,0,0,0,0,0],
    ![2,2,2,0,2,2,2,0,2,2,2,0,2,2,2]⟩ : Row 4)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap1 : Fin 16 → ℕ := ![0,4,12,12,12,12,12,12,12,12,12,12,12,12,4,0]
private theorem table1 : ∀ (x : Fin 16) t, price1.row.hits (fun i => x.val.testBit i.val) t ≤ cap1 x := by decide
theorem shape1 : Covered (canonical 1) :=
  Unsigned.excludes price1 ⟨cap1,table1,by decide⟩

def price2 : Priced (canonical 2) where
  row := (⟨![(1,2),(1,2),(0,1),(0,3),(2,3),(2,3),(0,3),(0,2),(0,1),(0,1),(0,2),(2,3),(1,3),(1,3),(2,3)],
    ![0,1,0,0,0,1,0,0,1,0,0,0,1,0,0],
    ![2,2,4,2,2,2,2,2,0,4,2,2,2,2,2]⟩ : Row 4)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

def price3 : Priced (canonical 3) where
  row := (⟨![(0,1),(0,1),(1,2),(0,1),(1,2),(1,2),(0,1),(0,2),(1,2),(1,2),(0,2),(1,2),(0,2),(0,2),(1,2)],
    ![1,1,1,0,0,0,0,0,0,0,0,0,0,0,0],
    ![2,2,2,0,2,2,2,0,2,2,2,0,2,2,2]⟩ : Row 3)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap3 : Fin 8 → ℕ := ![0,12,12,12,12,12,12,0]
private theorem table3 : ∀ (x : Fin 8) t, price3.row.hits (fun i => x.val.testBit i.val) t ≤ cap3 x := by decide
theorem shape3 : Covered (canonical 3) :=
  Unsigned.excludes price3 ⟨cap3,table3,by decide⟩

def price4 : Priced (canonical 4) where
  row := (⟨![(1,2),(1,2),(0,1),(1,2),(0,1),(0,1),(0,2),(1,3),(2,3),(2,3),(1,3),(2,3),(1,3),(1,3),(2,3)],
    ![0,0,1,0,1,1,0,0,0,0,0,0,0,0,0],
    ![2,2,2,2,2,2,0,0,2,2,2,2,2,2,0]⟩ : Row 4)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap4 : Fin 16 → ℕ := ![0,4,12,12,12,12,12,12,12,12,12,12,12,12,4,0]
private theorem table4 : ∀ (x : Fin 16) t, price4.row.hits (fun i => x.val.testBit i.val) t ≤ cap4 x := by decide
theorem shape4 : Covered (canonical 4) :=
  Unsigned.excludes price4 ⟨cap4,table4,by decide⟩

def price5 : Priced (canonical 5) where
  row := (⟨![(1,2),(1,2),(0,2),(0,3),(1,3),(1,3),(2,3),(0,2),(0,1),(0,1),(0,2),(2,3),(1,3),(1,3),(2,3)],
    ![1,1,0,0,0,0,0,0,1,1,0,0,0,0,0],
    ![2,2,4,0,2,2,4,2,2,2,2,2,2,2,2]⟩ : Row 4)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap5 : Fin 16 → ℕ := ![0,8,16,12,14,16,18,16,16,18,16,14,12,16,8,0]
private theorem table5 : ∀ (x : Fin 16) t, price5.row.hits (fun i => x.val.testBit i.val) t ≤ cap5 x := by decide
theorem shape5 : Covered (canonical 5) :=
  Unsigned.excludes price5 ⟨cap5,table5,by decide⟩

def price6 : Priced (canonical 6) where
  row := (⟨![(0,1),(0,1),(0,2),(0,1),(0,2),(0,2),(1,2),(0,2),(1,2),(1,2),(0,2),(1,2),(0,2),(0,2),(1,2)],
    ![1,1,1,0,0,0,0,0,0,0,0,0,0,0,0],
    ![2,2,2,0,2,2,2,0,2,2,2,0,2,2,2]⟩ : Row 3)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap6 : Fin 8 → ℕ := ![0,12,12,14,14,12,12,0]
private theorem table6 : ∀ (x : Fin 8) t, price6.row.hits (fun i => x.val.testBit i.val) t ≤ cap6 x := by decide
theorem shape6 : Covered (canonical 6) :=
  Unsigned.excludes price6 ⟨cap6,table6,by decide⟩

def price7 : Priced (canonical 7) where
  row := (⟨![(1,2),(1,2),(0,2),(1,2),(0,2),(0,2),(0,1),(1,3),(0,3),(2,3),(1,3),(2,3),(1,3),(1,3),(2,3)],
    ![0,0,0,0,0,1,0,0,0,0,1,0,1,0,0],
    ![2,2,2,2,2,2,0,2,0,2,2,2,2,0,2]⟩ : Row 4)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap7 : Fin 16 → ℕ := ![0,4,12,12,12,12,12,12,12,12,12,12,12,12,4,0]
private theorem table7 : ∀ (x : Fin 16) t, price7.row.hits (fun i => x.val.testBit i.val) t ≤ cap7 x := by decide
theorem shape7 : Covered (canonical 7) :=
  Unsigned.excludes price7 ⟨cap7,table7,by decide⟩

def price8 : Priced (canonical 8) where
  row := (⟨![(1,2),(1,2),(1,3),(0,3),(0,2),(0,2),(0,1),(0,2),(0,3),(0,1),(0,2),(2,3),(1,3),(1,3),(2,3)],
    ![1,1,0,1,0,0,0,0,0,1,0,0,1,0,0],
    ![2,2,4,2,2,4,4,2,2,2,2,2,4,2,4]⟩ : Row 4)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap8 : Fin 16 → ℕ := ![0,20,14,18,20,20,22,14,14,22,20,20,18,14,20,0]
private theorem table8 : ∀ (x : Fin 16) t, price8.row.hits (fun i => x.val.testBit i.val) t ≤ cap8 x := by decide
theorem shape8 : Covered (canonical 8) :=
  Unsigned.excludes price8 ⟨cap8,table8,by decide⟩

def price9 : Priced (canonical 9) where
  row := (⟨![(0,1),(0,1),(0,2),(0,1),(0,2),(0,2),(1,2),(0,2),(0,1),(1,2),(0,2),(1,2),(0,2),(0,2),(1,2)],
    ![1,1,0,1,0,0,0,0,0,0,0,0,0,0,0],
    ![1,1,2,1,2,2,3,0,1,1,2,1,2,2,3]⟩ : Row 3)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap9 : Fin 8 → ℕ := ![0,11,12,15,15,12,11,0]
private theorem table9 : ∀ (x : Fin 8) t, price9.row.hits (fun i => x.val.testBit i.val) t ≤ cap9 x := by decide
theorem shape9 : Covered (canonical 9) :=
  Unsigned.excludes price9 ⟨cap9,table9,by decide⟩

def price10 : Priced (canonical 10) where
  row := (⟨![(1,2),(1,2),(0,2),(1,2),(0,2),(0,2),(1,2),(1,3),(0,3),(0,3),(1,3),(2,3),(1,3),(1,3),(2,3)],
    ![1,1,0,1,0,0,0,0,0,0,0,0,1,0,0],
    ![2,1,3,2,2,3,3,1,1,2,2,1,3,2,4]⟩ : Row 4)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap10 : Fin 16 → ℕ := ![0,8,16,16,15,16,15,16,16,15,16,15,16,16,8,0]
private theorem table10 : ∀ (x : Fin 16) t, price10.row.hits (fun i => x.val.testBit i.val) t ≤ cap10 x := by decide
theorem shape10 : Covered (canonical 10) :=
  Unsigned.excludes price10 ⟨cap10,table10,by decide⟩

def price11 : Priced (canonical 11) where
  row := (⟨![(1,2),(0,3),(0,3),(1,2),(1,2),(0,3),(0,3),(0,2),(0,2),(1,3),(1,3),(0,1),(0,2),(1,3),(2,3)],
    ![0,0,1,0,0,0,0,0,0,0,0,1,0,0,1],
    ![2,2,0,2,2,2,2,2,2,2,2,0,2,2,0]⟩ : Row 4)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap11 : Fin 16 → ℕ := ![0,12,8,16,8,8,12,12,12,12,8,8,16,8,12,0]
private theorem table11 : ∀ (x : Fin 16) t, price11.row.hits (fun i => x.val.testBit i.val) t ≤ cap11 x := by decide
theorem shape11 : Covered (canonical 11) :=
  Unsigned.excludes price11 ⟨cap11,table11,by decide⟩

def price12 : Priced (canonical 12) where
  row := (⟨![(0,1),(0,1),(0,1),(0,1),(0,1),(0,1),(0,1),(0,2),(0,2),(0,2),(0,2),(1,2),(0,2),(0,2),(1,2)],
    ![1,1,1,0,0,0,0,0,0,0,0,0,0,0,0],
    ![2,2,2,0,2,2,2,0,2,2,2,0,2,2,2]⟩ : Row 3)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap12 : Fin 8 → ℕ := ![0,16,10,12,12,10,16,0]
private theorem table12 : ∀ (x : Fin 8) t, price12.row.hits (fun i => x.val.testBit i.val) t ≤ cap12 x := by decide
theorem shape12 : Covered (canonical 12) :=
  Unsigned.excludes price12 ⟨cap12,table12,by decide⟩

def price13 : Priced (canonical 13) where
  row := (⟨![(3,4),(2,5),(0,1),(0,3),(0,4),(1,4),(1,3),(0,2),(1,5),(0,5),(1,2),(2,3),(2,4),(3,5),(4,5)],
    ![1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],
    ![8,8,8,8,8,8,8,8,8,8,8,8,8,8,8]⟩ : Row 6)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

def price14 : Priced (canonical 14) where
  row := (⟨![(1,2),(1,2),(1,2),(0,2),(0,2),(0,2),(0,2),(0,3),(0,3),(0,3),(0,3),(1,3),(1,3),(1,3),(2,3)],
    ![0,0,1,0,1,1,0,0,0,0,0,0,0,0,0],
    ![2,2,2,2,2,2,0,0,2,2,2,2,2,2,0]⟩ : Row 4)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap14 : Fin 16 → ℕ := ![0,12,8,16,8,8,12,12,12,12,8,8,16,8,12,0]
private theorem table14 : ∀ (x : Fin 16) t, price14.row.hits (fun i => x.val.testBit i.val) t ≤ cap14 x := by decide
theorem shape14 : Covered (canonical 14) :=
  Unsigned.excludes price14 ⟨cap14,table14,by decide⟩

def price15 : Priced (canonical 15) where
  row := (⟨![(0,1),(0,1),(0,1),(0,1),(0,1),(0,1),(0,1),(0,2),(0,2),(0,2),(0,2),(0,2),(0,2),(0,2),(1,2)],
    ![1,1,1,0,0,0,0,0,0,0,0,0,0,0,0],
    ![2,2,2,0,2,2,2,0,2,2,2,0,2,2,2]⟩ : Row 3)
  positive := by decide
  correct := by unfold Row.correct; decide
  names := by unfold GraphRankOne.names; decide

private def cap15 : Fin 8 → ℕ := ![0,16,10,12,12,10,16,0]
private theorem table15 : ∀ (x : Fin 8) t, price15.row.hits (fun i => x.val.testBit i.val) t ≤ cap15 x := by decide
theorem shape15 : Covered (canonical 15) :=
  Unsigned.excludes price15 ⟨cap15,table15,by decide⟩

end Levine.GraphRankOne
