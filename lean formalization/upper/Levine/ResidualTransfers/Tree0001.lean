import Levine.ResidualTransfers.Data0001

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 1. -/
namespace Levine.BookPair.ResidualTransfers.Row0001

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1601175552⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,10)],[0],1557921792⟩

private theorem checked1 : pos1.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos2 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,3)],[0],1541210112⟩

private theorem checked2 : pos2.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos3 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,2)],[0],1541210112⟩

private theorem checked3 : pos3.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos4 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,9)],[0],1555955712⟩

private theorem checked4 : pos4.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos5 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,8)],[0],1555955712⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,0)],[0],1535311872⟩

private theorem checked6 : pos6.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos7 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,7)],[0],1554972672⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,6)],[0],1554972672⟩

private theorem checked8 : pos8.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos9 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,5)],[0],1553006592⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)],[0, 6],1409482752⟩

private def saved10 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.insert pos1 checked1 (Saved.insert pos2 checked2 (Saved.insert pos3 checked3 (Saved.insert pos4 checked4 (Saved.insert pos5 checked5 (Saved.insert pos6 checked6 (Saved.insert pos7 checked7 (Saved.insert pos8 checked8 (Saved.insert pos9 checked9 (Saved.empty ledger ranks))))))))))

private theorem checked10 : pos10.Tested ledger ranks :=
  saved10.completes pos10 (by kernel_check_true)

private def pos11 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,10),(6,1,4)],[0],1557921792⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,10)],[0, 6],1345093632⟩

private def saved12 : Saved ledger ranks :=
  Saved.insert pos11 checked11 (Saved.empty ledger ranks)

private theorem checked12 : pos12.Tested ledger ranks :=
  saved12.completes pos12 (by kernel_check_true)

private def pos13 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,4),(6,1,4)],[0],1541210112⟩

private theorem checked13 : pos13.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos14 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,2),(6,1,4)],[0],1541210112⟩

private theorem checked14 : pos14.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos15 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,9),(6,1,4)],[0],1555955712⟩

private theorem checked15 : pos15.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos16 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,8),(6,1,4)],[0],1555955712⟩

private theorem checked16 : pos16.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos17 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,1),(6,1,4)],[0],1535311872⟩

private theorem checked17 : pos17.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos18 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,7),(6,1,4)],[0],1554972672⟩

private theorem checked18 : pos18.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos19 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,5),(6,1,4)],[0],1554972672⟩

private theorem checked19 : pos19.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos20 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,6),(6,1,4)],[0],1553006592⟩

private theorem checked20 : pos20.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos21 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0, 6, 7],1190264832⟩

private def saved21 : Saved ledger ranks :=
  Saved.insert pos10 checked10 (Saved.insert pos12 checked12 (Saved.insert pos13 checked13 (Saved.insert pos14 checked14 (Saved.insert pos15 checked15 (Saved.insert pos16 checked16 (Saved.insert pos17 checked17 (Saved.insert pos18 checked18 (Saved.insert pos19 checked19 (Saved.insert pos20 checked20 (Saved.empty ledger ranks))))))))))

private theorem checked21 : pos21.Tested ledger ranks :=
  saved21.completes pos21 (by kernel_check_true)

private def pos22 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,4)],[0],1557921792⟩

private theorem checked22 : pos22.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos23 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,10)],[0],1542193152⟩

private theorem checked23 : pos23.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos24 : SearchPosition := ⟨1,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,11)],[0],1528430592⟩

private theorem checked24 : pos24.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos25 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,9)],[0],1526464512⟩

private theorem checked25 : pos25.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos26 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,8)],[0],1526464512⟩

private theorem checked26 : pos26.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos27 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,7)],[0],1524498432⟩

private theorem checked27 : pos27.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos28 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,6)],[0],1524498432⟩

private theorem checked28 : pos28.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos29 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3),(6,1,5)],[0],1524498432⟩

private theorem checked29 : pos29.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos30 : SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(7,0,3)],[0, 6],1379008512⟩

private def saved30 : Saved ledger ranks :=
  Saved.insert pos22 checked22 (Saved.insert pos23 checked23 (Saved.insert pos24 checked24 (Saved.insert pos25 checked25 (Saved.insert pos26 checked26 (Saved.insert pos27 checked27 (Saved.insert pos28 checked28 (Saved.insert pos29 checked29 (Saved.empty ledger ranks))))))))

private theorem checked30 : pos30.Tested ledger ranks :=
  saved30.completes pos30 (by kernel_check_true)

private def pos31 : SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10)],[0, 6, 7],1149468672⟩

private def saved31 : Saved ledger ranks :=
  Saved.insert pos30 checked30 (Saved.empty ledger ranks)

private theorem checked31 : pos31.Tested ledger ranks :=
  saved31.completes pos31 (by kernel_check_true)

private def pos32 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(7,0,3),(6,1,4)],[0],1541210112⟩

private theorem checked32 : pos32.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos33 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3),(7,0,3)],[0, 6],1359347712⟩

private def saved33 : Saved ledger ranks :=
  Saved.insert pos32 checked32 (Saved.empty ledger ranks)

private theorem checked33 : pos33.Tested ledger ranks :=
  saved33.completes pos33 (by kernel_check_true)

private def pos34 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3)],[0, 6, 7],1137180672⟩

private def saved34 : Saved ledger ranks :=
  Saved.insert pos33 checked33 (Saved.empty ledger ranks)

private theorem checked34 : pos34.Tested ledger ranks :=
  saved34.completes pos34 (by kernel_check_true)

private def pos35 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(7,0,3),(6,1,4)],[0],1541210112⟩

private theorem checked35 : pos35.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos36 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2),(7,0,3)],[0, 6],1359347712⟩

private def saved36 : Saved ledger ranks :=
  Saved.insert pos35 checked35 (Saved.empty ledger ranks)

private theorem checked36 : pos36.Tested ledger ranks :=
  saved36.completes pos36 (by kernel_check_true)

private def pos37 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2)],[0, 6, 7],1122435072⟩

private def saved37 : Saved ledger ranks :=
  Saved.insert pos36 checked36 (Saved.empty ledger ranks)

private theorem checked37 : pos37.Tested ledger ranks :=
  saved37.completes pos37 (by kernel_check_true)

private def pos38 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,4)],[0],1555955712⟩

private theorem checked38 : pos38.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos39 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,10)],[0],1526464512⟩

private theorem checked39 : pos39.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos40 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3),(6,1,9)],[0],1538260992⟩

private theorem checked40 : pos40.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos41 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(7,0,3)],[0, 6],1377042432⟩

private def saved41 : Saved ledger ranks :=
  Saved.insert pos38 checked38 (Saved.insert pos39 checked39 (Saved.insert pos40 checked40 (Saved.empty ledger ranks)))

private theorem checked41 : pos41.Tested ledger ranks :=
  saved41.completes pos41 (by kernel_check_true)

private def pos42 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0, 6, 7],1147011072⟩

private def saved42 : Saved ledger ranks :=
  Saved.insert pos41 checked41 (Saved.empty ledger ranks)

private theorem checked42 : pos42.Tested ledger ranks :=
  saved42.completes pos42 (by kernel_check_true)

private def pos43 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,4)],[0],1555955712⟩

private theorem checked43 : pos43.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos44 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,10)],[0],1526464512⟩

private theorem checked44 : pos44.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos45 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3),(6,1,8)],[0],1538260992⟩

private theorem checked45 : pos45.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos46 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(7,0,3)],[0, 6],1377042432⟩

private def saved46 : Saved ledger ranks :=
  Saved.insert pos43 checked43 (Saved.insert pos44 checked44 (Saved.insert pos45 checked45 (Saved.empty ledger ranks)))

private theorem checked46 : pos46.Tested ledger ranks :=
  saved46.completes pos46 (by kernel_check_true)

private def pos47 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0, 6, 7],1147011072⟩

private def saved47 : Saved ledger ranks :=
  Saved.insert pos46 checked46 (Saved.empty ledger ranks)

private theorem checked47 : pos47.Tested ledger ranks :=
  saved47.completes pos47 (by kernel_check_true)

private def pos48 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1),(7,0,3),(6,1,4)],[0],1535311872⟩

private theorem checked48 : pos48.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos49 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1),(7,0,3)],[0, 6],1369178112⟩

private def saved49 : Saved ledger ranks :=
  Saved.insert pos48 checked48 (Saved.empty ledger ranks)

private theorem checked49 : pos49.Tested ledger ranks :=
  saved49.completes pos49 (by kernel_check_true)

private def pos50 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1)],[0, 6, 7],1144061952⟩

private def saved50 : Saved ledger ranks :=
  Saved.insert pos49 checked49 (Saved.empty ledger ranks)

private theorem checked50 : pos50.Tested ledger ranks :=
  saved50.completes pos50 (by kernel_check_true)

private def pos51 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,3),(6,1,4)],[0],1554972672⟩

private theorem checked51 : pos51.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos52 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,3),(6,1,10)],[0],1524498432⟩

private theorem checked52 : pos52.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos53 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,3),(6,1,7)],[0],1534328832⟩

private theorem checked53 : pos53.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos54 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(7,0,3)],[0, 6],1375076352⟩

private def saved54 : Saved ledger ranks :=
  Saved.insert pos51 checked51 (Saved.insert pos52 checked52 (Saved.insert pos53 checked53 (Saved.empty ledger ranks)))

private theorem checked54 : pos54.Tested ledger ranks :=
  saved54.completes pos54 (by kernel_check_true)

private def pos55 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0, 6, 7],1145044992⟩

private def saved55 : Saved ledger ranks :=
  Saved.insert pos54 checked54 (Saved.empty ledger ranks)

private theorem checked55 : pos55.Tested ledger ranks :=
  saved55.completes pos55 (by kernel_check_true)

private def pos56 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,4)],[0],1554972672⟩

private theorem checked56 : pos56.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos57 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,10)],[0],1524498432⟩

private theorem checked57 : pos57.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos58 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3),(6,1,6)],[0],1534328832⟩

private theorem checked58 : pos58.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos59 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(7,0,3)],[0, 6],1375076352⟩

private def saved59 : Saved ledger ranks :=
  Saved.insert pos56 checked56 (Saved.insert pos57 checked57 (Saved.insert pos58 checked58 (Saved.empty ledger ranks)))

private theorem checked59 : pos59.Tested ledger ranks :=
  saved59.completes pos59 (by kernel_check_true)

private def pos60 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6)],[0, 6, 7],1145044992⟩

private def saved60 : Saved ledger ranks :=
  Saved.insert pos59 checked59 (Saved.empty ledger ranks)

private theorem checked60 : pos60.Tested ledger ranks :=
  saved60.completes pos60 (by kernel_check_true)

private def pos61 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,4)],[0],1553006592⟩

private theorem checked61 : pos61.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos62 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,10)],[0],1524498432⟩

private theorem checked62 : pos62.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos63 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3),(6,1,5)],[0],1534328832⟩

private theorem checked63 : pos63.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos64 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(7,0,3)],[0, 6],1373110272⟩

private def saved64 : Saved ledger ranks :=
  Saved.insert pos61 checked61 (Saved.insert pos62 checked62 (Saved.insert pos63 checked63 (Saved.empty ledger ranks)))

private theorem checked64 : pos64.Tested ledger ranks :=
  saved64.completes pos64 (by kernel_check_true)

private def pos65 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)],[0, 6, 7],1143078912⟩

private def saved65 : Saved ledger ranks :=
  Saved.insert pos64 checked64 (Saved.empty ledger ranks)

private theorem checked65 : pos65.Tested ledger ranks :=
  saved65.completes pos65 (by kernel_check_true)

private def pos66 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],990707712⟩

private def saved66 : Saved ledger ranks :=
  Saved.insert pos21 checked21 (Saved.insert pos31 checked31 (Saved.insert pos34 checked34 (Saved.insert pos37 checked37 (Saved.insert pos42 checked42 (Saved.insert pos47 checked47 (Saved.insert pos50 checked50 (Saved.insert pos55 checked55 (Saved.insert pos60 checked60 (Saved.insert pos65 checked65 (Saved.empty ledger ranks))))))))))

private theorem checked66 : pos66.Tested ledger ranks :=
  saved66.completes pos66 (by kernel_check_true)

private def pos67 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,3),(6,1,4)],[0],1557921792⟩

private theorem checked67 : pos67.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos68 : SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,3)],[0, 6],1345093632⟩

private def saved68 : Saved ledger ranks :=
  Saved.insert pos67 checked67 (Saved.empty ledger ranks)

private theorem checked68 : pos68.Tested ledger ranks :=
  saved68.completes pos68 (by kernel_check_true)

private def pos69 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,10),(6,1,4)],[0],1542193152⟩

private theorem checked69 : pos69.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos70 : SearchPosition := ⟨1,12,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,11),(6,1,4)],[0],1528430592⟩

private theorem checked70 : pos70.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos71 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,9),(6,1,4)],[0],1526464512⟩

private theorem checked71 : pos71.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos72 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,8),(6,1,4)],[0],1526464512⟩

private theorem checked72 : pos72.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos73 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,7),(6,1,4)],[0],1524498432⟩

private theorem checked73 : pos73.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos74 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,5),(6,1,4)],[0],1524498432⟩

private theorem checked74 : pos74.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos75 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(7,0,6),(6,1,4)],[0],1524498432⟩

private theorem checked75 : pos75.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos76 : SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4)],[0, 6, 7],1149468672⟩

private def saved76 : Saved ledger ranks :=
  Saved.insert pos68 checked68 (Saved.insert pos69 checked69 (Saved.insert pos70 checked70 (Saved.insert pos71 checked71 (Saved.insert pos72 checked72 (Saved.insert pos73 checked73 (Saved.insert pos74 checked74 (Saved.insert pos75 checked75 (Saved.empty ledger ranks))))))))

private theorem checked76 : pos76.Tested ledger ranks :=
  saved76.completes pos76 (by kernel_check_true)

private def pos77 : SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10)],[0, 5, 6, 7],933199872⟩

private def saved77 : Saved ledger ranks :=
  Saved.insert pos76 checked76 (Saved.empty ledger ranks)

private theorem checked77 : pos77.Tested ledger ranks :=
  saved77.completes pos77 (by kernel_check_true)

private def pos78 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(7,0,3),(6,1,4)],[0],1541210112⟩

private theorem checked78 : pos78.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos79 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4)],[0, 6, 7],1137180672⟩

private def saved79 : Saved ledger ranks :=
  Saved.insert pos78 checked78 (Saved.empty ledger ranks)

private theorem checked79 : pos79.Tested ledger ranks :=
  saved79.completes pos79 (by kernel_check_true)

private def pos80 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0, 5, 6, 7],923860992⟩

private def saved80 : Saved ledger ranks :=
  Saved.insert pos79 checked79 (Saved.empty ledger ranks)

private theorem checked80 : pos80.Tested ledger ranks :=
  saved80.completes pos80 (by kernel_check_true)

private def pos81 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(7,0,3),(6,1,4)],[0],1541210112⟩

private theorem checked81 : pos81.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos82 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4)],[0, 6, 7],1142095872⟩

private def saved82 : Saved ledger ranks :=
  Saved.insert pos81 checked81 (Saved.empty ledger ranks)

private theorem checked82 : pos82.Tested ledger ranks :=
  saved82.completes pos82 (by kernel_check_true)

private def pos83 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,1)],[0, 6, 7],1103757312⟩

private theorem checked83 : pos83.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos84 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0, 5, 6, 7],926810112⟩

private def saved84 : Saved ledger ranks :=
  Saved.insert pos82 checked82 (Saved.insert pos83 checked83 (Saved.empty ledger ranks))

private theorem checked84 : pos84.Tested ledger ranks :=
  saved84.completes pos84 (by kernel_check_true)

private def pos85 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,3),(6,1,4)],[0],1555955712⟩

private theorem checked85 : pos85.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos86 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,10),(6,1,4)],[0],1526464512⟩

private theorem checked86 : pos86.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos87 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(7,0,9),(6,1,4)],[0],1538260992⟩

private theorem checked87 : pos87.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos88 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4)],[0, 6, 7],1147011072⟩

private def saved88 : Saved ledger ranks :=
  Saved.insert pos85 checked85 (Saved.insert pos86 checked86 (Saved.insert pos87 checked87 (Saved.empty ledger ranks)))

private theorem checked88 : pos88.Tested ledger ranks :=
  saved88.completes pos88 (by kernel_check_true)

private def pos89 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0, 5, 6, 7],930742272⟩

private def saved89 : Saved ledger ranks :=
  Saved.insert pos88 checked88 (Saved.empty ledger ranks)

private theorem checked89 : pos89.Tested ledger ranks :=
  saved89.completes pos89 (by kernel_check_true)

private def pos90 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,3),(6,1,4)],[0],1555955712⟩

private theorem checked90 : pos90.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos91 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,10),(6,1,4)],[0],1526464512⟩

private theorem checked91 : pos91.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos92 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(7,0,8),(6,1,4)],[0],1538260992⟩

private theorem checked92 : pos92.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos93 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4)],[0, 6, 7],1147011072⟩

private def saved93 : Saved ledger ranks :=
  Saved.insert pos90 checked90 (Saved.insert pos91 checked91 (Saved.insert pos92 checked92 (Saved.empty ledger ranks)))

private theorem checked93 : pos93.Tested ledger ranks :=
  saved93.completes pos93 (by kernel_check_true)

private def pos94 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0, 5, 6, 7],930742272⟩

private def saved94 : Saved ledger ranks :=
  Saved.insert pos93 checked93 (Saved.empty ledger ranks)

private theorem checked94 : pos94.Tested ledger ranks :=
  saved94.completes pos94 (by kernel_check_true)

private def pos95 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4),(7,0,3),(6,1,4)],[0],1535311872⟩

private theorem checked95 : pos95.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos96 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4)],[0, 6, 7],1144061952⟩

private def saved96 : Saved ledger ranks :=
  Saved.insert pos95 checked95 (Saved.empty ledger ranks)

private theorem checked96 : pos96.Tested ledger ranks :=
  saved96.completes pos96 (by kernel_check_true)

private def pos97 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0)],[0, 5, 6, 7],924844032⟩

private def saved97 : Saved ledger ranks :=
  Saved.insert pos96 checked96 (Saved.empty ledger ranks)

private theorem checked97 : pos97.Tested ledger ranks :=
  saved97.completes pos97 (by kernel_check_true)

private def pos98 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,3),(6,1,4)],[0],1554972672⟩

private theorem checked98 : pos98.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos99 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,10),(6,1,4)],[0],1524498432⟩

private theorem checked99 : pos99.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos100 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(7,0,7),(6,1,4)],[0],1534328832⟩

private theorem checked100 : pos100.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos101 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4)],[0, 6, 7],1145044992⟩

private def saved101 : Saved ledger ranks :=
  Saved.insert pos98 checked98 (Saved.insert pos99 checked99 (Saved.insert pos100 checked100 (Saved.empty ledger ranks)))

private theorem checked101 : pos101.Tested ledger ranks :=
  saved101.completes pos101 (by kernel_check_true)

private def pos102 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0, 5, 6, 7],927793152⟩

private def saved102 : Saved ledger ranks :=
  Saved.insert pos101 checked101 (Saved.empty ledger ranks)

private theorem checked102 : pos102.Tested ledger ranks :=
  saved102.completes pos102 (by kernel_check_true)

private def pos103 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,3),(6,1,4)],[0],1554972672⟩

private theorem checked103 : pos103.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos104 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,10),(6,1,4)],[0],1524498432⟩

private theorem checked104 : pos104.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos105 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(7,0,5),(6,1,4)],[0],1534328832⟩

private theorem checked105 : pos105.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos106 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4)],[0, 6, 7],1145044992⟩

private def saved106 : Saved ledger ranks :=
  Saved.insert pos103 checked103 (Saved.insert pos104 checked104 (Saved.insert pos105 checked105 (Saved.empty ledger ranks)))

private theorem checked106 : pos106.Tested ledger ranks :=
  saved106.completes pos106 (by kernel_check_true)

private def pos107 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0, 5, 6, 7],927793152⟩

private def saved107 : Saved ledger ranks :=
  Saved.insert pos106 checked106 (Saved.empty ledger ranks)

private theorem checked107 : pos107.Tested ledger ranks :=
  saved107.completes pos107 (by kernel_check_true)

