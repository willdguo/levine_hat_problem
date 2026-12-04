import Levine.ResidualTransfers.Data0032

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 32. -/
namespace Levine.BookPair.ResidualTransfers.Row0032

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0],1585815552⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,10)],[0],1546739712⟩

private theorem checked1 : pos1.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos2 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,9)],[0],1545019392⟩

private theorem checked2 : pos2.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos3 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,8)],[0],1543790592⟩

private theorem checked3 : pos3.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos4 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,7)],[0],1544650752⟩

private theorem checked4 : pos4.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos5 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,5)],[0],1544650752⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0, 7],1398915072⟩

private def saved6 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.insert pos1 checked1 (Saved.insert pos2 checked2 (Saved.insert pos3 checked3 (Saved.insert pos4 checked4 (Saved.insert pos5 checked5 (Saved.empty ledger ranks))))))

private theorem checked6 : pos6.Tested ledger ranks :=
  saved6.completes pos6 (by kernel_check_true)

private def pos7 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,10),(7,0,3)],[0],1546739712⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,9),(7,0,3)],[0],1545019392⟩

private theorem checked8 : pos8.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos9 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,8),(7,0,3)],[0],1543790592⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,7),(7,0,3)],[0],1544650752⟩

private theorem checked10 : pos10.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos11 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,6),(7,0,3)],[0],1544650752⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,5)],[0, 7],1328259072⟩

private theorem checked12 : pos12.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos13 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0, 6, 7],1181724672⟩

private def saved13 : Saved ledger ranks :=
  Saved.insert pos6 checked6 (Saved.insert pos7 checked7 (Saved.insert pos8 checked8 (Saved.insert pos9 checked9 (Saved.insert pos10 checked10 (Saved.insert pos11 checked11 (Saved.insert pos12 checked12 (Saved.empty ledger ranks)))))))

private theorem checked13 : pos13.Tested ledger ranks :=
  saved13.completes pos13 (by kernel_check_true)

private def pos14 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10),(6,1,4),(7,0,3)],[0],1546739712⟩

private theorem checked14 : pos14.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos15 : SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,10)],[0, 6, 7],1141051392⟩

private def saved15 : Saved ledger ranks :=
  Saved.insert pos14 checked14 (Saved.empty ledger ranks)

private theorem checked15 : pos15.Tested ledger ranks :=
  saved15.completes pos15 (by kernel_check_true)

private def pos16 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3)],[0, 6, 7],1129684992⟩

private theorem checked16 : pos16.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos17 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9),(6,1,4),(7,0,3)],[0],1545019392⟩

private theorem checked17 : pos17.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos18 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0, 6, 7],1138470912⟩

private def saved18 : Saved ledger ranks :=
  Saved.insert pos17 checked17 (Saved.empty ledger ranks)

private theorem checked18 : pos18.Tested ledger ranks :=
  saved18.completes pos18 (by kernel_check_true)

private def pos19 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8),(6,1,4),(7,0,3)],[0],1543790592⟩

private theorem checked19 : pos19.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos20 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0, 6, 7],1137979392⟩

private def saved20 : Saved ledger ranks :=
  Saved.insert pos19 checked19 (Saved.empty ledger ranks)

private theorem checked20 : pos20.Tested ledger ranks :=
  saved20.completes pos20 (by kernel_check_true)

private def pos21 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7),(6,1,4),(7,0,3)],[0],1544650752⟩

private theorem checked21 : pos21.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos22 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0, 6, 7],1137549312⟩

private def saved22 : Saved ledger ranks :=
  Saved.insert pos21 checked21 (Saved.empty ledger ranks)

private theorem checked22 : pos22.Tested ledger ranks :=
  saved22.completes pos22 (by kernel_check_true)

private def pos23 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6),(6,1,4),(7,0,3)],[0],1544650752⟩

private theorem checked23 : pos23.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos24 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6)],[0, 6, 7],1137979392⟩

private def saved24 : Saved ledger ranks :=
  Saved.insert pos23 checked23 (Saved.empty ledger ranks)

private theorem checked24 : pos24.Tested ledger ranks :=
  saved24.completes pos24 (by kernel_check_true)

private def pos25 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5),(6,1,4)],[0, 7],1328259072⟩

private theorem checked25 : pos25.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos26 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)],[0, 6, 7],1131528192⟩

private def saved26 : Saved ledger ranks :=
  Saved.insert pos25 checked25 (Saved.empty ledger ranks)

private theorem checked26 : pos26.Tested ledger ranks :=
  saved26.completes pos26 (by kernel_check_true)

private def pos27 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0, 5, 6, 7],983212032⟩

private def saved27 : Saved ledger ranks :=
  Saved.insert pos13 checked13 (Saved.insert pos15 checked15 (Saved.insert pos16 checked16 (Saved.insert pos18 checked18 (Saved.insert pos20 checked20 (Saved.insert pos22 checked22 (Saved.insert pos24 checked24 (Saved.insert pos26 checked26 (Saved.empty ledger ranks))))))))

private theorem checked27 : pos27.Tested ledger ranks :=
  saved27.completes pos27 (by kernel_check_true)

private def pos28 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4),(7,0,3)],[0],1546739712⟩

private theorem checked28 : pos28.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos29 : SearchPosition := ⟨2,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4),(6,1,4)],[0, 7],1368317952⟩

private def saved29 : Saved ledger ranks :=
  Saved.insert pos28 checked28 (Saved.empty ledger ranks)

private theorem checked29 : pos29.Tested ledger ranks :=
  saved29.completes pos29 (by kernel_check_true)

private def pos30 : SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10),(5,0,4)],[0, 6, 7],1141051392⟩

private def saved30 : Saved ledger ranks :=
  Saved.insert pos29 checked29 (Saved.empty ledger ranks)

