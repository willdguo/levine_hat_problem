import Levine.ResidualTransfers.Data0016

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 16. -/
namespace Levine.BookPair.ResidualTransfers.Row0016

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨1,10,[(1,0,1),(4,1,4),(0,1,2),(7,0,4),(5,0,3),(3,0,2),(6,1,3)],[2],1560674304⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨2,10,[(1,0,1),(4,1,4),(0,1,2),(7,0,4),(5,0,3),(3,0,2)],[2, 6],1363083264⟩

private def saved1 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.empty ledger ranks)

private theorem checked1 : pos1.Tested ledger ranks :=
  saved1.completes pos1 (by kernel_check_true)

private def pos2 : SearchPosition := ⟨3,10,[(1,0,1),(4,1,4),(0,1,2),(7,0,4),(5,0,3)],[2, 3, 6],1142882304⟩

private def saved2 : Saved ledger ranks :=
  Saved.insert pos1 checked1 (Saved.empty ledger ranks)

private theorem checked2 : pos2.Tested ledger ranks :=
  saved2.completes pos2 (by kernel_check_true)

private def pos3 : SearchPosition := ⟨4,10,[(1,0,1),(4,1,4),(0,1,2),(7,0,4)],[2, 3, 5, 6],936443904⟩

private def saved3 : Saved ledger ranks :=
  Saved.insert pos2 checked2 (Saved.empty ledger ranks)

private theorem checked3 : pos3.Tested ledger ranks :=
  saved3.completes pos3 (by kernel_check_true)

private def pos4 : SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(0,1,2)],[2, 3, 5, 6, 7],708575232⟩

private def saved4 : Saved ledger ranks :=
  Saved.insert pos3 checked3 (Saved.empty ledger ranks)

private theorem checked4 : pos4.Tested ledger ranks :=
  saved4.completes pos4 (by kernel_check_true)

private def pos5 : SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(0,1,6)],[2, 3, 5, 6, 7],648609792⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(0,1,5)],[2, 3, 5, 6, 7],652541952⟩

private theorem checked6 : pos6.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos7 : SearchPosition := ⟨5,11,[(1,0,1),(4,1,4),(0,1,10)],[2, 3, 5, 6, 7],652050432⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(0,1,9)],[2, 3, 5, 6, 7],648609792⟩

private theorem checked8 : pos8.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos9 : SearchPosition := ⟨5,10,[(1,0,1),(4,1,4),(0,1,7)],[2, 3, 5, 6, 7],650575872⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨6,10,[(1,0,1),(4,1,4)],[0, 2, 3, 5, 6, 7],479526912⟩

private def saved10 : Saved ledger ranks :=
  Saved.insert pos4 checked4 (Saved.insert pos5 checked5 (Saved.insert pos6 checked6 (Saved.insert pos7 checked7 (Saved.insert pos8 checked8 (Saved.insert pos9 checked9 (Saved.empty ledger ranks))))))

private theorem checked10 : pos10.Tested ledger ranks :=
  saved10.completes pos10 (by kernel_check_true)

private def pos11 : SearchPosition := ⟨5,10,[(1,0,1),(4,1,8),(7,0,4)],[0, 2, 3, 5, 6],648609792⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨6,10,[(1,0,1),(4,1,8)],[0, 2, 3, 5, 6, 7],431357952⟩

private def saved12 : Saved ledger ranks :=
  Saved.insert pos11 checked11 (Saved.empty ledger ranks)

private theorem checked12 : pos12.Tested ledger ranks :=
  saved12.completes pos12 (by kernel_check_true)

private def pos13 : SearchPosition := ⟨5,10,[(1,0,1),(4,1,5),(7,0,4)],[0, 2, 3, 5, 6],646643712⟩

private theorem checked13 : pos13.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos14 : SearchPosition := ⟨6,10,[(1,0,1),(4,1,5)],[0, 2, 3, 5, 6, 7],431357952⟩

private def saved14 : Saved ledger ranks :=
  Saved.insert pos13 checked13 (Saved.empty ledger ranks)

private theorem checked14 : pos14.Tested ledger ranks :=
  saved14.completes pos14 (by kernel_check_true)

private def pos15 : SearchPosition := ⟨5,10,[(1,0,1),(4,1,3),(7,0,4)],[0, 2, 3, 5, 6],651558912⟩

private theorem checked15 : pos15.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos16 : SearchPosition := ⟨6,10,[(1,0,1),(4,1,3)],[0, 2, 3, 5, 6, 7],434307072⟩

private def saved16 : Saved ledger ranks :=
  Saved.insert pos15 checked15 (Saved.empty ledger ranks)

private theorem checked16 : pos16.Tested ledger ranks :=
  saved16.completes pos16 (by kernel_check_true)

private def pos17 : SearchPosition := ⟨5,11,[(1,0,1),(4,1,10),(7,0,4)],[0, 2, 3, 5, 6],648118272⟩

private theorem checked17 : pos17.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos18 : SearchPosition := ⟨6,11,[(1,0,1),(4,1,10)],[0, 2, 3, 5, 6, 7],431849472⟩

private def saved18 : Saved ledger ranks :=
  Saved.insert pos17 checked17 (Saved.empty ledger ranks)

private theorem checked18 : pos18.Tested ledger ranks :=
  saved18.completes pos18 (by kernel_check_true)

private def pos19 : SearchPosition := ⟨5,10,[(1,0,1),(4,1,2),(7,0,4)],[0, 2, 3, 5, 6],648609792⟩