private def pos108 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,3),(6,1,4)],[0],1553006592⟩

private theorem checked108 : pos108.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos109 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,10),(6,1,4)],[0],1524498432⟩

private theorem checked109 : pos109.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos110 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(7,0,6),(6,1,4)],[0],1534328832⟩

private theorem checked110 : pos110.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos111 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4)],[0, 6, 7],1143078912⟩

private def saved111 : Saved ledger ranks :=
  Saved.insert pos108 checked108 (Saved.insert pos109 checked109 (Saved.insert pos110 checked110 (Saved.empty ledger ranks)))

private theorem checked111 : pos111.Tested ledger ranks :=
  saved111.completes pos111 (by kernel_check_true)

private def pos112 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0, 5, 6, 7],925827072⟩

private def saved112 : Saved ledger ranks :=
  Saved.insert pos111 checked111 (Saved.empty ledger ranks)

private theorem checked112 : pos112.Tested ledger ranks :=
  saved112.completes pos112 (by kernel_check_true)

private def pos113 : SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,10,3)],[0, 5, 6, 7],881590272⟩

private theorem checked113 : pos113.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos114 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,3)],[0, 5, 6, 7],877658112⟩

private theorem checked114 : pos114.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos115 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,3)],[0, 5, 6, 7],877658112⟩

private theorem checked115 : pos115.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos116 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,3)],[0, 5, 6, 7],875692032⟩

private theorem checked116 : pos116.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos117 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,3)],[0, 5, 6, 7],875692032⟩

private theorem checked117 : pos117.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos118 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,3)],[0, 5, 6, 7],875692032⟩

private theorem checked118 : pos118.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos119 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,3)],[0, 5, 6, 7],875692032⟩

private theorem checked119 : pos119.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos120 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,3)],[0, 5, 6, 7],871759872⟩

private theorem checked120 : pos120.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos121 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,0,3)],[0, 5, 6, 7],864878592⟩

private theorem checked121 : pos121.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos122 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],759693312⟩

private def saved122 : Saved ledger ranks :=
  Saved.insert pos66 checked66 (Saved.insert pos77 checked77 (Saved.insert pos80 checked80 (Saved.insert pos84 checked84 (Saved.insert pos89 checked89 (Saved.insert pos94 checked94 (Saved.insert pos97 checked97 (Saved.insert pos102 checked102 (Saved.insert pos107 checked107 (Saved.insert pos112 checked112 (Saved.insert pos113 checked113 (Saved.insert pos114 checked114 (Saved.insert pos115 checked115 (Saved.insert pos116 checked116 (Saved.insert pos117 checked117 (Saved.insert pos118 checked118 (Saved.insert pos119 checked119 (Saved.insert pos120 checked120 (Saved.insert pos121 checked121 (Saved.empty ledger ranks)))))))))))))))))))

private theorem checked122 : pos122.Tested ledger ranks :=
  saved122.completes pos122 (by kernel_check_true)

private def pos123 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1557921792⟩

private theorem checked123 : pos123.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos124 : SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,4),(7,0,3)],[0, 6],1345093632⟩

private def saved124 : Saved ledger ranks :=
  Saved.insert pos123 checked123 (Saved.empty ledger ranks)

private theorem checked124 : pos124.Tested ledger ranks :=
  saved124.completes pos124 (by kernel_check_true)

private def pos125 : SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,4)],[0, 6, 7],1120468992⟩

private def saved125 : Saved ledger ranks :=
  Saved.insert pos124 checked124 (Saved.empty ledger ranks)

private theorem checked125 : pos125.Tested ledger ranks :=
  saved125.completes pos125 (by kernel_check_true)

private def pos126 : SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3)],[0, 5, 6, 7],912064512⟩

private def saved126 : Saved ledger ranks :=
  Saved.insert pos125 checked125 (Saved.empty ledger ranks)

private theorem checked126 : pos126.Tested ledger ranks :=
  saved126.completes pos126 (by kernel_check_true)

private def pos127 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,10)],[0, 4, 5, 6, 7],689897472⟩

private def saved127 : Saved ledger ranks :=
  Saved.insert pos126 checked126 (Saved.empty ledger ranks)

private theorem checked127 : pos127.Tested ledger ranks :=
  saved127.completes pos127 (by kernel_check_true)

private def pos128 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1541210112⟩

private theorem checked128 : pos128.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos129 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,3),(5,0,4)],[0, 6, 7],1105723392⟩

private def saved129 : Saved ledger ranks :=
  Saved.insert pos128 checked128 (Saved.empty ledger ranks)

private theorem checked129 : pos129.Tested ledger ranks :=
  saved129.completes pos129 (by kernel_check_true)

private def pos130 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,4),(4,1,3)],[0, 5, 6, 7],906166272⟩

private def saved130 : Saved ledger ranks :=
  Saved.insert pos129 checked129 (Saved.empty ledger ranks)

private theorem checked130 : pos130.Tested ledger ranks :=
  saved130.completes pos130 (by kernel_check_true)

private def pos131 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,4)],[0, 4, 5, 6, 7],690880512⟩

private def saved131 : Saved ledger ranks :=
  Saved.insert pos130 checked130 (Saved.empty ledger ranks)

private theorem checked131 : pos131.Tested ledger ranks :=
  saved131.completes pos131 (by kernel_check_true)

private def pos132 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1541210112⟩

private theorem checked132 : pos132.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos133 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,3),(5,0,4)],[0, 6, 7],1115553792⟩

private def saved133 : Saved ledger ranks :=
  Saved.insert pos132 checked132 (Saved.empty ledger ranks)

private theorem checked133 : pos133.Tested ledger ranks :=
  saved133.completes pos133 (by kernel_check_true)

private def pos134 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,3),(4,1,3)],[0, 5, 6, 7],904200192⟩

private def saved134 : Saved ledger ranks :=
  Saved.insert pos133 checked133 (Saved.empty ledger ranks)

private theorem checked134 : pos134.Tested ledger ranks :=
  saved134.completes pos134 (by kernel_check_true)

private def pos135 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,3)],[0, 4, 5, 6, 7],690880512⟩

private def saved135 : Saved ledger ranks :=
  Saved.insert pos134 checked134 (Saved.empty ledger ranks)

private theorem checked135 : pos135.Tested ledger ranks :=
  saved135.completes pos135 (by kernel_check_true)

private def pos136 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1555955712⟩

private theorem checked136 : pos136.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos137 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3),(5,0,4)],[0, 6, 7],1117519872⟩

private def saved137 : Saved ledger ranks :=
  Saved.insert pos136 checked136 (Saved.empty ledger ranks)

private theorem checked137 : pos137.Tested ledger ranks :=
  saved137.completes pos137 (by kernel_check_true)

private def pos138 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3)],[0, 5, 6, 7],909115392⟩

private def saved138 : Saved ledger ranks :=
  Saved.insert pos137 checked137 (Saved.empty ledger ranks)

private theorem checked138 : pos138.Tested ledger ranks :=
  saved138.completes pos138 (by kernel_check_true)

private def pos139 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,9)],[0, 4, 5, 6, 7],686948352⟩

private def saved139 : Saved ledger ranks :=
  Saved.insert pos138 checked138 (Saved.empty ledger ranks)

private theorem checked139 : pos139.Tested ledger ranks :=
  saved139.completes pos139 (by kernel_check_true)

private def pos140 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1555955712⟩

private theorem checked140 : pos140.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos141 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,4)],[0, 6, 7],1117519872⟩

private def saved141 : Saved ledger ranks :=
  Saved.insert pos140 checked140 (Saved.empty ledger ranks)

private theorem checked141 : pos141.Tested ledger ranks :=
  saved141.completes pos141 (by kernel_check_true)

private def pos142 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,3)],[0, 5, 6, 7],909115392⟩

private def saved142 : Saved ledger ranks :=
  Saved.insert pos141 checked141 (Saved.empty ledger ranks)

private theorem checked142 : pos142.Tested ledger ranks :=
  saved142.completes pos142 (by kernel_check_true)

private def pos143 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,8)],[0, 4, 5, 6, 7],686948352⟩

private def saved143 : Saved ledger ranks :=
  Saved.insert pos142 checked142 (Saved.empty ledger ranks)

private theorem checked143 : pos143.Tested ledger ranks :=
  saved143.completes pos143 (by kernel_check_true)

private def pos144 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,0),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1535311872⟩

private theorem checked144 : pos144.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos145 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,0),(4,1,3)],[0, 5, 6, 7],883556352⟩

private def saved145 : Saved ledger ranks :=
  Saved.insert pos144 checked144 (Saved.empty ledger ranks)

private theorem checked145 : pos145.Tested ledger ranks :=
  saved145.completes pos145 (by kernel_check_true)

private def pos146 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,0)],[0, 4, 5, 6, 7],656474112⟩

private def saved146 : Saved ledger ranks :=
  Saved.insert pos145 checked145 (Saved.empty ledger ranks)

private theorem checked146 : pos146.Tested ledger ranks :=
  saved146.completes pos146 (by kernel_check_true)

private def pos147 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1554972672⟩

private theorem checked147 : pos147.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos148 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,3),(5,0,4)],[0, 6, 7],1116536832⟩

private def saved148 : Saved ledger ranks :=
  Saved.insert pos147 checked147 (Saved.empty ledger ranks)

private theorem checked148 : pos148.Tested ledger ranks :=
  saved148.completes pos148 (by kernel_check_true)

private def pos149 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,3)],[0, 5, 6, 7],907149312⟩

private def saved149 : Saved ledger ranks :=
  Saved.insert pos148 checked148 (Saved.empty ledger ranks)

private theorem checked149 : pos149.Tested ledger ranks :=
  saved149.completes pos149 (by kernel_check_true)

private def pos150 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,6)],[0, 4, 5, 6, 7],683999232⟩

private def saved150 : Saved ledger ranks :=
  Saved.insert pos149 checked149 (Saved.empty ledger ranks)

private theorem checked150 : pos150.Tested ledger ranks :=
  saved150.completes pos150 (by kernel_check_true)

private def pos151 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1554972672⟩

private theorem checked151 : pos151.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos152 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,4)],[0, 6, 7],1116536832⟩

private def saved152 : Saved ledger ranks :=
  Saved.insert pos151 checked151 (Saved.empty ledger ranks)

private theorem checked152 : pos152.Tested ledger ranks :=
  saved152.completes pos152 (by kernel_check_true)

private def pos153 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,3)],[0, 5, 6, 7],907149312⟩

private def saved153 : Saved ledger ranks :=
  Saved.insert pos152 checked152 (Saved.empty ledger ranks)

private theorem checked153 : pos153.Tested ledger ranks :=
  saved153.completes pos153 (by kernel_check_true)

private def pos154 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,5)],[0, 4, 5, 6, 7],683999232⟩

private def saved154 : Saved ledger ranks :=
  Saved.insert pos153 checked153 (Saved.empty ledger ranks)

private theorem checked154 : pos154.Tested ledger ranks :=
  saved154.completes pos154 (by kernel_check_true)

private def pos155 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1553006592⟩

private theorem checked155 : pos155.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos156 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,4)],[0, 6, 7],1114570752⟩

private def saved156 : Saved ledger ranks :=
  Saved.insert pos155 checked155 (Saved.empty ledger ranks)

private theorem checked156 : pos156.Tested ledger ranks :=
  saved156.completes pos156 (by kernel_check_true)

private def pos157 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,3)],[0, 5, 6, 7],905183232⟩

private def saved157 : Saved ledger ranks :=
  Saved.insert pos156 checked156 (Saved.empty ledger ranks)

private theorem checked157 : pos157.Tested ledger ranks :=
  saved157.completes pos157 (by kernel_check_true)

private def pos158 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,7)],[0, 4, 5, 6, 7],682033152⟩

private def saved158 : Saved ledger ranks :=
  Saved.insert pos157 checked157 (Saved.empty ledger ranks)

private theorem checked158 : pos158.Tested ledger ranks :=
  saved158.completes pos158 (by kernel_check_true)

private def pos159 : SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,10,2),(4,1,3)],[0, 5, 6, 7],882573312⟩

private theorem checked159 : pos159.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos160 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,2)],[0, 4, 5, 6, 7],653033472⟩

private def saved160 : Saved ledger ranks :=
  Saved.insert pos159 checked159 (Saved.empty ledger ranks)

private theorem checked160 : pos160.Tested ledger ranks :=
  saved160.completes pos160 (by kernel_check_true)

private def pos161 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,9,2),(4,1,3)],[0, 5, 6, 7],878641152⟩

private theorem checked161 : pos161.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos162 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,2)],[0, 4, 5, 6, 7],648609792⟩

private def saved162 : Saved ledger ranks :=
  Saved.insert pos161 checked161 (Saved.empty ledger ranks)

private theorem checked162 : pos162.Tested ledger ranks :=
  saved162.completes pos162 (by kernel_check_true)

private def pos163 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,8,2),(4,1,3)],[0, 5, 6, 7],878641152⟩

private theorem checked163 : pos163.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos164 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,2)],[0, 4, 5, 6, 7],648609792⟩

private def saved164 : Saved ledger ranks :=
  Saved.insert pos163 checked163 (Saved.empty ledger ranks)

private theorem checked164 : pos164.Tested ledger ranks :=
  saved164.completes pos164 (by kernel_check_true)

private def pos165 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,4,2),(4,1,3)],[0, 5, 6, 7],875692032⟩

private theorem checked165 : pos165.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos166 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,4,2)],[0, 4, 5, 6, 7],647626752⟩

private def saved166 : Saved ledger ranks :=
  Saved.insert pos165 checked165 (Saved.empty ledger ranks)

private theorem checked166 : pos166.Tested ledger ranks :=
  saved166.completes pos166 (by kernel_check_true)

private def pos167 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,3,2),(4,1,3)],[0, 5, 6, 7],875692032⟩

private theorem checked167 : pos167.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos168 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,3,2)],[0, 4, 5, 6, 7],647626752⟩

private def saved168 : Saved ledger ranks :=
  Saved.insert pos167 checked167 (Saved.empty ledger ranks)

private theorem checked168 : pos168.Tested ledger ranks :=
  saved168.completes pos168 (by kernel_check_true)

private def pos169 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,6,2),(4,1,3)],[0, 5, 6, 7],875692032⟩

private theorem checked169 : pos169.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos170 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,6,2)],[0, 4, 5, 6, 7],644677632⟩

private def saved170 : Saved ledger ranks :=
  Saved.insert pos169 checked169 (Saved.empty ledger ranks)

private theorem checked170 : pos170.Tested ledger ranks :=
  saved170.completes pos170 (by kernel_check_true)

private def pos171 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,5,2),(4,1,3)],[0, 5, 6, 7],875692032⟩

private theorem checked171 : pos171.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos172 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,5,2)],[0, 4, 5, 6, 7],644677632⟩

private def saved172 : Saved ledger ranks :=
  Saved.insert pos171 checked171 (Saved.empty ledger ranks)

private theorem checked172 : pos172.Tested ledger ranks :=
  saved172.completes pos172 (by kernel_check_true)

private def pos173 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,7,2),(4,1,3)],[0, 5, 6, 7],871759872⟩

private theorem checked173 : pos173.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos174 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,7,2)],[0, 4, 5, 6, 7],640745472⟩

private def saved174 : Saved ledger ranks :=
  Saved.insert pos173 checked173 (Saved.empty ledger ranks)

private theorem checked174 : pos174.Tested ledger ranks :=
  saved174.completes pos174 (by kernel_check_true)

private def pos175 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,0,2),(4,1,3)],[0, 5, 6, 7],872742912⟩

private theorem checked175 : pos175.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos176 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,2)],[0, 4, 5, 6, 7],641728512⟩

private def saved176 : Saved ledger ranks :=
  Saved.insert pos175 checked175 (Saved.empty ledger ranks)

private theorem checked176 : pos176.Tested ledger ranks :=
  saved176.completes pos176 (by kernel_check_true)

private def pos177 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0, 2, 4, 5, 6, 7],522780672⟩

private def saved177 : Saved ledger ranks :=
  Saved.insert pos122 checked122 (Saved.insert pos127 checked127 (Saved.insert pos131 checked131 (Saved.insert pos135 checked135 (Saved.insert pos139 checked139 (Saved.insert pos143 checked143 (Saved.insert pos146 checked146 (Saved.insert pos150 checked150 (Saved.insert pos154 checked154 (Saved.insert pos158 checked158 (Saved.insert pos160 checked160 (Saved.insert pos162 checked162 (Saved.insert pos164 checked164 (Saved.insert pos166 checked166 (Saved.insert pos168 checked168 (Saved.insert pos170 checked170 (Saved.insert pos172 checked172 (Saved.insert pos174 checked174 (Saved.insert pos176 checked176 (Saved.empty ledger ranks)))))))))))))))))))

private theorem checked177 : pos177.Tested ledger ranks :=
  saved177.completes pos177 (by kernel_check_true)

private def pos178 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1557921792⟩

private theorem checked178 : pos178.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos179 : SearchPosition := ⟨2,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4),(7,0,3)],[0, 6],1345093632⟩

private def saved179 : Saved ledger ranks :=
  Saved.insert pos178 checked178 (Saved.empty ledger ranks)

private theorem checked179 : pos179.Tested ledger ranks :=
  saved179.completes pos179 (by kernel_check_true)

private def pos180 : SearchPosition := ⟨3,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4)],[0, 6, 7],1118502912⟩

private def saved180 : Saved ledger ranks :=
  Saved.insert pos179 checked179 (Saved.empty ledger ranks)

private theorem checked180 : pos180.Tested ledger ranks :=
  saved180.completes pos180 (by kernel_check_true)

private def pos181 : SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3)],[0, 5, 6, 7],912064512⟩

private def saved181 : Saved ledger ranks :=
  Saved.insert pos180 checked180 (Saved.empty ledger ranks)

private theorem checked181 : pos181.Tested ledger ranks :=
  saved181.completes pos181 (by kernel_check_true)

private def pos182 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,2)],[0, 4, 5, 6, 7],689897472⟩

private def saved182 : Saved ledger ranks :=
  Saved.insert pos181 checked181 (Saved.empty ledger ranks)

private theorem checked182 : pos182.Tested ledger ranks :=
  saved182.completes pos182 (by kernel_check_true)

private def pos183 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,10),(2,1,10),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1542193152⟩

private theorem checked183 : pos183.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos184 : SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,10),(4,1,3)],[0, 5, 6, 7],886013952⟩

private def saved184 : Saved ledger ranks :=
  Saved.insert pos183 checked183 (Saved.empty ledger ranks)

private theorem checked184 : pos184.Tested ledger ranks :=
  saved184.completes pos184 (by kernel_check_true)

private def pos185 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,10)],[0, 4, 5, 6, 7],665321472⟩

private def saved185 : Saved ledger ranks :=
  Saved.insert pos184 checked184 (Saved.empty ledger ranks)

private theorem checked185 : pos185.Tested ledger ranks :=
  saved185.completes pos185 (by kernel_check_true)

private def pos186 : SearchPosition := ⟨1,12,[(3,0,1),(1,0,10),(2,1,11),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1528430592⟩

private theorem checked186 : pos186.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos187 : SearchPosition := ⟨5,12,[(3,0,1),(1,0,10),(2,1,11)],[0, 4, 5, 6, 7],642711552⟩

private def saved187 : Saved ledger ranks :=
  Saved.insert pos186 checked186 (Saved.empty ledger ranks)

private theorem checked187 : pos187.Tested ledger ranks :=
  saved187.completes pos187 (by kernel_check_true)

private def pos188 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,4)],[0, 4, 5, 6, 7],644677632⟩

private theorem checked188 : pos188.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos189 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,3)],[0, 4, 5, 6, 7],644677632⟩

private theorem checked189 : pos189.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos190 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,10),(2,1,9),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1526464512⟩

private theorem checked190 : pos190.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos191 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,9)],[0, 4, 5, 6, 7],639762432⟩

private def saved191 : Saved ledger ranks :=
  Saved.insert pos190 checked190 (Saved.empty ledger ranks)

private theorem checked191 : pos191.Tested ledger ranks :=
  saved191.completes pos191 (by kernel_check_true)

private def pos192 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,10),(2,1,8),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1526464512⟩

