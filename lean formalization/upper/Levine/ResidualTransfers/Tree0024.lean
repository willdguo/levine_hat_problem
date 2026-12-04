import Levine.ResidualTransfers.Data0024

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 24. -/
namespace Levine.BookPair.ResidualTransfers.Row0024

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4),(7,0,3)],[0, 2],1406533632⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4),(7,0,9)],[0, 2],1341652992⟩

private theorem checked1 : pos1.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos2 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4),(7,0,6)],[0, 2],1337720832⟩

private theorem checked2 : pos2.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos3 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4),(7,0,7)],[0, 2],1337720832⟩

private theorem checked3 : pos3.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos4 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,4)],[0, 2, 7],1184366592⟩

private def saved4 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.insert pos1 checked1 (Saved.insert pos2 checked2 (Saved.insert pos3 checked3 (Saved.empty ledger ranks))))

private theorem checked4 : pos4.Tested ledger ranks :=
  saved4.completes pos4 (by kernel_check_true)

private def pos5 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,9),(7,0,3)],[0, 2],1341652992⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,6),(7,0,3)],[0, 2],1337720832⟩

private theorem checked6 : pos6.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos7 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,8),(7,0,3)],[0, 2],1337720832⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,7)],[0, 2, 7],1108672512⟩

private theorem checked8 : pos8.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos9 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,3),(6,1,5)],[0, 2, 7],1108672512⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,3)],[0, 2, 6, 7],950403072⟩

private def saved10 : Saved ledger ranks :=
  Saved.insert pos4 checked4 (Saved.insert pos5 checked5 (Saved.insert pos6 checked6 (Saved.insert pos7 checked7 (Saved.insert pos8 checked8 (Saved.insert pos9 checked9 (Saved.empty ledger ranks))))))

private theorem checked10 : pos10.Tested ledger ranks :=
  saved10.completes pos10 (by kernel_check_true)

private def pos11 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,4),(6,1,4)],[0, 2, 7],1141112832⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,2),(6,1,4)],[0, 2, 7],1135214592⟩

private theorem checked12 : pos12.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos13 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,9),(6,1,4),(7,0,3)],[0, 2],1341652992⟩

private theorem checked13 : pos13.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos14 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,9),(6,1,4)],[0, 2, 7],1146028032⟩

private def saved14 : Saved ledger ranks :=
  Saved.insert pos13 checked13 (Saved.empty ledger ranks)

private theorem checked14 : pos14.Tested ledger ranks :=
  saved14.completes pos14 (by kernel_check_true)

private def pos15 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,4),(4,1,9)],[0, 2, 6, 7],907149312⟩

private def saved15 : Saved ledger ranks :=
  Saved.insert pos14 checked14 (Saved.empty ledger ranks)

private theorem checked15 : pos15.Tested ledger ranks :=
  saved15.completes pos15 (by kernel_check_true)

private def pos16 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,6),(6,1,4),(7,0,3)],[0, 2],1337720832⟩

private theorem checked16 : pos16.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos17 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,6),(6,1,4)],[0, 2, 7],1143078912⟩

private def saved17 : Saved ledger ranks :=
  Saved.insert pos16 checked16 (Saved.empty ledger ranks)

private theorem checked17 : pos17.Tested ledger ranks :=
  saved17.completes pos17 (by kernel_check_true)

private def pos18 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,7),(6,1,4),(7,0,3)],[0, 2],1337720832⟩

private theorem checked18 : pos18.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos19 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,7),(6,1,4)],[0, 2, 7],1141112832⟩

private def saved19 : Saved ledger ranks :=
  Saved.insert pos18 checked18 (Saved.empty ledger ranks)

private theorem checked19 : pos19.Tested ledger ranks :=
  saved19.completes pos19 (by kernel_check_true)

private def pos20 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,8),(7,0,3)],[0, 2, 6],1105723392⟩

private theorem checked20 : pos20.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos21 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,8)],[0, 2, 6, 7],899284992⟩

private def saved21 : Saved ledger ranks :=
  Saved.insert pos20 checked20 (Saved.empty ledger ranks)

private theorem checked21 : pos21.Tested ledger ranks :=
  saved21.completes pos21 (by kernel_check_true)

private def pos22 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,5),(7,0,3)],[0, 2, 6],1105723392⟩

private theorem checked22 : pos22.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos23 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(5,0,4),(4,1,5)],[0, 2, 6, 7],899284992⟩

private def saved23 : Saved ledger ranks :=
  Saved.insert pos22 checked22 (Saved.empty ledger ranks)

private theorem checked23 : pos23.Tested ledger ranks :=
  saved23.completes pos23 (by kernel_check_true)

private def pos24 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,0,4)],[0, 2, 4, 6, 7],745930752⟩

