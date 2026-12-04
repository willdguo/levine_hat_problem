import Levine.ResidualTransfers.Data0004

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 4. -/
namespace Levine.BookPair.ResidualTransfers.Row0004

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,2)],[0],1573650432⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨1,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2),(2,1,11)],[0],1520566272⟩

private theorem checked1 : pos1.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos2 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,2)],[0, 2],1375567872⟩

private def saved2 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.insert pos1 checked1 (Saved.empty ledger ranks))

private theorem checked2 : pos2.Tested ledger ranks :=
  saved2.completes pos2 (by kernel_check_true)

private def pos3 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,4)],[0, 2],1321304064⟩

private theorem checked3 : pos3.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos4 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,3)],[0, 2],1321304064⟩

private theorem checked4 : pos4.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos5 : SearchPosition := ⟨1,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,11),(2,1,2)],[0],1520566272⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨2,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,11)],[0, 2],1333100544⟩

private def saved6 : Saved ledger ranks :=
  Saved.insert pos5 checked5 (Saved.empty ledger ranks)

private theorem checked6 : pos6.Tested ledger ranks :=
  saved6.completes pos6 (by kernel_check_true)

private def pos7 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,10)],[0, 2],1329659904⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,9)],[0, 2],1329659904⟩

private theorem checked8 : pos8.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos9 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,8)],[0, 2],1329659904⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,7)],[0, 2],1329659904⟩

private theorem checked10 : pos10.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos11 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,6)],[0, 2],1328676864⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3),(1,0,5)],[0, 2],1328676864⟩

private theorem checked12 : pos12.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos13 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0, 1, 2],1191051264⟩

private def saved13 : Saved ledger ranks :=
  Saved.insert pos2 checked2 (Saved.insert pos3 checked3 (Saved.insert pos4 checked4 (Saved.insert pos6 checked6 (Saved.insert pos7 checked7 (Saved.insert pos8 checked8 (Saved.insert pos9 checked9 (Saved.insert pos10 checked10 (Saved.insert pos11 checked11 (Saved.insert pos12 checked12 (Saved.empty ledger ranks))))))))))

private theorem checked13 : pos13.Tested ledger ranks :=
  saved13.completes pos13 (by kernel_check_true)

private def pos14 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,2)],[0, 1, 2],1110638592⟩

private theorem checked14 : pos14.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos15 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,4)],[0, 1, 2],1110147072⟩

private theorem checked15 : pos15.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos16 : SearchPosition := ⟨1,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,11),(1,0,2),(2,1,2)],[0],1523023872⟩

private theorem checked16 : pos16.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos17 : SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,11)],[0, 1, 2],1116291072⟩

private def saved17 : Saved ledger ranks :=
  Saved.insert pos16 checked16 (Saved.empty ledger ranks)

private theorem checked17 : pos17.Tested ledger ranks :=
  saved17.completes pos17 (by kernel_check_true)

private def pos18 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,10),(1,0,2),(2,1,2)],[0],1521549312⟩

private theorem checked18 : pos18.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos19 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,10)],[0, 1, 2],1114079232⟩

private def saved19 : Saved ledger ranks :=
  Saved.insert pos18 checked18 (Saved.empty ledger ranks)

private theorem checked19 : pos19.Tested ledger ranks :=
  saved19.completes pos19 (by kernel_check_true)

private def pos20 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,9),(1,0,2),(2,1,2)],[0],1521549312⟩

private theorem checked20 : pos20.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos21 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,9)],[0, 1, 2],1114079232⟩

private def saved21 : Saved ledger ranks :=
  Saved.insert pos20 checked20 (Saved.empty ledger ranks)

private theorem checked21 : pos21.Tested ledger ranks :=
  saved21.completes pos21 (by kernel_check_true)

private def pos22 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,8),(1,0,2),(2,1,2)],[0],1521549312⟩

private theorem checked22 : pos22.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos23 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,8)],[0, 1, 2],1114079232⟩

private def saved23 : Saved ledger ranks :=
  Saved.insert pos22 checked22 (Saved.empty ledger ranks)

private theorem checked23 : pos23.Tested ledger ranks :=
  saved23.completes pos23 (by kernel_check_true)

private def pos24 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,7),(1,0,2),(2,1,2)],[0],1521549312⟩

private theorem checked24 : pos24.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos25 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,7)],[0, 1, 2],1114079232⟩

private def saved25 : Saved ledger ranks :=
  Saved.insert pos24 checked24 (Saved.empty ledger ranks)

private theorem checked25 : pos25.Tested ledger ranks :=
  saved25.completes pos25 (by kernel_check_true)

private def pos26 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,6),(1,0,2)],[0, 2],1307246592⟩

private theorem checked26 : pos26.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos27 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,6)],[0, 1, 2],1110638592⟩

private def saved27 : Saved ledger ranks :=
  Saved.insert pos26 checked26 (Saved.empty ledger ranks)

private theorem checked27 : pos27.Tested ledger ranks :=
  saved27.completes pos27 (by kernel_check_true)

private def pos28 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,5),(1,0,2)],[0, 2],1307246592⟩

private theorem checked28 : pos28.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos29 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,5)],[0, 1, 2],1110638592⟩

private def saved29 : Saved ledger ranks :=
  Saved.insert pos28 checked28 (Saved.empty ledger ranks)

private theorem checked29 : pos29.Tested ledger ranks :=
  saved29.completes pos29 (by kernel_check_true)

private def pos30 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,4)],[0, 1, 2, 7],961708032⟩

private def saved30 : Saved ledger ranks :=
  Saved.insert pos13 checked13 (Saved.insert pos14 checked14 (Saved.insert pos15 checked15 (Saved.insert pos17 checked17 (Saved.insert pos19 checked19 (Saved.insert pos21 checked21 (Saved.insert pos23 checked23 (Saved.insert pos25 checked25 (Saved.insert pos27 checked27 (Saved.insert pos29 checked29 (Saved.empty ledger ranks))))))))))

private theorem checked30 : pos30.Tested ledger ranks :=
  saved30.completes pos30 (by kernel_check_true)

private def pos31 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,2),(7,0,3)],[0, 1, 2],1110638592⟩

private theorem checked31 : pos31.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos32 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,3),(7,0,3)],[0, 1, 2],1110147072⟩

private theorem checked32 : pos32.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos33 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,3)],[0, 1, 2, 7],875200512⟩

private def saved33 : Saved ledger ranks :=
  Saved.insert pos32 checked32 (Saved.empty ledger ranks)

private theorem checked33 : pos33.Tested ledger ranks :=
  saved33.completes pos33 (by kernel_check_true)

private def pos34 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,0)],[0, 1, 2, 7],854065152⟩

private theorem checked34 : pos34.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos35 : SearchPosition := ⟨1,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,11),(1,0,2),(7,0,3),(2,1,2)],[0],1523023872⟩

private theorem checked35 : pos35.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos36 : SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,4),(6,1,11)],[0, 1, 2, 7],882081792⟩

private def saved36 : Saved ledger ranks :=
  Saved.insert pos35 checked35 (Saved.empty ledger ranks)

private theorem checked36 : pos36.Tested ledger ranks :=
  saved36.completes pos36 (by kernel_check_true)

private def pos37 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,10),(1,0,2),(7,0,3),(2,1,2)],[0],1521549312⟩

private theorem checked37 : pos37.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos38 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,10)],[0, 1, 2, 7],879624192⟩

private def saved38 : Saved ledger ranks :=
  Saved.insert pos37 checked37 (Saved.empty ledger ranks)

private theorem checked38 : pos38.Tested ledger ranks :=
  saved38.completes pos38 (by kernel_check_true)

private def pos39 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,9),(1,0,2),(7,0,3),(2,1,2)],[0],1521549312⟩

private theorem checked39 : pos39.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos40 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,9)],[0, 1, 2, 7],879624192⟩

private def saved40 : Saved ledger ranks :=
  Saved.insert pos39 checked39 (Saved.empty ledger ranks)

private theorem checked40 : pos40.Tested ledger ranks :=
  saved40.completes pos40 (by kernel_check_true)

private def pos41 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,8),(1,0,2),(7,0,3),(2,1,2)],[0],1521549312⟩

private theorem checked41 : pos41.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos42 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,8)],[0, 1, 2, 7],879624192⟩

private def saved42 : Saved ledger ranks :=
  Saved.insert pos41 checked41 (Saved.empty ledger ranks)

