import Levine.ResidualTransfers.Data0006

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 6. -/
namespace Levine.BookPair.ResidualTransfers.Row0006

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨4,10,[(1,0,1),(7,0,4),(4,1,4),(3,0,2)],[0, 2, 5, 6],897122304⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,4),(4,1,4)],[0, 2, 3, 5, 6],685768704⟩

private def saved1 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.empty ledger ranks)

private theorem checked1 : pos1.Tested ledger ranks :=
  saved1.completes pos1 (by kernel_check_true)

private def pos2 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,4),(4,1,3)],[0, 2, 3, 5, 6],651952128⟩

private theorem checked2 : pos2.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos3 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,4),(4,1,2)],[0, 2, 3, 5, 6],651952128⟩

private theorem checked3 : pos3.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos4 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,4)],[0, 2, 3, 4, 5, 6],465764352⟩

private def saved4 : Saved ledger ranks :=
  Saved.insert pos1 checked1 (Saved.insert pos2 checked2 (Saved.insert pos3 checked3 (Saved.empty ledger ranks)))

private theorem checked4 : pos4.Tested ledger ranks :=
  saved4.completes pos4 (by kernel_check_true)

private def pos5 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,3),(4,1,4)],[0, 2, 3, 5, 6],651558912⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,3),(4,1,3)],[0, 2, 3, 5, 6],640548864⟩

private theorem checked6 : pos6.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos7 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,3)],[0, 2, 3, 4, 5, 6],432340992⟩

private def saved7 : Saved ledger ranks :=
  Saved.insert pos5 checked5 (Saved.insert pos6 checked6 (Saved.empty ledger ranks))

private theorem checked7 : pos7.Tested ledger ranks :=
  saved7.completes pos7 (by kernel_check_true)

private def pos8 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,2),(4,1,4)],[0, 2, 3, 5, 6],651558912⟩

private theorem checked8 : pos8.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos9 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,2),(4,1,2)],[0, 2, 3, 5, 6],640548864⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,2)],[0, 2, 3, 4, 5, 6],432340992⟩

private def saved10 : Saved ledger ranks :=
  Saved.insert pos8 checked8 (Saved.insert pos9 checked9 (Saved.empty ledger ranks))

private theorem checked10 : pos10.Tested ledger ranks :=
  saved10.completes pos10 (by kernel_check_true)

private def pos11 : SearchPosition := ⟨6,11,[(1,0,1),(7,0,10)],[0, 2, 3, 4, 5, 6],423002112⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,9)],[0, 2, 3, 4, 5, 6],419561472⟩

private theorem checked12 : pos12.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos13 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,6)],[0, 2, 3, 4, 5, 6],419561472⟩

private theorem checked13 : pos13.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos14 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,8)],[0, 2, 3, 4, 5, 6],415629312⟩

private theorem checked14 : pos14.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos15 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,7)],[0, 2, 3, 4, 5, 6],415629312⟩

private theorem checked15 : pos15.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos16 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,5)],[0, 2, 3, 4, 5, 6],415629312⟩

private theorem checked16 : pos16.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos17 : SearchPosition := ⟨7,10,[(1,0,1)],[0, 2, 3, 4, 5, 6, 7],240648192⟩

private def saved17 : Saved ledger ranks :=
  Saved.insert pos4 checked4 (Saved.insert pos7 checked7 (Saved.insert pos10 checked10 (Saved.insert pos11 checked11 (Saved.insert pos12 checked12 (Saved.insert pos13 checked13 (Saved.insert pos14 checked14 (Saved.insert pos15 checked15 (Saved.insert pos16 checked16 (Saved.empty ledger ranks)))))))))

private theorem checked17 : pos17.Tested ledger ranks :=
  saved17.completes pos17 (by kernel_check_true)

private def pos18 : SearchPosition := ⟨5,10,[(1,0,3),(4,1,4),(7,0,4)],[0, 2, 3, 5, 6],655294464⟩

private theorem checked18 : pos18.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos19 : SearchPosition := ⟨6,10,[(1,0,3),(4,1,4)],[0, 2, 3, 5, 6, 7],431357952⟩

private def saved19 : Saved ledger ranks :=
  Saved.insert pos18 checked18 (Saved.empty ledger ranks)

private theorem checked19 : pos19.Tested ledger ranks :=
  saved19.completes pos19 (by kernel_check_true)