private theorem checked192 : pos192.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos193 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,8)],[0, 4, 5, 6, 7],639762432⟩

private def saved193 : Saved ledger ranks :=
  Saved.insert pos192 checked192 (Saved.empty ledger ranks)

private theorem checked193 : pos193.Tested ledger ranks :=
  saved193.completes pos193 (by kernel_check_true)

private def pos194 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,0)],[0, 4, 5, 6, 7],603389952⟩

private theorem checked194 : pos194.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos195 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,10),(2,1,6),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1524498432⟩

private theorem checked195 : pos195.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos196 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,6)],[0, 4, 5, 6, 7],636813312⟩

private def saved196 : Saved ledger ranks :=
  Saved.insert pos195 checked195 (Saved.empty ledger ranks)

private theorem checked196 : pos196.Tested ledger ranks :=
  saved196.completes pos196 (by kernel_check_true)

private def pos197 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,10),(2,1,5),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1524498432⟩

private theorem checked197 : pos197.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos198 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,5)],[0, 4, 5, 6, 7],636813312⟩

private def saved198 : Saved ledger ranks :=
  Saved.insert pos197 checked197 (Saved.empty ledger ranks)

private theorem checked198 : pos198.Tested ledger ranks :=
  saved198.completes pos198 (by kernel_check_true)

private def pos199 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,10),(2,1,7),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1524498432⟩

private theorem checked199 : pos199.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos200 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,7)],[0, 4, 5, 6, 7],636813312⟩

private def saved200 : Saved ledger ranks :=
  Saved.insert pos199 checked199 (Saved.empty ledger ranks)

private theorem checked200 : pos200.Tested ledger ranks :=
  saved200.completes pos200 (by kernel_check_true)

private def pos201 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0, 2, 4, 5, 6, 7],469696512⟩

private def saved201 : Saved ledger ranks :=
  Saved.insert pos182 checked182 (Saved.insert pos185 checked185 (Saved.insert pos187 checked187 (Saved.insert pos188 checked188 (Saved.insert pos189 checked189 (Saved.insert pos191 checked191 (Saved.insert pos193 checked193 (Saved.insert pos194 checked194 (Saved.insert pos196 checked196 (Saved.insert pos198 checked198 (Saved.insert pos200 checked200 (Saved.empty ledger ranks)))))))))))

private theorem checked201 : pos201.Tested ledger ranks :=
  saved201.completes pos201 (by kernel_check_true)

private def pos202 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1541210112⟩

private theorem checked202 : pos202.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos203 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,4)],[0, 6, 7],1101791232⟩

private def saved203 : Saved ledger ranks :=
  Saved.insert pos202 checked202 (Saved.empty ledger ranks)

private theorem checked203 : pos203.Tested ledger ranks :=
  saved203.completes pos203 (by kernel_check_true)

private def pos204 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,3)],[0, 5, 6, 7],906166272⟩

private def saved204 : Saved ledger ranks :=
  Saved.insert pos203 checked203 (Saved.empty ledger ranks)

private theorem checked204 : pos204.Tested ledger ranks :=
  saved204.completes pos204 (by kernel_check_true)

private def pos205 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,2)],[0, 4, 5, 6, 7],690880512⟩

private def saved205 : Saved ledger ranks :=
  Saved.insert pos204 checked204 (Saved.empty ledger ranks)

private theorem checked205 : pos205.Tested ledger ranks :=
  saved205.completes pos205 (by kernel_check_true)

private def pos206 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,4),(2,1,10)],[0, 4, 5, 6, 7],644677632⟩

private theorem checked206 : pos206.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos207 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,4),(4,1,3)],[0, 5, 6, 7],868810752⟩

private theorem checked207 : pos207.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos208 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,4)],[0, 4, 5, 6, 7],669253632⟩

private def saved208 : Saved ledger ranks :=
  Saved.insert pos207 checked207 (Saved.empty ledger ranks)

private theorem checked208 : pos208.Tested ledger ranks :=
  saved208.completes pos208 (by kernel_check_true)

private def pos209 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,3)],[0, 4, 5, 6, 7],649592832⟩

private theorem checked209 : pos209.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos210 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,9)],[0, 4, 5, 6, 7],641728512⟩

private theorem checked210 : pos210.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos211 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,8)],[0, 4, 5, 6, 7],641728512⟩

private theorem checked211 : pos211.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos212 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,6)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked212 : pos212.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos213 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,5)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked213 : pos213.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos214 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,7)],[0, 4, 5, 6, 7],636813312⟩

private theorem checked214 : pos214.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos215 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,4)],[0, 2, 4, 5, 6, 7],469696512⟩

private def saved215 : Saved ledger ranks :=
  Saved.insert pos205 checked205 (Saved.insert pos206 checked206 (Saved.insert pos208 checked208 (Saved.insert pos209 checked209 (Saved.insert pos210 checked210 (Saved.insert pos211 checked211 (Saved.insert pos212 checked212 (Saved.insert pos213 checked213 (Saved.insert pos214 checked214 (Saved.empty ledger ranks)))))))))

private theorem checked215 : pos215.Tested ledger ranks :=
  saved215.completes pos215 (by kernel_check_true)

private def pos216 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1541210112⟩

private theorem checked216 : pos216.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos217 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,3),(5,0,4)],[0, 6, 7],1115553792⟩

private def saved217 : Saved ledger ranks :=
  Saved.insert pos216 checked216 (Saved.empty ledger ranks)

private theorem checked217 : pos217.Tested ledger ranks :=
  saved217.completes pos217 (by kernel_check_true)

private def pos218 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,3)],[0, 5, 6, 7],908132352⟩

private def saved218 : Saved ledger ranks :=
  Saved.insert pos217 checked217 (Saved.empty ledger ranks)

private theorem checked218 : pos218.Tested ledger ranks :=
  saved218.completes pos218 (by kernel_check_true)

private def pos219 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,2)],[0, 4, 5, 6, 7],690880512⟩

private def saved219 : Saved ledger ranks :=
  Saved.insert pos218 checked218 (Saved.empty ledger ranks)

private theorem checked219 : pos219.Tested ledger ranks :=
  saved219.completes pos219 (by kernel_check_true)

private def pos220 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,3),(2,1,10)],[0, 4, 5, 6, 7],644677632⟩

private theorem checked220 : pos220.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos221 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,4)],[0, 4, 5, 6, 7],649592832⟩

private theorem checked221 : pos221.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos222 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,3),(4,1,3)],[0, 5, 6, 7],877658112⟩

private theorem checked222 : pos222.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos223 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,3)],[0, 4, 5, 6, 7],669253632⟩

private def saved223 : Saved ledger ranks :=
  Saved.insert pos222 checked222 (Saved.empty ledger ranks)

private theorem checked223 : pos223.Tested ledger ranks :=
  saved223.completes pos223 (by kernel_check_true)

private def pos224 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,9)],[0, 4, 5, 6, 7],641728512⟩

private theorem checked224 : pos224.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos225 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,8)],[0, 4, 5, 6, 7],641728512⟩

private theorem checked225 : pos225.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos226 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,0)],[0, 4, 5, 6, 7],603389952⟩

private theorem checked226 : pos226.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos227 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,6)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked227 : pos227.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos228 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,5)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked228 : pos228.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos229 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,7)],[0, 4, 5, 6, 7],636813312⟩

private theorem checked229 : pos229.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos230 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0, 2, 4, 5, 6, 7],469696512⟩

private def saved230 : Saved ledger ranks :=
  Saved.insert pos219 checked219 (Saved.insert pos220 checked220 (Saved.insert pos221 checked221 (Saved.insert pos223 checked223 (Saved.insert pos224 checked224 (Saved.insert pos225 checked225 (Saved.insert pos226 checked226 (Saved.insert pos227 checked227 (Saved.insert pos228 checked228 (Saved.insert pos229 checked229 (Saved.empty ledger ranks))))))))))

private theorem checked230 : pos230.Tested ledger ranks :=
  saved230.completes pos230 (by kernel_check_true)

private def pos231 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1555955712⟩

private theorem checked231 : pos231.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos232 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,3),(5,0,4)],[0, 6, 7],1115553792⟩

private def saved232 : Saved ledger ranks :=
  Saved.insert pos231 checked231 (Saved.empty ledger ranks)

private theorem checked232 : pos232.Tested ledger ranks :=
  saved232.completes pos232 (by kernel_check_true)

private def pos233 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(4,1,3)],[0, 5, 6, 7],909115392⟩

private def saved233 : Saved ledger ranks :=
  Saved.insert pos232 checked232 (Saved.empty ledger ranks)

private theorem checked233 : pos233.Tested ledger ranks :=
  saved233.completes pos233 (by kernel_check_true)

private def pos234 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,2)],[0, 4, 5, 6, 7],686948352⟩

private def saved234 : Saved ledger ranks :=
  Saved.insert pos233 checked233 (Saved.empty ledger ranks)

private theorem checked234 : pos234.Tested ledger ranks :=
  saved234.completes pos234 (by kernel_check_true)

private def pos235 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,9),(2,1,10),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1526464512⟩

private theorem checked235 : pos235.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos236 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(2,1,10)],[0, 4, 5, 6, 7],639762432⟩

private def saved236 : Saved ledger ranks :=
  Saved.insert pos235 checked235 (Saved.empty ledger ranks)

private theorem checked236 : pos236.Tested ledger ranks :=
  saved236.completes pos236 (by kernel_check_true)

private def pos237 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,4)],[0, 4, 5, 6, 7],641728512⟩

private theorem checked237 : pos237.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos238 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,3)],[0, 4, 5, 6, 7],641728512⟩

private theorem checked238 : pos238.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos239 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1538260992⟩

private theorem checked239 : pos239.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos240 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,9),(4,1,3)],[0, 5, 6, 7],880607232⟩

private def saved240 : Saved ledger ranks :=
  Saved.insert pos239 checked239 (Saved.empty ledger ranks)

private theorem checked240 : pos240.Tested ledger ranks :=
  saved240.completes pos240 (by kernel_check_true)

private def pos241 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,9)],[0, 4, 5, 6, 7],659423232⟩

private def saved241 : Saved ledger ranks :=
  Saved.insert pos240 checked240 (Saved.empty ledger ranks)

private theorem checked241 : pos241.Tested ledger ranks :=
  saved241.completes pos241 (by kernel_check_true)

private def pos242 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,8)],[0, 4, 5, 6, 7],641728512⟩

private theorem checked242 : pos242.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos243 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,0)],[0, 4, 5, 6, 7],600440832⟩

private theorem checked243 : pos243.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos244 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,9),(2,1,6),(5,0,4),(4,1,3)],[0, 6, 7],1065910272⟩

private theorem checked244 : pos244.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos245 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,6)],[0, 4, 5, 6, 7],633864192⟩

private def saved245 : Saved ledger ranks :=
  Saved.insert pos244 checked244 (Saved.empty ledger ranks)

private theorem checked245 : pos245.Tested ledger ranks :=
  saved245.completes pos245 (by kernel_check_true)

private def pos246 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,9),(2,1,5),(5,0,4),(4,1,3)],[0, 6, 7],1067876352⟩

private theorem checked246 : pos246.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos247 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,5)],[0, 4, 5, 6, 7],633864192⟩

private def saved247 : Saved ledger ranks :=
  Saved.insert pos246 checked246 (Saved.empty ledger ranks)

private theorem checked247 : pos247.Tested ledger ranks :=
  saved247.completes pos247 (by kernel_check_true)

private def pos248 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,9),(2,1,7),(5,0,4),(4,1,3)],[0, 6, 7],1066893312⟩

private theorem checked248 : pos248.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos249 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,7)],[0, 4, 5, 6, 7],633864192⟩

private def saved249 : Saved ledger ranks :=
  Saved.insert pos248 checked248 (Saved.empty ledger ranks)

private theorem checked249 : pos249.Tested ledger ranks :=
  saved249.completes pos249 (by kernel_check_true)

private def pos250 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0, 2, 4, 5, 6, 7],466747392⟩

private def saved250 : Saved ledger ranks :=
  Saved.insert pos234 checked234 (Saved.insert pos236 checked236 (Saved.insert pos237 checked237 (Saved.insert pos238 checked238 (Saved.insert pos241 checked241 (Saved.insert pos242 checked242 (Saved.insert pos243 checked243 (Saved.insert pos245 checked245 (Saved.insert pos247 checked247 (Saved.insert pos249 checked249 (Saved.empty ledger ranks))))))))))

private theorem checked250 : pos250.Tested ledger ranks :=
  saved250.completes pos250 (by kernel_check_true)

private def pos251 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1555955712⟩

private theorem checked251 : pos251.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos252 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,4)],[0, 6, 7],1115553792⟩

private def saved252 : Saved ledger ranks :=
  Saved.insert pos251 checked251 (Saved.empty ledger ranks)

private theorem checked252 : pos252.Tested ledger ranks :=
  saved252.completes pos252 (by kernel_check_true)

private def pos253 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,3)],[0, 5, 6, 7],909115392⟩

private def saved253 : Saved ledger ranks :=
  Saved.insert pos252 checked252 (Saved.empty ledger ranks)

private theorem checked253 : pos253.Tested ledger ranks :=
  saved253.completes pos253 (by kernel_check_true)

private def pos254 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,2)],[0, 4, 5, 6, 7],686948352⟩

private def saved254 : Saved ledger ranks :=
  Saved.insert pos253 checked253 (Saved.empty ledger ranks)

private theorem checked254 : pos254.Tested ledger ranks :=
  saved254.completes pos254 (by kernel_check_true)

private def pos255 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,8),(2,1,10),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1526464512⟩

private theorem checked255 : pos255.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos256 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,8),(2,1,10)],[0, 4, 5, 6, 7],639762432⟩

private def saved256 : Saved ledger ranks :=
  Saved.insert pos255 checked255 (Saved.empty ledger ranks)

private theorem checked256 : pos256.Tested ledger ranks :=
  saved256.completes pos256 (by kernel_check_true)

private def pos257 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,4)],[0, 4, 5, 6, 7],641728512⟩

private theorem checked257 : pos257.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos258 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,3)],[0, 4, 5, 6, 7],641728512⟩

private theorem checked258 : pos258.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos259 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,9)],[0, 4, 5, 6, 7],641728512⟩

private theorem checked259 : pos259.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos260 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,8),(2,1,8),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1538260992⟩

private theorem checked260 : pos260.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos261 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,8),(4,1,3)],[0, 5, 6, 7],880607232⟩

private def saved261 : Saved ledger ranks :=
  Saved.insert pos260 checked260 (Saved.empty ledger ranks)

private theorem checked261 : pos261.Tested ledger ranks :=
  saved261.completes pos261 (by kernel_check_true)

private def pos262 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,8)],[0, 4, 5, 6, 7],659423232⟩

private def saved262 : Saved ledger ranks :=
  Saved.insert pos261 checked261 (Saved.empty ledger ranks)

private theorem checked262 : pos262.Tested ledger ranks :=
  saved262.completes pos262 (by kernel_check_true)

private def pos263 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,0)],[0, 4, 5, 6, 7],600440832⟩

private theorem checked263 : pos263.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos264 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,8),(2,1,6),(5,0,4),(4,1,3)],[0, 6, 7],1065910272⟩

private theorem checked264 : pos264.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos265 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,6)],[0, 4, 5, 6, 7],633864192⟩

private def saved265 : Saved ledger ranks :=
  Saved.insert pos264 checked264 (Saved.empty ledger ranks)

private theorem checked265 : pos265.Tested ledger ranks :=
  saved265.completes pos265 (by kernel_check_true)

private def pos266 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,8),(2,1,5),(5,0,4),(4,1,3)],[0, 6, 7],1067876352⟩

private theorem checked266 : pos266.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos267 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,5)],[0, 4, 5, 6, 7],633864192⟩

private def saved267 : Saved ledger ranks :=
  Saved.insert pos266 checked266 (Saved.empty ledger ranks)

private theorem checked267 : pos267.Tested ledger ranks :=
  saved267.completes pos267 (by kernel_check_true)

private def pos268 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,8),(2,1,7),(5,0,4),(4,1,3)],[0, 6, 7],1066893312⟩

private theorem checked268 : pos268.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos269 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,7)],[0, 4, 5, 6, 7],633864192⟩

private def saved269 : Saved ledger ranks :=
  Saved.insert pos268 checked268 (Saved.empty ledger ranks)

private theorem checked269 : pos269.Tested ledger ranks :=
  saved269.completes pos269 (by kernel_check_true)

private def pos270 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0, 2, 4, 5, 6, 7],466747392⟩

private def saved270 : Saved ledger ranks :=
  Saved.insert pos254 checked254 (Saved.insert pos256 checked256 (Saved.insert pos257 checked257 (Saved.insert pos258 checked258 (Saved.insert pos259 checked259 (Saved.insert pos262 checked262 (Saved.insert pos263 checked263 (Saved.insert pos265 checked265 (Saved.insert pos267 checked267 (Saved.insert pos269 checked269 (Saved.empty ledger ranks))))))))))

private theorem checked270 : pos270.Tested ledger ranks :=
  saved270.completes pos270 (by kernel_check_true)

private def pos271 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,1),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1535311872⟩

private theorem checked271 : pos271.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos272 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,1),(2,1,2),(4,1,3)],[0, 5, 6, 7],883556352⟩

private def saved272 : Saved ledger ranks :=
  Saved.insert pos271 checked271 (Saved.empty ledger ranks)

private theorem checked272 : pos272.Tested ledger ranks :=
  saved272.completes pos272 (by kernel_check_true)

private def pos273 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,2)],[0, 4, 5, 6, 7],656474112⟩

private def saved273 : Saved ledger ranks :=
  Saved.insert pos272 checked272 (Saved.empty ledger ranks)

private theorem checked273 : pos273.Tested ledger ranks :=
  saved273.completes pos273 (by kernel_check_true)

private def pos274 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,1),(2,1,10)],[0, 4, 5, 6, 7],603389952⟩

private theorem checked274 : pos274.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos275 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,3)],[0, 4, 5, 6, 7],603389952⟩

private theorem checked275 : pos275.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos276 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,9)],[0, 4, 5, 6, 7],600440832⟩

private theorem checked276 : pos276.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos277 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,8)],[0, 4, 5, 6, 7],600440832⟩

private theorem checked277 : pos277.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos278 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,6)],[0, 4, 5, 6, 7],596508672⟩

private theorem checked278 : pos278.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos279 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,5)],[0, 4, 5, 6, 7],596508672⟩

private theorem checked279 : pos279.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos280 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,7)],[0, 4, 5, 6, 7],594542592⟩

private theorem checked280 : pos280.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos281 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0, 2, 4, 5, 6, 7],452984832⟩

private def saved281 : Saved ledger ranks :=
  Saved.insert pos273 checked273 (Saved.insert pos274 checked274 (Saved.insert pos275 checked275 (Saved.insert pos276 checked276 (Saved.insert pos277 checked277 (Saved.insert pos278 checked278 (Saved.insert pos279 checked279 (Saved.insert pos280 checked280 (Saved.empty ledger ranks))))))))

private theorem checked281 : pos281.Tested ledger ranks :=
  saved281.completes pos281 (by kernel_check_true)

private def pos282 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1554972672⟩

private theorem checked282 : pos282.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos283 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,3),(5,0,4)],[0, 6, 7],1114570752⟩

private def saved283 : Saved ledger ranks :=
  Saved.insert pos282 checked282 (Saved.empty ledger ranks)

private theorem checked283 : pos283.Tested ledger ranks :=
  saved283.completes pos283 (by kernel_check_true)

private def pos284 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(4,1,3)],[0, 5, 6, 7],907149312⟩

private def saved284 : Saved ledger ranks :=
  Saved.insert pos283 checked283 (Saved.empty ledger ranks)

private theorem checked284 : pos284.Tested ledger ranks :=
  saved284.completes pos284 (by kernel_check_true)

private def pos285 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,2)],[0, 4, 5, 6, 7],683999232⟩

private def saved285 : Saved ledger ranks :=
  Saved.insert pos284 checked284 (Saved.empty ledger ranks)

private theorem checked285 : pos285.Tested ledger ranks :=
  saved285.completes pos285 (by kernel_check_true)

private def pos286 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,6),(2,1,10),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1524498432⟩

private theorem checked286 : pos286.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos287 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,6),(2,1,10)],[0, 4, 5, 6, 7],636813312⟩