private theorem checked42 : pos42.Tested ledger ranks :=
  saved42.completes pos42 (by kernel_check_true)

private def pos43 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,7),(1,0,2),(7,0,3),(2,1,2)],[0],1521549312⟩

private theorem checked43 : pos43.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos44 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,7)],[0, 1, 2, 7],879624192⟩

private def saved44 : Saved ledger ranks :=
  Saved.insert pos43 checked43 (Saved.empty ledger ranks)

private theorem checked44 : pos44.Tested ledger ranks :=
  saved44.completes pos44 (by kernel_check_true)

private def pos45 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,6),(1,0,2),(7,0,3)],[0, 2],1307246592⟩

private theorem checked45 : pos45.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos46 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,6)],[0, 1, 2, 7],876183552⟩

private def saved46 : Saved ledger ranks :=
  Saved.insert pos45 checked45 (Saved.empty ledger ranks)

private theorem checked46 : pos46.Tested ledger ranks :=
  saved46.completes pos46 (by kernel_check_true)

private def pos47 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,5),(1,0,2),(7,0,3)],[0, 2],1307246592⟩

private theorem checked47 : pos47.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos48 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(6,1,5)],[0, 1, 2, 7],876183552⟩

private def saved48 : Saved ledger ranks :=
  Saved.insert pos47 checked47 (Saved.empty ledger ranks)

private theorem checked48 : pos48.Tested ledger ranks :=
  saved48.completes pos48 (by kernel_check_true)

private def pos49 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,4)],[0, 1, 2, 6, 7],725286912⟩

private def saved49 : Saved ledger ranks :=
  Saved.insert pos30 checked30 (Saved.insert pos31 checked31 (Saved.insert pos33 checked33 (Saved.insert pos34 checked34 (Saved.insert pos36 checked36 (Saved.insert pos38 checked38 (Saved.insert pos40 checked40 (Saved.insert pos42 checked42 (Saved.insert pos44 checked44 (Saved.insert pos46 checked46 (Saved.insert pos48 checked48 (Saved.empty ledger ranks)))))))))))

private theorem checked49 : pos49.Tested ledger ranks :=
  saved49.completes pos49 (by kernel_check_true)

private def pos50 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,2),(1,0,2),(7,0,3),(2,1,2)],[0, 6],1319337984⟩

private theorem checked50 : pos50.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos51 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,2),(1,0,2),(7,0,3)],[0, 2, 6],1096679424⟩

private def saved51 : Saved ledger ranks :=
  Saved.insert pos50 checked50 (Saved.empty ledger ranks)

private theorem checked51 : pos51.Tested ledger ranks :=
  saved51.completes pos51 (by kernel_check_true)

private def pos52 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,2)],[0, 1, 2, 6, 7],651558912⟩

private def saved52 : Saved ledger ranks :=
  Saved.insert pos51 checked51 (Saved.empty ledger ranks)

private theorem checked52 : pos52.Tested ledger ranks :=
  saved52.completes pos52 (by kernel_check_true)

private def pos53 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,3),(1,0,2),(2,1,2)],[0, 6, 7],1094909952⟩

private theorem checked53 : pos53.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos54 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,3),(1,0,2)],[0, 2, 6, 7],873234432⟩

private def saved54 : Saved ledger ranks :=
  Saved.insert pos53 checked53 (Saved.empty ledger ranks)

private theorem checked54 : pos54.Tested ledger ranks :=
  saved54.completes pos54 (by kernel_check_true)

private def pos55 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,3)],[0, 1, 2, 6, 7],659423232⟩

private def saved55 : Saved ledger ranks :=
  Saved.insert pos54 checked54 (Saved.empty ledger ranks)

private theorem checked55 : pos55.Tested ledger ranks :=
  saved55.completes pos55 (by kernel_check_true)

private def pos56 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,1),(1,0,2),(7,0,3)],[0, 2, 6],1105035264⟩

private theorem checked56 : pos56.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos57 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,1),(1,0,2)],[0, 2, 6, 7],872742912⟩

private def saved57 : Saved ledger ranks :=
  Saved.insert pos56 checked56 (Saved.empty ledger ranks)

private theorem checked57 : pos57.Tested ledger ranks :=
  saved57.completes pos57 (by kernel_check_true)

private def pos58 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,1)],[0, 1, 2, 6, 7],656965632⟩

private def saved58 : Saved ledger ranks :=
  Saved.insert pos57 checked57 (Saved.empty ledger ranks)

private theorem checked58 : pos58.Tested ledger ranks :=
  saved58.completes pos58 (by kernel_check_true)

private def pos59 : SearchPosition := ⟨1,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,2),(7,0,3),(6,1,4)],[0],1523023872⟩

private theorem checked59 : pos59.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos60 : SearchPosition := ⟨2,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,2),(7,0,3)],[0, 6],1331134464⟩

private def saved60 : Saved ledger ranks :=
  Saved.insert pos59 checked59 (Saved.empty ledger ranks)

private theorem checked60 : pos60.Tested ledger ranks :=
  saved60.completes pos60 (by kernel_check_true)

private def pos61 : SearchPosition := ⟨3,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,2),(2,1,2)],[0, 6, 7],1106509824⟩

private def saved61 : Saved ledger ranks :=
  Saved.insert pos60 checked60 (Saved.empty ledger ranks)

private theorem checked61 : pos61.Tested ledger ranks :=
  saved61.completes pos61 (by kernel_check_true)

private def pos62 : SearchPosition := ⟨4,12,[(3,0,1),(4,1,3),(5,0,11),(1,0,2)],[0, 2, 6, 7],878641152⟩

private def saved62 : Saved ledger ranks :=
  Saved.insert pos61 checked61 (Saved.empty ledger ranks)

private theorem checked62 : pos62.Tested ledger ranks :=
  saved62.completes pos62 (by kernel_check_true)

private def pos63 : SearchPosition := ⟨5,12,[(3,0,1),(4,1,3),(5,0,11)],[0, 1, 2, 6, 7],665321472⟩

private def saved63 : Saved ledger ranks :=
  Saved.insert pos62 checked62 (Saved.empty ledger ranks)

private theorem checked63 : pos63.Tested ledger ranks :=
  saved63.completes pos63 (by kernel_check_true)

private def pos64 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,10),(1,0,2),(7,0,3),(6,1,4),(2,1,2)],[0],1521549312⟩

private theorem checked64 : pos64.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos65 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,10),(1,0,2),(7,0,3)],[0, 2, 6],1113489408⟩

private def saved65 : Saved ledger ranks :=
  Saved.insert pos64 checked64 (Saved.empty ledger ranks)

private theorem checked65 : pos65.Tested ledger ranks :=
  saved65.completes pos65 (by kernel_check_true)

private def pos66 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,10),(1,0,2)],[0, 2, 6, 7],876183552⟩

private def saved66 : Saved ledger ranks :=
  Saved.insert pos65 checked65 (Saved.empty ledger ranks)

private theorem checked66 : pos66.Tested ledger ranks :=
  saved66.completes pos66 (by kernel_check_true)

private def pos67 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,10)],[0, 1, 2, 6, 7],662372352⟩

private def saved67 : Saved ledger ranks :=
  Saved.insert pos66 checked66 (Saved.empty ledger ranks)

private theorem checked67 : pos67.Tested ledger ranks :=
  saved67.completes pos67 (by kernel_check_true)

private def pos68 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,9),(1,0,2),(7,0,3),(6,1,4),(2,1,2)],[0],1521549312⟩

private theorem checked68 : pos68.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos69 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,9),(1,0,2),(7,0,3)],[0, 2, 6],1113489408⟩

private def saved69 : Saved ledger ranks :=
  Saved.insert pos68 checked68 (Saved.empty ledger ranks)

private theorem checked69 : pos69.Tested ledger ranks :=
  saved69.completes pos69 (by kernel_check_true)

private def pos70 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,9),(1,0,2)],[0, 2, 6, 7],876183552⟩

private def saved70 : Saved ledger ranks :=
  Saved.insert pos69 checked69 (Saved.empty ledger ranks)

private theorem checked70 : pos70.Tested ledger ranks :=
  saved70.completes pos70 (by kernel_check_true)

private def pos71 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,9)],[0, 1, 2, 6, 7],662372352⟩

private def saved71 : Saved ledger ranks :=
  Saved.insert pos70 checked70 (Saved.empty ledger ranks)

