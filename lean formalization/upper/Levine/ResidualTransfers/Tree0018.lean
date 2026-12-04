import Levine.ResidualTransfers.Data0018

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 18. -/
namespace Levine.BookPair.ResidualTransfers.Row0018

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨1,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,3),(6,1,2),(2,1,4)],[4],1560674304⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨2,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,3),(6,1,2)],[2, 4],1363083264⟩

private def saved1 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.empty ledger ranks)

private theorem checked1 : pos1.Tested ledger ranks :=
  saved1.completes pos1 (by kernel_check_true)

private def pos2 : SearchPosition := ⟨3,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4),(3,0,3)],[2, 4, 6],1151926272⟩

private def saved2 : Saved ledger ranks :=
  Saved.insert pos1 checked1 (Saved.empty ledger ranks)

private theorem checked2 : pos2.Tested ledger ranks :=
  saved2.completes pos2 (by kernel_check_true)

private def pos3 : SearchPosition := ⟨4,10,[(7,0,1),(5,0,2),(0,1,3),(1,0,4)],[2, 3, 4, 6],918945792⟩

private def saved3 : Saved ledger ranks :=
  Saved.insert pos2 checked2 (Saved.empty ledger ranks)

private theorem checked3 : pos3.Tested ledger ranks :=
  saved3.completes pos3 (by kernel_check_true)

private def pos4 : SearchPosition := ⟨5,10,[(7,0,1),(5,0,2),(0,1,3)],[1, 2, 3, 4, 6],708575232⟩

private def saved4 : Saved ledger ranks :=
  Saved.insert pos3 checked3 (Saved.empty ledger ranks)

private theorem checked4 : pos4.Tested ledger ranks :=
  saved4.completes pos4 (by kernel_check_true)

private def pos5 : SearchPosition := ⟨5,11,[(7,0,1),(5,0,2),(0,1,10)],[1, 2, 3, 4, 6],650084352⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨6,10,[(7,0,1),(5,0,2)],[0, 1, 2, 3, 4, 6],476577792⟩

private def saved6 : Saved ledger ranks :=
  Saved.insert pos4 checked4 (Saved.insert pos5 checked5 (Saved.empty ledger ranks))

private theorem checked6 : pos6.Tested ledger ranks :=
  saved6.completes pos6 (by kernel_check_true)

private def pos7 : SearchPosition := ⟨5,10,[(7,0,1),(5,0,7),(0,1,3)],[1, 2, 3, 4, 6],652541952⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨6,10,[(7,0,1),(5,0,7)],[0, 1, 2, 3, 4, 6],431357952⟩

private def saved8 : Saved ledger ranks :=
  Saved.insert pos7 checked7 (Saved.empty ledger ranks)

private theorem checked8 : pos8.Tested ledger ranks :=
  saved8.completes pos8 (by kernel_check_true)

private def pos9 : SearchPosition := ⟨6,10,[(7,0,1),(5,0,4)],[0, 1, 2, 3, 4, 6],434307072⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨5,10,[(7,0,1),(5,0,3),(1,0,4)],[0, 2, 3, 4, 6],650575872⟩

private theorem checked10 : pos10.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos11 : SearchPosition := ⟨6,10,[(7,0,1),(5,0,3)],[0, 1, 2, 3, 4, 6],434307072⟩

private def saved11 : Saved ledger ranks :=
  Saved.insert pos10 checked10 (Saved.empty ledger ranks)

private theorem checked11 : pos11.Tested ledger ranks :=
  saved11.completes pos11 (by kernel_check_true)

private def pos12 : SearchPosition := ⟨5,11,[(7,0,1),(5,0,10),(0,1,3)],[1, 2, 3, 4, 6],654999552⟩

private theorem checked12 : pos12.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos13 : SearchPosition := ⟨6,11,[(7,0,1),(5,0,10)],[0, 1, 2, 3, 4, 6],431849472⟩

private def saved13 : Saved ledger ranks :=
  Saved.insert pos12 checked12 (Saved.empty ledger ranks)

private theorem checked13 : pos13.Tested ledger ranks :=
  saved13.completes pos13 (by kernel_check_true)

private def pos14 : SearchPosition := ⟨5,10,[(7,0,1),(5,0,1),(1,0,4)],[0, 2, 3, 4, 6],644677632⟩

private theorem checked14 : pos14.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos15 : SearchPosition := ⟨6,10,[(7,0,1),(5,0,1)],[0, 1, 2, 3, 4, 6],411697152⟩

private def saved15 : Saved ledger ranks :=
  Saved.insert pos14 checked14 (Saved.empty ledger ranks)

private theorem checked15 : pos15.Tested ledger ranks :=
  saved15.completes pos15 (by kernel_check_true)

private def pos16 : SearchPosition := ⟨5,10,[(7,0,1),(5,0,9),(0,1,3)],[1, 2, 3, 4, 6],650575872⟩