private def saved287 : Saved ledger ranks :=
  Saved.insert pos286 checked286 (Saved.empty ledger ranks)

private theorem checked287 : pos287.Tested ledger ranks :=
  saved287.completes pos287 (by kernel_check_true)

private def pos288 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,4)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked288 : pos288.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos289 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,3)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked289 : pos289.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos290 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,6),(2,1,9),(5,0,4),(4,1,3)],[0, 6, 7],1065910272⟩

private theorem checked290 : pos290.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos291 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,9)],[0, 4, 5, 6, 7],633864192⟩

private def saved291 : Saved ledger ranks :=
  Saved.insert pos290 checked290 (Saved.empty ledger ranks)

private theorem checked291 : pos291.Tested ledger ranks :=
  saved291.completes pos291 (by kernel_check_true)

private def pos292 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,6),(2,1,8),(5,0,4),(4,1,3)],[0, 6, 7],1065910272⟩

private theorem checked292 : pos292.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos293 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,8)],[0, 4, 5, 6, 7],633864192⟩

private def saved293 : Saved ledger ranks :=
  Saved.insert pos292 checked292 (Saved.empty ledger ranks)

private theorem checked293 : pos293.Tested ledger ranks :=
  saved293.completes pos293 (by kernel_check_true)

private def pos294 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,0)],[0, 4, 5, 6, 7],596508672⟩

private theorem checked294 : pos294.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos295 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,6),(2,1,6),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1534328832⟩

private theorem checked295 : pos295.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos296 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,6),(4,1,3)],[0, 5, 6, 7],875692032⟩

private def saved296 : Saved ledger ranks :=
  Saved.insert pos295 checked295 (Saved.empty ledger ranks)

private theorem checked296 : pos296.Tested ledger ranks :=
  saved296.completes pos296 (by kernel_check_true)

private def pos297 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,6)],[0, 4, 5, 6, 7],653524992⟩

private def saved297 : Saved ledger ranks :=
  Saved.insert pos296 checked296 (Saved.empty ledger ranks)

private theorem checked297 : pos297.Tested ledger ranks :=
  saved297.completes pos297 (by kernel_check_true)

private def pos298 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,5),(5,0,4)],[0, 4, 6, 7],852099072⟩

private theorem checked298 : pos298.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos299 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,5)],[0, 4, 5, 6, 7],635830272⟩

private def saved299 : Saved ledger ranks :=
  Saved.insert pos298 checked298 (Saved.empty ledger ranks)

private theorem checked299 : pos299.Tested ledger ranks :=
  saved299.completes pos299 (by kernel_check_true)

private def pos300 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,7)],[0, 4, 5, 6, 7],627965952⟩

private theorem checked300 : pos300.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos301 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0, 2, 4, 5, 6, 7],462815232⟩

private def saved301 : Saved ledger ranks :=
  Saved.insert pos285 checked285 (Saved.insert pos287 checked287 (Saved.insert pos288 checked288 (Saved.insert pos289 checked289 (Saved.insert pos291 checked291 (Saved.insert pos293 checked293 (Saved.insert pos294 checked294 (Saved.insert pos297 checked297 (Saved.insert pos299 checked299 (Saved.insert pos300 checked300 (Saved.empty ledger ranks))))))))))

private theorem checked301 : pos301.Tested ledger ranks :=
  saved301.completes pos301 (by kernel_check_true)

private def pos302 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1554972672⟩

private theorem checked302 : pos302.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos303 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,3),(5,0,4)],[0, 6, 7],1114570752⟩

private def saved303 : Saved ledger ranks :=
  Saved.insert pos302 checked302 (Saved.empty ledger ranks)

private theorem checked303 : pos303.Tested ledger ranks :=
  saved303.completes pos303 (by kernel_check_true)

private def pos304 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(4,1,3)],[0, 5, 6, 7],907149312⟩

private def saved304 : Saved ledger ranks :=
  Saved.insert pos303 checked303 (Saved.empty ledger ranks)

private theorem checked304 : pos304.Tested ledger ranks :=
  saved304.completes pos304 (by kernel_check_true)

private def pos305 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,2)],[0, 4, 5, 6, 7],683999232⟩

private def saved305 : Saved ledger ranks :=
  Saved.insert pos304 checked304 (Saved.empty ledger ranks)

private theorem checked305 : pos305.Tested ledger ranks :=
  saved305.completes pos305 (by kernel_check_true)

private def pos306 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,5),(2,1,10),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1524498432⟩

private theorem checked306 : pos306.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos307 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,5),(2,1,10)],[0, 4, 5, 6, 7],636813312⟩

private def saved307 : Saved ledger ranks :=
  Saved.insert pos306 checked306 (Saved.empty ledger ranks)

private theorem checked307 : pos307.Tested ledger ranks :=
  saved307.completes pos307 (by kernel_check_true)

private def pos308 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,4)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked308 : pos308.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos309 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,3)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked309 : pos309.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos310 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,5),(2,1,9),(5,0,4),(4,1,3)],[0, 6, 7],1067876352⟩

private theorem checked310 : pos310.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos311 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,9)],[0, 4, 5, 6, 7],633864192⟩

private def saved311 : Saved ledger ranks :=
  Saved.insert pos310 checked310 (Saved.empty ledger ranks)

private theorem checked311 : pos311.Tested ledger ranks :=
  saved311.completes pos311 (by kernel_check_true)

private def pos312 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,5),(2,1,8),(5,0,4),(4,1,3)],[0, 6, 7],1067876352⟩

private theorem checked312 : pos312.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos313 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,8)],[0, 4, 5, 6, 7],633864192⟩

private def saved313 : Saved ledger ranks :=
  Saved.insert pos312 checked312 (Saved.empty ledger ranks)

private theorem checked313 : pos313.Tested ledger ranks :=
  saved313.completes pos313 (by kernel_check_true)

private def pos314 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,0)],[0, 4, 5, 6, 7],596508672⟩

private theorem checked314 : pos314.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos315 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,6),(5,0,4)],[0, 4, 6, 7],852099072⟩

private theorem checked315 : pos315.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos316 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,6)],[0, 4, 5, 6, 7],635830272⟩

private def saved316 : Saved ledger ranks :=
  Saved.insert pos315 checked315 (Saved.empty ledger ranks)

private theorem checked316 : pos316.Tested ledger ranks :=
  saved316.completes pos316 (by kernel_check_true)

private def pos317 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,5),(2,1,5),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1534328832⟩

private theorem checked317 : pos317.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos318 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,5),(4,1,3)],[0, 5, 6, 7],875692032⟩

private def saved318 : Saved ledger ranks :=
  Saved.insert pos317 checked317 (Saved.empty ledger ranks)

private theorem checked318 : pos318.Tested ledger ranks :=
  saved318.completes pos318 (by kernel_check_true)

private def pos319 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,5)],[0, 4, 5, 6, 7],653524992⟩

private def saved319 : Saved ledger ranks :=
  Saved.insert pos318 checked318 (Saved.empty ledger ranks)

private theorem checked319 : pos319.Tested ledger ranks :=
  saved319.completes pos319 (by kernel_check_true)

private def pos320 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,7)],[0, 4, 5, 6, 7],627965952⟩

private theorem checked320 : pos320.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos321 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0, 2, 4, 5, 6, 7],462815232⟩

private def saved321 : Saved ledger ranks :=
  Saved.insert pos305 checked305 (Saved.insert pos307 checked307 (Saved.insert pos308 checked308 (Saved.insert pos309 checked309 (Saved.insert pos311 checked311 (Saved.insert pos313 checked313 (Saved.insert pos314 checked314 (Saved.insert pos316 checked316 (Saved.insert pos319 checked319 (Saved.insert pos320 checked320 (Saved.empty ledger ranks))))))))))

private theorem checked321 : pos321.Tested ledger ranks :=
  saved321.completes pos321 (by kernel_check_true)

private def pos322 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1553006592⟩

private theorem checked322 : pos322.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos323 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,4)],[0, 6, 7],1112604672⟩

private def saved323 : Saved ledger ranks :=
  Saved.insert pos322 checked322 (Saved.empty ledger ranks)

private theorem checked323 : pos323.Tested ledger ranks :=
  saved323.completes pos323 (by kernel_check_true)

private def pos324 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,3)],[0, 5, 6, 7],905183232⟩

private def saved324 : Saved ledger ranks :=
  Saved.insert pos323 checked323 (Saved.empty ledger ranks)

private theorem checked324 : pos324.Tested ledger ranks :=
  saved324.completes pos324 (by kernel_check_true)

private def pos325 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,2)],[0, 4, 5, 6, 7],682033152⟩

private def saved325 : Saved ledger ranks :=
  Saved.insert pos324 checked324 (Saved.empty ledger ranks)

private theorem checked325 : pos325.Tested ledger ranks :=
  saved325.completes pos325 (by kernel_check_true)

private def pos326 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,7),(2,1,10),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1524498432⟩

private theorem checked326 : pos326.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos327 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,7),(2,1,10)],[0, 4, 5, 6, 7],636813312⟩

private def saved327 : Saved ledger ranks :=
  Saved.insert pos326 checked326 (Saved.empty ledger ranks)

private theorem checked327 : pos327.Tested ledger ranks :=
  saved327.completes pos327 (by kernel_check_true)

private def pos328 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,4)],[0, 4, 5, 6, 7],636813312⟩

private theorem checked328 : pos328.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos329 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,3)],[0, 4, 5, 6, 7],636813312⟩

private theorem checked329 : pos329.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos330 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,7),(2,1,9),(5,0,4),(4,1,3)],[0, 6, 7],1066893312⟩

private theorem checked330 : pos330.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos331 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,9)],[0, 4, 5, 6, 7],633864192⟩

private def saved331 : Saved ledger ranks :=
  Saved.insert pos330 checked330 (Saved.empty ledger ranks)

private theorem checked331 : pos331.Tested ledger ranks :=
  saved331.completes pos331 (by kernel_check_true)

private def pos332 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,7),(2,1,8),(5,0,4),(4,1,3)],[0, 6, 7],1066893312⟩

private theorem checked332 : pos332.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos333 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,8)],[0, 4, 5, 6, 7],633864192⟩

private def saved333 : Saved ledger ranks :=
  Saved.insert pos332 checked332 (Saved.empty ledger ranks)

private theorem checked333 : pos333.Tested ledger ranks :=
  saved333.completes pos333 (by kernel_check_true)

private def pos334 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,0)],[0, 4, 5, 6, 7],594542592⟩

private theorem checked334 : pos334.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos335 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,6)],[0, 4, 5, 6, 7],627965952⟩

private theorem checked335 : pos335.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos336 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,5)],[0, 4, 5, 6, 7],627965952⟩

private theorem checked336 : pos336.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos337 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,7),(2,1,7),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1534328832⟩

private theorem checked337 : pos337.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos338 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,7),(4,1,3)],[0, 5, 6, 7],875692032⟩

private def saved338 : Saved ledger ranks :=
  Saved.insert pos337 checked337 (Saved.empty ledger ranks)

private theorem checked338 : pos338.Tested ledger ranks :=
  saved338.completes pos338 (by kernel_check_true)

private def pos339 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,7)],[0, 4, 5, 6, 7],653524992⟩

private def saved339 : Saved ledger ranks :=
  Saved.insert pos338 checked338 (Saved.empty ledger ranks)

private theorem checked339 : pos339.Tested ledger ranks :=
  saved339.completes pos339 (by kernel_check_true)

private def pos340 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0, 2, 4, 5, 6, 7],460849152⟩

private def saved340 : Saved ledger ranks :=
  Saved.insert pos325 checked325 (Saved.insert pos327 checked327 (Saved.insert pos328 checked328 (Saved.insert pos329 checked329 (Saved.insert pos331 checked331 (Saved.insert pos333 checked333 (Saved.insert pos334 checked334 (Saved.insert pos335 checked335 (Saved.insert pos336 checked336 (Saved.insert pos339 checked339 (Saved.empty ledger ranks))))))))))

private theorem checked340 : pos340.Tested ledger ranks :=
  saved340.completes pos340 (by kernel_check_true)

private def pos341 : SearchPosition := ⟨4,11,[(3,0,1),(1,10,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],882573312⟩

private theorem checked341 : pos341.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos342 : SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,1,2)],[0, 4, 5, 6, 7],653033472⟩

private def saved342 : Saved ledger ranks :=
  Saved.insert pos341 checked341 (Saved.empty ledger ranks)

private theorem checked342 : pos342.Tested ledger ranks :=
  saved342.completes pos342 (by kernel_check_true)

private def pos343 : SearchPosition := ⟨6,11,[(3,0,1),(1,10,2)],[0, 2, 4, 5, 6, 7],415137792⟩

private def saved343 : Saved ledger ranks :=
  Saved.insert pos342 checked342 (Saved.empty ledger ranks)

private theorem checked343 : pos343.Tested ledger ranks :=
  saved343.completes pos343 (by kernel_check_true)

private def pos344 : SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],878641152⟩

private theorem checked344 : pos344.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos345 : SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,2)],[0, 4, 5, 6, 7],648609792⟩

private def saved345 : Saved ledger ranks :=
  Saved.insert pos344 checked344 (Saved.empty ledger ranks)

private theorem checked345 : pos345.Tested ledger ranks :=
  saved345.completes pos345 (by kernel_check_true)

private def pos346 : SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0, 2, 4, 5, 6, 7],410714112⟩

private def saved346 : Saved ledger ranks :=
  Saved.insert pos345 checked345 (Saved.empty ledger ranks)

private theorem checked346 : pos346.Tested ledger ranks :=
  saved346.completes pos346 (by kernel_check_true)

private def pos347 : SearchPosition := ⟨4,10,[(3,0,1),(1,8,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],878641152⟩

private theorem checked347 : pos347.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos348 : SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,1,2)],[0, 4, 5, 6, 7],648609792⟩

private def saved348 : Saved ledger ranks :=
  Saved.insert pos347 checked347 (Saved.empty ledger ranks)

private theorem checked348 : pos348.Tested ledger ranks :=
  saved348.completes pos348 (by kernel_check_true)

private def pos349 : SearchPosition := ⟨6,10,[(3,0,1),(1,8,2)],[0, 2, 4, 5, 6, 7],410714112⟩

private def saved349 : Saved ledger ranks :=
  Saved.insert pos348 checked348 (Saved.empty ledger ranks)

private theorem checked349 : pos349.Tested ledger ranks :=
  saved349.completes pos349 (by kernel_check_true)

private def pos350 : SearchPosition := ⟨4,10,[(3,0,1),(1,4,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],875692032⟩

private theorem checked350 : pos350.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos351 : SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,1,2)],[0, 4, 5, 6, 7],647626752⟩

private def saved351 : Saved ledger ranks :=
  Saved.insert pos350 checked350 (Saved.empty ledger ranks)

private theorem checked351 : pos351.Tested ledger ranks :=
  saved351.completes pos351 (by kernel_check_true)

private def pos352 : SearchPosition := ⟨6,10,[(3,0,1),(1,4,2)],[0, 2, 4, 5, 6, 7],410714112⟩

private def saved352 : Saved ledger ranks :=
  Saved.insert pos351 checked351 (Saved.empty ledger ranks)

private theorem checked352 : pos352.Tested ledger ranks :=
  saved352.completes pos352 (by kernel_check_true)

private def pos353 : SearchPosition := ⟨4,10,[(3,0,1),(1,3,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],875692032⟩

private theorem checked353 : pos353.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos354 : SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,1,2)],[0, 4, 5, 6, 7],647626752⟩

private def saved354 : Saved ledger ranks :=
  Saved.insert pos353 checked353 (Saved.empty ledger ranks)

private theorem checked354 : pos354.Tested ledger ranks :=
  saved354.completes pos354 (by kernel_check_true)

private def pos355 : SearchPosition := ⟨6,10,[(3,0,1),(1,3,2)],[0, 2, 4, 5, 6, 7],410714112⟩

private def saved355 : Saved ledger ranks :=
  Saved.insert pos354 checked354 (Saved.empty ledger ranks)

private theorem checked355 : pos355.Tested ledger ranks :=
  saved355.completes pos355 (by kernel_check_true)