private theorem checked71 : pos71.Tested ledger ranks :=
  saved71.completes pos71 (by kernel_check_true)

private def pos72 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,8),(1,0,2),(7,0,3),(6,1,4),(2,1,2)],[0],1521549312⟩

private theorem checked72 : pos72.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos73 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,8),(1,0,2),(7,0,3)],[0, 2, 6],1113489408⟩

private def saved73 : Saved ledger ranks :=
  Saved.insert pos72 checked72 (Saved.empty ledger ranks)

private theorem checked73 : pos73.Tested ledger ranks :=
  saved73.completes pos73 (by kernel_check_true)

private def pos74 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,8),(1,0,2)],[0, 2, 6, 7],876183552⟩

private def saved74 : Saved ledger ranks :=
  Saved.insert pos73 checked73 (Saved.empty ledger ranks)

private theorem checked74 : pos74.Tested ledger ranks :=
  saved74.completes pos74 (by kernel_check_true)

private def pos75 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,8)],[0, 1, 2, 6, 7],662372352⟩

private def saved75 : Saved ledger ranks :=
  Saved.insert pos74 checked74 (Saved.empty ledger ranks)

private theorem checked75 : pos75.Tested ledger ranks :=
  saved75.completes pos75 (by kernel_check_true)

private def pos76 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,7),(1,0,2),(7,0,3),(6,1,4),(2,1,2)],[0],1521549312⟩

private theorem checked76 : pos76.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos77 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,7),(1,0,2),(7,0,3)],[0, 2, 6],1113489408⟩

private def saved77 : Saved ledger ranks :=
  Saved.insert pos76 checked76 (Saved.empty ledger ranks)

private theorem checked77 : pos77.Tested ledger ranks :=
  saved77.completes pos77 (by kernel_check_true)

private def pos78 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,7),(1,0,2)],[0, 2, 6, 7],876183552⟩

private def saved78 : Saved ledger ranks :=
  Saved.insert pos77 checked77 (Saved.empty ledger ranks)

private theorem checked78 : pos78.Tested ledger ranks :=
  saved78.completes pos78 (by kernel_check_true)

private def pos79 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,7)],[0, 1, 2, 6, 7],662372352⟩

private def saved79 : Saved ledger ranks :=
  Saved.insert pos78 checked78 (Saved.empty ledger ranks)

private theorem checked79 : pos79.Tested ledger ranks :=
  saved79.completes pos79 (by kernel_check_true)

private def pos80 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,6),(1,0,2),(2,1,2),(7,0,3)],[0, 6],1325727744⟩

private theorem checked80 : pos80.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos81 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,6),(1,0,2),(2,1,2)],[0, 6, 7],1100120064⟩

private def saved81 : Saved ledger ranks :=
  Saved.insert pos80 checked80 (Saved.empty ledger ranks)

private theorem checked81 : pos81.Tested ledger ranks :=
  saved81.completes pos81 (by kernel_check_true)

private def pos82 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,6),(1,0,2)],[0, 2, 6, 7],873234432⟩

private def saved82 : Saved ledger ranks :=
  Saved.insert pos81 checked81 (Saved.empty ledger ranks)

private theorem checked82 : pos82.Tested ledger ranks :=
  saved82.completes pos82 (by kernel_check_true)

private def pos83 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,6)],[0, 1, 2, 6, 7],658440192⟩

private def saved83 : Saved ledger ranks :=
  Saved.insert pos82 checked82 (Saved.empty ledger ranks)

private theorem checked83 : pos83.Tested ledger ranks :=
  saved83.completes pos83 (by kernel_check_true)

private def pos84 : SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,5),(1,0,2),(2,1,2),(7,0,3)],[0, 6],1325727744⟩

private theorem checked84 : pos84.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos85 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,5),(1,0,2),(2,1,2)],[0, 6, 7],1100120064⟩

private def saved85 : Saved ledger ranks :=
  Saved.insert pos84 checked84 (Saved.empty ledger ranks)

private theorem checked85 : pos85.Tested ledger ranks :=
  saved85.completes pos85 (by kernel_check_true)

private def pos86 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,5),(1,0,2)],[0, 2, 6, 7],873234432⟩

private def saved86 : Saved ledger ranks :=
  Saved.insert pos85 checked85 (Saved.empty ledger ranks)

private theorem checked86 : pos86.Tested ledger ranks :=
  saved86.completes pos86 (by kernel_check_true)

private def pos87 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,5)],[0, 1, 2, 6, 7],658440192⟩

private def saved87 : Saved ledger ranks :=
  Saved.insert pos86 checked86 (Saved.empty ledger ranks)

private theorem checked87 : pos87.Tested ledger ranks :=
  saved87.completes pos87 (by kernel_check_true)

private def pos88 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,2,4)],[0, 1, 2, 6, 7],618627072⟩

private theorem checked88 : pos88.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos89 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,1,4)],[0, 1, 2, 6, 7],599457792⟩

private theorem checked89 : pos89.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos90 : SearchPosition := ⟨6,11,[(3,0,1),(4,1,3)],[0, 1, 2, 5, 6, 7],500662272⟩

private def saved90 : Saved ledger ranks :=
  Saved.insert pos49 checked49 (Saved.insert pos52 checked52 (Saved.insert pos55 checked55 (Saved.insert pos58 checked58 (Saved.insert pos63 checked63 (Saved.insert pos67 checked67 (Saved.insert pos71 checked71 (Saved.insert pos75 checked75 (Saved.insert pos79 checked79 (Saved.insert pos83 checked83 (Saved.insert pos87 checked87 (Saved.insert pos88 checked88 (Saved.insert pos89 checked89 (Saved.empty ledger ranks)))))))))))))

private theorem checked90 : pos90.Tested ledger ranks :=
  saved90.completes pos90 (by kernel_check_true)

private def pos91 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,2),(5,0,4),(1,0,2),(2,1,2)],[0, 6, 7],1102577664⟩

private theorem checked91 : pos91.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos92 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,2),(5,0,4),(1,0,2)],[0, 2, 6, 7],873234432⟩

private def saved92 : Saved ledger ranks :=
  Saved.insert pos91 checked91 (Saved.empty ledger ranks)

private theorem checked92 : pos92.Tested ledger ranks :=
  saved92.completes pos92 (by kernel_check_true)

private def pos93 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,2),(5,0,4)],[0, 1, 2, 6, 7],662372352⟩

private def saved93 : Saved ledger ranks :=
  Saved.insert pos92 checked92 (Saved.empty ledger ranks)

private theorem checked93 : pos93.Tested ledger ranks :=
  saved93.completes pos93 (by kernel_check_true)

private def pos94 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,2),(5,0,3)],[0, 1, 2, 6, 7],625999872⟩

private theorem checked94 : pos94.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos95 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,2),(5,0,1)],[0, 1, 2, 6, 7],632389632⟩

private theorem checked95 : pos95.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos96 : SearchPosition := ⟨6,11,[(3,0,1),(4,1,2)],[0, 1, 2, 5, 6, 7],449544192⟩

private def saved96 : Saved ledger ranks :=
  Saved.insert pos93 checked93 (Saved.insert pos94 checked94 (Saved.insert pos95 checked95 (Saved.empty ledger ranks)))

private theorem checked96 : pos96.Tested ledger ranks :=
  saved96.completes pos96 (by kernel_check_true)

private def pos97 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,4),(5,0,4),(1,0,2),(2,1,2)],[0, 6, 7],1094909952⟩

private theorem checked97 : pos97.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos98 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,4)],[0, 1, 2, 6, 7],659423232⟩

private def saved98 : Saved ledger ranks :=
  Saved.insert pos97 checked97 (Saved.empty ledger ranks)

private theorem checked98 : pos98.Tested ledger ranks :=
  saved98.completes pos98 (by kernel_check_true)

private def pos99 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,3)],[0, 1, 2, 6, 7],630915072⟩

private theorem checked99 : pos99.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos100 : SearchPosition := ⟨5,12,[(3,0,1),(4,1,4),(5,0,11)],[0, 1, 2, 6, 7],618135552⟩

private theorem checked100 : pos100.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos101 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,10)],[0, 1, 2, 6, 7],615186432⟩

private theorem checked101 : pos101.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos102 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,9)],[0, 1, 2, 6, 7],615186432⟩

