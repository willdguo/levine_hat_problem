import Levine.ResidualTransfers.Data0035

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 35. -/
namespace Levine.BookPair.ResidualTransfers.Row0035

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1570762752⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)],[0, 6],1374265344⟩

private def saved1 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.empty ledger ranks)

private theorem checked1 : pos1.Tested ledger ranks :=
  saved1.completes pos1 (by kernel_check_true)

private def pos2 : SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0, 6, 7],1155345408⟩

private def saved2 : Saved ledger ranks :=
  Saved.insert pos1 checked1 (Saved.empty ledger ranks)

private theorem checked2 : pos2.Tested ledger ranks :=
  saved2.completes pos2 (by kernel_check_true)

private def pos3 : SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],952786944⟩

private def saved3 : Saved ledger ranks :=
  Saved.insert pos2 checked2 (Saved.empty ledger ranks)

private theorem checked3 : pos3.Tested ledger ranks :=
  saved3.completes pos3 (by kernel_check_true)

private def pos4 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],730564608⟩

private def saved4 : Saved ledger ranks :=
  Saved.insert pos3 checked3 (Saved.empty ledger ranks)

private theorem checked4 : pos4.Tested ledger ranks :=
  saved4.completes pos4 (by kernel_check_true)

private def pos5 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,3)],[0, 4, 5, 6, 7],667066368⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,1,11)],[0, 4, 5, 6, 7],663548928⟩

private theorem checked6 : pos6.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos7 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,10)],[0, 4, 5, 6, 7],661260288⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,6)],[0, 4, 5, 6, 7],659939328⟩

private theorem checked8 : pos8.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos9 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,5)],[0, 4, 5, 6, 7],659939328⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,2)],[0, 2, 4, 5, 6, 7],494333952⟩

private def saved10 : Saved ledger ranks :=
  Saved.insert pos4 checked4 (Saved.insert pos5 checked5 (Saved.insert pos6 checked6 (Saved.insert pos7 checked7 (Saved.insert pos8 checked8 (Saved.insert pos9 checked9 (Saved.empty ledger ranks))))))

private theorem checked10 : pos10.Tested ledger ranks :=
  saved10.completes pos10 (by kernel_check_true)

private def pos11 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,4)],[0, 2, 4, 5, 6, 7],446042112⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,3),(5,0,4)],[0, 2, 4, 6, 7],660323328⟩

private theorem checked12 : pos12.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos13 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,3)],[0, 2, 4, 5, 6, 7],446042112⟩

private def saved13 : Saved ledger ranks :=
  Saved.insert pos12 checked12 (Saved.empty ledger ranks)

private theorem checked13 : pos13.Tested ledger ranks :=
  saved13.completes pos13 (by kernel_check_true)

private def pos14 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,1)],[0, 2, 4, 5, 6, 7],430374912⟩

private theorem checked14 : pos14.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos15 : SearchPosition := ⟨5,12,[(3,0,1),(1,0,11),(4,1,3)],[0, 2, 5, 6, 7],662780928⟩

private theorem checked15 : pos15.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos16 : SearchPosition := ⟨6,12,[(3,0,1),(1,0,11)],[0, 2, 4, 5, 6, 7],442847232⟩

private def saved16 : Saved ledger ranks :=
  Saved.insert pos15 checked15 (Saved.empty ledger ranks)

private theorem checked16 : pos16.Tested ledger ranks :=
  saved16.completes pos16 (by kernel_check_true)

private def pos17 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,2)],[0, 4, 5, 6, 7],661260288⟩

private theorem checked17 : pos17.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos18 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0, 2, 4, 5, 6, 7],441987072⟩

private def saved18 : Saved ledger ranks :=
  Saved.insert pos17 checked17 (Saved.empty ledger ranks)

private theorem checked18 : pos18.Tested ledger ranks :=
  saved18.completes pos18 (by kernel_check_true)

private def pos19 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,6),(4,1,3)],[0, 2, 5, 6, 7],658818048⟩

private theorem checked19 : pos19.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos20 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,6)],[0, 2, 4, 5, 6, 7],438669312⟩