private theorem checked30 : pos30.Tested ledger ranks :=
  saved30.completes pos30 (by kernel_check_true)

private def pos31 : SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,1,10)],[0, 5, 6, 7],927301632⟩

private def saved31 : Saved ledger ranks :=
  Saved.insert pos30 checked30 (Saved.empty ledger ranks)

private theorem checked31 : pos31.Tested ledger ranks :=
  saved31.completes pos31 (by kernel_check_true)

private def pos32 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4),(5,0,4),(6,1,4)],[0, 7],1349025792⟩

private theorem checked32 : pos32.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos33 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0, 5, 6, 7],918331392⟩

private def saved33 : Saved ledger ranks :=
  Saved.insert pos32 checked32 (Saved.empty ledger ranks)

private theorem checked33 : pos33.Tested ledger ranks :=
  saved33.completes pos33 (by kernel_check_true)

private def pos34 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2),(5,0,4),(6,1,4)],[0, 7],1349025792⟩

private theorem checked34 : pos34.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos35 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0, 5, 6, 7],921034752⟩

private def saved35 : Saved ledger ranks :=
  Saved.insert pos34 checked34 (Saved.empty ledger ranks)

private theorem checked35 : pos35.Tested ledger ranks :=
  saved35.completes pos35 (by kernel_check_true)

private def pos36 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0),(5,0,4)],[0, 6, 7],1134108672⟩

private theorem checked36 : pos36.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos37 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,0)],[0, 5, 6, 7],917962752⟩

private def saved37 : Saved ledger ranks :=
  Saved.insert pos36 checked36 (Saved.empty ledger ranks)

private theorem checked37 : pos37.Tested ledger ranks :=
  saved37.completes pos37 (by kernel_check_true)

private def pos38 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(6,1,4),(7,0,3)],[0],1545019392⟩

private theorem checked38 : pos38.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos39 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(6,1,4)],[0, 7],1364017152⟩

private def saved39 : Saved ledger ranks :=
  Saved.insert pos38 checked38 (Saved.empty ledger ranks)

private theorem checked39 : pos39.Tested ledger ranks :=
  saved39.completes pos39 (by kernel_check_true)

private def pos40 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0, 5, 6, 7],921403392⟩

private def saved40 : Saved ledger ranks :=
  Saved.insert pos39 checked39 (Saved.empty ledger ranks)

private theorem checked40 : pos40.Tested ledger ranks :=
  saved40.completes pos40 (by kernel_check_true)

private def pos41 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(6,1,4),(7,0,3)],[0],1543790592⟩

private theorem checked41 : pos41.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos42 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(5,0,4),(6,1,4)],[0, 7],1366683648⟩

private def saved42 : Saved ledger ranks :=
  Saved.insert pos41 checked41 (Saved.empty ledger ranks)

private theorem checked42 : pos42.Tested ledger ranks :=
  saved42.completes pos42 (by kernel_check_true)

private def pos43 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0, 5, 6, 7],925827072⟩

private def saved43 : Saved ledger ranks :=
  Saved.insert pos42 checked42 (Saved.empty ledger ranks)

private theorem checked43 : pos43.Tested ledger ranks :=
  saved43.completes pos43 (by kernel_check_true)

private def pos44 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(6,1,4),(7,0,3)],[0],1544650752⟩

private theorem checked44 : pos44.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos45 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4),(6,1,4)],[0, 7],1365245952⟩

private def saved45 : Saved ledger ranks :=
  Saved.insert pos44 checked44 (Saved.empty ledger ranks)

private theorem checked45 : pos45.Tested ledger ranks :=
  saved45.completes pos45 (by kernel_check_true)

private def pos46 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0, 5, 6, 7],922509312⟩

private def saved46 : Saved ledger ranks :=
  Saved.insert pos45 checked45 (Saved.empty ledger ranks)

private theorem checked46 : pos46.Tested ledger ranks :=
  saved46.completes pos46 (by kernel_check_true)

private def pos47 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(6,1,4),(7,0,3)],[0],1544650752⟩

private theorem checked47 : pos47.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos48 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(5,0,4),(6,1,4)],[0, 7],1365245952⟩

private def saved48 : Saved ledger ranks :=
  Saved.insert pos47 checked47 (Saved.empty ledger ranks)

private theorem checked48 : pos48.Tested ledger ranks :=
  saved48.completes pos48 (by kernel_check_true)

private def pos49 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0, 5, 6, 7],924106752⟩

private def saved49 : Saved ledger ranks :=
  Saved.insert pos48 checked48 (Saved.empty ledger ranks)

private theorem checked49 : pos49.Tested ledger ranks :=
  saved49.completes pos49 (by kernel_check_true)

private def pos50 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4),(6,1,4)],[0, 7],1359495168⟩

private theorem checked50 : pos50.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos51 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0, 5, 6, 7],917102592⟩

private def saved51 : Saved ledger ranks :=
  Saved.insert pos50 checked50 (Saved.empty ledger ranks)

private theorem checked51 : pos51.Tested ledger ranks :=
  saved51.completes pos51 (by kernel_check_true)

private def pos52 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],752566272⟩

private def saved52 : Saved ledger ranks :=
  Saved.insert pos27 checked27 (Saved.insert pos31 checked31 (Saved.insert pos33 checked33 (Saved.insert pos35 checked35 (Saved.insert pos37 checked37 (Saved.insert pos40 checked40 (Saved.insert pos43 checked43 (Saved.insert pos46 checked46 (Saved.insert pos49 checked49 (Saved.insert pos51 checked51 (Saved.empty ledger ranks))))))))))

private theorem checked52 : pos52.Tested ledger ranks :=
  saved52.completes pos52 (by kernel_check_true)

private def pos53 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0],1546739712⟩

private theorem checked53 : pos53.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos54 : SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3)],[0, 5, 6, 7],907855872⟩