private def pos356 : SearchPosition := ⟨4,10,[(3,0,1),(1,6,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],875692032⟩

private theorem checked356 : pos356.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos357 : SearchPosition := ⟨5,10,[(3,0,1),(1,6,2),(2,1,2)],[0, 4, 5, 6, 7],644677632⟩

private def saved357 : Saved ledger ranks :=
  Saved.insert pos356 checked356 (Saved.empty ledger ranks)

private theorem checked357 : pos357.Tested ledger ranks :=
  saved357.completes pos357 (by kernel_check_true)

private def pos358 : SearchPosition := ⟨6,10,[(3,0,1),(1,6,2)],[0, 2, 4, 5, 6, 7],407764992⟩

private def saved358 : Saved ledger ranks :=
  Saved.insert pos357 checked357 (Saved.empty ledger ranks)

private theorem checked358 : pos358.Tested ledger ranks :=
  saved358.completes pos358 (by kernel_check_true)

private def pos359 : SearchPosition := ⟨4,10,[(3,0,1),(1,5,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],875692032⟩

private theorem checked359 : pos359.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos360 : SearchPosition := ⟨5,10,[(3,0,1),(1,5,2),(2,1,2)],[0, 4, 5, 6, 7],644677632⟩

private def saved360 : Saved ledger ranks :=
  Saved.insert pos359 checked359 (Saved.empty ledger ranks)

private theorem checked360 : pos360.Tested ledger ranks :=
  saved360.completes pos360 (by kernel_check_true)

private def pos361 : SearchPosition := ⟨6,10,[(3,0,1),(1,5,2)],[0, 2, 4, 5, 6, 7],407764992⟩

private def saved361 : Saved ledger ranks :=
  Saved.insert pos360 checked360 (Saved.empty ledger ranks)

private theorem checked361 : pos361.Tested ledger ranks :=
  saved361.completes pos361 (by kernel_check_true)

private def pos362 : SearchPosition := ⟨4,10,[(3,0,1),(1,7,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],871759872⟩

private theorem checked362 : pos362.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos363 : SearchPosition := ⟨5,10,[(3,0,1),(1,7,2),(2,1,2)],[0, 4, 5, 6, 7],640745472⟩

private def saved363 : Saved ledger ranks :=
  Saved.insert pos362 checked362 (Saved.empty ledger ranks)

private theorem checked363 : pos363.Tested ledger ranks :=
  saved363.completes pos363 (by kernel_check_true)

private def pos364 : SearchPosition := ⟨6,10,[(3,0,1),(1,7,2)],[0, 2, 4, 5, 6, 7],403832832⟩

private def saved364 : Saved ledger ranks :=
  Saved.insert pos363 checked363 (Saved.empty ledger ranks)

private theorem checked364 : pos364.Tested ledger ranks :=
  saved364.completes pos364 (by kernel_check_true)

private def pos365 : SearchPosition := ⟨4,10,[(3,0,1),(1,1,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],872742912⟩

private theorem checked365 : pos365.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos366 : SearchPosition := ⟨5,10,[(3,0,1),(1,1,2),(2,1,2)],[0, 4, 5, 6, 7],641728512⟩

private def saved366 : Saved ledger ranks :=
  Saved.insert pos365 checked365 (Saved.empty ledger ranks)

private theorem checked366 : pos366.Tested ledger ranks :=
  saved366.completes pos366 (by kernel_check_true)

private def pos367 : SearchPosition := ⟨6,10,[(3,0,1),(1,1,2)],[0, 2, 4, 5, 6, 7],396951552⟩

private def saved367 : Saved ledger ranks :=
  Saved.insert pos366 checked366 (Saved.empty ledger ranks)

private theorem checked367 : pos367.Tested ledger ranks :=
  saved367.completes pos367 (by kernel_check_true)

private def pos368 : SearchPosition := ⟨6,11,[(3,0,1),(1,10,1)],[0, 2, 4, 5, 6, 7],364511232⟩

private theorem checked368 : pos368.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos369 : SearchPosition := ⟨6,11,[(3,0,1),(1,10,7)],[0, 2, 4, 5, 6, 7],358612992⟩

private theorem checked369 : pos369.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos370 : SearchPosition := ⟨6,11,[(3,0,1),(1,10,6)],[0, 2, 4, 5, 6, 7],357629952⟩

private theorem checked370 : pos370.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos371 : SearchPosition := ⟨6,11,[(3,0,1),(1,10,5)],[0, 2, 4, 5, 6, 7],357629952⟩

private theorem checked371 : pos371.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos372 : SearchPosition := ⟨6,11,[(3,0,1),(1,10,4)],[0, 2, 4, 5, 6, 7],356155392⟩

private theorem checked372 : pos372.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos373 : SearchPosition := ⟨6,11,[(3,0,1),(1,10,3)],[0, 2, 4, 5, 6, 7],356155392⟩

private theorem checked373 : pos373.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos374 : SearchPosition := ⟨6,11,[(3,0,1),(1,10,9)],[0, 2, 4, 5, 6, 7],355663872⟩

private theorem checked374 : pos374.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos375 : SearchPosition := ⟨6,11,[(3,0,1),(1,10,8)],[0, 2, 4, 5, 6, 7],355663872⟩

private theorem checked375 : pos375.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos376 : SearchPosition := ⟨6,10,[(3,0,1),(1,9,7)],[0, 2, 4, 5, 6, 7],356646912⟩

private theorem checked376 : pos376.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos377 : SearchPosition := ⟨6,10,[(3,0,1),(1,8,7)],[0, 2, 4, 5, 6, 7],356646912⟩

private theorem checked377 : pos377.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos378 : SearchPosition := ⟨6,10,[(3,0,1),(1,3,5)],[0, 2, 4, 5, 6, 7],354680832⟩

private theorem checked378 : pos378.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos379 : SearchPosition := ⟨6,12,[(3,0,1),(1,10,11)],[0, 2, 4, 5, 6, 7],354189312⟩

private theorem checked379 : pos379.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos380 : SearchPosition := ⟨6,10,[(3,0,1),(1,9,4)],[0, 2, 4, 5, 6, 7],353697792⟩

private theorem checked380 : pos380.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos381 : SearchPosition := ⟨6,10,[(3,0,1),(1,9,3)],[0, 2, 4, 5, 6, 7],353697792⟩

private theorem checked381 : pos381.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos382 : SearchPosition := ⟨6,10,[(3,0,1),(1,8,4)],[0, 2, 4, 5, 6, 7],353697792⟩

private theorem checked382 : pos382.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos383 : SearchPosition := ⟨6,10,[(3,0,1),(1,8,3)],[0, 2, 4, 5, 6, 7],353697792⟩

private theorem checked383 : pos383.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos384 : SearchPosition := ⟨6,11,[(3,0,1),(1,1,10)],[0, 2, 4, 5, 6, 7],343867392⟩

private theorem checked384 : pos384.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos385 : SearchPosition := ⟨6,10,[(3,0,1),(1,1,4)],[0, 2, 4, 5, 6, 7],343867392⟩

private theorem checked385 : pos385.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos386 : SearchPosition := ⟨6,10,[(3,0,1),(1,1,3)],[0, 2, 4, 5, 6, 7],343867392⟩

private theorem checked386 : pos386.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos387 : SearchPosition := ⟨6,10,[(3,0,1),(1,1,9)],[0, 2, 4, 5, 6, 7],340918272⟩

private theorem checked387 : pos387.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos388 : SearchPosition := ⟨6,10,[(3,0,1),(1,1,8)],[0, 2, 4, 5, 6, 7],340918272⟩

private theorem checked388 : pos388.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos389 : SearchPosition := ⟨6,10,[(3,0,1),(1,1,6)],[0, 2, 4, 5, 6, 7],336986112⟩

private theorem checked389 : pos389.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos390 : SearchPosition := ⟨6,10,[(3,0,1),(1,1,5)],[0, 2, 4, 5, 6, 7],336986112⟩

private theorem checked390 : pos390.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos391 : SearchPosition := ⟨6,10,[(3,0,1),(1,1,7)],[0, 2, 4, 5, 6, 7],335020032⟩

private theorem checked391 : pos391.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos392 : SearchPosition := ⟨7,10,[(3,0,1)],[0, 1, 2, 4, 5, 6, 7],291766272⟩

private def saved392 : Saved ledger ranks :=
  Saved.insert pos177 checked177 (Saved.insert pos201 checked201 (Saved.insert pos215 checked215 (Saved.insert pos230 checked230 (Saved.insert pos250 checked250 (Saved.insert pos270 checked270 (Saved.insert pos281 checked281 (Saved.insert pos301 checked301 (Saved.insert pos321 checked321 (Saved.insert pos340 checked340 (Saved.insert pos343 checked343 (Saved.insert pos346 checked346 (Saved.insert pos349 checked349 (Saved.insert pos352 checked352 (Saved.insert pos355 checked355 (Saved.insert pos358 checked358 (Saved.insert pos361 checked361 (Saved.insert pos364 checked364 (Saved.insert pos367 checked367 (Saved.insert pos368 checked368 (Saved.insert pos369 checked369 (Saved.insert pos370 checked370 (Saved.insert pos371 checked371 (Saved.insert pos372 checked372 (Saved.insert pos373 checked373 (Saved.insert pos374 checked374 (Saved.insert pos375 checked375 (Saved.insert pos376 checked376 (Saved.insert pos377 checked377 (Saved.insert pos378 checked378 (Saved.insert pos379 checked379 (Saved.insert pos380 checked380 (Saved.insert pos381 checked381 (Saved.insert pos382 checked382 (Saved.insert pos383 checked383 (Saved.insert pos384 checked384 (Saved.insert pos385 checked385 (Saved.insert pos386 checked386 (Saved.insert pos387 checked387 (Saved.insert pos388 checked388 (Saved.insert pos389 checked389 (Saved.insert pos390 checked390 (Saved.insert pos391 checked391 (Saved.empty ledger ranks)))))))))))))))))))))))))))))))))))))))))))

private theorem checked392 : pos392.Tested ledger ranks :=
  saved392.completes pos392 (by kernel_check_true)

private def pos393 : SearchPosition := ⟨4,10,[(3,0,4),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],873725952⟩

private theorem checked393 : pos393.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos394 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],672202752⟩

private def saved394 : Saved ledger ranks :=
  Saved.insert pos393 checked393 (Saved.empty ledger ranks)

private theorem checked394 : pos394.Tested ledger ranks :=
  saved394.completes pos394 (by kernel_check_true)

private def pos395 : SearchPosition := ⟨5,11,[(3,0,4),(1,0,2),(2,1,10)],[0, 4, 5, 6, 7],610271232⟩

private theorem checked395 : pos395.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos396 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,4)],[0, 4, 5, 6, 7],621084672⟩

private theorem checked396 : pos396.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos397 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,3)],[0, 4, 5, 6, 7],615186432⟩

private theorem checked397 : pos397.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos398 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,9)],[0, 4, 5, 6, 7],607322112⟩

private theorem checked398 : pos398.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos399 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,8)],[0, 4, 5, 6, 7],607322112⟩

private theorem checked399 : pos399.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos400 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,6)],[0, 4, 5, 6, 7],605356032⟩

private theorem checked400 : pos400.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos401 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,5)],[0, 4, 5, 6, 7],605356032⟩

private theorem checked401 : pos401.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos402 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,7)],[0, 4, 5, 6, 7],603389952⟩

private theorem checked402 : pos402.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos403 : SearchPosition := ⟨6,10,[(3,0,4),(1,0,2)],[0, 2, 4, 5, 6, 7],433324032⟩

private def saved403 : Saved ledger ranks :=
  Saved.insert pos394 checked394 (Saved.insert pos395 checked395 (Saved.insert pos396 checked396 (Saved.insert pos397 checked397 (Saved.insert pos398 checked398 (Saved.insert pos399 checked399 (Saved.insert pos400 checked400 (Saved.insert pos401 checked401 (Saved.insert pos402 checked402 (Saved.empty ledger ranks)))))))))

private theorem checked403 : pos403.Tested ledger ranks :=
  saved403.completes pos403 (by kernel_check_true)

private def pos404 : SearchPosition := ⟨5,11,[(3,0,4),(1,0,10),(2,1,2)],[0, 4, 5, 6, 7],610271232⟩

private theorem checked404 : pos404.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos405 : SearchPosition := ⟨5,11,[(3,0,4),(1,0,10),(2,1,10)],[0, 4, 5, 6, 7],608796672⟩

private theorem checked405 : pos405.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos406 : SearchPosition := ⟨5,11,[(3,0,4),(1,0,10),(2,1,3)],[0, 4, 5, 6, 7],594542592⟩

private theorem checked406 : pos406.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos407 : SearchPosition := ⟨6,11,[(3,0,4),(1,0,10)],[0, 2, 4, 5, 6, 7],402849792⟩

private def saved407 : Saved ledger ranks :=
  Saved.insert pos404 checked404 (Saved.insert pos405 checked405 (Saved.insert pos406 checked406 (Saved.empty ledger ranks)))

private theorem checked407 : pos407.Tested ledger ranks :=
  saved407.completes pos407 (by kernel_check_true)

private def pos408 : SearchPosition := ⟨6,10,[(3,0,4),(1,0,4)],[0, 2, 4, 5, 6, 7],397934592⟩

private theorem checked408 : pos408.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos409 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,3),(2,1,2)],[0, 4, 5, 6, 7],615186432⟩

private theorem checked409 : pos409.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos410 : SearchPosition := ⟨5,11,[(3,0,4),(1,0,3),(2,1,10)],[0, 4, 5, 6, 7],594542592⟩

private theorem checked410 : pos410.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos411 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,3),(2,1,3)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked411 : pos411.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos412 : SearchPosition := ⟨6,10,[(3,0,4),(1,0,3)],[0, 2, 4, 5, 6, 7],423493632⟩

private def saved412 : Saved ledger ranks :=
  Saved.insert pos409 checked409 (Saved.insert pos410 checked410 (Saved.insert pos411 checked411 (Saved.empty ledger ranks)))

private theorem checked412 : pos412.Tested ledger ranks :=
  saved412.completes pos412 (by kernel_check_true)

private def pos413 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,9),(2,1,2)],[0, 4, 5, 6, 7],607322112⟩

private theorem checked413 : pos413.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos414 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,9),(2,1,9)],[0, 4, 5, 6, 7],603389952⟩

private theorem checked414 : pos414.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos415 : SearchPosition := ⟨6,10,[(3,0,4),(1,0,9)],[0, 2, 4, 5, 6, 7],399900672⟩

private def saved415 : Saved ledger ranks :=
  Saved.insert pos413 checked413 (Saved.insert pos414 checked414 (Saved.empty ledger ranks))

private theorem checked415 : pos415.Tested ledger ranks :=
  saved415.completes pos415 (by kernel_check_true)

private def pos416 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,8),(2,1,2)],[0, 4, 5, 6, 7],607322112⟩

private theorem checked416 : pos416.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos417 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,8),(2,1,8)],[0, 4, 5, 6, 7],603389952⟩

private theorem checked417 : pos417.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos418 : SearchPosition := ⟨6,10,[(3,0,4),(1,0,8)],[0, 2, 4, 5, 6, 7],399900672⟩

private def saved418 : Saved ledger ranks :=
  Saved.insert pos416 checked416 (Saved.insert pos417 checked417 (Saved.empty ledger ranks))

private theorem checked418 : pos418.Tested ledger ranks :=
  saved418.completes pos418 (by kernel_check_true)

private def pos419 : SearchPosition := ⟨6,10,[(3,0,4),(1,0,1)],[0, 2, 4, 5, 6, 7],391053312⟩

private theorem checked419 : pos419.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos420 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,6),(2,1,2)],[0, 4, 5, 6, 7],605356032⟩

private theorem checked420 : pos420.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos421 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,6),(2,1,6)],[0, 4, 5, 6, 7],598474752⟩

private theorem checked421 : pos421.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos422 : SearchPosition := ⟨6,10,[(3,0,4),(1,0,6)],[0, 2, 4, 5, 6, 7],396951552⟩

private def saved422 : Saved ledger ranks :=
  Saved.insert pos420 checked420 (Saved.insert pos421 checked421 (Saved.empty ledger ranks))

private theorem checked422 : pos422.Tested ledger ranks :=
  saved422.completes pos422 (by kernel_check_true)

private def pos423 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,5),(2,1,2)],[0, 4, 5, 6, 7],605356032⟩

private theorem checked423 : pos423.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos424 : SearchPosition := ⟨6,10,[(3,0,4),(1,0,5)],[0, 2, 4, 5, 6, 7],396951552⟩

private def saved424 : Saved ledger ranks :=
  Saved.insert pos423 checked423 (Saved.empty ledger ranks)

private theorem checked424 : pos424.Tested ledger ranks :=
  saved424.completes pos424 (by kernel_check_true)

private def pos425 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,7),(2,1,2)],[0, 4, 5, 6, 7],603389952⟩

private theorem checked425 : pos425.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos426 : SearchPosition := ⟨6,10,[(3,0,4),(1,0,7)],[0, 2, 4, 5, 6, 7],394985472⟩

private def saved426 : Saved ledger ranks :=
  Saved.insert pos425 checked425 (Saved.empty ledger ranks)

private theorem checked426 : pos426.Tested ledger ranks :=
  saved426.completes pos426 (by kernel_check_true)

private def pos427 : SearchPosition := ⟨7,10,[(3,0,4)],[0, 1, 2, 4, 5, 6, 7],216072192⟩

private def saved427 : Saved ledger ranks :=
  Saved.insert pos403 checked403 (Saved.insert pos407 checked407 (Saved.insert pos408 checked408 (Saved.insert pos412 checked412 (Saved.insert pos415 checked415 (Saved.insert pos418 checked418 (Saved.insert pos419 checked419 (Saved.insert pos422 checked422 (Saved.insert pos424 checked424 (Saved.insert pos426 checked426 (Saved.empty ledger ranks))))))))))

private theorem checked427 : pos427.Tested ledger ranks :=
  saved427.completes pos427 (by kernel_check_true)

private def pos428 : SearchPosition := ⟨4,10,[(3,0,3),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],864878592⟩

private theorem checked428 : pos428.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos429 : SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],672202752⟩

private def saved429 : Saved ledger ranks :=
  Saved.insert pos428 checked428 (Saved.empty ledger ranks)

private theorem checked429 : pos429.Tested ledger ranks :=
  saved429.completes pos429 (by kernel_check_true)

private def pos430 : SearchPosition := ⟨5,11,[(3,0,3),(1,0,2),(2,1,10)],[0, 4, 5, 6, 7],610271232⟩

private theorem checked430 : pos430.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos431 : SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,3)],[0, 4, 5, 6, 7],621084672⟩

private theorem checked431 : pos431.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos432 : SearchPosition := ⟨6,10,[(3,0,3),(1,0,2)],[0, 2, 4, 5, 6, 7],433324032⟩

private def saved432 : Saved ledger ranks :=
  Saved.insert pos429 checked429 (Saved.insert pos430 checked430 (Saved.insert pos431 checked431 (Saved.empty ledger ranks)))

private theorem checked432 : pos432.Tested ledger ranks :=
  saved432.completes pos432 (by kernel_check_true)

private def pos433 : SearchPosition := ⟨5,11,[(3,0,3),(1,0,10),(2,1,2)],[0, 4, 5, 6, 7],610271232⟩

private theorem checked433 : pos433.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos434 : SearchPosition := ⟨6,11,[(3,0,3),(1,0,10)],[0, 2, 4, 5, 6, 7],402849792⟩

private def saved434 : Saved ledger ranks :=
  Saved.insert pos433 checked433 (Saved.empty ledger ranks)

private theorem checked434 : pos434.Tested ledger ranks :=
  saved434.completes pos434 (by kernel_check_true)

private def pos435 : SearchPosition := ⟨6,10,[(3,0,3),(1,0,4)],[0, 2, 4, 5, 6, 7],423493632⟩

private theorem checked435 : pos435.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos436 : SearchPosition := ⟨5,10,[(3,0,3),(1,0,3),(2,1,2)],[0, 4, 5, 6, 7],621084672⟩

private theorem checked436 : pos436.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos437 : SearchPosition := ⟨5,10,[(3,0,3),(1,0,3),(2,1,3)],[0, 4, 5, 6, 7],618135552⟩

private theorem checked437 : pos437.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos438 : SearchPosition := ⟨6,10,[(3,0,3),(1,0,3)],[0, 2, 4, 5, 6, 7],397934592⟩

private def saved438 : Saved ledger ranks :=
  Saved.insert pos436 checked436 (Saved.insert pos437 checked437 (Saved.empty ledger ranks))

private theorem checked438 : pos438.Tested ledger ranks :=
  saved438.completes pos438 (by kernel_check_true)

private def pos439 : SearchPosition := ⟨6,10,[(3,0,3),(1,0,9)],[0, 2, 4, 5, 6, 7],399900672⟩

private theorem checked439 : pos439.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos440 : SearchPosition := ⟨6,10,[(3,0,3),(1,0,8)],[0, 2, 4, 5, 6, 7],399900672⟩

private theorem checked440 : pos440.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos441 : SearchPosition := ⟨6,10,[(3,0,3),(1,0,1)],[0, 2, 4, 5, 6, 7],391053312⟩

private theorem checked441 : pos441.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos442 : SearchPosition := ⟨6,10,[(3,0,3),(1,0,6)],[0, 2, 4, 5, 6, 7],396951552⟩

private theorem checked442 : pos442.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos443 : SearchPosition := ⟨6,10,[(3,0,3),(1,0,5)],[0, 2, 4, 5, 6, 7],396951552⟩

private theorem checked443 : pos443.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos444 : SearchPosition := ⟨6,10,[(3,0,3),(1,0,7)],[0, 2, 4, 5, 6, 7],394985472⟩

private theorem checked444 : pos444.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos445 : SearchPosition := ⟨7,10,[(3,0,3)],[0, 1, 2, 4, 5, 6, 7],216072192⟩

private def saved445 : Saved ledger ranks :=
  Saved.insert pos432 checked432 (Saved.insert pos434 checked434 (Saved.insert pos435 checked435 (Saved.insert pos438 checked438 (Saved.insert pos439 checked439 (Saved.insert pos440 checked440 (Saved.insert pos441 checked441 (Saved.insert pos442 checked442 (Saved.insert pos443 checked443 (Saved.insert pos444 checked444 (Saved.empty ledger ranks))))))))))

private theorem checked445 : pos445.Tested ledger ranks :=
  saved445.completes pos445 (by kernel_check_true)

private def pos446 : SearchPosition := ⟨4,10,[(3,0,2),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],864878592⟩

private theorem checked446 : pos446.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos447 : SearchPosition := ⟨5,10,[(3,0,2),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],645660672⟩

private def saved447 : Saved ledger ranks :=
  Saved.insert pos446 checked446 (Saved.empty ledger ranks)

private theorem checked447 : pos447.Tested ledger ranks :=
  saved447.completes pos447 (by kernel_check_true)

private def pos448 : SearchPosition := ⟨6,10,[(3,0,2),(1,0,2)],[0, 2, 4, 5, 6, 7],406781952⟩

private def saved448 : Saved ledger ranks :=
  Saved.insert pos447 checked447 (Saved.empty ledger ranks)

private theorem checked448 : pos448.Tested ledger ranks :=
  saved448.completes pos448 (by kernel_check_true)

private def pos449 : SearchPosition := ⟨6,11,[(3,0,2),(1,0,10)],[0, 2, 4, 5, 6, 7],387612672⟩

private theorem checked449 : pos449.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos450 : SearchPosition := ⟨6,10,[(3,0,2),(1,0,4)],[0, 2, 4, 5, 6, 7],394002432⟩

private theorem checked450 : pos450.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos451 : SearchPosition := ⟨5,10,[(3,0,2),(1,0,3),(2,1,3)],[0, 4, 5, 6, 7],595525632⟩

private theorem checked451 : pos451.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos452 : SearchPosition := ⟨6,10,[(3,0,2),(1,0,3)],[0, 2, 4, 5, 6, 7],394002432⟩

private def saved452 : Saved ledger ranks :=
  Saved.insert pos451 checked451 (Saved.empty ledger ranks)

private theorem checked452 : pos452.Tested ledger ranks :=
  saved452.completes pos452 (by kernel_check_true)