private def saved24 : Saved ledger ranks :=
  Saved.insert pos10 checked10 (Saved.insert pos11 checked11 (Saved.insert pos12 checked12 (Saved.insert pos15 checked15 (Saved.insert pos17 checked17 (Saved.insert pos19 checked19 (Saved.insert pos21 checked21 (Saved.insert pos23 checked23 (Saved.empty ledger ranks))))))))

private theorem checked24 : pos24.Tested ledger ranks :=
  saved24.completes pos24 (by kernel_check_true)

private def pos25 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(5,0,3),(4,1,3)],[0, 2, 6, 7],901251072⟩

private theorem checked25 : pos25.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos26 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,0,3)],[0, 2, 4, 6, 7],683016192⟩

private def saved26 : Saved ledger ranks :=
  Saved.insert pos25 checked25 (Saved.empty ledger ranks)

private theorem checked26 : pos26.Tested ledger ranks :=
  saved26.completes pos26 (by kernel_check_true)

private def pos27 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(5,0,9),(4,1,3),(6,1,4),(7,0,3)],[0, 2],1341652992⟩

private theorem checked27 : pos27.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos28 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(5,0,9),(4,1,3)],[0, 2, 6, 7],907149312⟩

private def saved28 : Saved ledger ranks :=
  Saved.insert pos27 checked27 (Saved.empty ledger ranks)

private theorem checked28 : pos28.Tested ledger ranks :=
  saved28.completes pos28 (by kernel_check_true)

private def pos29 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,0,9)],[0, 2, 4, 6, 7],687931392⟩

private def saved29 : Saved ledger ranks :=
  Saved.insert pos28 checked28 (Saved.empty ledger ranks)

private theorem checked29 : pos29.Tested ledger ranks :=
  saved29.completes pos29 (by kernel_check_true)

private def pos30 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(5,0,6),(4,1,3),(6,1,4),(7,0,3)],[0, 2],1337720832⟩

private theorem checked30 : pos30.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos31 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(5,0,6),(4,1,3)],[0, 2, 6, 7],903217152⟩

private def saved31 : Saved ledger ranks :=
  Saved.insert pos30 checked30 (Saved.empty ledger ranks)

private theorem checked31 : pos31.Tested ledger ranks :=
  saved31.completes pos31 (by kernel_check_true)

private def pos32 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,0,6)],[0, 2, 4, 6, 7],684982272⟩

private def saved32 : Saved ledger ranks :=
  Saved.insert pos31 checked31 (Saved.empty ledger ranks)

private theorem checked32 : pos32.Tested ledger ranks :=
  saved32.completes pos32 (by kernel_check_true)

private def pos33 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(5,0,2),(4,1,3)],[0, 2, 6, 7],881590272⟩

private theorem checked33 : pos33.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos34 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,0,2)],[0, 2, 4, 6, 7],681050112⟩

private def saved34 : Saved ledger ranks :=
  Saved.insert pos33 checked33 (Saved.empty ledger ranks)

private theorem checked34 : pos34.Tested ledger ranks :=
  saved34.completes pos34 (by kernel_check_true)

private def pos35 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(5,0,1),(7,0,3)],[0, 2, 4, 6],915013632⟩

private theorem checked35 : pos35.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos36 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,0,1)],[0, 2, 4, 6, 7],679084032⟩

private def saved36 : Saved ledger ranks :=
  Saved.insert pos35 checked35 (Saved.empty ledger ranks)

private theorem checked36 : pos36.Tested ledger ranks :=
  saved36.completes pos36 (by kernel_check_true)

private def pos37 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(5,0,8),(4,1,3),(6,1,4),(7,0,3)],[0, 2],1337720832⟩

private theorem checked37 : pos37.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos38 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(5,0,8),(4,1,3)],[0, 2, 6, 7],901251072⟩

private def saved38 : Saved ledger ranks :=
  Saved.insert pos37 checked37 (Saved.empty ledger ranks)

private theorem checked38 : pos38.Tested ledger ranks :=
  saved38.completes pos38 (by kernel_check_true)

private def pos39 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,0,8)],[0, 2, 4, 6, 7],681050112⟩

private def saved39 : Saved ledger ranks :=
  Saved.insert pos38 checked38 (Saved.empty ledger ranks)

private theorem checked39 : pos39.Tested ledger ranks :=
  saved39.completes pos39 (by kernel_check_true)

private def pos40 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(5,0,7),(7,0,3),(4,1,3)],[0, 2, 6],1139146752⟩

private theorem checked40 : pos40.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos41 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(5,0,7),(7,0,3)],[0, 2, 4, 6],907149312⟩

private def saved41 : Saved ledger ranks :=
  Saved.insert pos40 checked40 (Saved.empty ledger ranks)

private theorem checked41 : pos41.Tested ledger ranks :=
  saved41.completes pos41 (by kernel_check_true)