private def saved54 : Saved ledger ranks :=
  Saved.insert pos53 checked53 (Saved.empty ledger ranks)

private theorem checked54 : pos54.Tested ledger ranks :=
  saved54.completes pos54 (by kernel_check_true)

private def pos55 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,10)],[0, 4, 5, 6, 7],686948352⟩

private def saved55 : Saved ledger ranks :=
  Saved.insert pos54 checked54 (Saved.empty ledger ranks)

private theorem checked55 : pos55.Tested ledger ranks :=
  saved55.completes pos55 (by kernel_check_true)

private def pos56 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,4)],[0, 4, 5, 6, 7],687501312⟩

private theorem checked56 : pos56.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos57 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,3)],[0, 4, 5, 6, 7],687501312⟩

private theorem checked57 : pos57.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos58 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,0)],[0, 4, 5, 6, 7],659423232⟩

private theorem checked58 : pos58.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos59 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3),(6,1,4),(5,0,4),(7,0,3)],[0],1545019392⟩

private theorem checked59 : pos59.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos60 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3)],[0, 5, 6, 7],905981952⟩

private def saved60 : Saved ledger ranks :=
  Saved.insert pos59 checked59 (Saved.empty ledger ranks)

private theorem checked60 : pos60.Tested ledger ranks :=
  saved60.completes pos60 (by kernel_check_true)

private def pos61 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,9)],[0, 4, 5, 6, 7],688054272⟩

private def saved61 : Saved ledger ranks :=
  Saved.insert pos60 checked60 (Saved.empty ledger ranks)

private theorem checked61 : pos61.Tested ledger ranks :=
  saved61.completes pos61 (by kernel_check_true)

private def pos62 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,8),(5,0,4),(7,0,3),(4,1,3),(6,1,4)],[0],1543790592⟩

private theorem checked62 : pos62.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos63 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,8)],[0, 4, 5, 6, 7],678715392⟩

private def saved63 : Saved ledger ranks :=
  Saved.insert pos62 checked62 (Saved.empty ledger ranks)

private theorem checked63 : pos63.Tested ledger ranks :=
  saved63.completes pos63 (by kernel_check_true)

private def pos64 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,6),(5,0,4),(4,1,3),(6,1,4),(7,0,3)],[0],1544650752⟩

private theorem checked64 : pos64.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos65 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(5,0,4)],[0, 4, 6, 7],903340032⟩

private def saved65 : Saved ledger ranks :=
  Saved.insert pos64 checked64 (Saved.empty ledger ranks)

private theorem checked65 : pos65.Tested ledger ranks :=
  saved65.completes pos65 (by kernel_check_true)

private def pos66 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,6)],[0, 4, 5, 6, 7],683200512⟩

private def saved66 : Saved ledger ranks :=
  Saved.insert pos65 checked65 (Saved.empty ledger ranks)

private theorem checked66 : pos66.Tested ledger ranks :=
  saved66.completes pos66 (by kernel_check_true)

private def pos67 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,5),(5,0,4),(4,1,3),(6,1,4),(7,0,3)],[0],1544650752⟩

private theorem checked67 : pos67.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos68 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,5),(5,0,4)],[0, 4, 6, 7],902909952⟩

private def saved68 : Saved ledger ranks :=
  Saved.insert pos67 checked67 (Saved.empty ledger ranks)

private theorem checked68 : pos68.Tested ledger ranks :=
  saved68.completes pos68 (by kernel_check_true)

private def pos69 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,5)],[0, 4, 5, 6, 7],683200512⟩

private def saved69 : Saved ledger ranks :=
  Saved.insert pos68 checked68 (Saved.empty ledger ranks)

private theorem checked69 : pos69.Tested ledger ranks :=
  saved69.completes pos69 (by kernel_check_true)

private def pos70 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,7),(5,0,4),(4,1,3),(6,1,4)],[0, 7],1328259072⟩

private theorem checked70 : pos70.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos71 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,7)],[0, 4, 5, 6, 7],676134912⟩

private def saved71 : Saved ledger ranks :=
  Saved.insert pos70 checked70 (Saved.empty ledger ranks)

private theorem checked71 : pos71.Tested ledger ranks :=
  saved71.completes pos71 (by kernel_check_true)

private def pos72 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,2)],[0, 4, 5, 6, 7],645844992⟩

private theorem checked72 : pos72.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos73 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,2)],[0, 4, 5, 6, 7],642220032⟩

private theorem checked73 : pos73.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos74 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,4,2)],[0, 4, 5, 6, 7],639823872⟩

private theorem checked74 : pos74.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos75 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,3,2)],[0, 4, 5, 6, 7],639823872⟩

private theorem checked75 : pos75.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos76 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,2)],[0, 4, 5, 6, 7],640253952⟩

private theorem checked76 : pos76.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos77 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,6,2)],[0, 4, 5, 6, 7],637612032⟩

private theorem checked77 : pos77.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos78 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,5,2)],[0, 4, 5, 6, 7],637612032⟩

private theorem checked78 : pos78.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos79 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,7,2)],[0, 4, 5, 6, 7],635584512⟩

private theorem checked79 : pos79.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos80 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,2)],[0, 4, 5, 6, 7],630300672⟩

private theorem checked80 : pos80.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos81 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0, 2, 4, 5, 6, 7],514547712⟩

private def saved81 : Saved ledger ranks :=
  Saved.insert pos52 checked52 (Saved.insert pos55 checked55 (Saved.insert pos56 checked56 (Saved.insert pos57 checked57 (Saved.insert pos58 checked58 (Saved.insert pos61 checked61 (Saved.insert pos63 checked63 (Saved.insert pos66 checked66 (Saved.insert pos69 checked69 (Saved.insert pos71 checked71 (Saved.insert pos72 checked72 (Saved.insert pos73 checked73 (Saved.insert pos74 checked74 (Saved.insert pos75 checked75 (Saved.insert pos76 checked76 (Saved.insert pos77 checked77 (Saved.insert pos78 checked78 (Saved.insert pos79 checked79 (Saved.insert pos80 checked80 (Saved.empty ledger ranks)))))))))))))))))))