private theorem checked102 : pos102.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos103 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,8)],[0, 1, 2, 6, 7],615186432⟩

private theorem checked103 : pos103.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos104 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,7)],[0, 1, 2, 6, 7],615186432⟩

private theorem checked104 : pos104.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos105 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,6)],[0, 1, 2, 6, 7],611254272⟩

private theorem checked105 : pos105.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos106 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(5,0,5)],[0, 1, 2, 6, 7],611254272⟩

private theorem checked106 : pos106.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos107 : SearchPosition := ⟨6,11,[(3,0,1),(4,1,4)],[0, 1, 2, 5, 6, 7],448561152⟩

private def saved107 : Saved ledger ranks :=
  Saved.insert pos98 checked98 (Saved.insert pos99 checked99 (Saved.insert pos100 checked100 (Saved.insert pos101 checked101 (Saved.insert pos102 checked102 (Saved.insert pos103 checked103 (Saved.insert pos104 checked104 (Saved.insert pos105 checked105 (Saved.insert pos106 checked106 (Saved.empty ledger ranks)))))))))

private theorem checked107 : pos107.Tested ledger ranks :=
  saved107.completes pos107 (by kernel_check_true)

private def pos108 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,0),(5,0,4),(1,0,2)],[0, 2, 6, 7],872742912⟩

private theorem checked108 : pos108.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos109 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,0),(5,0,4)],[0, 1, 2, 6, 7],656965632⟩

private def saved109 : Saved ledger ranks :=
  Saved.insert pos108 checked108 (Saved.empty ledger ranks)

private theorem checked109 : pos109.Tested ledger ranks :=
  saved109.completes pos109 (by kernel_check_true)

private def pos110 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,0),(5,0,3)],[0, 1, 2, 6, 7],614694912⟩

private theorem checked110 : pos110.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos111 : SearchPosition := ⟨5,12,[(3,0,1),(4,1,0),(5,0,11)],[0, 1, 2, 6, 7],607322112⟩

private theorem checked111 : pos111.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos112 : SearchPosition := ⟨6,11,[(3,0,1),(4,1,0)],[0, 1, 2, 5, 6, 7],429391872⟩

private def saved112 : Saved ledger ranks :=
  Saved.insert pos109 checked109 (Saved.insert pos110 checked110 (Saved.insert pos111 checked111 (Saved.empty ledger ranks)))

private theorem checked112 : pos112.Tested ledger ranks :=
  saved112.completes pos112 (by kernel_check_true)

private def pos113 : SearchPosition := ⟨1,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,4),(7,0,3),(6,1,4)],[0],1523023872⟩

private theorem checked113 : pos113.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos114 : SearchPosition := ⟨3,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,2),(5,0,4)],[0, 6, 7],1106509824⟩

private def saved114 : Saved ledger ranks :=
  Saved.insert pos113 checked113 (Saved.empty ledger ranks)

private theorem checked114 : pos114.Tested ledger ranks :=
  saved114.completes pos114 (by kernel_check_true)

private def pos115 : SearchPosition := ⟨4,12,[(3,0,1),(4,1,11),(1,0,2),(2,1,2)],[0, 5, 6, 7],893140992⟩

private def saved115 : Saved ledger ranks :=
  Saved.insert pos114 checked114 (Saved.empty ledger ranks)

private theorem checked115 : pos115.Tested ledger ranks :=
  saved115.completes pos115 (by kernel_check_true)

private def pos116 : SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,0,2)],[0, 2, 5, 6, 7],658931712⟩

private def saved116 : Saved ledger ranks :=
  Saved.insert pos115 checked115 (Saved.empty ledger ranks)

private theorem checked116 : pos116.Tested ledger ranks :=
  saved116.completes pos116 (by kernel_check_true)

private def pos117 : SearchPosition := ⟨5,12,[(3,0,1),(4,1,11),(1,0,3)],[0, 2, 5, 6, 7],616169472⟩

private theorem checked117 : pos117.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos118 : SearchPosition := ⟨6,12,[(3,0,1),(4,1,11)],[0, 1, 2, 5, 6, 7],446103552⟩

private def saved118 : Saved ledger ranks :=
  Saved.insert pos116 checked116 (Saved.insert pos117 checked117 (Saved.empty ledger ranks))

private theorem checked118 : pos118.Tested ledger ranks :=
  saved118.completes pos118 (by kernel_check_true)

private def pos119 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,2),(5,0,4),(7,0,3),(6,1,4)],[0],1521549312⟩

private theorem checked119 : pos119.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos120 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,2),(5,0,4)],[0, 6, 7],1103560704⟩

private def saved120 : Saved ledger ranks :=
  Saved.insert pos119 checked119 (Saved.empty ledger ranks)

private theorem checked120 : pos120.Tested ledger ranks :=
  saved120.completes pos120 (by kernel_check_true)

private def pos121 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,10),(1,0,2),(2,1,2)],[0, 5, 6, 7],890339328⟩

private def saved121 : Saved ledger ranks :=
  Saved.insert pos120 checked120 (Saved.empty ledger ranks)

private theorem checked121 : pos121.Tested ledger ranks :=
  saved121.completes pos121 (by kernel_check_true)

private def pos122 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(1,0,2)],[0, 2, 5, 6, 7],655982592⟩

private def saved122 : Saved ledger ranks :=
  Saved.insert pos121 checked121 (Saved.empty ledger ranks)

private theorem checked122 : pos122.Tested ledger ranks :=
  saved122.completes pos122 (by kernel_check_true)

private def pos123 : SearchPosition := ⟨6,11,[(3,0,1),(4,1,10)],[0, 1, 2, 5, 6, 7],442662912⟩

private def saved123 : Saved ledger ranks :=
  Saved.insert pos122 checked122 (Saved.empty ledger ranks)

private theorem checked123 : pos123.Tested ledger ranks :=
  saved123.completes pos123 (by kernel_check_true)

private def pos124 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,2),(5,0,4),(7,0,3),(6,1,4)],[0],1521549312⟩

private theorem checked124 : pos124.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos125 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,2),(5,0,4)],[0, 6, 7],1103560704⟩

private def saved125 : Saved ledger ranks :=
  Saved.insert pos124 checked124 (Saved.empty ledger ranks)

private theorem checked125 : pos125.Tested ledger ranks :=
  saved125.completes pos125 (by kernel_check_true)

private def pos126 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,9),(1,0,2),(2,1,2)],[0, 5, 6, 7],890339328⟩

private def saved126 : Saved ledger ranks :=
  Saved.insert pos125 checked125 (Saved.empty ledger ranks)

private theorem checked126 : pos126.Tested ledger ranks :=
  saved126.completes pos126 (by kernel_check_true)

private def pos127 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,9),(1,0,2)],[0, 2, 5, 6, 7],655982592⟩

private def saved127 : Saved ledger ranks :=
  Saved.insert pos126 checked126 (Saved.empty ledger ranks)

private theorem checked127 : pos127.Tested ledger ranks :=
  saved127.completes pos127 (by kernel_check_true)

private def pos128 : SearchPosition := ⟨6,11,[(3,0,1),(4,1,9)],[0, 1, 2, 5, 6, 7],442662912⟩

private def saved128 : Saved ledger ranks :=
  Saved.insert pos127 checked127 (Saved.empty ledger ranks)

private theorem checked128 : pos128.Tested ledger ranks :=
  saved128.completes pos128 (by kernel_check_true)

private def pos129 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,2),(5,0,4),(7,0,3),(6,1,4)],[0],1521549312⟩

private theorem checked129 : pos129.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos130 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,2),(5,0,4)],[0, 6, 7],1103560704⟩

private def saved130 : Saved ledger ranks :=
  Saved.insert pos129 checked129 (Saved.empty ledger ranks)

private theorem checked130 : pos130.Tested ledger ranks :=
  saved130.completes pos130 (by kernel_check_true)

private def pos131 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,8),(1,0,2),(2,1,2)],[0, 5, 6, 7],890339328⟩

private def saved131 : Saved ledger ranks :=
  Saved.insert pos130 checked130 (Saved.empty ledger ranks)

private theorem checked131 : pos131.Tested ledger ranks :=
  saved131.completes pos131 (by kernel_check_true)

private def pos132 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,8),(1,0,2)],[0, 2, 5, 6, 7],655982592⟩

private def saved132 : Saved ledger ranks :=
  Saved.insert pos131 checked131 (Saved.empty ledger ranks)