private def pos42 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,0,7)],[0, 2, 4, 6, 7],679084032⟩

private def saved42 : Saved ledger ranks :=
  Saved.insert pos41 checked41 (Saved.empty ledger ranks)

private theorem checked42 : pos42.Tested ledger ranks :=
  saved42.completes pos42 (by kernel_check_true)

private def pos43 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(5,0,5),(7,0,3),(4,1,3)],[0, 2, 6],1139146752⟩

private theorem checked43 : pos43.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos44 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,0,5)],[0, 2, 4, 6, 7],679084032⟩

private def saved44 : Saved ledger ranks :=
  Saved.insert pos43 checked43 (Saved.empty ledger ranks)

private theorem checked44 : pos44.Tested ledger ranks :=
  saved44.completes pos44 (by kernel_check_true)

private def pos45 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(5,9,4)],[0, 2, 4, 6, 7],637796352⟩

private theorem checked45 : pos45.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos46 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,2,4)],[0, 2, 4, 6, 7],633864192⟩

private theorem checked46 : pos46.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos47 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,8,4)],[0, 2, 4, 6, 7],633864192⟩

private theorem checked47 : pos47.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos48 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(5,6,4)],[0, 2, 4, 6, 7],631898112⟩

private theorem checked48 : pos48.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos49 : SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0, 2, 4, 5, 6, 7],513933312⟩

private def saved49 : Saved ledger ranks :=
  Saved.insert pos24 checked24 (Saved.insert pos26 checked26 (Saved.insert pos29 checked29 (Saved.insert pos32 checked32 (Saved.insert pos34 checked34 (Saved.insert pos36 checked36 (Saved.insert pos39 checked39 (Saved.insert pos42 checked42 (Saved.insert pos44 checked44 (Saved.insert pos45 checked45 (Saved.insert pos46 checked46 (Saved.insert pos47 checked47 (Saved.insert pos48 checked48 (Saved.empty ledger ranks)))))))))))))

private theorem checked49 : pos49.Tested ledger ranks :=
  saved49.completes pos49 (by kernel_check_true)

private def pos50 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,1),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0, 2],1379008512⟩

private theorem checked50 : pos50.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos51 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,1),(4,1,3),(5,0,4),(6,1,4)],[0, 2, 7],1152909312⟩

private def saved51 : Saved ledger ranks :=
  Saved.insert pos50 checked50 (Saved.empty ledger ranks)

private theorem checked51 : pos51.Tested ledger ranks :=
  saved51.completes pos51 (by kernel_check_true)

private def pos52 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,1),(4,1,3),(5,0,4)],[0, 2, 6, 7],915013632⟩

private def saved52 : Saved ledger ranks :=
  Saved.insert pos51 checked51 (Saved.empty ledger ranks)

private theorem checked52 : pos52.Tested ledger ranks :=
  saved52.completes pos52 (by kernel_check_true)

private def pos53 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,3)],[0, 2, 5, 6, 7],694812672⟩

private def saved53 : Saved ledger ranks :=
  Saved.insert pos52 checked52 (Saved.empty ledger ranks)

private theorem checked53 : pos53.Tested ledger ranks :=
  saved53.completes pos53 (by kernel_check_true)

private def pos54 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,4)],[0, 2, 5, 6, 7],667287552⟩

private theorem checked54 : pos54.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos55 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,2)],[0, 2, 5, 6, 7],647626752⟩

private theorem checked55 : pos55.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos56 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(4,1,9)],[0, 2, 5, 6, 7],645660672⟩

private theorem checked56 : pos56.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos57 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,6)],[0, 2, 5, 6, 7],643694592⟩

private theorem checked57 : pos57.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos58 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,7)],[0, 2, 5, 6, 7],637796352⟩

private theorem checked58 : pos58.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos59 : SearchPosition := ⟨6,9,[(3,0,1),(1,0,1)],[0, 2, 4, 5, 6, 7],462815232⟩

private def saved59 : Saved ledger ranks :=
  Saved.insert pos53 checked53 (Saved.insert pos54 checked54 (Saved.insert pos55 checked55 (Saved.insert pos56 checked56 (Saved.insert pos57 checked57 (Saved.insert pos58 checked58 (Saved.empty ledger ranks))))))

private theorem checked59 : pos59.Tested ledger ranks :=
  saved59.completes pos59 (by kernel_check_true)

private def pos60 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,9),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0, 2],1375076352⟩

private theorem checked60 : pos60.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos61 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,9),(4,1,3),(5,0,4),(6,1,4)],[0, 2, 7],1144061952⟩

private def saved61 : Saved ledger ranks :=
  Saved.insert pos60 checked60 (Saved.empty ledger ranks)

private theorem checked61 : pos61.Tested ledger ranks :=
  saved61.completes pos61 (by kernel_check_true)