private theorem checked81 : pos81.Tested ledger ranks :=
  saved81.completes pos81 (by kernel_check_true)

private def pos82 : SearchPosition := ⟨1,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0],1546739712⟩

private theorem checked82 : pos82.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos83 : SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3)],[0, 5, 6, 7],907855872⟩

private def saved83 : Saved ledger ranks :=
  Saved.insert pos82 checked82 (Saved.empty ledger ranks)

private theorem checked83 : pos83.Tested ledger ranks :=
  saved83.completes pos83 (by kernel_check_true)

private def pos84 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,2)],[0, 4, 5, 6, 7],686948352⟩

private def saved84 : Saved ledger ranks :=
  Saved.insert pos83 checked83 (Saved.empty ledger ranks)

private theorem checked84 : pos84.Tested ledger ranks :=
  saved84.completes pos84 (by kernel_check_true)

private def pos85 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,10)],[0, 4, 5, 6, 7],662427648⟩

private theorem checked85 : pos85.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos86 : SearchPosition := ⟨5,12,[(3,0,1),(1,0,10),(2,1,11)],[0, 4, 5, 6, 7],641974272⟩

private theorem checked86 : pos86.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos87 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,3)],[0, 4, 5, 6, 7],644186112⟩

private theorem checked87 : pos87.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos88 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,9)],[0, 4, 5, 6, 7],644001792⟩

private theorem checked88 : pos88.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos89 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,8)],[0, 4, 5, 6, 7],633372672⟩

private theorem checked89 : pos89.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos90 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,6)],[0, 4, 5, 6, 7],638103552⟩

private theorem checked90 : pos90.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos91 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,5)],[0, 4, 5, 6, 7],638103552⟩

private theorem checked91 : pos91.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos92 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0, 2, 4, 5, 6, 7],464166912⟩

private def saved92 : Saved ledger ranks :=
  Saved.insert pos84 checked84 (Saved.insert pos85 checked85 (Saved.insert pos86 checked86 (Saved.insert pos87 checked87 (Saved.insert pos88 checked88 (Saved.insert pos89 checked89 (Saved.insert pos90 checked90 (Saved.insert pos91 checked91 (Saved.empty ledger ranks))))))))

private theorem checked92 : pos92.Tested ledger ranks :=
  saved92.completes pos92 (by kernel_check_true)

private def pos93 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,2)],[0, 4, 5, 6, 7],687501312⟩

private theorem checked93 : pos93.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos94 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,4)],[0, 2, 4, 5, 6, 7],464105472⟩

private def saved94 : Saved ledger ranks :=
  Saved.insert pos93 checked93 (Saved.empty ledger ranks)

private theorem checked94 : pos94.Tested ledger ranks :=
  saved94.completes pos94 (by kernel_check_true)

private def pos95 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,3)],[0, 5, 6, 7],906657792⟩

private theorem checked95 : pos95.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos96 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,2)],[0, 4, 5, 6, 7],687501312⟩

private def saved96 : Saved ledger ranks :=
  Saved.insert pos95 checked95 (Saved.empty ledger ranks)

private theorem checked96 : pos96.Tested ledger ranks :=
  saved96.completes pos96 (by kernel_check_true)

private def pos97 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,3),(2,1,10)],[0, 4, 5, 6, 7],644186112⟩

private theorem checked97 : pos97.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos98 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,3)],[0, 4, 5, 6, 7],664793088⟩

private theorem checked98 : pos98.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos99 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,9)],[0, 4, 5, 6, 7],645070848⟩

private theorem checked99 : pos99.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos100 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,6)],[0, 4, 5, 6, 7],640253952⟩

private theorem checked100 : pos100.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos101 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0, 2, 4, 5, 6, 7],464105472⟩

private def saved101 : Saved ledger ranks :=
  Saved.insert pos96 checked96 (Saved.insert pos97 checked97 (Saved.insert pos98 checked98 (Saved.insert pos99 checked99 (Saved.insert pos100 checked100 (Saved.empty ledger ranks)))))

private theorem checked101 : pos101.Tested ledger ranks :=
  saved101.completes pos101 (by kernel_check_true)

private def pos102 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(2,1,2)],[0, 4, 5, 6, 7],659423232⟩

private theorem checked102 : pos102.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos103 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0, 2, 4, 5, 6, 7],451878912⟩

private def saved103 : Saved ledger ranks :=
  Saved.insert pos102 checked102 (Saved.empty ledger ranks)

private theorem checked103 : pos103.Tested ledger ranks :=
  saved103.completes pos103 (by kernel_check_true)

private def pos104 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,9),(2,1,2),(5,0,4),(4,1,3),(6,1,4),(7,0,3)],[0],1545019392⟩

private theorem checked104 : pos104.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos105 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(2,1,2),(5,0,4)],[0, 4, 6, 7],902971392⟩

private def saved105 : Saved ledger ranks :=
  Saved.insert pos104 checked104 (Saved.empty ledger ranks)

private theorem checked105 : pos105.Tested ledger ranks :=
  saved105.completes pos105 (by kernel_check_true)

private def pos106 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,2)],[0, 4, 5, 6, 7],682033152⟩

private def saved106 : Saved ledger ranks :=
  Saved.insert pos105 checked105 (Saved.empty ledger ranks)

private theorem checked106 : pos106.Tested ledger ranks :=
  saved106.completes pos106 (by kernel_check_true)

private def pos107 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(2,1,10)],[0, 4, 5, 6, 7],637980672⟩