private theorem checked132 : pos132.Tested ledger ranks :=
  saved132.completes pos132 (by kernel_check_true)

private def pos133 : SearchPosition := ⟨6,11,[(3,0,1),(4,1,8)],[0, 1, 2, 5, 6, 7],442662912⟩

private def saved133 : Saved ledger ranks :=
  Saved.insert pos132 checked132 (Saved.empty ledger ranks)

private theorem checked133 : pos133.Tested ledger ranks :=
  saved133.completes pos133 (by kernel_check_true)

private def pos134 : SearchPosition := ⟨1,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,2),(5,0,4),(7,0,3),(6,1,4)],[0],1521549312⟩

private theorem checked134 : pos134.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos135 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,2),(5,0,4)],[0, 6, 7],1103560704⟩

private def saved135 : Saved ledger ranks :=
  Saved.insert pos134 checked134 (Saved.empty ledger ranks)

private theorem checked135 : pos135.Tested ledger ranks :=
  saved135.completes pos135 (by kernel_check_true)

private def pos136 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,7),(1,0,2),(2,1,2)],[0, 5, 6, 7],890339328⟩

private def saved136 : Saved ledger ranks :=
  Saved.insert pos135 checked135 (Saved.empty ledger ranks)

private theorem checked136 : pos136.Tested ledger ranks :=
  saved136.completes pos136 (by kernel_check_true)

private def pos137 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,7),(1,0,2)],[0, 2, 5, 6, 7],655982592⟩

private def saved137 : Saved ledger ranks :=
  Saved.insert pos136 checked136 (Saved.empty ledger ranks)

private theorem checked137 : pos137.Tested ledger ranks :=
  saved137.completes pos137 (by kernel_check_true)

private def pos138 : SearchPosition := ⟨6,11,[(3,0,1),(4,1,7)],[0, 1, 2, 5, 6, 7],442662912⟩

private def saved138 : Saved ledger ranks :=
  Saved.insert pos137 checked137 (Saved.empty ledger ranks)

private theorem checked138 : pos138.Tested ledger ranks :=
  saved138.completes pos138 (by kernel_check_true)

private def pos139 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,6),(1,0,2),(2,1,2),(5,0,4)],[0, 6, 7],1100120064⟩

private theorem checked139 : pos139.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos140 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,6),(1,0,2),(2,1,2)],[0, 5, 6, 7],886898688⟩

private def saved140 : Saved ledger ranks :=
  Saved.insert pos139 checked139 (Saved.empty ledger ranks)

private theorem checked140 : pos140.Tested ledger ranks :=
  saved140.completes pos140 (by kernel_check_true)

private def pos141 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,6),(1,0,2)],[0, 2, 5, 6, 7],652541952⟩

private def saved141 : Saved ledger ranks :=
  Saved.insert pos140 checked140 (Saved.empty ledger ranks)

private theorem checked141 : pos141.Tested ledger ranks :=
  saved141.completes pos141 (by kernel_check_true)

private def pos142 : SearchPosition := ⟨6,11,[(3,0,1),(4,1,6)],[0, 1, 2, 5, 6, 7],438239232⟩

private def saved142 : Saved ledger ranks :=
  Saved.insert pos141 checked141 (Saved.empty ledger ranks)

private theorem checked142 : pos142.Tested ledger ranks :=
  saved142.completes pos142 (by kernel_check_true)

private def pos143 : SearchPosition := ⟨3,11,[(3,0,1),(4,1,5),(1,0,2),(2,1,2),(5,0,4)],[0, 6, 7],1100120064⟩

private theorem checked143 : pos143.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos144 : SearchPosition := ⟨4,11,[(3,0,1),(4,1,5),(1,0,2),(2,1,2)],[0, 5, 6, 7],886898688⟩

private def saved144 : Saved ledger ranks :=
  Saved.insert pos143 checked143 (Saved.empty ledger ranks)

private theorem checked144 : pos144.Tested ledger ranks :=
  saved144.completes pos144 (by kernel_check_true)

private def pos145 : SearchPosition := ⟨5,11,[(3,0,1),(4,1,5),(1,0,2)],[0, 2, 5, 6, 7],652541952⟩

private def saved145 : Saved ledger ranks :=
  Saved.insert pos144 checked144 (Saved.empty ledger ranks)

private theorem checked145 : pos145.Tested ledger ranks :=
  saved145.completes pos145 (by kernel_check_true)

private def pos146 : SearchPosition := ⟨6,11,[(3,0,1),(4,1,5)],[0, 1, 2, 5, 6, 7],438239232⟩

private def saved146 : Saved ledger ranks :=
  Saved.insert pos145 checked145 (Saved.empty ledger ranks)

private theorem checked146 : pos146.Tested ledger ranks :=
  saved146.completes pos146 (by kernel_check_true)

private def pos147 : SearchPosition := ⟨5,12,[(3,0,1),(4,11,3),(5,0,4)],[0, 1, 2, 6, 7],613711872⟩

private theorem checked147 : pos147.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos148 : SearchPosition := ⟨6,12,[(3,0,1),(4,11,3)],[0, 1, 2, 5, 6, 7],390807552⟩

private def saved148 : Saved ledger ranks :=
  Saved.insert pos147 checked147 (Saved.empty ledger ranks)

private theorem checked148 : pos148.Tested ledger ranks :=
  saved148.completes pos148 (by kernel_check_true)

private def pos149 : SearchPosition := ⟨6,11,[(3,0,1),(4,2,3)],[0, 1, 2, 5, 6, 7],387612672⟩

private theorem checked149 : pos149.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos150 : SearchPosition := ⟨6,11,[(3,0,1),(4,10,3)],[0, 1, 2, 5, 6, 7],387121152⟩

private theorem checked150 : pos150.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos151 : SearchPosition := ⟨6,11,[(3,0,1),(4,9,3)],[0, 1, 2, 5, 6, 7],387121152⟩

private theorem checked151 : pos151.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos152 : SearchPosition := ⟨6,11,[(3,0,1),(4,8,3)],[0, 1, 2, 5, 6, 7],387121152⟩

private theorem checked152 : pos152.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos153 : SearchPosition := ⟨6,11,[(3,0,1),(4,7,3)],[0, 1, 2, 5, 6, 7],387121152⟩

private theorem checked153 : pos153.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos154 : SearchPosition := ⟨6,11,[(3,0,1),(4,4,3)],[0, 1, 2, 5, 6, 7],385646592⟩

private theorem checked154 : pos154.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos155 : SearchPosition := ⟨6,11,[(3,0,1),(4,6,3)],[0, 1, 2, 5, 6, 7],381222912⟩

private theorem checked155 : pos155.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos156 : SearchPosition := ⟨6,11,[(3,0,1),(4,5,3)],[0, 1, 2, 5, 6, 7],381222912⟩

private theorem checked156 : pos156.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos157 : SearchPosition := ⟨7,11,[(3,0,1)],[0, 1, 2, 4, 5, 6, 7],270139392⟩

private def saved157 : Saved ledger ranks :=
  Saved.insert pos90 checked90 (Saved.insert pos96 checked96 (Saved.insert pos107 checked107 (Saved.insert pos112 checked112 (Saved.insert pos118 checked118 (Saved.insert pos123 checked123 (Saved.insert pos128 checked128 (Saved.insert pos133 checked133 (Saved.insert pos138 checked138 (Saved.insert pos142 checked142 (Saved.insert pos146 checked146 (Saved.insert pos148 checked148 (Saved.insert pos149 checked149 (Saved.insert pos150 checked150 (Saved.insert pos151 checked151 (Saved.insert pos152 checked152 (Saved.insert pos153 checked153 (Saved.insert pos154 checked154 (Saved.insert pos155 checked155 (Saved.insert pos156 checked156 (Saved.empty ledger ranks))))))))))))))))))))

private theorem checked157 : pos157.Tested ledger ranks :=
  saved157.completes pos157 (by kernel_check_true)

private def pos158 : SearchPosition := ⟨5,11,[(3,0,4),(1,0,2),(4,1,3)],[0, 2, 5, 6, 7],619610112⟩

private theorem checked158 : pos158.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos159 : SearchPosition := ⟨6,11,[(3,0,4),(1,0,2)],[0, 2, 4, 5, 6, 7],418578432⟩

private def saved159 : Saved ledger ranks :=
  Saved.insert pos158 checked158 (Saved.empty ledger ranks)

