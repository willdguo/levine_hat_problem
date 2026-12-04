import Levine.ResidualTransfers.Data0010

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 10. -/
namespace Levine.BookPair.ResidualTransfers.Row0010

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨2,9,[(1,0,1),(5,0,3),(7,0,4),(3,0,2),(4,1,4),(0,1,2)],[2, 6],1358954496⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨3,9,[(1,0,1),(5,0,3),(7,0,4),(3,0,2),(4,1,4)],[0, 2, 6],1145831424⟩

private def saved1 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.empty ledger ranks)

private theorem checked1 : pos1.Tested ledger ranks :=
  saved1.completes pos1 (by kernel_check_true)

private def pos2 : SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(7,0,4),(3,0,2)],[0, 2, 4, 6],921698304⟩

private def saved2 : Saved ledger ranks :=
  Saved.insert pos1 checked1 (Saved.empty ledger ranks)

private theorem checked2 : pos2.Tested ledger ranks :=
  saved2.completes pos2 (by kernel_check_true)

private def pos3 : SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(7,0,4)],[0, 2, 3, 4, 6],706609152⟩

private def saved3 : Saved ledger ranks :=
  Saved.insert pos2 checked2 (Saved.empty ledger ranks)

private theorem checked3 : pos3.Tested ledger ranks :=
  saved3.completes pos3 (by kernel_check_true)

private def pos4 : SearchPosition := ⟨6,9,[(1,0,1),(5,0,3)],[0, 2, 3, 4, 6, 7],470679552⟩

private def saved4 : Saved ledger ranks :=
  Saved.insert pos3 checked3 (Saved.empty ledger ranks)

private theorem checked4 : pos4.Tested ledger ranks :=
  saved4.completes pos4 (by kernel_check_true)

private def pos5 : SearchPosition := ⟨6,9,[(1,0,1),(5,0,1)],[0, 2, 3, 4, 6, 7],423493632⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨7,9,[(1,0,1)],[0, 2, 3, 4, 5, 6, 7],258342912⟩

private def saved6 : Saved ledger ranks :=
  Saved.insert pos4 checked4 (Saved.insert pos5 checked5 (Saved.empty ledger ranks))

private theorem checked6 : pos6.Tested ledger ranks :=
  saved6.completes pos6 (by kernel_check_true)

private def pos7 : SearchPosition := ⟨7,9,[(1,0,3)],[0, 2, 3, 4, 5, 6, 7],219021312⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved8 : Saved ledger ranks :=
  Saved.insert pos6 checked6 (Saved.insert pos7 checked7 (Saved.empty ledger ranks))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved8.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row0010