private theorem checked107 : pos107.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos108 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(2,1,9)],[0, 4, 5, 6, 7],658894848⟩

private theorem checked108 : pos108.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos109 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0, 2, 4, 5, 6, 7],460726272⟩

private def saved109 : Saved ledger ranks :=
  Saved.insert pos106 checked106 (Saved.insert pos107 checked107 (Saved.insert pos108 checked108 (Saved.empty ledger ranks)))

private theorem checked109 : pos109.Tested ledger ranks :=
  saved109.completes pos109 (by kernel_check_true)

private def pos110 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,3),(6,1,4),(5,0,4),(7,0,3)],[0],1543790592⟩

private theorem checked110 : pos110.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos111 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,3)],[0, 5, 6, 7],905367552⟩

private def saved111 : Saved ledger ranks :=
  Saved.insert pos110 checked110 (Saved.empty ledger ranks)

private theorem checked111 : pos111.Tested ledger ranks :=
  saved111.completes pos111 (by kernel_check_true)

private def pos112 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,2)],[0, 4, 5, 6, 7],684736512⟩

private def saved112 : Saved ledger ranks :=
  Saved.insert pos111 checked111 (Saved.empty ledger ranks)

private theorem checked112 : pos112.Tested ledger ranks :=
  saved112.completes pos112 (by kernel_check_true)

private def pos113 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,8),(2,1,10)],[0, 4, 5, 6, 7],639393792⟩

private theorem checked113 : pos113.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos114 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,3)],[0, 4, 5, 6, 7],642158592⟩

private theorem checked114 : pos114.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos115 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,9)],[0, 4, 5, 6, 7],646520832⟩

private theorem checked115 : pos115.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos116 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,8)],[0, 4, 5, 6, 7],651436032⟩

private theorem checked116 : pos116.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos117 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0, 2, 4, 5, 6, 7],460480512⟩

private def saved117 : Saved ledger ranks :=
  Saved.insert pos112 checked112 (Saved.insert pos113 checked113 (Saved.insert pos114 checked114 (Saved.insert pos115 checked115 (Saved.insert pos116 checked116 (Saved.empty ledger ranks)))))

private theorem checked117 : pos117.Tested ledger ranks :=
  saved117.completes pos117 (by kernel_check_true)

private def pos118 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,6),(2,1,2),(5,0,4),(4,1,3),(6,1,4),(7,0,3)],[0],1544650752⟩

private theorem checked118 : pos118.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos119 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,2),(5,0,4)],[0, 4, 6, 7],903340032⟩

private def saved119 : Saved ledger ranks :=
  Saved.insert pos118 checked118 (Saved.empty ledger ranks)

private theorem checked119 : pos119.Tested ledger ranks :=
  saved119.completes pos119 (by kernel_check_true)

private def pos120 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,2)],[0, 4, 5, 6, 7],683200512⟩

private def saved120 : Saved ledger ranks :=
  Saved.insert pos119 checked119 (Saved.empty ledger ranks)

private theorem checked120 : pos120.Tested ledger ranks :=
  saved120.completes pos120 (by kernel_check_true)

private def pos121 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,6),(2,1,10)],[0, 4, 5, 6, 7],638103552⟩

private theorem checked121 : pos121.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos122 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,3)],[0, 4, 5, 6, 7],640253952⟩

private theorem checked122 : pos122.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos123 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,9)],[0, 4, 5, 6, 7],640192512⟩

private theorem checked123 : pos123.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos124 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,6)],[0, 4, 5, 6, 7],654102528⟩

private theorem checked124 : pos124.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos125 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0, 2, 4, 5, 6, 7],459927552⟩

private def saved125 : Saved ledger ranks :=
  Saved.insert pos120 checked120 (Saved.insert pos121 checked121 (Saved.insert pos122 checked122 (Saved.insert pos123 checked123 (Saved.insert pos124 checked124 (Saved.empty ledger ranks)))))

private theorem checked125 : pos125.Tested ledger ranks :=
  saved125.completes pos125 (by kernel_check_true)

private def pos126 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,5),(2,1,2),(5,0,4),(4,1,3),(6,1,4),(7,0,3)],[0],1544650752⟩

private theorem checked126 : pos126.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos127 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,5),(2,1,2),(5,0,4)],[0, 4, 6, 7],903340032⟩

private def saved127 : Saved ledger ranks :=
  Saved.insert pos126 checked126 (Saved.empty ledger ranks)

private theorem checked127 : pos127.Tested ledger ranks :=
  saved127.completes pos127 (by kernel_check_true)

private def pos128 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,2)],[0, 4, 5, 6, 7],683200512⟩

private def saved128 : Saved ledger ranks :=
  Saved.insert pos127 checked127 (Saved.empty ledger ranks)

private theorem checked128 : pos128.Tested ledger ranks :=
  saved128.completes pos128 (by kernel_check_true)

private def pos129 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,5),(2,1,10)],[0, 4, 5, 6, 7],638103552⟩

private theorem checked129 : pos129.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos130 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,9)],[0, 4, 5, 6, 7],640192512⟩

private theorem checked130 : pos130.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos131 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(2,1,5)],[0, 4, 5, 6, 7],654102528⟩

private theorem checked131 : pos131.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos132 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0, 2, 4, 5, 6, 7],459927552⟩

private def saved132 : Saved ledger ranks :=
  Saved.insert pos128 checked128 (Saved.insert pos129 checked129 (Saved.insert pos130 checked130 (Saved.insert pos131 checked131 (Saved.empty ledger ranks))))

private theorem checked132 : pos132.Tested ledger ranks :=
  saved132.completes pos132 (by kernel_check_true)

private def pos133 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,7),(2,1,2),(5,0,4),(4,1,3),(6,1,4)],[0, 7],1328259072⟩