private theorem checked159 : pos159.Tested ledger ranks :=
  saved159.completes pos159 (by kernel_check_true)

private def pos160 : SearchPosition := ⟨6,11,[(3,0,4),(1,0,3)],[0, 2, 4, 5, 6, 7],420544512⟩

private theorem checked160 : pos160.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos161 : SearchPosition := ⟨6,11,[(3,0,4),(1,0,1)],[0, 2, 4, 5, 6, 7],387612672⟩

private theorem checked161 : pos161.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos162 : SearchPosition := ⟨6,12,[(3,0,4),(1,0,11)],[0, 2, 4, 5, 6, 7],394002432⟩

private theorem checked162 : pos162.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos163 : SearchPosition := ⟨6,11,[(3,0,4),(1,0,10)],[0, 2, 4, 5, 6, 7],390070272⟩

private theorem checked163 : pos163.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos164 : SearchPosition := ⟨6,11,[(3,0,4),(1,0,9)],[0, 2, 4, 5, 6, 7],390070272⟩

private theorem checked164 : pos164.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos165 : SearchPosition := ⟨6,11,[(3,0,4),(1,0,8)],[0, 2, 4, 5, 6, 7],390070272⟩

private theorem checked165 : pos165.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos166 : SearchPosition := ⟨6,11,[(3,0,4),(1,0,7)],[0, 2, 4, 5, 6, 7],390070272⟩

private theorem checked166 : pos166.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos167 : SearchPosition := ⟨6,11,[(3,0,4),(1,0,6)],[0, 2, 4, 5, 6, 7],388595712⟩

private theorem checked167 : pos167.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos168 : SearchPosition := ⟨6,11,[(3,0,4),(1,0,5)],[0, 2, 4, 5, 6, 7],388595712⟩

private theorem checked168 : pos168.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos169 : SearchPosition := ⟨7,11,[(3,0,4)],[0, 1, 2, 4, 5, 6, 7],217546752⟩

private def saved169 : Saved ledger ranks :=
  Saved.insert pos159 checked159 (Saved.insert pos160 checked160 (Saved.insert pos161 checked161 (Saved.insert pos162 checked162 (Saved.insert pos163 checked163 (Saved.insert pos164 checked164 (Saved.insert pos165 checked165 (Saved.insert pos166 checked166 (Saved.insert pos167 checked167 (Saved.insert pos168 checked168 (Saved.empty ledger ranks))))))))))

private theorem checked169 : pos169.Tested ledger ranks :=
  saved169.completes pos169 (by kernel_check_true)

private def pos170 : SearchPosition := ⟨6,11,[(3,0,3),(1,0,2)],[0, 2, 4, 5, 6, 7],418578432⟩

private theorem checked170 : pos170.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos171 : SearchPosition := ⟨6,11,[(3,0,3),(1,0,4)],[0, 2, 4, 5, 6, 7],420544512⟩

private theorem checked171 : pos171.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos172 : SearchPosition := ⟨7,11,[(3,0,3)],[0, 1, 2, 4, 5, 6, 7],217546752⟩

private def saved172 : Saved ledger ranks :=
  Saved.insert pos170 checked170 (Saved.insert pos171 checked171 (Saved.empty ledger ranks))

private theorem checked172 : pos172.Tested ledger ranks :=
  saved172.completes pos172 (by kernel_check_true)

private def pos173 : SearchPosition := ⟨5,11,[(3,0,2),(1,0,2),(4,1,3)],[0, 2, 5, 6, 7],602406912⟩

private theorem checked173 : pos173.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos174 : SearchPosition := ⟨6,11,[(3,0,2),(1,0,2)],[0, 2, 4, 5, 6, 7],386629632⟩

private def saved174 : Saved ledger ranks :=
  Saved.insert pos173 checked173 (Saved.empty ledger ranks)

private theorem checked174 : pos174.Tested ledger ranks :=
  saved174.completes pos174 (by kernel_check_true)

private def pos175 : SearchPosition := ⟨6,11,[(3,0,2),(1,0,3)],[0, 2, 4, 5, 6, 7],389087232⟩

private theorem checked175 : pos175.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos176 : SearchPosition := ⟨6,12,[(3,0,2),(1,0,11)],[0, 2, 4, 5, 6, 7],379011072⟩

private theorem checked176 : pos176.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos177 : SearchPosition := ⟨6,11,[(3,0,2),(1,0,10)],[0, 2, 4, 5, 6, 7],375324672⟩

private theorem checked177 : pos177.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos178 : SearchPosition := ⟨6,11,[(3,0,2),(1,0,9)],[0, 2, 4, 5, 6, 7],375324672⟩

private theorem checked178 : pos178.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos179 : SearchPosition := ⟨6,11,[(3,0,2),(1,0,8)],[0, 2, 4, 5, 6, 7],375324672⟩

private theorem checked179 : pos179.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos180 : SearchPosition := ⟨6,11,[(3,0,2),(1,0,7)],[0, 2, 4, 5, 6, 7],375324672⟩

private theorem checked180 : pos180.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos181 : SearchPosition := ⟨6,11,[(3,0,2),(1,0,6)],[0, 2, 4, 5, 6, 7],374341632⟩

private theorem checked181 : pos181.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos182 : SearchPosition := ⟨6,11,[(3,0,2),(1,0,5)],[0, 2, 4, 5, 6, 7],374341632⟩

private theorem checked182 : pos182.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos183 : SearchPosition := ⟨7,11,[(3,0,2)],[0, 1, 2, 4, 5, 6, 7],214597632⟩

private def saved183 : Saved ledger ranks :=
  Saved.insert pos174 checked174 (Saved.insert pos175 checked175 (Saved.insert pos176 checked176 (Saved.insert pos177 checked177 (Saved.insert pos178 checked178 (Saved.insert pos179 checked179 (Saved.insert pos180 checked180 (Saved.insert pos181 checked181 (Saved.insert pos182 checked182 (Saved.empty ledger ranks)))))))))

private theorem checked183 : pos183.Tested ledger ranks :=
  saved183.completes pos183 (by kernel_check_true)

private def pos184 : SearchPosition := ⟨5,12,[(3,0,11),(1,0,2),(4,1,3)],[0, 2, 5, 6, 7],609288192⟩

private theorem checked184 : pos184.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos185 : SearchPosition := ⟨6,12,[(3,0,11),(1,0,2)],[0, 2, 4, 5, 6, 7],404078592⟩

private def saved185 : Saved ledger ranks :=
  Saved.insert pos184 checked184 (Saved.empty ledger ranks)

private theorem checked185 : pos185.Tested ledger ranks :=
  saved185.completes pos185 (by kernel_check_true)

private def pos186 : SearchPosition := ⟨6,12,[(3,0,11),(1,0,3)],[0, 2, 4, 5, 6, 7],389578752⟩

private theorem checked186 : pos186.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos187 : SearchPosition := ⟨6,12,[(3,0,11),(1,0,1)],[0, 2, 4, 5, 6, 7],379256832⟩

private theorem checked187 : pos187.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos188 : SearchPosition := ⟨6,13,[(3,0,11),(1,0,12)],[0, 2, 4, 5, 6, 7],381100032⟩

private theorem checked188 : pos188.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos189 : SearchPosition := ⟨6,12,[(3,0,11),(1,0,10)],[0, 2, 4, 5, 6, 7],377782272⟩

private theorem checked189 : pos189.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos190 : SearchPosition := ⟨6,12,[(3,0,11),(1,0,9)],[0, 2, 4, 5, 6, 7],377782272⟩

private theorem checked190 : pos190.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos191 : SearchPosition := ⟨6,12,[(3,0,11),(1,0,8)],[0, 2, 4, 5, 6, 7],377782272⟩

private theorem checked191 : pos191.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos192 : SearchPosition := ⟨6,12,[(3,0,11),(1,0,7)],[0, 2, 4, 5, 6, 7],377782272⟩

private theorem checked192 : pos192.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos193 : SearchPosition := ⟨6,12,[(3,0,11),(1,0,6)],[0, 2, 4, 5, 6, 7],376061952⟩

private theorem checked193 : pos193.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos194 : SearchPosition := ⟨6,12,[(3,0,11),(1,0,5)],[0, 2, 4, 5, 6, 7],376061952⟩

private theorem checked194 : pos194.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos195 : SearchPosition := ⟨7,12,[(3,0,11)],[0, 1, 2, 4, 5, 6, 7],209190912⟩