private def pos453 : SearchPosition := ⟨6,10,[(3,0,2),(1,0,9)],[0, 2, 4, 5, 6, 7],385155072⟩

private theorem checked453 : pos453.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos454 : SearchPosition := ⟨6,10,[(3,0,2),(1,0,8)],[0, 2, 4, 5, 6, 7],385155072⟩

private theorem checked454 : pos454.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos455 : SearchPosition := ⟨6,10,[(3,0,2),(1,0,1)],[0, 2, 4, 5, 6, 7],404815872⟩

private theorem checked455 : pos455.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos456 : SearchPosition := ⟨6,10,[(3,0,2),(1,0,6)],[0, 2, 4, 5, 6, 7],382205952⟩

private theorem checked456 : pos456.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos457 : SearchPosition := ⟨6,10,[(3,0,2),(1,0,5)],[0, 2, 4, 5, 6, 7],382205952⟩

private theorem checked457 : pos457.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos458 : SearchPosition := ⟨6,10,[(3,0,2),(1,0,7)],[0, 2, 4, 5, 6, 7],380239872⟩

private theorem checked458 : pos458.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos459 : SearchPosition := ⟨7,10,[(3,0,2)],[0, 1, 2, 4, 5, 6, 7],216072192⟩

private def saved459 : Saved ledger ranks :=
  Saved.insert pos448 checked448 (Saved.insert pos449 checked449 (Saved.insert pos450 checked450 (Saved.insert pos452 checked452 (Saved.insert pos453 checked453 (Saved.insert pos454 checked454 (Saved.insert pos455 checked455 (Saved.insert pos456 checked456 (Saved.insert pos457 checked457 (Saved.insert pos458 checked458 (Saved.empty ledger ranks))))))))))

private theorem checked459 : pos459.Tested ledger ranks :=
  saved459.completes pos459 (by kernel_check_true)

private def pos460 : SearchPosition := ⟨4,11,[(3,0,10),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],870776832⟩

private theorem checked460 : pos460.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos461 : SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],658931712⟩

private def saved461 : Saved ledger ranks :=
  Saved.insert pos460 checked460 (Saved.empty ledger ranks)

private theorem checked461 : pos461.Tested ledger ranks :=
  saved461.completes pos461 (by kernel_check_true)

private def pos462 : SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,10)],[0, 4, 5, 6, 7],601915392⟩

private theorem checked462 : pos462.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos463 : SearchPosition := ⟨5,12,[(3,0,10),(1,0,2),(2,1,11)],[0, 4, 5, 6, 7],595034112⟩

private theorem checked463 : pos463.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos464 : SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,3)],[0, 4, 5, 6, 7],598966272⟩

private theorem checked464 : pos464.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos465 : SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,9)],[0, 4, 5, 6, 7],592084992⟩

private theorem checked465 : pos465.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos466 : SearchPosition := ⟨5,11,[(3,0,10),(1,0,2),(2,1,8)],[0, 4, 5, 6, 7],592084992⟩

private theorem checked466 : pos466.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos467 : SearchPosition := ⟨6,11,[(3,0,10),(1,0,2)],[0, 2, 4, 5, 6, 7],421036032⟩

private def saved467 : Saved ledger ranks :=
  Saved.insert pos461 checked461 (Saved.insert pos462 checked462 (Saved.insert pos463 checked463 (Saved.insert pos464 checked464 (Saved.insert pos465 checked465 (Saved.insert pos466 checked466 (Saved.empty ledger ranks))))))

private theorem checked467 : pos467.Tested ledger ranks :=
  saved467.completes pos467 (by kernel_check_true)

private def pos468 : SearchPosition := ⟨5,11,[(3,0,10),(1,0,10),(2,1,2)],[0, 4, 5, 6, 7],601915392⟩

private theorem checked468 : pos468.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos469 : SearchPosition := ⟨5,11,[(3,0,10),(1,0,10),(2,1,10)],[0, 4, 5, 6, 7],597000192⟩

private theorem checked469 : pos469.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos470 : SearchPosition := ⟨6,11,[(3,0,10),(1,0,10)],[0, 2, 4, 5, 6, 7],380731392⟩

private def saved470 : Saved ledger ranks :=
  Saved.insert pos468 checked468 (Saved.insert pos469 checked469 (Saved.empty ledger ranks))

private theorem checked470 : pos470.Tested ledger ranks :=
  saved470.completes pos470 (by kernel_check_true)

private def pos471 : SearchPosition := ⟨5,12,[(3,0,10),(1,0,11),(2,1,2)],[0, 4, 5, 6, 7],595034112⟩

private theorem checked471 : pos471.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos472 : SearchPosition := ⟨5,12,[(3,0,10),(1,0,11),(2,1,11)],[0, 4, 5, 6, 7],597245952⟩

private theorem checked472 : pos472.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos473 : SearchPosition := ⟨6,12,[(3,0,10),(1,0,11)],[0, 2, 4, 5, 6, 7],391299072⟩

private def saved473 : Saved ledger ranks :=
  Saved.insert pos471 checked471 (Saved.insert pos472 checked472 (Saved.empty ledger ranks))

private theorem checked473 : pos473.Tested ledger ranks :=
  saved473.completes pos473 (by kernel_check_true)

private def pos474 : SearchPosition := ⟨6,11,[(3,0,10),(1,0,4)],[0, 2, 4, 5, 6, 7],396951552⟩

private theorem checked474 : pos474.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos475 : SearchPosition := ⟨5,11,[(3,0,10),(1,0,3),(2,1,2)],[0, 4, 5, 6, 7],598966272⟩

private theorem checked475 : pos475.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos476 : SearchPosition := ⟨5,11,[(3,0,10),(1,0,3),(2,1,3)],[0, 4, 5, 6, 7],606830592⟩

private theorem checked476 : pos476.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos477 : SearchPosition := ⟨6,11,[(3,0,10),(1,0,3)],[0, 2, 4, 5, 6, 7],396951552⟩

private def saved477 : Saved ledger ranks :=
  Saved.insert pos475 checked475 (Saved.insert pos476 checked476 (Saved.empty ledger ranks))

private theorem checked477 : pos477.Tested ledger ranks :=
  saved477.completes pos477 (by kernel_check_true)

private def pos478 : SearchPosition := ⟨5,11,[(3,0,10),(1,0,9),(2,1,2)],[0, 4, 5, 6, 7],592084992⟩

private theorem checked478 : pos478.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos479 : SearchPosition := ⟨5,11,[(3,0,10),(1,0,9),(2,1,9)],[0, 4, 5, 6, 7],592084992⟩

private theorem checked479 : pos479.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos480 : SearchPosition := ⟨6,11,[(3,0,10),(1,0,9)],[0, 2, 4, 5, 6, 7],388595712⟩

private def saved480 : Saved ledger ranks :=
  Saved.insert pos478 checked478 (Saved.insert pos479 checked479 (Saved.empty ledger ranks))

private theorem checked480 : pos480.Tested ledger ranks :=
  saved480.completes pos480 (by kernel_check_true)

private def pos481 : SearchPosition := ⟨5,11,[(3,0,10),(1,0,8),(2,1,2)],[0, 4, 5, 6, 7],592084992⟩

private theorem checked481 : pos481.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos482 : SearchPosition := ⟨5,11,[(3,0,10),(1,0,8),(2,1,8)],[0, 4, 5, 6, 7],592084992⟩

private theorem checked482 : pos482.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos483 : SearchPosition := ⟨6,11,[(3,0,10),(1,0,8)],[0, 2, 4, 5, 6, 7],388595712⟩

private def saved483 : Saved ledger ranks :=
  Saved.insert pos481 checked481 (Saved.insert pos482 checked482 (Saved.empty ledger ranks))

private theorem checked483 : pos483.Tested ledger ranks :=
  saved483.completes pos483 (by kernel_check_true)

private def pos484 : SearchPosition := ⟨6,11,[(3,0,10),(1,0,1)],[0, 2, 4, 5, 6, 7],385155072⟩

private theorem checked484 : pos484.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos485 : SearchPosition := ⟨6,11,[(3,0,10),(1,0,6)],[0, 2, 4, 5, 6, 7],385646592⟩

private theorem checked485 : pos485.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos486 : SearchPosition := ⟨6,11,[(3,0,10),(1,0,5)],[0, 2, 4, 5, 6, 7],385646592⟩

private theorem checked486 : pos486.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos487 : SearchPosition := ⟨6,11,[(3,0,10),(1,0,7)],[0, 2, 4, 5, 6, 7],384663552⟩

private theorem checked487 : pos487.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos488 : SearchPosition := ⟨7,11,[(3,0,10)],[0, 1, 2, 4, 5, 6, 7],210173952⟩

private def saved488 : Saved ledger ranks :=
  Saved.insert pos467 checked467 (Saved.insert pos470 checked470 (Saved.insert pos473 checked473 (Saved.insert pos474 checked474 (Saved.insert pos477 checked477 (Saved.insert pos480 checked480 (Saved.insert pos483 checked483 (Saved.insert pos484 checked484 (Saved.insert pos485 checked485 (Saved.insert pos486 checked486 (Saved.insert pos487 checked487 (Saved.empty ledger ranks)))))))))))

private theorem checked488 : pos488.Tested ledger ranks :=
  saved488.completes pos488 (by kernel_check_true)

private def pos489 : SearchPosition := ⟨4,10,[(3,0,9),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],869793792⟩

private theorem checked489 : pos489.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos490 : SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],657457152⟩

private def saved490 : Saved ledger ranks :=
  Saved.insert pos489 checked489 (Saved.empty ledger ranks)

private theorem checked490 : pos490.Tested ledger ranks :=
  saved490.completes pos490 (by kernel_check_true)

private def pos491 : SearchPosition := ⟨5,11,[(3,0,9),(1,0,2),(2,1,10)],[0, 4, 5, 6, 7],593559552⟩

private theorem checked491 : pos491.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos492 : SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,3)],[0, 4, 5, 6, 7],597491712⟩

private theorem checked492 : pos492.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos493 : SearchPosition := ⟨6,10,[(3,0,9),(1,0,2)],[0, 2, 4, 5, 6, 7],419561472⟩

private def saved493 : Saved ledger ranks :=
  Saved.insert pos490 checked490 (Saved.insert pos491 checked491 (Saved.insert pos492 checked492 (Saved.empty ledger ranks)))

private theorem checked493 : pos493.Tested ledger ranks :=
  saved493.completes pos493 (by kernel_check_true)

private def pos494 : SearchPosition := ⟨5,11,[(3,0,9),(1,0,10),(2,1,2)],[0, 4, 5, 6, 7],593559552⟩

private theorem checked494 : pos494.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos495 : SearchPosition := ⟨5,11,[(3,0,9),(1,0,10),(2,1,10)],[0, 4, 5, 6, 7],596017152⟩

private theorem checked495 : pos495.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos496 : SearchPosition := ⟨6,11,[(3,0,9),(1,0,10)],[0, 2, 4, 5, 6, 7],389578752⟩

private def saved496 : Saved ledger ranks :=
  Saved.insert pos494 checked494 (Saved.insert pos495 checked495 (Saved.empty ledger ranks))

private theorem checked496 : pos496.Tested ledger ranks :=
  saved496.completes pos496 (by kernel_check_true)

private def pos497 : SearchPosition := ⟨6,10,[(3,0,9),(1,0,4)],[0, 2, 4, 5, 6, 7],394985472⟩

private theorem checked497 : pos497.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos498 : SearchPosition := ⟨5,10,[(3,0,9),(1,0,3),(2,1,2)],[0, 4, 5, 6, 7],597491712⟩

private theorem checked498 : pos498.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos499 : SearchPosition := ⟨5,10,[(3,0,9),(1,0,3),(2,1,3)],[0, 4, 5, 6, 7],605356032⟩

private theorem checked499 : pos499.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos500 : SearchPosition := ⟨6,10,[(3,0,9),(1,0,3)],[0, 2, 4, 5, 6, 7],394985472⟩

private def saved500 : Saved ledger ranks :=
  Saved.insert pos498 checked498 (Saved.insert pos499 checked499 (Saved.empty ledger ranks))

private theorem checked500 : pos500.Tested ledger ranks :=
  saved500.completes pos500 (by kernel_check_true)

private def pos501 : SearchPosition := ⟨6,10,[(3,0,9),(1,0,9)],[0, 2, 4, 5, 6, 7],376307712⟩

private theorem checked501 : pos501.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos502 : SearchPosition := ⟨6,10,[(3,0,9),(1,0,8)],[0, 2, 4, 5, 6, 7],392036352⟩

private theorem checked502 : pos502.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos503 : SearchPosition := ⟨6,10,[(3,0,9),(1,0,1)],[0, 2, 4, 5, 6, 7],383188992⟩

private theorem checked503 : pos503.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos504 : SearchPosition := ⟨6,10,[(3,0,9),(1,0,6)],[0, 2, 4, 5, 6, 7],384172032⟩

private theorem checked504 : pos504.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos505 : SearchPosition := ⟨6,10,[(3,0,9),(1,0,5)],[0, 2, 4, 5, 6, 7],384172032⟩

private theorem checked505 : pos505.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos506 : SearchPosition := ⟨6,10,[(3,0,9),(1,0,7)],[0, 2, 4, 5, 6, 7],382205952⟩

private theorem checked506 : pos506.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos507 : SearchPosition := ⟨7,10,[(3,0,9)],[0, 1, 2, 4, 5, 6, 7],208207872⟩

private def saved507 : Saved ledger ranks :=
  Saved.insert pos493 checked493 (Saved.insert pos496 checked496 (Saved.insert pos497 checked497 (Saved.insert pos500 checked500 (Saved.insert pos501 checked501 (Saved.insert pos502 checked502 (Saved.insert pos503 checked503 (Saved.insert pos504 checked504 (Saved.insert pos505 checked505 (Saved.insert pos506 checked506 (Saved.empty ledger ranks))))))))))

private theorem checked507 : pos507.Tested ledger ranks :=
  saved507.completes pos507 (by kernel_check_true)

private def pos508 : SearchPosition := ⟨4,10,[(3,0,8),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],869793792⟩

private theorem checked508 : pos508.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos509 : SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],657457152⟩

private def saved509 : Saved ledger ranks :=
  Saved.insert pos508 checked508 (Saved.empty ledger ranks)

private theorem checked509 : pos509.Tested ledger ranks :=
  saved509.completes pos509 (by kernel_check_true)

private def pos510 : SearchPosition := ⟨5,11,[(3,0,8),(1,0,2),(2,1,10)],[0, 4, 5, 6, 7],593559552⟩

private theorem checked510 : pos510.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos511 : SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,1,3)],[0, 4, 5, 6, 7],597491712⟩

private theorem checked511 : pos511.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos512 : SearchPosition := ⟨6,10,[(3,0,8),(1,0,2)],[0, 2, 4, 5, 6, 7],419561472⟩

private def saved512 : Saved ledger ranks :=
  Saved.insert pos509 checked509 (Saved.insert pos510 checked510 (Saved.insert pos511 checked511 (Saved.empty ledger ranks)))

private theorem checked512 : pos512.Tested ledger ranks :=
  saved512.completes pos512 (by kernel_check_true)

private def pos513 : SearchPosition := ⟨5,11,[(3,0,8),(1,0,10),(2,1,2)],[0, 4, 5, 6, 7],593559552⟩

private theorem checked513 : pos513.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos514 : SearchPosition := ⟨5,11,[(3,0,8),(1,0,10),(2,1,10)],[0, 4, 5, 6, 7],596017152⟩

private theorem checked514 : pos514.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos515 : SearchPosition := ⟨6,11,[(3,0,8),(1,0,10)],[0, 2, 4, 5, 6, 7],389578752⟩

private def saved515 : Saved ledger ranks :=
  Saved.insert pos513 checked513 (Saved.insert pos514 checked514 (Saved.empty ledger ranks))

private theorem checked515 : pos515.Tested ledger ranks :=
  saved515.completes pos515 (by kernel_check_true)

private def pos516 : SearchPosition := ⟨6,10,[(3,0,8),(1,0,4)],[0, 2, 4, 5, 6, 7],394985472⟩

private theorem checked516 : pos516.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos517 : SearchPosition := ⟨5,10,[(3,0,8),(1,0,3),(2,1,2)],[0, 4, 5, 6, 7],597491712⟩

private theorem checked517 : pos517.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos518 : SearchPosition := ⟨5,10,[(3,0,8),(1,0,3),(2,1,3)],[0, 4, 5, 6, 7],605356032⟩

private theorem checked518 : pos518.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos519 : SearchPosition := ⟨6,10,[(3,0,8),(1,0,3)],[0, 2, 4, 5, 6, 7],394985472⟩

private def saved519 : Saved ledger ranks :=
  Saved.insert pos517 checked517 (Saved.insert pos518 checked518 (Saved.empty ledger ranks))

private theorem checked519 : pos519.Tested ledger ranks :=
  saved519.completes pos519 (by kernel_check_true)

private def pos520 : SearchPosition := ⟨6,10,[(3,0,8),(1,0,9)],[0, 2, 4, 5, 6, 7],392036352⟩

private theorem checked520 : pos520.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos521 : SearchPosition := ⟨6,10,[(3,0,8),(1,0,8)],[0, 2, 4, 5, 6, 7],376307712⟩

private theorem checked521 : pos521.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos522 : SearchPosition := ⟨6,10,[(3,0,8),(1,0,1)],[0, 2, 4, 5, 6, 7],383188992⟩

private theorem checked522 : pos522.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos523 : SearchPosition := ⟨6,10,[(3,0,8),(1,0,6)],[0, 2, 4, 5, 6, 7],384172032⟩

private theorem checked523 : pos523.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos524 : SearchPosition := ⟨6,10,[(3,0,8),(1,0,5)],[0, 2, 4, 5, 6, 7],384172032⟩

private theorem checked524 : pos524.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos525 : SearchPosition := ⟨6,10,[(3,0,8),(1,0,7)],[0, 2, 4, 5, 6, 7],382205952⟩

private theorem checked525 : pos525.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos526 : SearchPosition := ⟨7,10,[(3,0,8)],[0, 1, 2, 4, 5, 6, 7],208207872⟩

private def saved526 : Saved ledger ranks :=
  Saved.insert pos512 checked512 (Saved.insert pos515 checked515 (Saved.insert pos516 checked516 (Saved.insert pos519 checked519 (Saved.insert pos520 checked520 (Saved.insert pos521 checked521 (Saved.insert pos522 checked522 (Saved.insert pos523 checked523 (Saved.insert pos524 checked524 (Saved.insert pos525 checked525 (Saved.empty ledger ranks))))))))))

private theorem checked526 : pos526.Tested ledger ranks :=
  saved526.completes pos526 (by kernel_check_true)

private def pos527 : SearchPosition := ⟨4,10,[(3,0,7),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],867827712⟩

private theorem checked527 : pos527.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos528 : SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],654508032⟩

private def saved528 : Saved ledger ranks :=
  Saved.insert pos527 checked527 (Saved.empty ledger ranks)

private theorem checked528 : pos528.Tested ledger ranks :=
  saved528.completes pos528 (by kernel_check_true)

private def pos529 : SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,3)],[0, 4, 5, 6, 7],595525632⟩

private theorem checked529 : pos529.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos530 : SearchPosition := ⟨6,10,[(3,0,7),(1,0,2)],[0, 2, 4, 5, 6, 7],416612352⟩

private def saved530 : Saved ledger ranks :=
  Saved.insert pos528 checked528 (Saved.insert pos529 checked529 (Saved.empty ledger ranks))

private theorem checked530 : pos530.Tested ledger ranks :=
  saved530.completes pos530 (by kernel_check_true)

private def pos531 : SearchPosition := ⟨5,11,[(3,0,7),(1,0,10),(2,1,10)],[0, 4, 5, 6, 7],593559552⟩

private theorem checked531 : pos531.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos532 : SearchPosition := ⟨6,11,[(3,0,7),(1,0,10)],[0, 2, 4, 5, 6, 7],387612672⟩

private def saved532 : Saved ledger ranks :=
  Saved.insert pos531 checked531 (Saved.empty ledger ranks)

private theorem checked532 : pos532.Tested ledger ranks :=
  saved532.completes pos532 (by kernel_check_true)

private def pos533 : SearchPosition := ⟨6,10,[(3,0,7),(1,0,4)],[0, 2, 4, 5, 6, 7],392036352⟩

