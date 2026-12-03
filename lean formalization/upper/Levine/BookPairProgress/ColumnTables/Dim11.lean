import Levine.BookPairProgress.TicketCache
import Levine.BookPairNumerals

namespace Levine.BookPair.TicketCache.Dim11
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def row0 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 0) 11 0,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 11 1,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 11 2,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 11 3,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 11 4,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 11 5,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 11 6,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 11 7,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 11 8,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 11 9,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 11 10]
private def row1 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 1) 11 0,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 11 1,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 11 2,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 11 3,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 11 4,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 11 5,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 11 6,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 11 7,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 11 8,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 11 9,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 11 10]
private def row2 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 2) 11 0,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 11 1,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 11 2,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 11 3,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 11 4,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 11 5,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 11 6,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 11 7,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 11 8,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 11 9,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 11 10]
private def row3 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 3) 11 0,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 11 1,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 11 2,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 11 3,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 11 4,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 11 5,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 11 6,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 11 7,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 11 8,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 11 9,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 11 10]
private def row4 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 4) 11 0,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 11 1,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 11 2,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 11 3,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 11 4,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 11 5,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 11 6,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 11 7,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 11 8,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 11 9,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 11 10]
private def row5 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 5) 11 0,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 11 1,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 11 2,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 11 3,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 11 4,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 11 5,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 11 6,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 11 7,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 11 8,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 11 9,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 11 10]
private def row6 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 6) 11 0,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 11 1,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 11 2,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 11 3,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 11 4,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 11 5,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 11 6,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 11 7,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 11 8,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 11 9,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 11 10]
private def row7 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 7) 11 0,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 11 1,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 11 2,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 11 3,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 11 4,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 11 5,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 11 6,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 11 7,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 11 8,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 11 9,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 11 10]
private def rows : Array (Array Int) := #[row0,row1,row2,row3,row4,row5,row6,row7]

def columns : Columns where
  offset := book_int% (262144*(Projected.flat 11:Int))
  high := book_nat% Projected.hi 11
  wordMask := book_nat% (1048575*Projected.sparseUnit 16 11)
  column := fun u j=>(rows[u.val]?.getD #[])[j]?.getD 0

private theorem at_zero (u : Fin 8) (j : Fin 11) : columns.column u j.val=
    Projected.column 16 (Projected.maskSign 0 u) 11 j.val :=
  (by decide +kernel : ∀ (s : Fin 8) (i : Fin 11),
    columns.column s i.val=Projected.column 16 (Projected.maskSign 0 s) 11 i.val) u j

theorem valid (a : Fin 3) : Valid a 11 columns := by
  refine ⟨rfl,rfl,rfl,?_⟩
  intro u j
  change columns.column u j.val=Projected.column 16 (Projected.maskSign a u) 11 j.val
  rw [mask_axis]
  exact at_zero u j

end Levine.BookPair.TicketCache.Dim11
