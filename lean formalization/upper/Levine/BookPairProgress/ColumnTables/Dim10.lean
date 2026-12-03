import Levine.BookPairProgress.TicketCache
import Levine.BookPairNumerals

namespace Levine.BookPair.TicketCache.Dim10
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def row0 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 0) 10 0,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 10 1,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 10 2,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 10 3,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 10 4,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 10 5,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 10 6,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 10 7,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 10 8,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 10 9]
private def row1 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 1) 10 0,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 10 1,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 10 2,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 10 3,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 10 4,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 10 5,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 10 6,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 10 7,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 10 8,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 10 9]
private def row2 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 2) 10 0,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 10 1,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 10 2,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 10 3,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 10 4,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 10 5,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 10 6,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 10 7,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 10 8,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 10 9]
private def row3 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 3) 10 0,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 10 1,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 10 2,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 10 3,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 10 4,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 10 5,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 10 6,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 10 7,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 10 8,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 10 9]
private def row4 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 4) 10 0,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 10 1,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 10 2,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 10 3,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 10 4,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 10 5,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 10 6,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 10 7,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 10 8,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 10 9]
private def row5 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 5) 10 0,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 10 1,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 10 2,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 10 3,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 10 4,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 10 5,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 10 6,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 10 7,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 10 8,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 10 9]
private def row6 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 6) 10 0,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 10 1,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 10 2,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 10 3,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 10 4,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 10 5,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 10 6,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 10 7,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 10 8,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 10 9]
private def row7 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 7) 10 0,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 10 1,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 10 2,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 10 3,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 10 4,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 10 5,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 10 6,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 10 7,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 10 8,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 10 9]
private def rows : Array (Array Int) := #[row0,row1,row2,row3,row4,row5,row6,row7]

def columns : Columns where
  offset := book_int% (262144*(Projected.flat 10:Int))
  high := book_nat% Projected.hi 10
  wordMask := book_nat% (1048575*Projected.sparseUnit 16 10)
  column := fun u j=>(rows[u.val]?.getD #[])[j]?.getD 0

private theorem at_zero (u : Fin 8) (j : Fin 10) : columns.column u j.val=
    Projected.column 16 (Projected.maskSign 0 u) 10 j.val :=
  (by decide +kernel : ∀ (s : Fin 8) (i : Fin 10),
    columns.column s i.val=Projected.column 16 (Projected.maskSign 0 s) 10 i.val) u j

theorem valid (a : Fin 3) : Valid a 10 columns := by
  refine ⟨rfl,rfl,rfl,?_⟩
  intro u j
  change columns.column u j.val=Projected.column 16 (Projected.maskSign a u) 10 j.val
  rw [mask_axis]
  exact at_zero u j

end Levine.BookPair.TicketCache.Dim10