private theorem checked16 : pos16.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos17 : SearchPosition := ⟨6,10,[(7,0,1),(5,0,9)],[0, 1, 2, 3, 4, 6],428408832⟩

private def saved17 : Saved ledger ranks :=
  Saved.insert pos16 checked16 (Saved.empty ledger ranks)

private theorem checked17 : pos17.Tested ledger ranks :=
  saved17.completes pos17 (by kernel_check_true)

private def pos18 : SearchPosition := ⟨5,10,[(7,0,1),(5,0,8),(0,1,3)],[1, 2, 3, 4, 6],650575872⟩

private theorem checked18 : pos18.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos19 : SearchPosition := ⟨6,10,[(7,0,1),(5,0,8)],[0, 1, 2, 3, 4, 6],424476672⟩

private def saved19 : Saved ledger ranks :=
  Saved.insert pos18 checked18 (Saved.empty ledger ranks)

private theorem checked19 : pos19.Tested ledger ranks :=
  saved19.completes pos19 (by kernel_check_true)

private def pos20 : SearchPosition := ⟨5,10,[(7,0,1),(5,0,6),(0,1,3)],[1, 2, 3, 4, 6],648609792⟩

private theorem checked20 : pos20.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos21 : SearchPosition := ⟨6,10,[(7,0,1),(5,0,6)],[0, 1, 2, 3, 4, 6],422510592⟩

private def saved21 : Saved ledger ranks :=
  Saved.insert pos20 checked20 (Saved.empty ledger ranks)

private theorem checked21 : pos21.Tested ledger ranks :=
  saved21.completes pos21 (by kernel_check_true)

private def pos22 : SearchPosition := ⟨5,10,[(7,0,1),(5,0,5),(0,1,3)],[1, 2, 3, 4, 6],647626752⟩

private theorem checked22 : pos22.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos23 : SearchPosition := ⟨6,10,[(7,0,1),(5,0,5)],[0, 1, 2, 3, 4, 6],422510592⟩

private def saved23 : Saved ledger ranks :=
  Saved.insert pos22 checked22 (Saved.empty ledger ranks)

private theorem checked23 : pos23.Tested ledger ranks :=
  saved23.completes pos23 (by kernel_check_true)

private def pos24 : SearchPosition := ⟨7,10,[(7,0,1)],[0, 1, 2, 3, 4, 5, 6],260308992⟩

private def saved24 : Saved ledger ranks :=
  Saved.insert pos6 checked6 (Saved.insert pos8 checked8 (Saved.insert pos9 checked9 (Saved.insert pos11 checked11 (Saved.insert pos13 checked13 (Saved.insert pos15 checked15 (Saved.insert pos17 checked17 (Saved.insert pos19 checked19 (Saved.insert pos21 checked21 (Saved.insert pos23 checked23 (Saved.empty ledger ranks))))))))))

private theorem checked24 : pos24.Tested ledger ranks :=
  saved24.completes pos24 (by kernel_check_true)

private def pos25 : SearchPosition := ⟨7,10,[(7,0,8)],[0, 1, 2, 3, 4, 5, 6],209190912⟩

private theorem checked25 : pos25.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos26 : SearchPosition := ⟨7,10,[(7,0,4)],[0, 1, 2, 3, 4, 5, 6],209190912⟩

private theorem checked26 : pos26.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos27 : SearchPosition := ⟨7,10,[(7,0,3)],[0, 1, 2, 3, 4, 5, 6],209190912⟩

private theorem checked27 : pos27.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos28 : SearchPosition := ⟨7,10,[(7,0,2)],[0, 1, 2, 3, 4, 5, 6],203292672⟩

private theorem checked28 : pos28.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos29 : SearchPosition := ⟨7,11,[(7,0,10)],[0, 1, 2, 3, 4, 5, 6],200835072⟩

private theorem checked29 : pos29.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos30 : SearchPosition := ⟨7,10,[(7,0,7)],[0, 1, 2, 3, 4, 5, 6],198377472⟩

private theorem checked30 : pos30.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos31 : SearchPosition := ⟨7,10,[(7,0,9)],[0, 1, 2, 3, 4, 5, 6],192479232⟩

private theorem checked31 : pos31.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos32 : SearchPosition := ⟨7,10,[(7,0,6)],[0, 1, 2, 3, 4, 5, 6],191496192⟩

private theorem checked32 : pos32.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos33 : SearchPosition := ⟨7,10,[(7,0,5)],[0, 1, 2, 3, 4, 5, 6],191496192⟩

private theorem checked33 : pos33.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved34 : Saved ledger ranks :=
  Saved.insert pos24 checked24 (Saved.insert pos25 checked25 (Saved.insert pos26 checked26 (Saved.insert pos27 checked27 (Saved.insert pos28 checked28 (Saved.insert pos29 checked29 (Saved.insert pos30 checked30 (Saved.insert pos31 checked31 (Saved.insert pos32 checked32 (Saved.insert pos33 checked33 (Saved.empty ledger ranks))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved34.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row0018
