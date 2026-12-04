import Levine.ResidualTransfers.Data0034

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 34. -/
namespace Levine.BookPair.ResidualTransfers.Row0034

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(5,0,4),(7,0,3),(4,1,3),(6,1,4),(2,1,2)],[0],1566081024⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(5,0,4),(7,0,3),(4,1,3),(6,1,4)],[0, 2],1372766208⟩

private def saved1 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.empty ledger ranks)

private theorem checked1 : pos1.Tested ledger ranks :=
  saved1.completes pos1 (by kernel_check_true)

private def pos2 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(5,0,4),(7,0,3),(4,1,3)],[0, 2, 6],1156128768⟩

private def saved2 : Saved ledger ranks :=
  Saved.insert pos1 checked1 (Saved.empty ledger ranks)

private theorem checked2 : pos2.Tested ledger ranks :=
  saved2.completes pos2 (by kernel_check_true)

private def pos3 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(7,0,3)],[0, 2, 4, 6],935006208⟩

private def saved3 : Saved ledger ranks :=
  Saved.insert pos2 checked2 (Saved.empty ledger ranks)

private theorem checked3 : pos3.Tested ledger ranks :=
  saved3.completes pos3 (by kernel_check_true)

private def pos4 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,4)],[0, 2, 4, 6, 7],719941632⟩

private def saved4 : Saved ledger ranks :=
  Saved.insert pos3 checked3 (Saved.empty ledger ranks)

private theorem checked4 : pos4.Tested ledger ranks :=
  saved4.completes pos4 (by kernel_check_true)

private def pos5 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0, 2, 4, 5, 6, 7],489603072⟩

private def saved5 : Saved ledger ranks :=
  Saved.insert pos4 checked4 (Saved.empty ledger ranks)

private theorem checked5 : pos5.Tested ledger ranks :=
  saved5.completes pos5 (by kernel_check_true)

private def pos6 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0, 2, 4, 5, 6, 7],437133312⟩

private theorem checked6 : pos6.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos7 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0, 2, 4, 5, 6, 7],438484992⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨7,10,[(3,0,1)],[0, 1, 2, 4, 5, 6, 7],267067392⟩

private def saved8 : Saved ledger ranks :=
  Saved.insert pos5 checked5 (Saved.insert pos6 checked6 (Saved.insert pos7 checked7 (Saved.empty ledger ranks)))

private theorem checked8 : pos8.Tested ledger ranks :=
  saved8.completes pos8 (by kernel_check_true)

private def pos9 : SearchPosition := ⟨7,10,[(3,0,2)],[0, 1, 2, 4, 5, 6, 7],216809472⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨7,10,[(3,0,4)],[0, 1, 2, 4, 5, 6, 7],207347712⟩

private theorem checked10 : pos10.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos11 : SearchPosition := ⟨7,10,[(3,0,3)],[0, 1, 2, 4, 5, 6, 7],207347712⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨7,10,[(3,0,8)],[0, 1, 2, 4, 5, 6, 7],206610432⟩

private theorem checked12 : pos12.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos13 : SearchPosition := ⟨7,11,[(3,0,10)],[0, 1, 2, 4, 5, 6, 7],202063872⟩

private theorem checked13 : pos13.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved14 : Saved ledger ranks :=
  Saved.insert pos8 checked8 (Saved.insert pos9 checked9 (Saved.insert pos10 checked10 (Saved.insert pos11 checked11 (Saved.insert pos12 checked12 (Saved.insert pos13 checked13 (Saved.empty ledger ranks))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved14.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row0034