private def pos20 : SearchPosition := ⟨6,10,[(1,0,3),(4,1,3)],[0, 2, 3, 5, 6, 7],431357952⟩

private theorem checked20 : pos20.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos21 : SearchPosition := ⟨5,10,[(1,0,3),(4,1,2),(7,0,2)],[0, 2, 3, 5, 6],671023104⟩

private theorem checked21 : pos21.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos22 : SearchPosition := ⟨6,10,[(1,0,3),(4,1,2)],[0, 2, 3, 5, 6, 7],451018752⟩

private def saved22 : Saved ledger ranks :=
  Saved.insert pos21 checked21 (Saved.empty ledger ranks)

private theorem checked22 : pos22.Tested ledger ranks :=
  saved22.completes pos22 (by kernel_check_true)

private def pos23 : SearchPosition := ⟨6,11,[(1,0,3),(4,1,10)],[0, 2, 3, 5, 6, 7],414154752⟩

private theorem checked23 : pos23.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos24 : SearchPosition := ⟨6,10,[(1,0,3),(4,1,9)],[0, 2, 3, 5, 6, 7],410714112⟩

private theorem checked24 : pos24.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos25 : SearchPosition := ⟨6,10,[(1,0,3),(4,1,6)],[0, 2, 3, 5, 6, 7],410714112⟩

private theorem checked25 : pos25.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos26 : SearchPosition := ⟨6,10,[(1,0,3),(4,1,8)],[0, 2, 3, 5, 6, 7],407764992⟩

private theorem checked26 : pos26.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos27 : SearchPosition := ⟨6,10,[(1,0,3),(4,1,7)],[0, 2, 3, 5, 6, 7],407764992⟩

private theorem checked27 : pos27.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos28 : SearchPosition := ⟨6,10,[(1,0,3),(4,1,5)],[0, 2, 3, 5, 6, 7],407764992⟩

private theorem checked28 : pos28.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos29 : SearchPosition := ⟨7,10,[(1,0,3)],[0, 2, 3, 4, 5, 6, 7],229834752⟩

private def saved29 : Saved ledger ranks :=
  Saved.insert pos19 checked19 (Saved.insert pos20 checked20 (Saved.insert pos22 checked22 (Saved.insert pos23 checked23 (Saved.insert pos24 checked24 (Saved.insert pos25 checked25 (Saved.insert pos26 checked26 (Saved.insert pos27 checked27 (Saved.insert pos28 checked28 (Saved.empty ledger ranks)))))))))

private theorem checked29 : pos29.Tested ledger ranks :=
  saved29.completes pos29 (by kernel_check_true)

private def pos30 : SearchPosition := ⟨5,10,[(1,0,2),(4,1,4),(7,0,4)],[0, 2, 3, 5, 6],655294464⟩

private theorem checked30 : pos30.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos31 : SearchPosition := ⟨6,10,[(1,0,2),(4,1,4)],[0, 2, 3, 5, 6, 7],431357952⟩

private def saved31 : Saved ledger ranks :=
  Saved.insert pos30 checked30 (Saved.empty ledger ranks)

private theorem checked31 : pos31.Tested ledger ranks :=
  saved31.completes pos31 (by kernel_check_true)

private def pos32 : SearchPosition := ⟨4,10,[(1,0,2),(4,1,3),(7,0,3),(3,0,1)],[0, 2, 5, 6],897122304⟩

private theorem checked32 : pos32.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos33 : SearchPosition := ⟨5,10,[(1,0,2),(4,1,3),(7,0,3)],[0, 2, 3, 5, 6],671023104⟩

private def saved33 : Saved ledger ranks :=
  Saved.insert pos32 checked32 (Saved.empty ledger ranks)

private theorem checked33 : pos33.Tested ledger ranks :=
  saved33.completes pos33 (by kernel_check_true)

private def pos34 : SearchPosition := ⟨6,10,[(1,0,2),(4,1,3)],[0, 2, 3, 5, 6, 7],451018752⟩

private def saved34 : Saved ledger ranks :=
  Saved.insert pos33 checked33 (Saved.empty ledger ranks)

private theorem checked34 : pos34.Tested ledger ranks :=
  saved34.completes pos34 (by kernel_check_true)

private def pos35 : SearchPosition := ⟨6,10,[(1,0,2),(4,1,2)],[0, 2, 3, 5, 6, 7],431357952⟩

