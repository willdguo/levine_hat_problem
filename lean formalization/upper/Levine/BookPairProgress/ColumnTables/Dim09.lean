import Levine.BookPairProgress.TicketCache
import Levine.BookPairNumerals

namespace Levine.BookPair.TicketCache.Dim09
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def row0 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 0) 9 0,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 9 1,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 9 2,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 9 3,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 9 4,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 9 5,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 9 6,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 9 7,
  book_int% Projected.column 16 (Projected.maskSign 0 0) 9 8]
private def row1 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 1) 9 0,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 9 1,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 9 2,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 9 3,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 9 4,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 9 5,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 9 6,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 9 7,
  book_int% Projected.column 16 (Projected.maskSign 0 1) 9 8]
private def row2 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 2) 9 0,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 9 1,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 9 2,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 9 3,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 9 4,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 9 5,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 9 6,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 9 7,
  book_int% Projected.column 16 (Projected.maskSign 0 2) 9 8]
private def row3 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 3) 9 0,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 9 1,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 9 2,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 9 3,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 9 4,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 9 5,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 9 6,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 9 7,
  book_int% Projected.column 16 (Projected.maskSign 0 3) 9 8]
private def row4 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 4) 9 0,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 9 1,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 9 2,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 9 3,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 9 4,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 9 5,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 9 6,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 9 7,
  book_int% Projected.column 16 (Projected.maskSign 0 4) 9 8]
private def row5 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 5) 9 0,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 9 1,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 9 2,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 9 3,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 9 4,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 9 5,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 9 6,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 9 7,
  book_int% Projected.column 16 (Projected.maskSign 0 5) 9 8]
private def row6 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 6) 9 0,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 9 1,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 9 2,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 9 3,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 9 4,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 9 5,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 9 6,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 9 7,
  book_int% Projected.column 16 (Projected.maskSign 0 6) 9 8]
private def row7 : Array Int := #[
  book_int% Projected.column 16 (Projected.maskSign 0 7) 9 0,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 9 1,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 9 2,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 9 3,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 9 4,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 9 5,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 9 6,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 9 7,
  book_int% Projected.column 16 (Projected.maskSign 0 7) 9 8]
private def rows : Array (Array Int) := #[row0,row1,row2,row3,row4,row5,row6,row7]

def columns : Columns where
  offset := book_int% (262144*(Projected.flat 9:Int))
  high := book_nat% Projected.hi 9
  wordMask := book_nat% (1048575*Projected.sparseUnit 16 9)
  column := fun u j=>(rows[u.val]?.getD #[])[j]?.getD 0

private theorem at_zero (u : Fin 8) (j : Fin 9) : columns.column u j.val=
    Projected.column 16 (Projected.maskSign 0 u) 9 j.val :=
  (by decide +kernel : ∀ (s : Fin 8) (i : Fin 9),
    columns.column s i.val=Projected.column 16 (Projected.maskSign 0 s) 9 i.val) u j

theorem valid (a : Fin 3) : Valid a 9 columns := by
  refine ⟨rfl,rfl,rfl,?_⟩
  intro u j
  change columns.column u j.val=Projected.column 16 (Projected.maskSign a u) 9 j.val
  rw [mask_axis]
  exact at_zero u j

end Levine.BookPair.TicketCache.Dim09