private theorem checked19 : pos19.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos20 : SearchPosition := ⟨6,10,[(1,0,1),(4,1,2)],[0, 2, 3, 5, 6, 7],431357952⟩

private def saved20 : Saved ledger ranks :=
  Saved.insert pos19 checked19 (Saved.empty ledger ranks)

private theorem checked20 : pos20.Tested ledger ranks :=
  saved20.completes pos20 (by kernel_check_true)

private def pos21 : SearchPosition := ⟨5,10,[(1,0,1),(4,1,0),(5,0,3)],[0, 2, 3, 6, 7],644677632⟩

private theorem checked21 : pos21.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos22 : SearchPosition := ⟨6,10,[(1,0,1),(4,1,0)],[0, 2, 3, 5, 6, 7],411697152⟩

private def saved22 : Saved ledger ranks :=
  Saved.insert pos21 checked21 (Saved.empty ledger ranks)

private theorem checked22 : pos22.Tested ledger ranks :=
  saved22.completes pos22 (by kernel_check_true)

private def pos23 : SearchPosition := ⟨5,10,[(1,0,1),(4,1,9),(7,0,4)],[0, 2, 3, 5, 6],644677632⟩

private theorem checked23 : pos23.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos24 : SearchPosition := ⟨6,10,[(1,0,1),(4,1,9)],[0, 2, 3, 5, 6, 7],428408832⟩

private def saved24 : Saved ledger ranks :=
  Saved.insert pos23 checked23 (Saved.empty ledger ranks)

private theorem checked24 : pos24.Tested ledger ranks :=
  saved24.completes pos24 (by kernel_check_true)

private def pos25 : SearchPosition := ⟨5,10,[(1,0,1),(4,1,7),(7,0,4)],[0, 2, 3, 5, 6],643694592⟩

private theorem checked25 : pos25.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos26 : SearchPosition := ⟨6,10,[(1,0,1),(4,1,7)],[0, 2, 3, 5, 6, 7],426442752⟩

private def saved26 : Saved ledger ranks :=
  Saved.insert pos25 checked25 (Saved.empty ledger ranks)

private theorem checked26 : pos26.Tested ledger ranks :=
  saved26.completes pos26 (by kernel_check_true)

private def pos27 : SearchPosition := ⟨5,10,[(1,0,1),(4,1,6),(7,0,4)],[0, 2, 3, 5, 6],640745472⟩

private theorem checked27 : pos27.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos28 : SearchPosition := ⟨6,10,[(1,0,1),(4,1,6)],[0, 2, 3, 5, 6, 7],423493632⟩

private def saved28 : Saved ledger ranks :=
  Saved.insert pos27 checked27 (Saved.empty ledger ranks)

private theorem checked28 : pos28.Tested ledger ranks :=
  saved28.completes pos28 (by kernel_check_true)

private def pos29 : SearchPosition := ⟨7,10,[(1,0,1)],[0, 2, 3, 4, 5, 6, 7],260308992⟩

private def saved29 : Saved ledger ranks :=
  Saved.insert pos10 checked10 (Saved.insert pos12 checked12 (Saved.insert pos14 checked14 (Saved.insert pos16 checked16 (Saved.insert pos18 checked18 (Saved.insert pos20 checked20 (Saved.insert pos22 checked22 (Saved.insert pos24 checked24 (Saved.insert pos26 checked26 (Saved.insert pos28 checked28 (Saved.empty ledger ranks))))))))))

private theorem checked29 : pos29.Tested ledger ranks :=
  saved29.completes pos29 (by kernel_check_true)

private def pos30 : SearchPosition := ⟨7,10,[(1,0,3)],[0, 2, 3, 4, 5, 6, 7],209190912⟩

private theorem checked30 : pos30.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos31 : SearchPosition := ⟨7,10,[(1,0,4)],[0, 2, 3, 4, 5, 6, 7],206241792⟩

private theorem checked31 : pos31.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos32 : SearchPosition := ⟨7,10,[(1,0,2)],[0, 2, 3, 4, 5, 6, 7],206241792⟩

private theorem checked32 : pos32.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos33 : SearchPosition := ⟨7,10,[(1,0,5)],[0, 2, 3, 4, 5, 6, 7],203292672⟩

private theorem checked33 : pos33.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos34 : SearchPosition := ⟨7,11,[(1,0,10)],[0, 2, 3, 4, 5, 6, 7],200835072⟩

private theorem checked34 : pos34.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos35 : SearchPosition := ⟨7,10,[(1,0,9)],[0, 2, 3, 4, 5, 6, 7],199360512⟩

private theorem checked35 : pos35.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos36 : SearchPosition := ⟨7,10,[(1,0,6)],[0, 2, 3, 4, 5, 6, 7],195428352⟩

private theorem checked36 : pos36.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos37 : SearchPosition := ⟨7,10,[(1,0,7)],[0, 2, 3, 4, 5, 6, 7],194445312⟩

private theorem checked37 : pos37.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos38 : SearchPosition := ⟨7,10,[(1,0,8)],[0, 2, 3, 4, 5, 6, 7],191496192⟩

private theorem checked38 : pos38.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved39 : Saved ledger ranks :=
  Saved.insert pos29 checked29 (Saved.insert pos30 checked30 (Saved.insert pos31 checked31 (Saved.insert pos32 checked32 (Saved.insert pos33 checked33 (Saved.insert pos34 checked34 (Saved.insert pos35 checked35 (Saved.insert pos36 checked36 (Saved.insert pos37 checked37 (Saved.insert pos38 checked38 (Saved.empty ledger ranks))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved39.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row0016