private theorem checked133 : pos133.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos134 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,2)],[0, 4, 5, 6, 7],676134912⟩

private def saved134 : Saved ledger ranks :=
  Saved.insert pos133 checked133 (Saved.empty ledger ranks)

private theorem checked134 : pos134.Tested ledger ranks :=
  saved134.completes pos134 (by kernel_check_true)

private def pos135 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,7)],[0, 4, 5, 6, 7],640217088⟩

private theorem checked135 : pos135.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos136 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0, 2, 4, 5, 6, 7],451878912⟩

private def saved136 : Saved ledger ranks :=
  Saved.insert pos134 checked134 (Saved.insert pos135 checked135 (Saved.empty ledger ranks))

private theorem checked136 : pos136.Tested ledger ranks :=
  saved136.completes pos136 (by kernel_check_true)

private def pos137 : SearchPosition := ⟨5,11,[(3,0,1),(1,10,2),(2,1,2)],[0, 4, 5, 6, 7],645844992⟩

private theorem checked137 : pos137.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos138 : SearchPosition := ⟨6,11,[(3,0,1),(1,10,2)],[0, 2, 4, 5, 6, 7],407764992⟩

private def saved138 : Saved ledger ranks :=
  Saved.insert pos137 checked137 (Saved.empty ledger ranks)

private theorem checked138 : pos138.Tested ledger ranks :=
  saved138.completes pos138 (by kernel_check_true)

private def pos139 : SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,2)],[0, 4, 5, 6, 7],641114112⟩

private theorem checked139 : pos139.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos140 : SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,1,2)],[0, 4, 5, 6, 7],639823872⟩

private theorem checked140 : pos140.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos141 : SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,1,2)],[0, 4, 5, 6, 7],639823872⟩

private theorem checked141 : pos141.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos142 : SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,1,2)],[0, 4, 5, 6, 7],641359872⟩

private theorem checked142 : pos142.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos143 : SearchPosition := ⟨5,10,[(3,0,1),(1,6,2),(2,1,2)],[0, 4, 5, 6, 7],637612032⟩

private theorem checked143 : pos143.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos144 : SearchPosition := ⟨5,10,[(3,0,1),(1,5,2),(2,1,2)],[0, 4, 5, 6, 7],637612032⟩

private theorem checked144 : pos144.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos145 : SearchPosition := ⟨5,10,[(3,0,1),(1,7,2),(2,1,2)],[0, 4, 5, 6, 7],635584512⟩

private theorem checked145 : pos145.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos146 : SearchPosition := ⟨5,10,[(3,0,1),(1,1,2),(2,1,2)],[0, 4, 5, 6, 7],630300672⟩

private theorem checked146 : pos146.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos147 : SearchPosition := ⟨6,10,[(3,0,1),(1,1,2)],[0, 2, 4, 5, 6, 7],388718592⟩

private def saved147 : Saved ledger ranks :=
  Saved.insert pos146 checked146 (Saved.empty ledger ranks)

private theorem checked147 : pos147.Tested ledger ranks :=
  saved147.completes pos147 (by kernel_check_true)

private def pos148 : SearchPosition := ⟨7,10,[(3,0,1)],[0, 1, 2, 4, 5, 6, 7],279969792⟩

private def saved148 : Saved ledger ranks :=
  Saved.insert pos81 checked81 (Saved.insert pos92 checked92 (Saved.insert pos94 checked94 (Saved.insert pos101 checked101 (Saved.insert pos103 checked103 (Saved.insert pos109 checked109 (Saved.insert pos117 checked117 (Saved.insert pos125 checked125 (Saved.insert pos132 checked132 (Saved.insert pos136 checked136 (Saved.insert pos138 checked138 (Saved.insert pos139 checked139 (Saved.insert pos140 checked140 (Saved.insert pos141 checked141 (Saved.insert pos142 checked142 (Saved.insert pos143 checked143 (Saved.insert pos144 checked144 (Saved.insert pos145 checked145 (Saved.insert pos147 checked147 (Saved.empty ledger ranks)))))))))))))))))))

private theorem checked148 : pos148.Tested ledger ranks :=
  saved148.completes pos148 (by kernel_check_true)

private def pos149 : SearchPosition := ⟨6,10,[(3,0,9),(1,0,2)],[0, 2, 4, 5, 6, 7],414892032⟩

private theorem checked149 : pos149.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos150 : SearchPosition := ⟨7,10,[(3,0,9)],[0, 1, 2, 4, 5, 6, 7],203784192⟩

private def saved150 : Saved ledger ranks :=
  Saved.insert pos149 checked149 (Saved.empty ledger ranks)

private theorem checked150 : pos150.Tested ledger ranks :=
  saved150.completes pos150 (by kernel_check_true)

private def pos151 : SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],663232512⟩

private theorem checked151 : pos151.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos152 : SearchPosition := ⟨6,10,[(3,0,4),(1,0,2)],[0, 2, 4, 5, 6, 7],422879232⟩

private def saved152 : Saved ledger ranks :=
  Saved.insert pos151 checked151 (Saved.empty ledger ranks)

private theorem checked152 : pos152.Tested ledger ranks :=
  saved152.completes pos152 (by kernel_check_true)

private def pos153 : SearchPosition := ⟨6,11,[(3,0,4),(1,0,10)],[0, 2, 4, 5, 6, 7],392804352⟩

private theorem checked153 : pos153.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos154 : SearchPosition := ⟨7,10,[(3,0,4)],[0, 1, 2, 4, 5, 6, 7],203538432⟩

private def saved154 : Saved ledger ranks :=
  Saved.insert pos152 checked152 (Saved.insert pos153 checked153 (Saved.empty ledger ranks))

private theorem checked154 : pos154.Tested ledger ranks :=
  saved154.completes pos154 (by kernel_check_true)