private def pos62 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(4,1,3),(5,0,4)],[0, 2, 6, 7],907149312⟩

private def saved62 : Saved ledger ranks :=
  Saved.insert pos61 checked61 (Saved.empty ledger ranks)

private theorem checked62 : pos62.Tested ledger ranks :=
  saved62.completes pos62 (by kernel_check_true)

private def pos63 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,3)],[0, 2, 5, 6, 7],687931392⟩

private def saved63 : Saved ledger ranks :=
  Saved.insert pos62 checked62 (Saved.empty ledger ranks)

private theorem checked63 : pos63.Tested ledger ranks :=
  saved63.completes pos63 (by kernel_check_true)

private def pos64 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0, 2, 4, 5, 6, 7],462815232⟩

private def saved64 : Saved ledger ranks :=
  Saved.insert pos63 checked63 (Saved.empty ledger ranks)

private theorem checked64 : pos64.Tested ledger ranks :=
  saved64.completes pos64 (by kernel_check_true)

private def pos65 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,6),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0, 2],1375076352⟩

private theorem checked65 : pos65.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos66 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,6),(4,1,3),(5,0,4)],[0, 2, 6, 7],905183232⟩

private def saved66 : Saved ledger ranks :=
  Saved.insert pos65 checked65 (Saved.empty ledger ranks)

private theorem checked66 : pos66.Tested ledger ranks :=
  saved66.completes pos66 (by kernel_check_true)

private def pos67 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(4,1,3)],[0, 2, 5, 6, 7],686948352⟩

private def saved67 : Saved ledger ranks :=
  Saved.insert pos66 checked66 (Saved.empty ledger ranks)

private theorem checked67 : pos67.Tested ledger ranks :=
  saved67.completes pos67 (by kernel_check_true)

private def pos68 : SearchPosition := ⟨6,9,[(3,0,1),(1,0,6)],[0, 2, 4, 5, 6, 7],462815232⟩

private def saved68 : Saved ledger ranks :=
  Saved.insert pos67 checked67 (Saved.empty ledger ranks)

private theorem checked68 : pos68.Tested ledger ranks :=
  saved68.completes pos68 (by kernel_check_true)

private def pos69 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,4),(4,1,3),(5,0,4),(6,1,4)],[0, 2, 7],1117519872⟩

private theorem checked69 : pos69.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos70 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(4,1,3)],[0, 2, 5, 6, 7],675151872⟩

private def saved70 : Saved ledger ranks :=
  Saved.insert pos69 checked69 (Saved.empty ledger ranks)

private theorem checked70 : pos70.Tested ledger ranks :=
  saved70.completes pos70 (by kernel_check_true)

private def pos71 : SearchPosition := ⟨6,9,[(3,0,1),(1,0,4)],[0, 2, 4, 5, 6, 7],462815232⟩

private def saved71 : Saved ledger ranks :=
  Saved.insert pos70 checked70 (Saved.empty ledger ranks)

private theorem checked71 : pos71.Tested ledger ranks :=
  saved71.completes pos71 (by kernel_check_true)

private def pos72 : SearchPosition := ⟨3,9,[(3,0,1),(1,0,3),(4,1,3),(6,1,4),(5,0,4)],[0, 2, 7],1131282432⟩

private theorem checked72 : pos72.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos73 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(4,1,3)],[0, 2, 5, 6, 7],681050112⟩

private def saved73 : Saved ledger ranks :=
  Saved.insert pos72 checked72 (Saved.empty ledger ranks)

private theorem checked73 : pos73.Tested ledger ranks :=
  saved73.completes pos73 (by kernel_check_true)

private def pos74 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(4,1,4)],[0, 2, 5, 6, 7],647626752⟩

private theorem checked74 : pos74.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos75 : SearchPosition := ⟨6,9,[(3,0,1),(1,0,3)],[0, 2, 4, 5, 6, 7],462815232⟩

private def saved75 : Saved ledger ranks :=
  Saved.insert pos73 checked73 (Saved.insert pos74 checked74 (Saved.empty ledger ranks))

private theorem checked75 : pos75.Tested ledger ranks :=
  saved75.completes pos75 (by kernel_check_true)

private def pos76 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,8),(4,1,3),(6,1,4),(5,0,4),(7,0,3)],[0, 2],1371144192⟩

private theorem checked76 : pos76.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos77 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,8),(4,1,3),(6,1,4)],[0, 2, 5, 7],907149312⟩

private def saved77 : Saved ledger ranks :=
  Saved.insert pos76 checked76 (Saved.empty ledger ranks)

private theorem checked77 : pos77.Tested ledger ranks :=
  saved77.completes pos77 (by kernel_check_true)

private def pos78 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(4,1,3)],[0, 2, 5, 6, 7],681050112⟩