private theorem checked35 : pos35.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos36 : SearchPosition := ⟨6,11,[(1,0,2),(4,1,10)],[0, 2, 3, 5, 6, 7],414154752⟩

private theorem checked36 : pos36.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos37 : SearchPosition := ⟨6,10,[(1,0,2),(4,1,9)],[0, 2, 3, 5, 6, 7],410714112⟩

private theorem checked37 : pos37.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos38 : SearchPosition := ⟨6,10,[(1,0,2),(4,1,6)],[0, 2, 3, 5, 6, 7],410714112⟩

private theorem checked38 : pos38.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos39 : SearchPosition := ⟨6,10,[(1,0,2),(4,1,8)],[0, 2, 3, 5, 6, 7],407764992⟩

private theorem checked39 : pos39.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos40 : SearchPosition := ⟨6,10,[(1,0,2),(4,1,7)],[0, 2, 3, 5, 6, 7],407764992⟩

private theorem checked40 : pos40.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos41 : SearchPosition := ⟨6,10,[(1,0,2),(4,1,5)],[0, 2, 3, 5, 6, 7],407764992⟩

private theorem checked41 : pos41.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos42 : SearchPosition := ⟨7,10,[(1,0,2)],[0, 2, 3, 4, 5, 6, 7],229834752⟩

private def saved42 : Saved ledger ranks :=
  Saved.insert pos31 checked31 (Saved.insert pos34 checked34 (Saved.insert pos35 checked35 (Saved.insert pos36 checked36 (Saved.insert pos37 checked37 (Saved.insert pos38 checked38 (Saved.insert pos39 checked39 (Saved.insert pos40 checked40 (Saved.insert pos41 checked41 (Saved.empty ledger ranks)))))))))

private theorem checked42 : pos42.Tested ledger ranks :=
  saved42.completes pos42 (by kernel_check_true)

private def pos43 : SearchPosition := ⟨7,10,[(1,0,4)],[0, 2, 3, 4, 5, 6, 7],214106112⟩

private theorem checked43 : pos43.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos44 : SearchPosition := ⟨6,11,[(1,0,10),(4,1,4)],[0, 2, 3, 5, 6, 7],406781952⟩

private theorem checked44 : pos44.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos45 : SearchPosition := ⟨6,11,[(1,0,10),(4,1,3)],[0, 2, 3, 5, 6, 7],413171712⟩

private theorem checked45 : pos45.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos46 : SearchPosition := ⟨6,11,[(1,0,10),(4,1,2)],[0, 2, 3, 5, 6, 7],413171712⟩

private theorem checked46 : pos46.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos47 : SearchPosition := ⟨7,11,[(1,0,10)],[0, 2, 3, 4, 5, 6, 7],212631552⟩

private def saved47 : Saved ledger ranks :=
  Saved.insert pos44 checked44 (Saved.insert pos45 checked45 (Saved.insert pos46 checked46 (Saved.empty ledger ranks)))

private theorem checked47 : pos47.Tested ledger ranks :=
  saved47.completes pos47 (by kernel_check_true)

private def pos48 : SearchPosition := ⟨6,10,[(1,0,9),(4,1,4)],[0, 2, 3, 5, 6, 7],404815872⟩

private theorem checked48 : pos48.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos49 : SearchPosition := ⟨6,10,[(1,0,9),(4,1,3)],[0, 2, 3, 5, 6, 7],410714112⟩

private theorem checked49 : pos49.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos50 : SearchPosition := ⟨6,10,[(1,0,9),(4,1,2)],[0, 2, 3, 5, 6, 7],410714112⟩

private theorem checked50 : pos50.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos51 : SearchPosition := ⟨7,10,[(1,0,9)],[0, 2, 3, 4, 5, 6, 7],210173952⟩

private def saved51 : Saved ledger ranks :=
  Saved.insert pos48 checked48 (Saved.insert pos49 checked49 (Saved.insert pos50 checked50 (Saved.empty ledger ranks)))

private theorem checked51 : pos51.Tested ledger ranks :=
  saved51.completes pos51 (by kernel_check_true)

private def pos52 : SearchPosition := ⟨6,10,[(1,0,6),(4,1,4)],[0, 2, 3, 5, 6, 7],404815872⟩