private def pos155 : SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],663232512⟩

private theorem checked155 : pos155.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos156 : SearchPosition := ⟨6,10,[(3,0,3),(1,0,2)],[0, 2, 4, 5, 6, 7],422879232⟩

private def saved156 : Saved ledger ranks :=
  Saved.insert pos155 checked155 (Saved.empty ledger ranks)

private theorem checked156 : pos156.Tested ledger ranks :=
  saved156.completes pos156 (by kernel_check_true)

private def pos157 : SearchPosition := ⟨6,11,[(3,0,3),(1,0,10)],[0, 2, 4, 5, 6, 7],392804352⟩

private theorem checked157 : pos157.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos158 : SearchPosition := ⟨6,10,[(3,0,3),(1,0,4)],[0, 2, 4, 5, 6, 7],409018368⟩

private theorem checked158 : pos158.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos159 : SearchPosition := ⟨7,10,[(3,0,3)],[0, 1, 2, 4, 5, 6, 7],203538432⟩

private def saved159 : Saved ledger ranks :=
  Saved.insert pos156 checked156 (Saved.insert pos157 checked157 (Saved.insert pos158 checked158 (Saved.empty ledger ranks)))

private theorem checked159 : pos159.Tested ledger ranks :=
  saved159.completes pos159 (by kernel_check_true)

private def pos160 : SearchPosition := ⟨5,10,[(3,0,2),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],637673472⟩

private theorem checked160 : pos160.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos161 : SearchPosition := ⟨7,10,[(3,0,2)],[0, 1, 2, 4, 5, 6, 7],203538432⟩

private def saved161 : Saved ledger ranks :=
  Saved.insert pos160 checked160 (Saved.empty ledger ranks)

private theorem checked161 : pos161.Tested ledger ranks :=
  saved161.completes pos161 (by kernel_check_true)

private def pos162 : SearchPosition := ⟨6,11,[(3,0,10),(1,0,2)],[0, 2, 4, 5, 6, 7],412127232⟩

private theorem checked162 : pos162.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos163 : SearchPosition := ⟨7,11,[(3,0,10)],[0, 1, 2, 4, 5, 6, 7],197578752⟩

private def saved163 : Saved ledger ranks :=
  Saved.insert pos162 checked162 (Saved.empty ledger ranks)

private theorem checked163 : pos163.Tested ledger ranks :=
  saved163.completes pos163 (by kernel_check_true)

private def pos164 : SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],646397952⟩

private theorem checked164 : pos164.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos165 : SearchPosition := ⟨6,10,[(3,0,7),(1,0,2)],[0, 2, 4, 5, 6, 7],407273472⟩

private def saved165 : Saved ledger ranks :=
  Saved.insert pos164 checked164 (Saved.empty ledger ranks)

private theorem checked165 : pos165.Tested ledger ranks :=
  saved165.completes pos165 (by kernel_check_true)

private def pos166 : SearchPosition := ⟨7,10,[(3,0,7)],[0, 1, 2, 4, 5, 6, 7],194691072⟩

private def saved166 : Saved ledger ranks :=
  Saved.insert pos165 checked165 (Saved.empty ledger ranks)

private theorem checked166 : pos166.Tested ledger ranks :=
  saved166.completes pos166 (by kernel_check_true)

private def pos167 : SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],649101312⟩

private theorem checked167 : pos167.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos168 : SearchPosition := ⟨6,10,[(3,0,6),(1,0,2)],[0, 2, 4, 5, 6, 7],410468352⟩

private def saved168 : Saved ledger ranks :=
  Saved.insert pos167 checked167 (Saved.empty ledger ranks)

private theorem checked168 : pos168.Tested ledger ranks :=
  saved168.completes pos168 (by kernel_check_true)

private def pos169 : SearchPosition := ⟨7,10,[(3,0,6)],[0, 1, 2, 4, 5, 6, 7],194691072⟩

private def saved169 : Saved ledger ranks :=
  Saved.insert pos168 checked168 (Saved.empty ledger ranks)

private theorem checked169 : pos169.Tested ledger ranks :=
  saved169.completes pos169 (by kernel_check_true)

private def pos170 : SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],649101312⟩

private theorem checked170 : pos170.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos171 : SearchPosition := ⟨6,10,[(3,0,5),(1,0,2)],[0, 2, 4, 5, 6, 7],410468352⟩

private def saved171 : Saved ledger ranks :=
  Saved.insert pos170 checked170 (Saved.empty ledger ranks)

private theorem checked171 : pos171.Tested ledger ranks :=
  saved171.completes pos171 (by kernel_check_true)

private def pos172 : SearchPosition := ⟨7,10,[(3,0,5)],[0, 1, 2, 4, 5, 6, 7],194691072⟩

private def saved172 : Saved ledger ranks :=
  Saved.insert pos171 checked171 (Saved.empty ledger ranks)

private theorem checked172 : pos172.Tested ledger ranks :=
  saved172.completes pos172 (by kernel_check_true)

private def pos173 : SearchPosition := ⟨5,10,[(3,0,8),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],644431872⟩

private theorem checked173 : pos173.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos174 : SearchPosition := ⟨6,10,[(3,0,8),(1,0,2)],[0, 2, 4, 5, 6, 7],405307392⟩

private def saved174 : Saved ledger ranks :=
  Saved.insert pos173 checked173 (Saved.empty ledger ranks)

private theorem checked174 : pos174.Tested ledger ranks :=
  saved174.completes pos174 (by kernel_check_true)

private def pos175 : SearchPosition := ⟨7,10,[(3,0,8)],[0, 1, 2, 4, 5, 6, 7],187686912⟩

private def saved175 : Saved ledger ranks :=
  Saved.insert pos174 checked174 (Saved.empty ledger ranks)