private def saved78 : Saved ledger ranks :=
  Saved.insert pos77 checked77 (Saved.empty ledger ranks)

private theorem checked78 : pos78.Tested ledger ranks :=
  saved78.completes pos78 (by kernel_check_true)

private def pos79 : SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0, 2, 4, 5, 6, 7],454950912⟩

private def saved79 : Saved ledger ranks :=
  Saved.insert pos78 checked78 (Saved.empty ledger ranks)

private theorem checked79 : pos79.Tested ledger ranks :=
  saved79.completes pos79 (by kernel_check_true)

private def pos80 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,7),(4,1,3),(6,1,4),(5,0,4),(7,0,3)],[0, 2],1371144192⟩

private theorem checked80 : pos80.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos81 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,7),(4,1,3),(6,1,4)],[0, 2, 5, 7],907149312⟩

private def saved81 : Saved ledger ranks :=
  Saved.insert pos80 checked80 (Saved.empty ledger ranks)

private theorem checked81 : pos81.Tested ledger ranks :=
  saved81.completes pos81 (by kernel_check_true)

private def pos82 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(4,1,3)],[0, 2, 5, 6, 7],681050112⟩

private def saved82 : Saved ledger ranks :=
  Saved.insert pos81 checked81 (Saved.empty ledger ranks)

private theorem checked82 : pos82.Tested ledger ranks :=
  saved82.completes pos82 (by kernel_check_true)

private def pos83 : SearchPosition := ⟨6,9,[(3,0,1),(1,0,7)],[0, 2, 4, 5, 6, 7],454950912⟩

private def saved83 : Saved ledger ranks :=
  Saved.insert pos82 checked82 (Saved.empty ledger ranks)

private theorem checked83 : pos83.Tested ledger ranks :=
  saved83.completes pos83 (by kernel_check_true)

private def pos84 : SearchPosition := ⟨2,9,[(3,0,1),(1,0,5),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0, 2],1367212032⟩

private theorem checked84 : pos84.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos85 : SearchPosition := ⟨4,9,[(3,0,1),(1,0,5),(4,1,3),(5,0,4)],[0, 2, 6, 7],897318912⟩

private def saved85 : Saved ledger ranks :=
  Saved.insert pos84 checked84 (Saved.empty ledger ranks)

private theorem checked85 : pos85.Tested ledger ranks :=
  saved85.completes pos85 (by kernel_check_true)

private def pos86 : SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(4,1,3)],[0, 2, 5, 6, 7],677117952⟩

private def saved86 : Saved ledger ranks :=
  Saved.insert pos85 checked85 (Saved.empty ledger ranks)

private theorem checked86 : pos86.Tested ledger ranks :=
  saved86.completes pos86 (by kernel_check_true)

private def pos87 : SearchPosition := ⟨6,9,[(3,0,1),(1,0,5)],[0, 2, 4, 5, 6, 7],451018752⟩

private def saved87 : Saved ledger ranks :=
  Saved.insert pos86 checked86 (Saved.empty ledger ranks)

private theorem checked87 : pos87.Tested ledger ranks :=
  saved87.completes pos87 (by kernel_check_true)

private def pos88 : SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(5,0,4)],[0, 2, 4, 6, 7],633864192⟩

private theorem checked88 : pos88.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos89 : SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0, 2, 4, 5, 6, 7],403832832⟩

private def saved89 : Saved ledger ranks :=
  Saved.insert pos88 checked88 (Saved.empty ledger ranks)

private theorem checked89 : pos89.Tested ledger ranks :=
  saved89.completes pos89 (by kernel_check_true)

private def pos90 : SearchPosition := ⟨6,9,[(3,0,1),(1,6,2)],[0, 2, 4, 5, 6, 7],401866752⟩

private theorem checked90 : pos90.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos91 : SearchPosition := ⟨5,9,[(3,0,1),(1,4,2),(4,1,3)],[0, 2, 5, 6, 7],629932032⟩

private theorem checked91 : pos91.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos92 : SearchPosition := ⟨6,9,[(3,0,1),(1,4,2)],[0, 2, 4, 5, 6, 7],401866752⟩

private def saved92 : Saved ledger ranks :=
  Saved.insert pos91 checked91 (Saved.empty ledger ranks)

private theorem checked92 : pos92.Tested ledger ranks :=
  saved92.completes pos92 (by kernel_check_true)

private def pos93 : SearchPosition := ⟨6,9,[(3,0,1),(1,3,2)],[0, 2, 4, 5, 6, 7],401866752⟩

private theorem checked93 : pos93.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos94 : SearchPosition := ⟨6,9,[(3,0,1),(1,8,2)],[0, 2, 4, 5, 6, 7],397934592⟩

private theorem checked94 : pos94.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos95 : SearchPosition := ⟨6,9,[(3,0,1),(1,7,2)],[0, 2, 4, 5, 6, 7],397934592⟩