private def saved20 : Saved ledger ranks :=
  Saved.insert pos19 checked19 (Saved.empty ledger ranks)

private theorem checked20 : pos20.Tested ledger ranks :=
  saved20.completes pos20 (by kernel_check_true)

private def pos21 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,5),(4,1,3)],[0, 2, 5, 6, 7],658618368⟩

private theorem checked21 : pos21.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos22 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,5)],[0, 2, 4, 5, 6, 7],438669312⟩

private def saved22 : Saved ledger ranks :=
  Saved.insert pos21 checked21 (Saved.empty ledger ranks)

private theorem checked22 : pos22.Tested ledger ranks :=
  saved22.completes pos22 (by kernel_check_true)

private def pos23 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,9)],[0, 2, 4, 5, 6, 7],439652352⟩

private theorem checked23 : pos23.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos24 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,7)],[0, 2, 4, 5, 6, 7],434122752⟩

private theorem checked24 : pos24.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos25 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,8)],[0, 2, 4, 5, 6, 7],432279552⟩

private theorem checked25 : pos25.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos26 : SearchPosition := ⟨7,11,[(3,0,1)],[0, 1, 2, 4, 5, 6, 7],267927552⟩

private def saved26 : Saved ledger ranks :=
  Saved.insert pos10 checked10 (Saved.insert pos11 checked11 (Saved.insert pos13 checked13 (Saved.insert pos14 checked14 (Saved.insert pos16 checked16 (Saved.insert pos18 checked18 (Saved.insert pos20 checked20 (Saved.insert pos22 checked22 (Saved.insert pos23 checked23 (Saved.insert pos24 checked24 (Saved.insert pos25 checked25 (Saved.empty ledger ranks)))))))))))

private theorem checked26 : pos26.Tested ledger ranks :=
  saved26.completes pos26 (by kernel_check_true)

private def pos27 : SearchPosition := ⟨7,11,[(3,0,4)],[0, 1, 2, 4, 5, 6, 7],207962112⟩

private theorem checked27 : pos27.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos28 : SearchPosition := ⟨7,11,[(3,0,3)],[0, 1, 2, 4, 5, 6, 7],207962112⟩

private theorem checked28 : pos28.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos29 : SearchPosition := ⟨7,11,[(3,0,2)],[0, 1, 2, 4, 5, 6, 7],206303232⟩

private theorem checked29 : pos29.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos30 : SearchPosition := ⟨7,11,[(3,0,9)],[0, 1, 2, 4, 5, 6, 7],204521472⟩

private theorem checked30 : pos30.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos31 : SearchPosition := ⟨7,11,[(3,0,8)],[0, 1, 2, 4, 5, 6, 7],200466432⟩

private theorem checked31 : pos31.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos32 : SearchPosition := ⟨7,12,[(3,0,11)],[0, 1, 2, 4, 5, 6, 7],200220672⟩

private theorem checked32 : pos32.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos33 : SearchPosition := ⟨7,11,[(3,0,10)],[0, 1, 2, 4, 5, 6, 7],197087232⟩

private theorem checked33 : pos33.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos34 : SearchPosition := ⟨7,11,[(3,0,6)],[0, 1, 2, 4, 5, 6, 7],196902912⟩

private theorem checked34 : pos34.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos35 : SearchPosition := ⟨7,11,[(3,0,5)],[0, 1, 2, 4, 5, 6, 7],196902912⟩

private theorem checked35 : pos35.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos36 : SearchPosition := ⟨7,11,[(3,0,7)],[0, 1, 2, 4, 5, 6, 7],185966592⟩

private theorem checked36 : pos36.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved37 : Saved ledger ranks :=
  Saved.insert pos26 checked26 (Saved.insert pos27 checked27 (Saved.insert pos28 checked28 (Saved.insert pos29 checked29 (Saved.insert pos30 checked30 (Saved.insert pos31 checked31 (Saved.insert pos32 checked32 (Saved.insert pos33 checked33 (Saved.insert pos34 checked34 (Saved.insert pos35 checked35 (Saved.insert pos36 checked36 (Saved.empty ledger ranks)))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved37.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row0035