private theorem checked533 : pos533.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos534 : SearchPosition := ⟨5,10,[(3,0,7),(1,0,3),(2,1,2)],[0, 4, 5, 6, 7],595525632⟩

private theorem checked534 : pos534.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos535 : SearchPosition := ⟨5,10,[(3,0,7),(1,0,3),(2,1,3)],[0, 4, 5, 6, 7],602406912⟩

private theorem checked535 : pos535.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos536 : SearchPosition := ⟨6,10,[(3,0,7),(1,0,3)],[0, 2, 4, 5, 6, 7],392036352⟩

private def saved536 : Saved ledger ranks :=
  Saved.insert pos534 checked534 (Saved.insert pos535 checked535 (Saved.empty ledger ranks))

private theorem checked536 : pos536.Tested ledger ranks :=
  saved536.completes pos536 (by kernel_check_true)

private def pos537 : SearchPosition := ⟨6,10,[(3,0,7),(1,0,9)],[0, 2, 4, 5, 6, 7],384172032⟩

private theorem checked537 : pos537.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos538 : SearchPosition := ⟨6,10,[(3,0,7),(1,0,8)],[0, 2, 4, 5, 6, 7],384172032⟩

private theorem checked538 : pos538.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos539 : SearchPosition := ⟨6,10,[(3,0,7),(1,0,1)],[0, 2, 4, 5, 6, 7],379256832⟩

private theorem checked539 : pos539.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos540 : SearchPosition := ⟨6,10,[(3,0,7),(1,0,6)],[0, 2, 4, 5, 6, 7],379256832⟩

private theorem checked540 : pos540.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos541 : SearchPosition := ⟨6,10,[(3,0,7),(1,0,5)],[0, 2, 4, 5, 6, 7],379256832⟩

private theorem checked541 : pos541.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos542 : SearchPosition := ⟨6,10,[(3,0,7),(1,0,7)],[0, 2, 4, 5, 6, 7],370409472⟩

private theorem checked542 : pos542.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos543 : SearchPosition := ⟨7,10,[(3,0,7)],[0, 1, 2, 4, 5, 6, 7],204275712⟩

private def saved543 : Saved ledger ranks :=
  Saved.insert pos530 checked530 (Saved.insert pos532 checked532 (Saved.insert pos533 checked533 (Saved.insert pos536 checked536 (Saved.insert pos537 checked537 (Saved.insert pos538 checked538 (Saved.insert pos539 checked539 (Saved.insert pos540 checked540 (Saved.insert pos541 checked541 (Saved.insert pos542 checked542 (Saved.empty ledger ranks))))))))))

private theorem checked543 : pos543.Tested ledger ranks :=
  saved543.completes pos543 (by kernel_check_true)

private def pos544 : SearchPosition := ⟨4,10,[(3,0,6),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],867827712⟩

private theorem checked544 : pos544.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos545 : SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],654508032⟩

private def saved545 : Saved ledger ranks :=
  Saved.insert pos544 checked544 (Saved.empty ledger ranks)

private theorem checked545 : pos545.Tested ledger ranks :=
  saved545.completes pos545 (by kernel_check_true)

private def pos546 : SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,3)],[0, 4, 5, 6, 7],595525632⟩

private theorem checked546 : pos546.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos547 : SearchPosition := ⟨6,10,[(3,0,6),(1,0,2)],[0, 2, 4, 5, 6, 7],416612352⟩

private def saved547 : Saved ledger ranks :=
  Saved.insert pos545 checked545 (Saved.insert pos546 checked546 (Saved.empty ledger ranks))

private theorem checked547 : pos547.Tested ledger ranks :=
  saved547.completes pos547 (by kernel_check_true)

private def pos548 : SearchPosition := ⟨5,11,[(3,0,6),(1,0,10),(2,1,10)],[0, 4, 5, 6, 7],593559552⟩

private theorem checked548 : pos548.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos549 : SearchPosition := ⟨6,11,[(3,0,6),(1,0,10)],[0, 2, 4, 5, 6, 7],386629632⟩

private def saved549 : Saved ledger ranks :=
  Saved.insert pos548 checked548 (Saved.empty ledger ranks)

private theorem checked549 : pos549.Tested ledger ranks :=
  saved549.completes pos549 (by kernel_check_true)

private def pos550 : SearchPosition := ⟨6,10,[(3,0,6),(1,0,4)],[0, 2, 4, 5, 6, 7],392036352⟩

private theorem checked550 : pos550.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos551 : SearchPosition := ⟨5,10,[(3,0,6),(1,0,3),(2,1,2)],[0, 4, 5, 6, 7],595525632⟩

private theorem checked551 : pos551.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos552 : SearchPosition := ⟨5,10,[(3,0,6),(1,0,3),(2,1,3)],[0, 4, 5, 6, 7],602406912⟩

private theorem checked552 : pos552.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos553 : SearchPosition := ⟨6,10,[(3,0,6),(1,0,3)],[0, 2, 4, 5, 6, 7],392036352⟩

private def saved553 : Saved ledger ranks :=
  Saved.insert pos551 checked551 (Saved.insert pos552 checked552 (Saved.empty ledger ranks))

private theorem checked553 : pos553.Tested ledger ranks :=
  saved553.completes pos553 (by kernel_check_true)

private def pos554 : SearchPosition := ⟨6,10,[(3,0,6),(1,0,9)],[0, 2, 4, 5, 6, 7],384172032⟩

private theorem checked554 : pos554.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos555 : SearchPosition := ⟨6,10,[(3,0,6),(1,0,8)],[0, 2, 4, 5, 6, 7],384172032⟩

private theorem checked555 : pos555.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos556 : SearchPosition := ⟨6,10,[(3,0,6),(1,0,1)],[0, 2, 4, 5, 6, 7],379256832⟩

private theorem checked556 : pos556.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos557 : SearchPosition := ⟨6,10,[(3,0,6),(1,0,6)],[0, 2, 4, 5, 6, 7],370409472⟩

private theorem checked557 : pos557.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos558 : SearchPosition := ⟨6,10,[(3,0,6),(1,0,5)],[0, 2, 4, 5, 6, 7],380239872⟩

private theorem checked558 : pos558.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos559 : SearchPosition := ⟨6,10,[(3,0,6),(1,0,7)],[0, 2, 4, 5, 6, 7],377290752⟩

private theorem checked559 : pos559.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos560 : SearchPosition := ⟨7,10,[(3,0,6)],[0, 1, 2, 4, 5, 6, 7],204275712⟩

private def saved560 : Saved ledger ranks :=
  Saved.insert pos547 checked547 (Saved.insert pos549 checked549 (Saved.insert pos550 checked550 (Saved.insert pos553 checked553 (Saved.insert pos554 checked554 (Saved.insert pos555 checked555 (Saved.insert pos556 checked556 (Saved.insert pos557 checked557 (Saved.insert pos558 checked558 (Saved.insert pos559 checked559 (Saved.empty ledger ranks))))))))))

private theorem checked560 : pos560.Tested ledger ranks :=
  saved560.completes pos560 (by kernel_check_true)

private def pos561 : SearchPosition := ⟨4,10,[(3,0,5),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],867827712⟩

private theorem checked561 : pos561.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos562 : SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],654508032⟩

private def saved562 : Saved ledger ranks :=
  Saved.insert pos561 checked561 (Saved.empty ledger ranks)

private theorem checked562 : pos562.Tested ledger ranks :=
  saved562.completes pos562 (by kernel_check_true)

private def pos563 : SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,3)],[0, 4, 5, 6, 7],595525632⟩

private theorem checked563 : pos563.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos564 : SearchPosition := ⟨6,10,[(3,0,5),(1,0,2)],[0, 2, 4, 5, 6, 7],416612352⟩

private def saved564 : Saved ledger ranks :=
  Saved.insert pos562 checked562 (Saved.insert pos563 checked563 (Saved.empty ledger ranks))

private theorem checked564 : pos564.Tested ledger ranks :=
  saved564.completes pos564 (by kernel_check_true)

private def pos565 : SearchPosition := ⟨5,11,[(3,0,5),(1,0,10),(2,1,10)],[0, 4, 5, 6, 7],593559552⟩

private theorem checked565 : pos565.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos566 : SearchPosition := ⟨6,11,[(3,0,5),(1,0,10)],[0, 2, 4, 5, 6, 7],386629632⟩

private def saved566 : Saved ledger ranks :=
  Saved.insert pos565 checked565 (Saved.empty ledger ranks)

private theorem checked566 : pos566.Tested ledger ranks :=
  saved566.completes pos566 (by kernel_check_true)

private def pos567 : SearchPosition := ⟨6,10,[(3,0,5),(1,0,4)],[0, 2, 4, 5, 6, 7],392036352⟩

private theorem checked567 : pos567.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos568 : SearchPosition := ⟨5,10,[(3,0,5),(1,0,3),(2,1,2)],[0, 4, 5, 6, 7],595525632⟩

private theorem checked568 : pos568.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos569 : SearchPosition := ⟨5,10,[(3,0,5),(1,0,3),(2,1,3)],[0, 4, 5, 6, 7],602406912⟩

private theorem checked569 : pos569.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos570 : SearchPosition := ⟨6,10,[(3,0,5),(1,0,3)],[0, 2, 4, 5, 6, 7],392036352⟩

private def saved570 : Saved ledger ranks :=
  Saved.insert pos568 checked568 (Saved.insert pos569 checked569 (Saved.empty ledger ranks))

private theorem checked570 : pos570.Tested ledger ranks :=
  saved570.completes pos570 (by kernel_check_true)

private def pos571 : SearchPosition := ⟨6,10,[(3,0,5),(1,0,9)],[0, 2, 4, 5, 6, 7],384172032⟩

private theorem checked571 : pos571.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos572 : SearchPosition := ⟨6,10,[(3,0,5),(1,0,8)],[0, 2, 4, 5, 6, 7],384172032⟩

private theorem checked572 : pos572.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos573 : SearchPosition := ⟨6,10,[(3,0,5),(1,0,1)],[0, 2, 4, 5, 6, 7],379256832⟩

private theorem checked573 : pos573.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos574 : SearchPosition := ⟨6,10,[(3,0,5),(1,0,6)],[0, 2, 4, 5, 6, 7],380239872⟩

private theorem checked574 : pos574.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos575 : SearchPosition := ⟨6,10,[(3,0,5),(1,0,5)],[0, 2, 4, 5, 6, 7],370409472⟩

private theorem checked575 : pos575.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos576 : SearchPosition := ⟨6,10,[(3,0,5),(1,0,7)],[0, 2, 4, 5, 6, 7],377290752⟩

private theorem checked576 : pos576.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos577 : SearchPosition := ⟨7,10,[(3,0,5)],[0, 1, 2, 4, 5, 6, 7],204275712⟩

private def saved577 : Saved ledger ranks :=
  Saved.insert pos564 checked564 (Saved.insert pos566 checked566 (Saved.insert pos567 checked567 (Saved.insert pos570 checked570 (Saved.insert pos571 checked571 (Saved.insert pos572 checked572 (Saved.insert pos573 checked573 (Saved.insert pos574 checked574 (Saved.insert pos575 checked575 (Saved.insert pos576 checked576 (Saved.empty ledger ranks))))))))))

private theorem checked577 : pos577.Tested ledger ranks :=
  saved577.completes pos577 (by kernel_check_true)

private def pos578 : SearchPosition := ⟨4,11,[(3,10,1),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],867827712⟩

private theorem checked578 : pos578.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos579 : SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],639762432⟩

private def saved579 : Saved ledger ranks :=
  Saved.insert pos578 checked578 (Saved.empty ledger ranks)

private theorem checked579 : pos579.Tested ledger ranks :=
  saved579.completes pos579 (by kernel_check_true)

private def pos580 : SearchPosition := ⟨6,11,[(3,10,1),(1,0,2)],[0, 2, 4, 5, 6, 7],402849792⟩

private def saved580 : Saved ledger ranks :=
  Saved.insert pos579 checked579 (Saved.empty ledger ranks)

private theorem checked580 : pos580.Tested ledger ranks :=
  saved580.completes pos580 (by kernel_check_true)

private def pos581 : SearchPosition := ⟨6,11,[(3,10,1),(1,0,10)],[0, 2, 4, 5, 6, 7],355172352⟩

private theorem checked581 : pos581.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos582 : SearchPosition := ⟨6,12,[(3,10,1),(1,0,11)],[0, 2, 4, 5, 6, 7],355418112⟩

private theorem checked582 : pos582.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos583 : SearchPosition := ⟨6,11,[(3,10,1),(1,0,4)],[0, 2, 4, 5, 6, 7],351240192⟩

private theorem checked583 : pos583.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos584 : SearchPosition := ⟨6,11,[(3,10,1),(1,0,3)],[0, 2, 4, 5, 6, 7],351240192⟩

private theorem checked584 : pos584.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos585 : SearchPosition := ⟨6,11,[(3,10,1),(1,0,9)],[0, 2, 4, 5, 6, 7],353697792⟩

private theorem checked585 : pos585.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos586 : SearchPosition := ⟨6,11,[(3,10,1),(1,0,8)],[0, 2, 4, 5, 6, 7],353697792⟩

private theorem checked586 : pos586.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos587 : SearchPosition := ⟨6,11,[(3,10,1),(1,0,6)],[0, 2, 4, 5, 6, 7],352223232⟩

private theorem checked587 : pos587.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos588 : SearchPosition := ⟨6,11,[(3,10,1),(1,0,5)],[0, 2, 4, 5, 6, 7],352223232⟩

private theorem checked588 : pos588.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos589 : SearchPosition := ⟨7,11,[(3,10,1)],[0, 1, 2, 4, 5, 6, 7],177733632⟩

private def saved589 : Saved ledger ranks :=
  Saved.insert pos580 checked580 (Saved.insert pos581 checked581 (Saved.insert pos582 checked582 (Saved.insert pos583 checked583 (Saved.insert pos584 checked584 (Saved.insert pos585 checked585 (Saved.insert pos586 checked586 (Saved.insert pos587 checked587 (Saved.insert pos588 checked588 (Saved.empty ledger ranks)))))))))

private theorem checked589 : pos589.Tested ledger ranks :=
  saved589.completes pos589 (by kernel_check_true)

private def pos590 : SearchPosition := ⟨4,10,[(3,4,1),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],867827712⟩