private theorem checked95 : pos95.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos96 : SearchPosition := ⟨6,9,[(3,0,1),(1,5,2)],[0, 2, 4, 5, 6, 7],388104192⟩

private theorem checked96 : pos96.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos97 : SearchPosition := ⟨6,9,[(3,0,1),(1,4,1)],[0, 2, 4, 5, 6, 7],370409472⟩

private theorem checked97 : pos97.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos98 : SearchPosition := ⟨7,9,[(3,0,1)],[0, 1, 2, 4, 5, 6, 7],281935872⟩

private def saved98 : Saved ledger ranks :=
  Saved.insert pos49 checked49 (Saved.insert pos59 checked59 (Saved.insert pos64 checked64 (Saved.insert pos68 checked68 (Saved.insert pos71 checked71 (Saved.insert pos75 checked75 (Saved.insert pos79 checked79 (Saved.insert pos83 checked83 (Saved.insert pos87 checked87 (Saved.insert pos89 checked89 (Saved.insert pos90 checked90 (Saved.insert pos92 checked92 (Saved.insert pos93 checked93 (Saved.insert pos94 checked94 (Saved.insert pos95 checked95 (Saved.insert pos96 checked96 (Saved.insert pos97 checked97 (Saved.empty ledger ranks)))))))))))))))))

private theorem checked98 : pos98.Tested ledger ranks :=
  saved98.completes pos98 (by kernel_check_true)

private def pos99 : SearchPosition := ⟨6,9,[(3,0,2),(4,1,3)],[0, 1, 2, 5, 6, 7],431357952⟩

private theorem checked99 : pos99.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos100 : SearchPosition := ⟨5,9,[(3,0,2),(4,1,4),(1,0,1)],[0, 2, 5, 6, 7],650379264⟩

private theorem checked100 : pos100.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos101 : SearchPosition := ⟨6,9,[(3,0,2),(4,1,4)],[0, 1, 2, 5, 6, 7],431357952⟩

private def saved101 : Saved ledger ranks :=
  Saved.insert pos100 checked100 (Saved.empty ledger ranks)

private theorem checked101 : pos101.Tested ledger ranks :=
  saved101.completes pos101 (by kernel_check_true)

private def pos102 : SearchPosition := ⟨6,9,[(3,0,2),(4,1,2)],[0, 1, 2, 5, 6, 7],417595392⟩

private theorem checked102 : pos102.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos103 : SearchPosition := ⟨6,10,[(3,0,2),(4,1,9)],[0, 1, 2, 5, 6, 7],404815872⟩

private theorem checked103 : pos103.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos104 : SearchPosition := ⟨6,9,[(3,0,2),(4,1,0)],[0, 1, 2, 5, 6, 7],392036352⟩

private theorem checked104 : pos104.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos105 : SearchPosition := ⟨7,9,[(3,0,2)],[0, 1, 2, 4, 5, 6, 7],215089152⟩

private def saved105 : Saved ledger ranks :=
  Saved.insert pos99 checked99 (Saved.insert pos101 checked101 (Saved.insert pos102 checked102 (Saved.insert pos103 checked103 (Saved.insert pos104 checked104 (Saved.empty ledger ranks)))))

private theorem checked105 : pos105.Tested ledger ranks :=
  saved105.completes pos105 (by kernel_check_true)

private def pos106 : SearchPosition := ⟨6,9,[(3,0,4),(1,0,2)],[0, 2, 4, 5, 6, 7],423493632⟩

private theorem checked106 : pos106.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos107 : SearchPosition := ⟨6,9,[(3,0,4),(1,0,1)],[0, 2, 4, 5, 6, 7],399900672⟩

private theorem checked107 : pos107.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos108 : SearchPosition := ⟨6,10,[(3,0,4),(1,0,9)],[0, 2, 4, 5, 6, 7],394985472⟩

private theorem checked108 : pos108.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos109 : SearchPosition := ⟨6,9,[(3,0,4),(1,0,3)],[0, 2, 4, 5, 6, 7],415629312⟩

private theorem checked109 : pos109.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos110 : SearchPosition := ⟨7,9,[(3,0,4)],[0, 1, 2, 4, 5, 6, 7],207224832⟩

private def saved110 : Saved ledger ranks :=
  Saved.insert pos106 checked106 (Saved.insert pos107 checked107 (Saved.insert pos108 checked108 (Saved.insert pos109 checked109 (Saved.empty ledger ranks))))

private theorem checked110 : pos110.Tested ledger ranks :=
  saved110.completes pos110 (by kernel_check_true)

private def pos111 : SearchPosition := ⟨6,9,[(3,0,3),(1,0,2)],[0, 2, 4, 5, 6, 7],423493632⟩