private def saved195 : Saved ledger ranks :=
  Saved.insert pos185 checked185 (Saved.insert pos186 checked186 (Saved.insert pos187 checked187 (Saved.insert pos188 checked188 (Saved.insert pos189 checked189 (Saved.insert pos190 checked190 (Saved.insert pos191 checked191 (Saved.insert pos192 checked192 (Saved.insert pos193 checked193 (Saved.insert pos194 checked194 (Saved.empty ledger ranks))))))))))

private theorem checked195 : pos195.Tested ledger ranks :=
  saved195.completes pos195 (by kernel_check_true)

private def pos196 : SearchPosition := ⟨5,11,[(3,0,10),(4,1,3),(1,0,2)],[0, 2, 5, 6, 7],607813632⟩

private theorem checked196 : pos196.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos197 : SearchPosition := ⟨6,11,[(3,0,10),(4,1,3)],[0, 1, 2, 5, 6, 7],409239552⟩

private def saved197 : Saved ledger ranks :=
  Saved.insert pos196 checked196 (Saved.empty ledger ranks)

private theorem checked197 : pos197.Tested ledger ranks :=
  saved197.completes pos197 (by kernel_check_true)

private def pos198 : SearchPosition := ⟨6,11,[(3,0,10),(4,1,2)],[0, 1, 2, 5, 6, 7],394493952⟩

private theorem checked198 : pos198.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos199 : SearchPosition := ⟨6,11,[(3,0,10),(4,1,4)],[0, 1, 2, 5, 6, 7],392036352⟩

private theorem checked199 : pos199.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos200 : SearchPosition := ⟨6,11,[(3,0,10),(4,1,0)],[0, 1, 2, 5, 6, 7],384172032⟩

private theorem checked200 : pos200.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos201 : SearchPosition := ⟨6,12,[(3,0,10),(4,1,11)],[0, 1, 2, 5, 6, 7],385646592⟩

private theorem checked201 : pos201.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos202 : SearchPosition := ⟨7,11,[(3,0,10)],[0, 1, 2, 4, 5, 6, 7],206241792⟩

private def saved202 : Saved ledger ranks :=
  Saved.insert pos197 checked197 (Saved.insert pos198 checked198 (Saved.insert pos199 checked199 (Saved.insert pos200 checked200 (Saved.insert pos201 checked201 (Saved.empty ledger ranks)))))

private theorem checked202 : pos202.Tested ledger ranks :=
  saved202.completes pos202 (by kernel_check_true)

private def pos203 : SearchPosition := ⟨5,11,[(3,0,9),(4,1,3),(1,0,2)],[0, 2, 5, 6, 7],607813632⟩

private theorem checked203 : pos203.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos204 : SearchPosition := ⟨6,11,[(3,0,9),(4,1,3)],[0, 1, 2, 5, 6, 7],409239552⟩

private def saved204 : Saved ledger ranks :=
  Saved.insert pos203 checked203 (Saved.empty ledger ranks)

private theorem checked204 : pos204.Tested ledger ranks :=
  saved204.completes pos204 (by kernel_check_true)

private def pos205 : SearchPosition := ⟨6,11,[(3,0,9),(4,1,2)],[0, 1, 2, 5, 6, 7],394493952⟩

private theorem checked205 : pos205.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos206 : SearchPosition := ⟨6,11,[(3,0,9),(4,1,4)],[0, 1, 2, 5, 6, 7],392036352⟩

private theorem checked206 : pos206.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos207 : SearchPosition := ⟨6,11,[(3,0,9),(4,1,0)],[0, 1, 2, 5, 6, 7],384172032⟩

private theorem checked207 : pos207.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos208 : SearchPosition := ⟨6,12,[(3,0,9),(4,1,11)],[0, 1, 2, 5, 6, 7],385646592⟩

private theorem checked208 : pos208.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos209 : SearchPosition := ⟨7,11,[(3,0,9)],[0, 1, 2, 4, 5, 6, 7],206241792⟩

private def saved209 : Saved ledger ranks :=
  Saved.insert pos204 checked204 (Saved.insert pos205 checked205 (Saved.insert pos206 checked206 (Saved.insert pos207 checked207 (Saved.insert pos208 checked208 (Saved.empty ledger ranks)))))

private theorem checked209 : pos209.Tested ledger ranks :=
  saved209.completes pos209 (by kernel_check_true)

private def pos210 : SearchPosition := ⟨5,11,[(3,0,8),(4,1,3),(1,0,2)],[0, 2, 5, 6, 7],607813632⟩

private theorem checked210 : pos210.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos211 : SearchPosition := ⟨6,11,[(3,0,8),(4,1,3)],[0, 1, 2, 5, 6, 7],409239552⟩

private def saved211 : Saved ledger ranks :=
  Saved.insert pos210 checked210 (Saved.empty ledger ranks)

private theorem checked211 : pos211.Tested ledger ranks :=
  saved211.completes pos211 (by kernel_check_true)

private def pos212 : SearchPosition := ⟨6,11,[(3,0,8),(4,1,2)],[0, 1, 2, 5, 6, 7],394493952⟩

private theorem checked212 : pos212.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos213 : SearchPosition := ⟨6,11,[(3,0,8),(4,1,4)],[0, 1, 2, 5, 6, 7],392036352⟩

private theorem checked213 : pos213.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos214 : SearchPosition := ⟨6,11,[(3,0,8),(4,1,0)],[0, 1, 2, 5, 6, 7],384172032⟩

private theorem checked214 : pos214.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos215 : SearchPosition := ⟨6,12,[(3,0,8),(4,1,11)],[0, 1, 2, 5, 6, 7],385646592⟩

private theorem checked215 : pos215.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos216 : SearchPosition := ⟨7,11,[(3,0,8)],[0, 1, 2, 4, 5, 6, 7],206241792⟩

private def saved216 : Saved ledger ranks :=
  Saved.insert pos211 checked211 (Saved.insert pos212 checked212 (Saved.insert pos213 checked213 (Saved.insert pos214 checked214 (Saved.insert pos215 checked215 (Saved.empty ledger ranks)))))

private theorem checked216 : pos216.Tested ledger ranks :=
  saved216.completes pos216 (by kernel_check_true)

private def pos217 : SearchPosition := ⟨5,11,[(3,0,7),(4,1,3),(1,0,2)],[0, 2, 5, 6, 7],607813632⟩

private theorem checked217 : pos217.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos218 : SearchPosition := ⟨6,11,[(3,0,7),(4,1,3)],[0, 1, 2, 5, 6, 7],409239552⟩

private def saved218 : Saved ledger ranks :=
  Saved.insert pos217 checked217 (Saved.empty ledger ranks)

private theorem checked218 : pos218.Tested ledger ranks :=
  saved218.completes pos218 (by kernel_check_true)

private def pos219 : SearchPosition := ⟨6,11,[(3,0,7),(4,1,2)],[0, 1, 2, 5, 6, 7],394493952⟩

private theorem checked219 : pos219.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos220 : SearchPosition := ⟨6,11,[(3,0,7),(4,1,4)],[0, 1, 2, 5, 6, 7],392036352⟩

private theorem checked220 : pos220.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos221 : SearchPosition := ⟨6,11,[(3,0,7),(4,1,0)],[0, 1, 2, 5, 6, 7],384172032⟩

private theorem checked221 : pos221.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos222 : SearchPosition := ⟨6,12,[(3,0,7),(4,1,11)],[0, 1, 2, 5, 6, 7],385646592⟩

private theorem checked222 : pos222.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos223 : SearchPosition := ⟨7,11,[(3,0,7)],[0, 1, 2, 4, 5, 6, 7],206241792⟩

private def saved223 : Saved ledger ranks :=
  Saved.insert pos218 checked218 (Saved.insert pos219 checked219 (Saved.insert pos220 checked220 (Saved.insert pos221 checked221 (Saved.insert pos222 checked222 (Saved.empty ledger ranks)))))

private theorem checked223 : pos223.Tested ledger ranks :=
  saved223.completes pos223 (by kernel_check_true)

private def pos224 : SearchPosition := ⟨6,11,[(3,0,6),(4,1,3)],[0, 1, 2, 5, 6, 7],406290432⟩

private theorem checked224 : pos224.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos225 : SearchPosition := ⟨6,11,[(3,0,6),(4,1,2)],[0, 1, 2, 5, 6, 7],392036352⟩

