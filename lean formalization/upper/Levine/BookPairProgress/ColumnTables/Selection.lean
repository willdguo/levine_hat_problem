import Levine.BookPairProgress.ColumnTables.Dim09
import Levine.BookPairProgress.ColumnTables.Dim10
import Levine.BookPairProgress.ColumnTables.Dim11
import Levine.BookPairProgress.ColumnTables.Dim12

namespace Levine.BookPair.TicketCache

def tables (a : Fin 3) (m : Nat) : Columns :=
  if m=9 then Dim09.columns else
  if m=10 then Dim10.columns else
  if m=11 then Dim11.columns else
  if m=12 then Dim12.columns else
  ordinary a m

theorem valid_tables (a : Fin 3) (m : Nat) : Valid a m (tables a m) := by
  unfold tables
  split
  · rename_i h
    subst m
    exact Dim09.valid a
  split
  · rename_i h
    subst m
    exact Dim10.valid a
  split
  · rename_i h
    subst m
    exact Dim11.valid a
  split
  · rename_i h
    subst m
    exact Dim12.valid a
  exact valid_ordinary a m

end Levine.BookPair.TicketCache
