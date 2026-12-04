import Levine.ResidualTransfers.Data0011

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 11. -/
namespace Levine.BookPair.ResidualTransfers.Row0011

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨7,9,[(4,1,4)],[0, 1, 2, 3, 5, 6, 7],226885632⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨7,9,[(4,1,3)],[0, 1, 2, 3, 5, 6, 7],226885632⟩

private theorem checked1 : pos1.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos2 : SearchPosition := ⟨6,9,[(4,1,2),(5,0,1)],[0, 1, 2, 3, 6, 7],455737344⟩

private theorem checked2 : pos2.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos3 : SearchPosition := ⟨7,10,[(4,1,9)],[0, 1, 2, 3, 5, 6, 7],211156992⟩

private theorem checked3 : pos3.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved4 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.insert pos1 checked1 (Saved.insert pos2 checked2 (Saved.insert pos3 checked3 (Saved.empty ledger ranks))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved4.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row0011