private theorem checked175 : pos175.Tested ledger ranks :=
  saved175.completes pos175 (by kernel_check_true)

private def pos176 : SearchPosition := ⟨5,11,[(3,10,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],632082432⟩

private theorem checked176 : pos176.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos177 : SearchPosition := ⟨7,11,[(3,10,1)],[0, 1, 2, 4, 5, 6, 7],164708352⟩

private def saved177 : Saved ledger ranks :=
  Saved.insert pos176 checked176 (Saved.empty ledger ranks)

private theorem checked177 : pos177.Tested ledger ranks :=
  saved177.completes pos177 (by kernel_check_true)

private def pos178 : SearchPosition := ⟨5,10,[(3,4,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],631529472⟩

private theorem checked178 : pos178.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos179 : SearchPosition := ⟨7,10,[(3,4,1)],[0, 1, 2, 4, 5, 6, 7],164216832⟩

private def saved179 : Saved ledger ranks :=
  Saved.insert pos178 checked178 (Saved.empty ledger ranks)

private theorem checked179 : pos179.Tested ledger ranks :=
  saved179.completes pos179 (by kernel_check_true)

private def pos180 : SearchPosition := ⟨5,10,[(3,3,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],631529472⟩

private theorem checked180 : pos180.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos181 : SearchPosition := ⟨7,10,[(3,3,1)],[0, 1, 2, 4, 5, 6, 7],164216832⟩

private def saved181 : Saved ledger ranks :=
  Saved.insert pos180 checked180 (Saved.empty ledger ranks)

private theorem checked181 : pos181.Tested ledger ranks :=
  saved181.completes pos181 (by kernel_check_true)

private def pos182 : SearchPosition := ⟨6,10,[(3,2,1),(1,0,2)],[0, 2, 4, 5, 6, 7],388718592⟩

private theorem checked182 : pos182.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos183 : SearchPosition := ⟨7,10,[(3,2,1)],[0, 1, 2, 4, 5, 6, 7],164216832⟩

private def saved183 : Saved ledger ranks :=
  Saved.insert pos182 checked182 (Saved.empty ledger ranks)

private theorem checked183 : pos183.Tested ledger ranks :=
  saved183.completes pos183 (by kernel_check_true)

private def pos184 : SearchPosition := ⟨5,10,[(3,9,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],631406592⟩

private theorem checked184 : pos184.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos185 : SearchPosition := ⟨7,10,[(3,9,1)],[0, 1, 2, 4, 5, 6, 7],163110912⟩

private def saved185 : Saved ledger ranks :=
  Saved.insert pos184 checked184 (Saved.empty ledger ranks)

private theorem checked185 : pos185.Tested ledger ranks :=
  saved185.completes pos185 (by kernel_check_true)

private def pos186 : SearchPosition := ⟨5,10,[(3,8,1),(1,0,2),(2,1,2)],[0, 4, 5, 6, 7],627474432⟩

private theorem checked186 : pos186.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos187 : SearchPosition := ⟨7,10,[(3,8,1)],[0, 1, 2, 4, 5, 6, 7],155492352⟩

private def saved187 : Saved ledger ranks :=
  Saved.insert pos186 checked186 (Saved.empty ledger ranks)

private theorem checked187 : pos187.Tested ledger ranks :=
  saved187.completes pos187 (by kernel_check_true)

private def pos188 : SearchPosition := ⟨6,10,[(3,7,1),(1,0,2)],[0, 2, 4, 5, 6, 7],389578752⟩

private theorem checked188 : pos188.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos189 : SearchPosition := ⟨7,10,[(3,7,1)],[0, 1, 2, 4, 5, 6, 7],155492352⟩

private def saved189 : Saved ledger ranks :=
  Saved.insert pos188 checked188 (Saved.empty ledger ranks)

private theorem checked189 : pos189.Tested ledger ranks :=
  saved189.completes pos189 (by kernel_check_true)

private def pos190 : SearchPosition := ⟨6,10,[(3,6,1),(1,0,2)],[0, 2, 4, 5, 6, 7],389332992⟩

private theorem checked190 : pos190.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos191 : SearchPosition := ⟨7,10,[(3,6,1)],[0, 1, 2, 4, 5, 6, 7],155492352⟩

private def saved191 : Saved ledger ranks :=
  Saved.insert pos190 checked190 (Saved.empty ledger ranks)

private theorem checked191 : pos191.Tested ledger ranks :=
  saved191.completes pos191 (by kernel_check_true)

private def pos192 : SearchPosition := ⟨6,10,[(3,5,1),(1,0,2)],[0, 2, 4, 5, 6, 7],389332992⟩

private theorem checked192 : pos192.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos193 : SearchPosition := ⟨7,10,[(3,5,1)],[0, 1, 2, 4, 5, 6, 7],155492352⟩

private def saved193 : Saved ledger ranks :=
  Saved.insert pos192 checked192 (Saved.empty ledger ranks)

private theorem checked193 : pos193.Tested ledger ranks :=
  saved193.completes pos193 (by kernel_check_true)

private def saved194 : Saved ledger ranks :=
  Saved.insert pos148 checked148 (Saved.insert pos150 checked150 (Saved.insert pos154 checked154 (Saved.insert pos159 checked159 (Saved.insert pos161 checked161 (Saved.insert pos163 checked163 (Saved.insert pos166 checked166 (Saved.insert pos169 checked169 (Saved.insert pos172 checked172 (Saved.insert pos175 checked175 (Saved.insert pos177 checked177 (Saved.insert pos179 checked179 (Saved.insert pos181 checked181 (Saved.insert pos183 checked183 (Saved.insert pos185 checked185 (Saved.insert pos187 checked187 (Saved.insert pos189 checked189 (Saved.insert pos191 checked191 (Saved.insert pos193 checked193 (Saved.empty ledger ranks)))))))))))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved194.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row0032