private theorem checked225 : pos225.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos226 : SearchPosition := ⟨6,11,[(3,0,6),(4,1,4)],[0, 1, 2, 5, 6, 7],389087232⟩

private theorem checked226 : pos226.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos227 : SearchPosition := ⟨6,11,[(3,0,6),(4,1,0)],[0, 1, 2, 5, 6, 7],380731392⟩

private theorem checked227 : pos227.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos228 : SearchPosition := ⟨7,11,[(3,0,6)],[0, 1, 2, 4, 5, 6, 7],202801152⟩

private def saved228 : Saved ledger ranks :=
  Saved.insert pos224 checked224 (Saved.insert pos225 checked225 (Saved.insert pos226 checked226 (Saved.insert pos227 checked227 (Saved.empty ledger ranks))))

private theorem checked228 : pos228.Tested ledger ranks :=
  saved228.completes pos228 (by kernel_check_true)

private def pos229 : SearchPosition := ⟨6,11,[(3,0,5),(4,1,3)],[0, 1, 2, 5, 6, 7],406290432⟩

private theorem checked229 : pos229.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos230 : SearchPosition := ⟨6,11,[(3,0,5),(4,1,2)],[0, 1, 2, 5, 6, 7],392036352⟩

private theorem checked230 : pos230.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos231 : SearchPosition := ⟨6,11,[(3,0,5),(4,1,4)],[0, 1, 2, 5, 6, 7],389087232⟩

private theorem checked231 : pos231.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos232 : SearchPosition := ⟨6,11,[(3,0,5),(4,1,0)],[0, 1, 2, 5, 6, 7],380731392⟩

private theorem checked232 : pos232.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos233 : SearchPosition := ⟨7,11,[(3,0,5)],[0, 1, 2, 4, 5, 6, 7],202801152⟩

private def saved233 : Saved ledger ranks :=
  Saved.insert pos229 checked229 (Saved.insert pos230 checked230 (Saved.insert pos231 checked231 (Saved.insert pos232 checked232 (Saved.empty ledger ranks))))

private theorem checked233 : pos233.Tested ledger ranks :=
  saved233.completes pos233 (by kernel_check_true)

private def pos234 : SearchPosition := ⟨6,12,[(3,11,1),(1,0,2)],[0, 2, 4, 5, 6, 7],372375552⟩

private theorem checked234 : pos234.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos235 : SearchPosition := ⟨7,12,[(3,11,1)],[0, 1, 2, 4, 5, 6, 7],160038912⟩

private def saved235 : Saved ledger ranks :=
  Saved.insert pos234 checked234 (Saved.empty ledger ranks)

private theorem checked235 : pos235.Tested ledger ranks :=
  saved235.completes pos235 (by kernel_check_true)

private def pos236 : SearchPosition := ⟨5,11,[(3,4,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],602406912⟩

private theorem checked236 : pos236.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos237 : SearchPosition := ⟨7,11,[(3,4,1)],[0, 1, 2, 4, 5, 6, 7],159055872⟩

private def saved237 : Saved ledger ranks :=
  Saved.insert pos236 checked236 (Saved.empty ledger ranks)

private theorem checked237 : pos237.Tested ledger ranks :=
  saved237.completes pos237 (by kernel_check_true)

private def pos238 : SearchPosition := ⟨5,11,[(3,3,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],602406912⟩

private theorem checked238 : pos238.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos239 : SearchPosition := ⟨7,11,[(3,3,1)],[0, 1, 2, 4, 5, 6, 7],159055872⟩

private def saved239 : Saved ledger ranks :=
  Saved.insert pos238 checked238 (Saved.empty ledger ranks)

private theorem checked239 : pos239.Tested ledger ranks :=
  saved239.completes pos239 (by kernel_check_true)

private def pos240 : SearchPosition := ⟨7,11,[(3,2,1)],[0, 1, 2, 4, 5, 6, 7],157089792⟩

private theorem checked240 : pos240.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos241 : SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],601915392⟩

private theorem checked241 : pos241.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos242 : SearchPosition := ⟨7,11,[(3,10,1)],[0, 1, 2, 4, 5, 6, 7],154140672⟩

private def saved242 : Saved ledger ranks :=
  Saved.insert pos241 checked241 (Saved.empty ledger ranks)

private theorem checked242 : pos242.Tested ledger ranks :=
  saved242.completes pos242 (by kernel_check_true)

private def pos243 : SearchPosition := ⟨5,11,[(3,9,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],601915392⟩

private theorem checked243 : pos243.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos244 : SearchPosition := ⟨7,11,[(3,9,1)],[0, 1, 2, 4, 5, 6, 7],154140672⟩

private def saved244 : Saved ledger ranks :=
  Saved.insert pos243 checked243 (Saved.empty ledger ranks)

private theorem checked244 : pos244.Tested ledger ranks :=
  saved244.completes pos244 (by kernel_check_true)

private def pos245 : SearchPosition := ⟨5,11,[(3,8,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],601915392⟩

private theorem checked245 : pos245.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos246 : SearchPosition := ⟨7,11,[(3,8,1)],[0, 1, 2, 4, 5, 6, 7],154140672⟩

private def saved246 : Saved ledger ranks :=
  Saved.insert pos245 checked245 (Saved.empty ledger ranks)

private theorem checked246 : pos246.Tested ledger ranks :=
  saved246.completes pos246 (by kernel_check_true)

private def pos247 : SearchPosition := ⟨5,11,[(3,7,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],601915392⟩

private theorem checked247 : pos247.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos248 : SearchPosition := ⟨7,11,[(3,7,1)],[0, 1, 2, 4, 5, 6, 7],154140672⟩

private def saved248 : Saved ledger ranks :=
  Saved.insert pos247 checked247 (Saved.empty ledger ranks)

private theorem checked248 : pos248.Tested ledger ranks :=
  saved248.completes pos248 (by kernel_check_true)

private def pos249 : SearchPosition := ⟨6,11,[(3,6,1),(1,0,2)],[0, 2, 4, 5, 6, 7],364019712⟩

private theorem checked249 : pos249.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos250 : SearchPosition := ⟨7,11,[(3,6,1)],[0, 1, 2, 4, 5, 6, 7],145293312⟩

private def saved250 : Saved ledger ranks :=
  Saved.insert pos249 checked249 (Saved.empty ledger ranks)

private theorem checked250 : pos250.Tested ledger ranks :=
  saved250.completes pos250 (by kernel_check_true)

private def pos251 : SearchPosition := ⟨6,11,[(3,5,1),(1,0,2)],[0, 2, 4, 5, 6, 7],364019712⟩

private theorem checked251 : pos251.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos252 : SearchPosition := ⟨7,11,[(3,5,1)],[0, 1, 2, 4, 5, 6, 7],145293312⟩

private def saved252 : Saved ledger ranks :=
  Saved.insert pos251 checked251 (Saved.empty ledger ranks)

private theorem checked252 : pos252.Tested ledger ranks :=
  saved252.completes pos252 (by kernel_check_true)

private def pos253 : SearchPosition := ⟨7,11,[(3,3,4)],[0, 1, 2, 4, 5, 6, 7],102531072⟩

private theorem checked253 : pos253.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos254 : SearchPosition := ⟨7,11,[(3,3,2)],[0, 1, 2, 4, 5, 6, 7],99581952⟩

private theorem checked254 : pos254.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved255 : Saved ledger ranks :=
  Saved.insert pos157 checked157 (Saved.insert pos169 checked169 (Saved.insert pos172 checked172 (Saved.insert pos183 checked183 (Saved.insert pos195 checked195 (Saved.insert pos202 checked202 (Saved.insert pos209 checked209 (Saved.insert pos216 checked216 (Saved.insert pos223 checked223 (Saved.insert pos228 checked228 (Saved.insert pos233 checked233 (Saved.insert pos235 checked235 (Saved.insert pos237 checked237 (Saved.insert pos239 checked239 (Saved.insert pos240 checked240 (Saved.insert pos242 checked242 (Saved.insert pos244 checked244 (Saved.insert pos246 checked246 (Saved.insert pos248 checked248 (Saved.insert pos250 checked250 (Saved.insert pos252 checked252 (Saved.insert pos253 checked253 (Saved.insert pos254 checked254 (Saved.empty ledger ranks)))))))))))))))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved255.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row0004