private theorem checked111 : pos111.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos112 : SearchPosition := ⟨6,9,[(3,0,3),(1,0,1)],[0, 2, 4, 5, 6, 7],399900672⟩

private theorem checked112 : pos112.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos113 : SearchPosition := ⟨7,9,[(3,0,3)],[0, 1, 2, 4, 5, 6, 7],207224832⟩

private def saved113 : Saved ledger ranks :=
  Saved.insert pos111 checked111 (Saved.insert pos112 checked112 (Saved.empty ledger ranks))

private theorem checked113 : pos113.Tested ledger ranks :=
  saved113.completes pos113 (by kernel_check_true)

private def pos114 : SearchPosition := ⟨6,10,[(3,0,9),(1,0,2)],[0, 2, 4, 5, 6, 7],411697152⟩

private theorem checked114 : pos114.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos115 : SearchPosition := ⟨6,10,[(3,0,9),(1,0,1)],[0, 2, 4, 5, 6, 7],395968512⟩

private theorem checked115 : pos115.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos116 : SearchPosition := ⟨7,10,[(3,0,9)],[0, 1, 2, 4, 5, 6, 7],203292672⟩

private def saved116 : Saved ledger ranks :=
  Saved.insert pos114 checked114 (Saved.insert pos115 checked115 (Saved.empty ledger ranks))

private theorem checked116 : pos116.Tested ledger ranks :=
  saved116.completes pos116 (by kernel_check_true)

private def pos117 : SearchPosition := ⟨6,9,[(3,0,6),(1,0,2)],[0, 2, 4, 5, 6, 7],411697152⟩

private theorem checked117 : pos117.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos118 : SearchPosition := ⟨6,9,[(3,0,6),(1,0,1)],[0, 2, 4, 5, 6, 7],395968512⟩

private theorem checked118 : pos118.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos119 : SearchPosition := ⟨7,9,[(3,0,6)],[0, 1, 2, 4, 5, 6, 7],203292672⟩

private def saved119 : Saved ledger ranks :=
  Saved.insert pos117 checked117 (Saved.insert pos118 checked118 (Saved.empty ledger ranks))

private theorem checked119 : pos119.Tested ledger ranks :=
  saved119.completes pos119 (by kernel_check_true)

private def pos120 : SearchPosition := ⟨6,9,[(3,0,8),(1,0,2)],[0, 2, 4, 5, 6, 7],405798912⟩

private theorem checked120 : pos120.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos121 : SearchPosition := ⟨6,9,[(3,0,8),(1,0,1)],[0, 2, 4, 5, 6, 7],388104192⟩

private theorem checked121 : pos121.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos122 : SearchPosition := ⟨7,9,[(3,0,8)],[0, 1, 2, 4, 5, 6, 7],195428352⟩

private def saved122 : Saved ledger ranks :=
  Saved.insert pos120 checked120 (Saved.insert pos121 checked121 (Saved.empty ledger ranks))

private theorem checked122 : pos122.Tested ledger ranks :=
  saved122.completes pos122 (by kernel_check_true)

private def pos123 : SearchPosition := ⟨6,9,[(3,0,7),(1,0,2)],[0, 2, 4, 5, 6, 7],405798912⟩

private theorem checked123 : pos123.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos124 : SearchPosition := ⟨6,9,[(3,0,7),(1,0,1)],[0, 2, 4, 5, 6, 7],388104192⟩

private theorem checked124 : pos124.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos125 : SearchPosition := ⟨7,9,[(3,0,7)],[0, 1, 2, 4, 5, 6, 7],195428352⟩

private def saved125 : Saved ledger ranks :=
  Saved.insert pos123 checked123 (Saved.insert pos124 checked124 (Saved.empty ledger ranks))

private theorem checked125 : pos125.Tested ledger ranks :=
  saved125.completes pos125 (by kernel_check_true)

private def pos126 : SearchPosition := ⟨6,9,[(3,0,5),(1,0,2)],[0, 2, 4, 5, 6, 7],405798912⟩

private theorem checked126 : pos126.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos127 : SearchPosition := ⟨6,9,[(3,0,5),(1,0,1)],[0, 2, 4, 5, 6, 7],388104192⟩

private theorem checked127 : pos127.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos128 : SearchPosition := ⟨7,9,[(3,0,5)],[0, 1, 2, 4, 5, 6, 7],195428352⟩

private def saved128 : Saved ledger ranks :=
  Saved.insert pos126 checked126 (Saved.insert pos127 checked127 (Saved.empty ledger ranks))

private theorem checked128 : pos128.Tested ledger ranks :=
  saved128.completes pos128 (by kernel_check_true)

private def pos129 : SearchPosition := ⟨6,10,[(3,9,1),(1,0,2)],[0, 2, 4, 5, 6, 7],395968512⟩