private theorem checked590 : pos590.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos591 : SearchPosition := ⟨5,10,[(3,4,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],639762432⟩

private def saved591 : Saved ledger ranks :=
  Saved.insert pos590 checked590 (Saved.empty ledger ranks)

private theorem checked591 : pos591.Tested ledger ranks :=
  saved591.completes pos591 (by kernel_check_true)

private def pos592 : SearchPosition := ⟨6,10,[(3,4,1),(1,0,2)],[0, 2, 4, 5, 6, 7],402849792⟩

private def saved592 : Saved ledger ranks :=
  Saved.insert pos591 checked591 (Saved.empty ledger ranks)

private theorem checked592 : pos592.Tested ledger ranks :=
  saved592.completes pos592 (by kernel_check_true)

private def pos593 : SearchPosition := ⟨7,10,[(3,4,1)],[0, 1, 2, 4, 5, 6, 7],177733632⟩

private def saved593 : Saved ledger ranks :=
  Saved.insert pos592 checked592 (Saved.empty ledger ranks)

private theorem checked593 : pos593.Tested ledger ranks :=
  saved593.completes pos593 (by kernel_check_true)

private def pos594 : SearchPosition := ⟨4,10,[(3,3,1),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],864878592⟩

private theorem checked594 : pos594.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos595 : SearchPosition := ⟨5,10,[(3,3,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],639762432⟩

private def saved595 : Saved ledger ranks :=
  Saved.insert pos594 checked594 (Saved.empty ledger ranks)

private theorem checked595 : pos595.Tested ledger ranks :=
  saved595.completes pos595 (by kernel_check_true)

private def pos596 : SearchPosition := ⟨6,10,[(3,3,1),(1,0,2)],[0, 2, 4, 5, 6, 7],402849792⟩

private def saved596 : Saved ledger ranks :=
  Saved.insert pos595 checked595 (Saved.empty ledger ranks)

private theorem checked596 : pos596.Tested ledger ranks :=
  saved596.completes pos596 (by kernel_check_true)

private def pos597 : SearchPosition := ⟨7,10,[(3,3,1)],[0, 1, 2, 4, 5, 6, 7],177733632⟩

private def saved597 : Saved ledger ranks :=
  Saved.insert pos596 checked596 (Saved.empty ledger ranks)

private theorem checked597 : pos597.Tested ledger ranks :=
  saved597.completes pos597 (by kernel_check_true)

private def pos598 : SearchPosition := ⟨4,10,[(3,2,1),(1,0,2),(2,1,2),(5,0,4)],[0, 4, 6, 7],864878592⟩

private theorem checked598 : pos598.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos599 : SearchPosition := ⟨5,10,[(3,2,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],633864192⟩

private def saved599 : Saved ledger ranks :=
  Saved.insert pos598 checked598 (Saved.empty ledger ranks)

private theorem checked599 : pos599.Tested ledger ranks :=
  saved599.completes pos599 (by kernel_check_true)

private def pos600 : SearchPosition := ⟨6,10,[(3,2,1),(1,0,2)],[0, 2, 4, 5, 6, 7],396951552⟩

private def saved600 : Saved ledger ranks :=
  Saved.insert pos599 checked599 (Saved.empty ledger ranks)

private theorem checked600 : pos600.Tested ledger ranks :=
  saved600.completes pos600 (by kernel_check_true)

private def pos601 : SearchPosition := ⟨6,11,[(3,2,1),(1,0,10)],[0, 2, 4, 5, 6, 7],349765632⟩

private theorem checked601 : pos601.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos602 : SearchPosition := ⟨6,10,[(3,2,1),(1,0,4)],[0, 2, 4, 5, 6, 7],349765632⟩

private theorem checked602 : pos602.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos603 : SearchPosition := ⟨6,10,[(3,2,1),(1,0,3)],[0, 2, 4, 5, 6, 7],349765632⟩

private theorem checked603 : pos603.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos604 : SearchPosition := ⟨6,10,[(3,2,1),(1,0,9)],[0, 2, 4, 5, 6, 7],348782592⟩

private theorem checked604 : pos604.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos605 : SearchPosition := ⟨6,10,[(3,2,1),(1,0,8)],[0, 2, 4, 5, 6, 7],348782592⟩

private theorem checked605 : pos605.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos606 : SearchPosition := ⟨6,10,[(3,2,1),(1,0,6)],[0, 2, 4, 5, 6, 7],348782592⟩

private theorem checked606 : pos606.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos607 : SearchPosition := ⟨6,10,[(3,2,1),(1,0,5)],[0, 2, 4, 5, 6, 7],348782592⟩

private theorem checked607 : pos607.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos608 : SearchPosition := ⟨6,10,[(3,2,1),(1,0,7)],[0, 2, 4, 5, 6, 7],346816512⟩

private theorem checked608 : pos608.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos609 : SearchPosition := ⟨7,10,[(3,2,1)],[0, 1, 2, 4, 5, 6, 7],177733632⟩

private def saved609 : Saved ledger ranks :=
  Saved.insert pos600 checked600 (Saved.insert pos601 checked601 (Saved.insert pos602 checked602 (Saved.insert pos603 checked603 (Saved.insert pos604 checked604 (Saved.insert pos605 checked605 (Saved.insert pos606 checked606 (Saved.insert pos607 checked607 (Saved.insert pos608 checked608 (Saved.empty ledger ranks)))))))))

private theorem checked609 : pos609.Tested ledger ranks :=
  saved609.completes pos609 (by kernel_check_true)

private def pos610 : SearchPosition := ⟨4,10,[(3,9,1),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],866844672⟩

private theorem checked610 : pos610.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos611 : SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],637796352⟩

private def saved611 : Saved ledger ranks :=
  Saved.insert pos610 checked610 (Saved.empty ledger ranks)

private theorem checked611 : pos611.Tested ledger ranks :=
  saved611.completes pos611 (by kernel_check_true)

private def pos612 : SearchPosition := ⟨6,10,[(3,9,1),(1,0,2)],[0, 2, 4, 5, 6, 7],400883712⟩

private def saved612 : Saved ledger ranks :=
  Saved.insert pos611 checked611 (Saved.empty ledger ranks)

private theorem checked612 : pos612.Tested ledger ranks :=
  saved612.completes pos612 (by kernel_check_true)

private def pos613 : SearchPosition := ⟨6,11,[(3,9,1),(1,0,10)],[0, 2, 4, 5, 6, 7],352714752⟩

private theorem checked613 : pos613.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos614 : SearchPosition := ⟨7,10,[(3,9,1)],[0, 1, 2, 4, 5, 6, 7],173801472⟩

private def saved614 : Saved ledger ranks :=
  Saved.insert pos612 checked612 (Saved.insert pos613 checked613 (Saved.empty ledger ranks))

private theorem checked614 : pos614.Tested ledger ranks :=
  saved614.completes pos614 (by kernel_check_true)

private def pos615 : SearchPosition := ⟨4,10,[(3,8,1),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],866844672⟩

private theorem checked615 : pos615.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos616 : SearchPosition := ⟨5,10,[(3,8,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],637796352⟩

private def saved616 : Saved ledger ranks :=
  Saved.insert pos615 checked615 (Saved.empty ledger ranks)

private theorem checked616 : pos616.Tested ledger ranks :=
  saved616.completes pos616 (by kernel_check_true)

private def pos617 : SearchPosition := ⟨6,10,[(3,8,1),(1,0,2)],[0, 2, 4, 5, 6, 7],400883712⟩

private def saved617 : Saved ledger ranks :=
  Saved.insert pos616 checked616 (Saved.empty ledger ranks)

private theorem checked617 : pos617.Tested ledger ranks :=
  saved617.completes pos617 (by kernel_check_true)

private def pos618 : SearchPosition := ⟨6,11,[(3,8,1),(1,0,10)],[0, 2, 4, 5, 6, 7],352714752⟩

private theorem checked618 : pos618.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos619 : SearchPosition := ⟨7,10,[(3,8,1)],[0, 1, 2, 4, 5, 6, 7],173801472⟩

private def saved619 : Saved ledger ranks :=
  Saved.insert pos617 checked617 (Saved.insert pos618 checked618 (Saved.empty ledger ranks))

private theorem checked619 : pos619.Tested ledger ranks :=
  saved619.completes pos619 (by kernel_check_true)

private def pos620 : SearchPosition := ⟨4,10,[(3,7,1),(1,0,2),(2,1,2),(5,0,4)],[0, 4, 6, 7],864878592⟩

private theorem checked620 : pos620.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos621 : SearchPosition := ⟨5,10,[(3,7,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],633864192⟩

private def saved621 : Saved ledger ranks :=
  Saved.insert pos620 checked620 (Saved.empty ledger ranks)

private theorem checked621 : pos621.Tested ledger ranks :=
  saved621.completes pos621 (by kernel_check_true)

private def pos622 : SearchPosition := ⟨6,10,[(3,7,1),(1,0,2)],[0, 2, 4, 5, 6, 7],396951552⟩

private def saved622 : Saved ledger ranks :=
  Saved.insert pos621 checked621 (Saved.empty ledger ranks)

private theorem checked622 : pos622.Tested ledger ranks :=
  saved622.completes pos622 (by kernel_check_true)

private def pos623 : SearchPosition := ⟨7,10,[(3,7,1)],[0, 1, 2, 4, 5, 6, 7],165937152⟩

private def saved623 : Saved ledger ranks :=
  Saved.insert pos622 checked622 (Saved.empty ledger ranks)

private theorem checked623 : pos623.Tested ledger ranks :=
  saved623.completes pos623 (by kernel_check_true)

private def pos624 : SearchPosition := ⟨4,10,[(3,6,1),(1,0,2),(2,1,2),(5,0,4)],[0, 4, 6, 7],864878592⟩

private theorem checked624 : pos624.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos625 : SearchPosition := ⟨5,10,[(3,6,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],633864192⟩

private def saved625 : Saved ledger ranks :=
  Saved.insert pos624 checked624 (Saved.empty ledger ranks)

private theorem checked625 : pos625.Tested ledger ranks :=
  saved625.completes pos625 (by kernel_check_true)

private def pos626 : SearchPosition := ⟨6,10,[(3,6,1),(1,0,2)],[0, 2, 4, 5, 6, 7],396951552⟩

private def saved626 : Saved ledger ranks :=
  Saved.insert pos625 checked625 (Saved.empty ledger ranks)

private theorem checked626 : pos626.Tested ledger ranks :=
  saved626.completes pos626 (by kernel_check_true)

private def pos627 : SearchPosition := ⟨7,10,[(3,6,1)],[0, 1, 2, 4, 5, 6, 7],165937152⟩

private def saved627 : Saved ledger ranks :=
  Saved.insert pos626 checked626 (Saved.empty ledger ranks)

private theorem checked627 : pos627.Tested ledger ranks :=
  saved627.completes pos627 (by kernel_check_true)

private def pos628 : SearchPosition := ⟨4,10,[(3,5,1),(1,0,2),(2,1,2),(5,0,4)],[0, 4, 6, 7],864878592⟩

private theorem checked628 : pos628.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos629 : SearchPosition := ⟨5,10,[(3,5,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],633864192⟩

private def saved629 : Saved ledger ranks :=
  Saved.insert pos628 checked628 (Saved.empty ledger ranks)

private theorem checked629 : pos629.Tested ledger ranks :=
  saved629.completes pos629 (by kernel_check_true)

private def pos630 : SearchPosition := ⟨6,10,[(3,5,1),(1,0,2)],[0, 2, 4, 5, 6, 7],396951552⟩

private def saved630 : Saved ledger ranks :=
  Saved.insert pos629 checked629 (Saved.empty ledger ranks)

private theorem checked630 : pos630.Tested ledger ranks :=
  saved630.completes pos630 (by kernel_check_true)

private def pos631 : SearchPosition := ⟨7,10,[(3,5,1)],[0, 1, 2, 4, 5, 6, 7],165937152⟩

private def saved631 : Saved ledger ranks :=
  Saved.insert pos630 checked630 (Saved.empty ledger ranks)

private theorem checked631 : pos631.Tested ledger ranks :=
  saved631.completes pos631 (by kernel_check_true)

private def pos632 : SearchPosition := ⟨7,10,[(3,9,8)],[0, 1, 2, 4, 5, 6, 7],112852992⟩

private theorem checked632 : pos632.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos633 : SearchPosition := ⟨7,10,[(3,8,9)],[0, 1, 2, 4, 5, 6, 7],112852992⟩

private theorem checked633 : pos633.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos634 : SearchPosition := ⟨7,10,[(3,4,3)],[0, 1, 2, 4, 5, 6, 7],100073472⟩

private theorem checked634 : pos634.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos635 : SearchPosition := ⟨7,10,[(3,4,2)],[0, 1, 2, 4, 5, 6, 7],100073472⟩

private theorem checked635 : pos635.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos636 : SearchPosition := ⟨7,10,[(3,3,4)],[0, 1, 2, 4, 5, 6, 7],100073472⟩

private theorem checked636 : pos636.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos637 : SearchPosition := ⟨7,10,[(3,3,2)],[0, 1, 2, 4, 5, 6, 7],100073472⟩

private theorem checked637 : pos637.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos638 : SearchPosition := ⟨7,10,[(3,2,4)],[0, 1, 2, 4, 5, 6, 7],100073472⟩

private theorem checked638 : pos638.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos639 : SearchPosition := ⟨7,10,[(3,2,3)],[0, 1, 2, 4, 5, 6, 7],100073472⟩

private theorem checked639 : pos639.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos640 : SearchPosition := ⟨7,11,[(3,10,7)],[0, 1, 2, 4, 5, 6, 7],98598912⟩

private theorem checked640 : pos640.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos641 : SearchPosition := ⟨7,11,[(3,10,6)],[0, 1, 2, 4, 5, 6, 7],98598912⟩

private theorem checked641 : pos641.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos642 : SearchPosition := ⟨7,11,[(3,10,5)],[0, 1, 2, 4, 5, 6, 7],98598912⟩

private theorem checked642 : pos642.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos643 : SearchPosition := ⟨7,11,[(3,10,4)],[0, 1, 2, 4, 5, 6, 7],98598912⟩

private theorem checked643 : pos643.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos644 : SearchPosition := ⟨7,11,[(3,10,3)],[0, 1, 2, 4, 5, 6, 7],98598912⟩

private theorem checked644 : pos644.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos645 : SearchPosition := ⟨7,11,[(3,10,2)],[0, 1, 2, 4, 5, 6, 7],98598912⟩

private theorem checked645 : pos645.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos646 : SearchPosition := ⟨7,10,[(3,9,4)],[0, 1, 2, 4, 5, 6, 7],97124352⟩

private theorem checked646 : pos646.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos647 : SearchPosition := ⟨7,10,[(3,9,3)],[0, 1, 2, 4, 5, 6, 7],97124352⟩

private theorem checked647 : pos647.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos648 : SearchPosition := ⟨7,10,[(3,9,2)],[0, 1, 2, 4, 5, 6, 7],97124352⟩

private theorem checked648 : pos648.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos649 : SearchPosition := ⟨7,10,[(3,8,4)],[0, 1, 2, 4, 5, 6, 7],97124352⟩

private theorem checked649 : pos649.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos650 : SearchPosition := ⟨7,10,[(3,8,3)],[0, 1, 2, 4, 5, 6, 7],97124352⟩

private theorem checked650 : pos650.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos651 : SearchPosition := ⟨7,10,[(3,8,2)],[0, 1, 2, 4, 5, 6, 7],97124352⟩

private theorem checked651 : pos651.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos652 : SearchPosition := ⟨7,11,[(3,10,9)],[0, 1, 2, 4, 5, 6, 7],96632832⟩

private theorem checked652 : pos652.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos653 : SearchPosition := ⟨7,11,[(3,10,8)],[0, 1, 2, 4, 5, 6, 7],96632832⟩

private theorem checked653 : pos653.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos654 : SearchPosition := ⟨7,12,[(3,10,11)],[0, 1, 2, 4, 5, 6, 7],95649792⟩

private theorem checked654 : pos654.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos655 : SearchPosition := ⟨7,11,[(3,9,10)],[0, 1, 2, 4, 5, 6, 7],94666752⟩

private theorem checked655 : pos655.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos656 : SearchPosition := ⟨7,11,[(3,8,10)],[0, 1, 2, 4, 5, 6, 7],94666752⟩

private theorem checked656 : pos656.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos657 : SearchPosition := ⟨7,10,[(3,9,7)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked657 : pos657.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos658 : SearchPosition := ⟨7,10,[(3,9,6)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked658 : pos658.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos659 : SearchPosition := ⟨7,10,[(3,9,5)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked659 : pos659.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos660 : SearchPosition := ⟨7,10,[(3,8,7)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked660 : pos660.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos661 : SearchPosition := ⟨7,10,[(3,8,6)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked661 : pos661.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos662 : SearchPosition := ⟨7,10,[(3,8,5)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked662 : pos662.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos663 : SearchPosition := ⟨7,10,[(3,7,4)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked663 : pos663.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos664 : SearchPosition := ⟨7,10,[(3,7,3)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked664 : pos664.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos665 : SearchPosition := ⟨7,10,[(3,7,2)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked665 : pos665.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos666 : SearchPosition := ⟨7,10,[(3,6,4)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked666 : pos666.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos667 : SearchPosition := ⟨7,10,[(3,6,3)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked667 : pos667.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos668 : SearchPosition := ⟨7,10,[(3,6,2)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked668 : pos668.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos669 : SearchPosition := ⟨7,10,[(3,5,4)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked669 : pos669.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos670 : SearchPosition := ⟨7,10,[(3,5,3)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked670 : pos670.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos671 : SearchPosition := ⟨7,10,[(3,5,2)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked671 : pos671.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos672 : SearchPosition := ⟨7,10,[(3,4,7)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked672 : pos672.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos673 : SearchPosition := ⟨7,10,[(3,4,6)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked673 : pos673.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos674 : SearchPosition := ⟨7,10,[(3,4,5)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked674 : pos674.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos675 : SearchPosition := ⟨7,10,[(3,3,7)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked675 : pos675.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos676 : SearchPosition := ⟨7,10,[(3,3,6)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked676 : pos676.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos677 : SearchPosition := ⟨7,10,[(3,3,5)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked677 : pos677.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos678 : SearchPosition := ⟨7,10,[(3,2,7)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked678 : pos678.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos679 : SearchPosition := ⟨7,10,[(3,2,6)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked679 : pos679.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos680 : SearchPosition := ⟨7,10,[(3,2,5)],[0, 1, 2, 4, 5, 6, 7],94175232⟩

private theorem checked680 : pos680.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos681 : SearchPosition := ⟨7,10,[(3,4,9)],[0, 1, 2, 4, 5, 6, 7],93192192⟩

private theorem checked681 : pos681.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos682 : SearchPosition := ⟨7,10,[(3,4,8)],[0, 1, 2, 4, 5, 6, 7],93192192⟩

private theorem checked682 : pos682.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos683 : SearchPosition := ⟨7,10,[(3,3,9)],[0, 1, 2, 4, 5, 6, 7],93192192⟩

private theorem checked683 : pos683.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos684 : SearchPosition := ⟨7,10,[(3,3,8)],[0, 1, 2, 4, 5, 6, 7],93192192⟩

private theorem checked684 : pos684.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos685 : SearchPosition := ⟨7,10,[(3,2,9)],[0, 1, 2, 4, 5, 6, 7],93192192⟩

private theorem checked685 : pos685.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos686 : SearchPosition := ⟨7,10,[(3,2,8)],[0, 1, 2, 4, 5, 6, 7],93192192⟩

private theorem checked686 : pos686.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos687 : SearchPosition := ⟨7,11,[(3,7,10)],[0, 1, 2, 4, 5, 6, 7],92700672⟩

private theorem checked687 : pos687.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos688 : SearchPosition := ⟨7,11,[(3,6,10)],[0, 1, 2, 4, 5, 6, 7],92700672⟩

private theorem checked688 : pos688.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos689 : SearchPosition := ⟨7,11,[(3,5,10)],[0, 1, 2, 4, 5, 6, 7],92700672⟩

private theorem checked689 : pos689.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos690 : SearchPosition := ⟨7,11,[(3,4,10)],[0, 1, 2, 4, 5, 6, 7],92700672⟩

private theorem checked690 : pos690.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos691 : SearchPosition := ⟨7,11,[(3,3,10)],[0, 1, 2, 4, 5, 6, 7],92700672⟩

private theorem checked691 : pos691.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos692 : SearchPosition := ⟨7,11,[(3,2,10)],[0, 1, 2, 4, 5, 6, 7],92700672⟩

private theorem checked692 : pos692.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos693 : SearchPosition := ⟨7,10,[(3,7,9)],[0, 1, 2, 4, 5, 6, 7],90243072⟩

private theorem checked693 : pos693.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos694 : SearchPosition := ⟨7,10,[(3,7,8)],[0, 1, 2, 4, 5, 6, 7],90243072⟩

private theorem checked694 : pos694.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos695 : SearchPosition := ⟨7,10,[(3,6,9)],[0, 1, 2, 4, 5, 6, 7],90243072⟩

private theorem checked695 : pos695.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos696 : SearchPosition := ⟨7,10,[(3,6,8)],[0, 1, 2, 4, 5, 6, 7],90243072⟩

private theorem checked696 : pos696.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos697 : SearchPosition := ⟨7,10,[(3,5,9)],[0, 1, 2, 4, 5, 6, 7],90243072⟩

private theorem checked697 : pos697.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos698 : SearchPosition := ⟨7,10,[(3,5,8)],[0, 1, 2, 4, 5, 6, 7],90243072⟩

private theorem checked698 : pos698.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos699 : SearchPosition := ⟨7,10,[(3,7,6)],[0, 1, 2, 4, 5, 6, 7],85327872⟩

private theorem checked699 : pos699.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos700 : SearchPosition := ⟨7,10,[(3,7,5)],[0, 1, 2, 4, 5, 6, 7],85327872⟩

private theorem checked700 : pos700.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos701 : SearchPosition := ⟨7,10,[(3,6,7)],[0, 1, 2, 4, 5, 6, 7],85327872⟩

private theorem checked701 : pos701.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos702 : SearchPosition := ⟨7,10,[(3,6,5)],[0, 1, 2, 4, 5, 6, 7],85327872⟩

private theorem checked702 : pos702.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos703 : SearchPosition := ⟨7,10,[(3,5,7)],[0, 1, 2, 4, 5, 6, 7],85327872⟩

private theorem checked703 : pos703.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos704 : SearchPosition := ⟨7,10,[(3,5,6)],[0, 1, 2, 4, 5, 6, 7],85327872⟩

private theorem checked704 : pos704.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved705 : Saved ledger ranks :=
  Saved.insert pos392 checked392 (Saved.insert pos427 checked427 (Saved.insert pos445 checked445 (Saved.insert pos459 checked459 (Saved.insert pos488 checked488 (Saved.insert pos507 checked507 (Saved.insert pos526 checked526 (Saved.insert pos543 checked543 (Saved.insert pos560 checked560 (Saved.insert pos577 checked577 (Saved.insert pos589 checked589 (Saved.insert pos593 checked593 (Saved.insert pos597 checked597 (Saved.insert pos609 checked609 (Saved.insert pos614 checked614 (Saved.insert pos619 checked619 (Saved.insert pos623 checked623 (Saved.insert pos627 checked627 (Saved.insert pos631 checked631 (Saved.insert pos632 checked632 (Saved.insert pos633 checked633 (Saved.insert pos634 checked634 (Saved.insert pos635 checked635 (Saved.insert pos636 checked636 (Saved.insert pos637 checked637 (Saved.insert pos638 checked638 (Saved.insert pos639 checked639 (Saved.insert pos640 checked640 (Saved.insert pos641 checked641 (Saved.insert pos642 checked642 (Saved.insert pos643 checked643 (Saved.insert pos644 checked644 (Saved.insert pos645 checked645 (Saved.insert pos646 checked646 (Saved.insert pos647 checked647 (Saved.insert pos648 checked648 (Saved.insert pos649 checked649 (Saved.insert pos650 checked650 (Saved.insert pos651 checked651 (Saved.insert pos652 checked652 (Saved.insert pos653 checked653 (Saved.insert pos654 checked654 (Saved.insert pos655 checked655 (Saved.insert pos656 checked656 (Saved.insert pos657 checked657 (Saved.insert pos658 checked658 (Saved.insert pos659 checked659 (Saved.insert pos660 checked660 (Saved.insert pos661 checked661 (Saved.insert pos662 checked662 (Saved.insert pos663 checked663 (Saved.insert pos664 checked664 (Saved.insert pos665 checked665 (Saved.insert pos666 checked666 (Saved.insert pos667 checked667 (Saved.insert pos668 checked668 (Saved.insert pos669 checked669 (Saved.insert pos670 checked670 (Saved.insert pos671 checked671 (Saved.insert pos672 checked672 (Saved.insert pos673 checked673 (Saved.insert pos674 checked674 (Saved.insert pos675 checked675 (Saved.insert pos676 checked676 (Saved.insert pos677 checked677 (Saved.insert pos678 checked678 (Saved.insert pos679 checked679 (Saved.insert pos680 checked680 (Saved.insert pos681 checked681 (Saved.insert pos682 checked682 (Saved.insert pos683 checked683 (Saved.insert pos684 checked684 (Saved.insert pos685 checked685 (Saved.insert pos686 checked686 (Saved.insert pos687 checked687 (Saved.insert pos688 checked688 (Saved.insert pos689 checked689 (Saved.insert pos690 checked690 (Saved.insert pos691 checked691 (Saved.insert pos692 checked692 (Saved.insert pos693 checked693 (Saved.insert pos694 checked694 (Saved.insert pos695 checked695 (Saved.insert pos696 checked696 (Saved.insert pos697 checked697 (Saved.insert pos698 checked698 (Saved.insert pos699 checked699 (Saved.insert pos700 checked700 (Saved.insert pos701 checked701 (Saved.insert pos702 checked702 (Saved.insert pos703 checked703 (Saved.insert pos704 checked704 (Saved.empty ledger ranks))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved705.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row0001
