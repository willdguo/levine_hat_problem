import Levine.ResidualTransfers.Data0022

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 22. -/
namespace Levine.BookPair.ResidualTransfers.Row0022

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨2,9,[(1,0,1),(5,0,3),(4,1,4),(3,0,2),(7,0,4),(0,1,2)],[2, 6],1353056256⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨3,9,[(1,0,1),(5,0,3),(4,1,4),(3,0,2),(7,0,4)],[0, 2, 6],1153695744⟩

private def saved1 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.empty ledger ranks)

private theorem checked1 : pos1.Tested ledger ranks :=
  saved1.completes pos1 (by kernel_check_true)

private def pos2 : SearchPosition := ⟨4,9,[(1,0,1),(5,0,3),(4,1,4),(3,0,2)],[0, 2, 6, 7],922877952⟩

private def saved2 : Saved ledger ranks :=
  Saved.insert pos1 checked1 (Saved.empty ledger ranks)

private theorem checked2 : pos2.Tested ledger ranks :=
  saved2.completes pos2 (by kernel_check_true)

private def pos3 : SearchPosition := ⟨5,9,[(1,0,1),(5,0,3),(4,1,4)],[0, 2, 3, 6, 7],710541312⟩

private def saved3 : Saved ledger ranks :=
  Saved.insert pos2 checked2 (Saved.empty ledger ranks)

private theorem checked3 : pos3.Tested ledger ranks :=
  saved3.completes pos3 (by kernel_check_true)

private def pos4 : SearchPosition := ⟨6,9,[(1,0,1),(5,0,3)],[0, 2, 3, 4, 6, 7],470679552⟩

private def saved4 : Saved ledger ranks :=
  Saved.insert pos3 checked3 (Saved.empty ledger ranks)

private theorem checked4 : pos4.Tested ledger ranks :=
  saved4.completes pos4 (by kernel_check_true)

private def pos5 : SearchPosition := ⟨5,9,[(1,0,1),(5,0,1),(4,1,4)],[0, 2, 3, 6, 7],651558912⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨6,9,[(1,0,1),(5,0,1)],[0, 2, 3, 4, 6, 7],423493632⟩

private def saved6 : Saved ledger ranks :=
  Saved.insert pos5 checked5 (Saved.empty ledger ranks)

private theorem checked6 : pos6.Tested ledger ranks :=
  saved6.completes pos6 (by kernel_check_true)

private def pos7 : SearchPosition := ⟨6,9,[(1,0,1),(5,0,4)],[0, 2, 3, 4, 6, 7],435290112⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨6,10,[(1,0,1),(5,0,9)],[0, 2, 3, 4, 6, 7],426442752⟩

private theorem checked8 : pos8.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos9 : SearchPosition := ⟨6,9,[(1,0,1),(5,0,8)],[0, 2, 3, 4, 6, 7],425459712⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨6,9,[(1,0,1),(5,0,7)],[0, 2, 3, 4, 6, 7],419561472⟩

private theorem checked10 : pos10.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos11 : SearchPosition := ⟨6,9,[(1,0,1),(5,0,5)],[0, 2, 3, 4, 6, 7],417595392⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨6,9,[(1,0,1),(5,0,6)],[0, 2, 3, 4, 6, 7],415629312⟩

private theorem checked12 : pos12.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos13 : SearchPosition := ⟨7,9,[(1,0,1)],[0, 2, 3, 4, 5, 6, 7],258342912⟩

private def saved13 : Saved ledger ranks :=
  Saved.insert pos4 checked4 (Saved.insert pos6 checked6 (Saved.insert pos7 checked7 (Saved.insert pos8 checked8 (Saved.insert pos9 checked9 (Saved.insert pos10 checked10 (Saved.insert pos11 checked11 (Saved.insert pos12 checked12 (Saved.empty ledger ranks))))))))

private theorem checked13 : pos13.Tested ledger ranks :=
  saved13.completes pos13 (by kernel_check_true)

private def pos14 : SearchPosition := ⟨6,9,[(1,0,3),(4,1,2)],[0, 2, 3, 5, 6, 7],451018752⟩

private theorem checked14 : pos14.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos15 : SearchPosition := ⟨7,9,[(1,0,3)],[0, 2, 3, 4, 5, 6, 7],219021312⟩

private def saved15 : Saved ledger ranks :=
  Saved.insert pos14 checked14 (Saved.empty ledger ranks)

private theorem checked15 : pos15.Tested ledger ranks :=
  saved15.completes pos15 (by kernel_check_true)

private def pos16 : SearchPosition := ⟨6,9,[(1,0,2),(4,1,3)],[0, 2, 3, 5, 6, 7],447086592⟩

private theorem checked16 : pos16.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos17 : SearchPosition := ⟨7,9,[(1,0,2)],[0, 2, 3, 4, 5, 6, 7],219021312⟩

private def saved17 : Saved ledger ranks :=
  Saved.insert pos16 checked16 (Saved.empty ledger ranks)

private theorem checked17 : pos17.Tested ledger ranks :=
  saved17.completes pos17 (by kernel_check_true)

private def pos18 : SearchPosition := ⟨7,10,[(1,0,9)],[0, 2, 3, 4, 5, 6, 7],204275712⟩

private theorem checked18 : pos18.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos19 : SearchPosition := ⟨7,9,[(1,0,8)],[0, 2, 3, 4, 5, 6, 7],203292672⟩

private theorem checked19 : pos19.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos20 : SearchPosition := ⟨7,9,[(1,0,6)],[0, 2, 3, 4, 5, 6, 7],197394432⟩

private theorem checked20 : pos20.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos21 : SearchPosition := ⟨7,9,[(1,0,7)],[0, 2, 3, 4, 5, 6, 7],195428352⟩

private theorem checked21 : pos21.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos22 : SearchPosition := ⟨7,9,[(1,0,5)],[0, 2, 3, 4, 5, 6, 7],195428352⟩

private theorem checked22 : pos22.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved23 : Saved ledger ranks :=
  Saved.insert pos13 checked13 (Saved.insert pos15 checked15 (Saved.insert pos17 checked17 (Saved.insert pos18 checked18 (Saved.insert pos19 checked19 (Saved.insert pos20 checked20 (Saved.insert pos21 checked21 (Saved.insert pos22 checked22 (Saved.empty ledger ranks))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved23.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row0022
