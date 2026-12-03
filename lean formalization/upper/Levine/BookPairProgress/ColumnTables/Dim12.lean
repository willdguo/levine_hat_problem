import Levine.BookPairProgress.TicketCache
import Levine.BookPairNumerals

namespace Levine.BookPair.TicketCache.Dim12
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def row0 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 0) 12 0,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 12 1,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 12 2,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 12 3,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 12 4,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 12 5,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 12 6,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 12 7,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 12 8,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 12 9,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 12 10,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 12 11]
private def row1 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 1) 12 0,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 12 1,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 12 2,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 12 3,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 12 4,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 12 5,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 12 6,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 12 7,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 12 8,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 12 9,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 12 10,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 12 11]
private def row2 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 2) 12 0,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 12 1,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 12 2,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 12 3,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 12 4,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 12 5,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 12 6,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 12 7,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 12 8,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 12 9,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 12 10,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 12 11]
private def row3 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 3) 12 0,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 12 1,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 12 2,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 12 3,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 12 4,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 12 5,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 12 6,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 12 7,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 12 8,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 12 9,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 12 10,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 12 11]
private def row4 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 4) 12 0,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 12 1,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 12 2,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 12 3,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 12 4,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 12 5,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 12 6,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 12 7,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 12 8,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 12 9,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 12 10,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 12 11]
private def row5 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 5) 12 0,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 12 1,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 12 2,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 12 3,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 12 4,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 12 5,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 12 6,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 12 7,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 12 8,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 12 9,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 12 10,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 12 11]
private def row6 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 6) 12 0,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 12 1,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 12 2,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 12 3,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 12 4,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 12 5,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 12 6,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 12 7,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 12 8,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 12 9,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 12 10,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 12 11]
private def row7 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 7) 12 0,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 12 1,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 12 2,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 12 3,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 12 4,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 12 5,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 12 6,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 12 7,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 12 8,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 12 9,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 12 10,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 12 11]
private def rows : Array (Array Int) := #[row0,row1,row2,row3,row4,row5,row6,row7]

def columns : Columns where
  offset := book_int% (262144*(Projected.flat 12:Int))
  high := book_nat% Projected.hi 12
  wordMask := book_nat% (1048575*Projected.sparseUnit 16 12)
  column := fun u j=>(rows[u.val]?.getD #[])[j]?.getD 0

private theorem at_zero (u : Fin 8) (j : Fin 12) : columns.column u j.val=
    Projected.column 16 (Projected.maskSign 0 u) 12 j.val :=
  (by decide +kernel : ∀ (s : Fin 8) (i : Fin 12),
    columns.column s i.val=Projected.column 16 (Projected.maskSign 0 s) 12 i.val) u j

theorem valid (a : Fin 3) : Valid a 12 columns := by
  refine ⟨rfl,rfl,rfl,?_⟩
  intro u j
  change columns.column u j.val=Projected.column 16 (Projected.maskSign a u) 12 j.val
  rw [mask_axis]
  exact at_zero u j

end Levine.BookPair.TicketCache.Dim12