private theorem checked129 : pos129.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos130 : SearchPosition := ⟨7,10,[(3,9,1)],[0, 1, 2, 4, 5, 6, 7],171835392⟩

private def saved130 : Saved ledger ranks :=
  Saved.insert pos129 checked129 (Saved.empty ledger ranks)

private theorem checked130 : pos130.Tested ledger ranks :=
  saved130.completes pos130 (by kernel_check_true)

private def pos131 : SearchPosition := ⟨6,9,[(3,6,1),(1,0,2)],[0, 2, 4, 5, 6, 7],395968512⟩

private theorem checked131 : pos131.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos132 : SearchPosition := ⟨7,9,[(3,6,1)],[0, 1, 2, 4, 5, 6, 7],171835392⟩

private def saved132 : Saved ledger ranks :=
  Saved.insert pos131 checked131 (Saved.empty ledger ranks)

private theorem checked132 : pos132.Tested ledger ranks :=
  saved132.completes pos132 (by kernel_check_true)

private def pos133 : SearchPosition := ⟨6,9,[(3,4,1),(1,0,2)],[0, 2, 4, 5, 6, 7],395968512⟩

private theorem checked133 : pos133.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos134 : SearchPosition := ⟨7,9,[(3,4,1)],[0, 1, 2, 4, 5, 6, 7],171835392⟩

private def saved134 : Saved ledger ranks :=
  Saved.insert pos133 checked133 (Saved.empty ledger ranks)

private theorem checked134 : pos134.Tested ledger ranks :=
  saved134.completes pos134 (by kernel_check_true)

private def pos135 : SearchPosition := ⟨6,9,[(3,3,1),(1,0,2)],[0, 2, 4, 5, 6, 7],395968512⟩

private theorem checked135 : pos135.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos136 : SearchPosition := ⟨7,9,[(3,3,1)],[0, 1, 2, 4, 5, 6, 7],171835392⟩

private def saved136 : Saved ledger ranks :=
  Saved.insert pos135 checked135 (Saved.empty ledger ranks)

private theorem checked136 : pos136.Tested ledger ranks :=
  saved136.completes pos136 (by kernel_check_true)

private def pos137 : SearchPosition := ⟨7,9,[(3,2,1)],[0, 1, 2, 4, 5, 6, 7],171835392⟩

private theorem checked137 : pos137.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos138 : SearchPosition := ⟨6,9,[(3,8,1),(4,1,3)],[0, 1, 2, 5, 6, 7],388104192⟩

private theorem checked138 : pos138.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos139 : SearchPosition := ⟨7,9,[(3,8,1)],[0, 1, 2, 4, 5, 6, 7],156106752⟩

private def saved139 : Saved ledger ranks :=
  Saved.insert pos138 checked138 (Saved.empty ledger ranks)

private theorem checked139 : pos139.Tested ledger ranks :=
  saved139.completes pos139 (by kernel_check_true)

private def pos140 : SearchPosition := ⟨6,9,[(3,7,1),(4,1,3)],[0, 1, 2, 5, 6, 7],388104192⟩

private theorem checked140 : pos140.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos141 : SearchPosition := ⟨7,9,[(3,7,1)],[0, 1, 2, 4, 5, 6, 7],156106752⟩

private def saved141 : Saved ledger ranks :=
  Saved.insert pos140 checked140 (Saved.empty ledger ranks)

private theorem checked141 : pos141.Tested ledger ranks :=
  saved141.completes pos141 (by kernel_check_true)

private def pos142 : SearchPosition := ⟨6,9,[(3,5,1),(4,1,3)],[0, 1, 2, 5, 6, 7],388104192⟩

private theorem checked142 : pos142.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos143 : SearchPosition := ⟨7,9,[(3,5,1)],[0, 1, 2, 4, 5, 6, 7],156106752⟩

private def saved143 : Saved ledger ranks :=
  Saved.insert pos142 checked142 (Saved.empty ledger ranks)

private theorem checked143 : pos143.Tested ledger ranks :=
  saved143.completes pos143 (by kernel_check_true)

private def saved144 : Saved ledger ranks :=
  Saved.insert pos98 checked98 (Saved.insert pos105 checked105 (Saved.insert pos110 checked110 (Saved.insert pos113 checked113 (Saved.insert pos116 checked116 (Saved.insert pos119 checked119 (Saved.insert pos122 checked122 (Saved.insert pos125 checked125 (Saved.insert pos128 checked128 (Saved.insert pos130 checked130 (Saved.insert pos132 checked132 (Saved.insert pos134 checked134 (Saved.insert pos136 checked136 (Saved.insert pos137 checked137 (Saved.insert pos139 checked139 (Saved.insert pos141 checked141 (Saved.insert pos143 checked143 (Saved.empty ledger ranks)))))))))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved144.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row0024