private theorem checked52 : pos52.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos53 : SearchPosition := ⟨6,10,[(1,0,6),(4,1,3)],[0, 2, 3, 5, 6, 7],410714112⟩

private theorem checked53 : pos53.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos54 : SearchPosition := ⟨6,10,[(1,0,6),(4,1,2)],[0, 2, 3, 5, 6, 7],410714112⟩

private theorem checked54 : pos54.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos55 : SearchPosition := ⟨7,10,[(1,0,6)],[0, 2, 3, 4, 5, 6, 7],210173952⟩

private def saved55 : Saved ledger ranks :=
  Saved.insert pos52 checked52 (Saved.insert pos53 checked53 (Saved.insert pos54 checked54 (Saved.empty ledger ranks)))

private theorem checked55 : pos55.Tested ledger ranks :=
  saved55.completes pos55 (by kernel_check_true)

private def pos56 : SearchPosition := ⟨6,10,[(1,0,7),(4,1,4)],[0, 2, 3, 5, 6, 7],401866752⟩

private theorem checked56 : pos56.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos57 : SearchPosition := ⟨6,10,[(1,0,7),(4,1,3)],[0, 2, 3, 5, 6, 7],407764992⟩

private theorem checked57 : pos57.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos58 : SearchPosition := ⟨6,10,[(1,0,7),(4,1,2)],[0, 2, 3, 5, 6, 7],407764992⟩

private theorem checked58 : pos58.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos59 : SearchPosition := ⟨7,10,[(1,0,7)],[0, 2, 3, 4, 5, 6, 7],206241792⟩

private def saved59 : Saved ledger ranks :=
  Saved.insert pos56 checked56 (Saved.insert pos57 checked57 (Saved.insert pos58 checked58 (Saved.empty ledger ranks)))

private theorem checked59 : pos59.Tested ledger ranks :=
  saved59.completes pos59 (by kernel_check_true)

private def pos60 : SearchPosition := ⟨6,10,[(1,0,5),(4,1,4)],[0, 2, 3, 5, 6, 7],401866752⟩

private theorem checked60 : pos60.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos61 : SearchPosition := ⟨6,10,[(1,0,5),(4,1,3)],[0, 2, 3, 5, 6, 7],407764992⟩

private theorem checked61 : pos61.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos62 : SearchPosition := ⟨6,10,[(1,0,5),(4,1,2)],[0, 2, 3, 5, 6, 7],407764992⟩

private theorem checked62 : pos62.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos63 : SearchPosition := ⟨7,10,[(1,0,5)],[0, 2, 3, 4, 5, 6, 7],206241792⟩

private def saved63 : Saved ledger ranks :=
  Saved.insert pos60 checked60 (Saved.insert pos61 checked61 (Saved.insert pos62 checked62 (Saved.empty ledger ranks)))

private theorem checked63 : pos63.Tested ledger ranks :=
  saved63.completes pos63 (by kernel_check_true)

private def pos64 : SearchPosition := ⟨6,10,[(1,0,8),(4,1,4)],[0, 2, 3, 5, 6, 7],399900672⟩

private theorem checked64 : pos64.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos65 : SearchPosition := ⟨6,10,[(1,0,8),(4,1,3)],[0, 2, 3, 5, 6, 7],405798912⟩

private theorem checked65 : pos65.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos66 : SearchPosition := ⟨6,10,[(1,0,8),(4,1,2)],[0, 2, 3, 5, 6, 7],405798912⟩

private theorem checked66 : pos66.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos67 : SearchPosition := ⟨7,10,[(1,0,8)],[0, 2, 3, 4, 5, 6, 7],204275712⟩

private def saved67 : Saved ledger ranks :=
  Saved.insert pos64 checked64 (Saved.insert pos65 checked65 (Saved.insert pos66 checked66 (Saved.empty ledger ranks)))

private theorem checked67 : pos67.Tested ledger ranks :=
  saved67.completes pos67 (by kernel_check_true)

private def saved68 : Saved ledger ranks :=
  Saved.insert pos17 checked17 (Saved.insert pos29 checked29 (Saved.insert pos42 checked42 (Saved.insert pos43 checked43 (Saved.insert pos47 checked47 (Saved.insert pos51 checked51 (Saved.insert pos55 checked55 (Saved.insert pos59 checked59 (Saved.insert pos63 checked63 (Saved.insert pos67 checked67 (Saved.empty ledger ranks))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved68.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row0006
