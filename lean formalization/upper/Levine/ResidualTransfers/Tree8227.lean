import Levine.ResidualTransfers.Data8227

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 8227. -/
namespace Levine.BookPair.ResidualTransfers.Row8227

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨3,10,[(1,0,4),(7,0,6),(2,1,3),(4,1,5),(6,1,7)],[0, 3, 5],1128579072⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨3,10,[(1,0,4),(7,0,6),(2,1,3),(4,1,5),(6,1,9)],[0, 3, 5],1107197952⟩

private theorem checked1 : pos1.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos2 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,6),(2,1,3),(4,1,5)],[0, 3, 5, 6],932339712⟩

private def saved2 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.insert pos1 checked1 (Saved.empty ledger ranks))

private theorem checked2 : pos2.Tested ledger ranks :=
  saved2.completes pos2 (by kernel_check_true)

private def pos3 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,6),(2,1,3),(4,1,0)],[0, 3, 5, 6],878702592⟩

private theorem checked3 : pos3.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos4 : SearchPosition := ⟨4,11,[(1,0,4),(7,0,6),(2,1,3),(4,1,10)],[0, 3, 5, 6],881805312⟩

private theorem checked4 : pos4.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos5 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,6),(2,1,3),(4,1,8)],[0, 3, 5, 6],877596672⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,6),(2,1,3),(4,1,6)],[0, 3, 5, 6],877412352⟩

private theorem checked6 : pos6.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos7 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,6),(2,1,3),(4,1,4)],[0, 3, 5, 6],877412352⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,6),(2,1,3),(4,1,2)],[0, 3, 5, 6],877596672⟩

private theorem checked8 : pos8.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos9 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,6),(2,1,3),(4,1,9)],[0, 3, 5, 6],874887168⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,1,3)],[0, 3, 4, 5, 6],715702272⟩

private def saved10 : Saved ledger ranks :=
  Saved.insert pos2 checked2 (Saved.insert pos3 checked3 (Saved.insert pos4 checked4 (Saved.insert pos5 checked5 (Saved.insert pos6 checked6 (Saved.insert pos7 checked7 (Saved.insert pos8 checked8 (Saved.insert pos9 checked9 (Saved.empty ledger ranks))))))))

private theorem checked10 : pos10.Tested ledger ranks :=
  saved10.completes pos10 (by kernel_check_true)

private def pos11 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,6),(2,1,7),(6,1,7)],[0, 3, 4, 5],872804352⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,1,7)],[0, 3, 4, 5, 6],665935872⟩

private def saved12 : Saved ledger ranks :=
  Saved.insert pos11 checked11 (Saved.empty ledger ranks)

private theorem checked12 : pos12.Tested ledger ranks :=
  saved12.completes pos12 (by kernel_check_true)

private def pos13 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,6),(2,1,0),(6,1,7)],[0, 3, 4, 5],866906112⟩

private theorem checked13 : pos13.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos14 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,1,0)],[0, 3, 4, 5, 6],659607552⟩

private def saved14 : Saved ledger ranks :=
  Saved.insert pos13 checked13 (Saved.empty ledger ranks)

private theorem checked14 : pos14.Tested ledger ranks :=
  saved14.completes pos14 (by kernel_check_true)

private def pos15 : SearchPosition := ⟨4,11,[(1,0,4),(7,0,6),(2,1,10),(6,1,7)],[0, 3, 4, 5],872036352⟩

private theorem checked15 : pos15.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos16 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,6),(2,1,10)],[0, 3, 4, 5, 6],664891392⟩

private def saved16 : Saved ledger ranks :=
  Saved.insert pos15 checked15 (Saved.empty ledger ranks)

private theorem checked16 : pos16.Tested ledger ranks :=
  saved16.completes pos16 (by kernel_check_true)

private def pos17 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,6),(2,1,8),(6,1,7)],[0, 3, 4, 5],868749312⟩

private theorem checked17 : pos17.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos18 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,1,8)],[0, 3, 4, 5, 6],661327872⟩

private def saved18 : Saved ledger ranks :=
  Saved.insert pos17 checked17 (Saved.empty ledger ranks)

private theorem checked18 : pos18.Tested ledger ranks :=
  saved18.completes pos18 (by kernel_check_true)

private def pos19 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,6),(2,1,6),(6,1,7)],[0, 3, 4, 5],868749312⟩

private theorem checked19 : pos19.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos20 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,1,6)],[0, 3, 4, 5, 6],660774912⟩

private def saved20 : Saved ledger ranks :=
  Saved.insert pos19 checked19 (Saved.empty ledger ranks)

private theorem checked20 : pos20.Tested ledger ranks :=
  saved20.completes pos20 (by kernel_check_true)

private def pos21 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,6),(2,1,4),(6,1,7)],[0, 3, 4, 5],868749312⟩

private theorem checked21 : pos21.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos22 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,1,4)],[0, 3, 4, 5, 6],660774912⟩

private def saved22 : Saved ledger ranks :=
  Saved.insert pos21 checked21 (Saved.empty ledger ranks)

private theorem checked22 : pos22.Tested ledger ranks :=
  saved22.completes pos22 (by kernel_check_true)

private def pos23 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,6),(2,1,2),(6,1,7)],[0, 3, 4, 5],868749312⟩

private theorem checked23 : pos23.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos24 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,1,2)],[0, 3, 4, 5, 6],661327872⟩

private def saved24 : Saved ledger ranks :=
  Saved.insert pos23 checked23 (Saved.empty ledger ranks)

private theorem checked24 : pos24.Tested ledger ranks :=
  saved24.completes pos24 (by kernel_check_true)

private def pos25 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,1,5)],[0, 3, 4, 5, 6],657948672⟩

private theorem checked25 : pos25.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos26 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,1,9)],[0, 3, 4, 5, 6],660897792⟩

private theorem checked26 : pos26.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos27 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,6),(2,10,3)],[0, 3, 4, 5, 6],614172672⟩

private theorem checked27 : pos27.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos28 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,9,3)],[0, 3, 4, 5, 6],613343232⟩

private theorem checked28 : pos28.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos29 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,7,3)],[0, 3, 4, 5, 6],607137792⟩

private theorem checked29 : pos29.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos30 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,5,3)],[0, 3, 4, 5, 6],604680192⟩

private theorem checked30 : pos30.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos31 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,8,3)],[0, 3, 4, 5, 6],606339072⟩

private theorem checked31 : pos31.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos32 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,6,3)],[0, 3, 4, 5, 6],607137792⟩

private theorem checked32 : pos32.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos33 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,4,3)],[0, 3, 4, 5, 6],607137792⟩

private theorem checked33 : pos33.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos34 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,2,3)],[0, 3, 4, 5, 6],606339072⟩

private theorem checked34 : pos34.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos35 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,6)],[0, 2, 3, 4, 5, 6],487391232⟩

private def saved35 : Saved ledger ranks :=
  Saved.insert pos10 checked10 (Saved.insert pos12 checked12 (Saved.insert pos14 checked14 (Saved.insert pos16 checked16 (Saved.insert pos18 checked18 (Saved.insert pos20 checked20 (Saved.insert pos22 checked22 (Saved.insert pos24 checked24 (Saved.insert pos25 checked25 (Saved.insert pos26 checked26 (Saved.insert pos27 checked27 (Saved.insert pos28 checked28 (Saved.insert pos29 checked29 (Saved.insert pos30 checked30 (Saved.insert pos31 checked31 (Saved.insert pos32 checked32 (Saved.insert pos33 checked33 (Saved.insert pos34 checked34 (Saved.empty ledger ranks))))))))))))))))))

private theorem checked35 : pos35.Tested ledger ranks :=
  saved35.completes pos35 (by kernel_check_true)

private def pos36 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,1),(6,1,7),(3,0,2)],[0, 2, 4, 5],880238592⟩

private theorem checked36 : pos36.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos37 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,1),(6,1,7)],[0, 2, 3, 4, 5],658132992⟩

private def saved37 : Saved ledger ranks :=
  Saved.insert pos36 checked36 (Saved.empty ledger ranks)

private theorem checked37 : pos37.Tested ledger ranks :=
  saved37.completes pos37 (by kernel_check_true)

private def pos38 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,1),(6,1,9)],[0, 2, 3, 4, 5],642465792⟩

private theorem checked38 : pos38.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos39 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,1),(6,1,10)],[0, 2, 3, 4, 5],622138368⟩

private theorem checked39 : pos39.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos40 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,1),(6,1,5)],[0, 2, 3, 4, 5],622854144⟩

private theorem checked40 : pos40.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos41 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,1),(6,1,3)],[0, 2, 3, 4, 5],622854144⟩

private theorem checked41 : pos41.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos42 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,1),(6,1,8)],[0, 2, 3, 4, 5],611770368⟩

private theorem checked42 : pos42.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos43 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,1),(6,1,6)],[0, 2, 3, 4, 5],619782144⟩

private theorem checked43 : pos43.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos44 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,1),(6,1,4)],[0, 2, 3, 4, 5],622239744⟩

private theorem checked44 : pos44.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos45 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,1),(6,1,2)],[0, 2, 3, 4, 5],611770368⟩

private theorem checked45 : pos45.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos46 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,1)],[0, 2, 3, 4, 5, 6],442294272⟩

private def saved46 : Saved ledger ranks :=
  Saved.insert pos37 checked37 (Saved.insert pos38 checked38 (Saved.insert pos39 checked39 (Saved.insert pos40 checked40 (Saved.insert pos41 checked41 (Saved.insert pos42 checked42 (Saved.insert pos43 checked43 (Saved.insert pos44 checked44 (Saved.insert pos45 checked45 (Saved.empty ledger ranks)))))))))

private theorem checked46 : pos46.Tested ledger ranks :=
  saved46.completes pos46 (by kernel_check_true)

private def pos47 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,9),(6,1,7),(3,0,2)],[0, 2, 4, 5],880730112⟩

private theorem checked47 : pos47.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos48 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(6,1,7)],[0, 2, 3, 4, 5],657457152⟩

private def saved48 : Saved ledger ranks :=
  Saved.insert pos47 checked47 (Saved.empty ledger ranks)

private theorem checked48 : pos48.Tested ledger ranks :=
  saved48.completes pos48 (by kernel_check_true)

private def pos49 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(6,1,9)],[0, 2, 3, 4, 5],641851392⟩

private theorem checked49 : pos49.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos50 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,9),(6,1,10)],[0, 2, 3, 4, 5],622467072⟩

private theorem checked50 : pos50.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos51 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(6,1,5)],[0, 2, 3, 4, 5],623566848⟩

private theorem checked51 : pos51.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos52 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(6,1,3)],[0, 2, 3, 4, 5],623566848⟩

private theorem checked52 : pos52.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos53 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(6,1,8)],[0, 2, 3, 4, 5],615616512⟩

private theorem checked53 : pos53.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos54 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(6,1,6)],[0, 2, 3, 4, 5],616439808⟩

private theorem checked54 : pos54.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos55 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(6,1,4)],[0, 2, 3, 4, 5],619051008⟩

private theorem checked55 : pos55.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos56 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(6,1,2)],[0, 2, 3, 4, 5],615616512⟩

private theorem checked56 : pos56.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos57 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,9)],[0, 2, 3, 4, 5, 6],437440512⟩

private def saved57 : Saved ledger ranks :=
  Saved.insert pos48 checked48 (Saved.insert pos49 checked49 (Saved.insert pos50 checked50 (Saved.insert pos51 checked51 (Saved.insert pos52 checked52 (Saved.insert pos53 checked53 (Saved.insert pos54 checked54 (Saved.insert pos55 checked55 (Saved.insert pos56 checked56 (Saved.empty ledger ranks)))))))))

private theorem checked57 : pos57.Tested ledger ranks :=
  saved57.completes pos57 (by kernel_check_true)

private def pos58 : SearchPosition := ⟨4,11,[(1,0,4),(7,0,10),(6,1,7),(3,0,2)],[0, 2, 4, 5],882020352⟩

private theorem checked58 : pos58.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos59 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(6,1,7)],[0, 2, 3, 4, 5],658286592⟩

private def saved59 : Saved ledger ranks :=
  Saved.insert pos58 checked58 (Saved.empty ledger ranks)

private theorem checked59 : pos59.Tested ledger ranks :=
  saved59.completes pos59 (by kernel_check_true)

private def pos60 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(6,1,9)],[0, 2, 3, 4, 5],646060032⟩

private theorem checked60 : pos60.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos61 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(6,1,10)],[0, 2, 3, 4, 5],616823808⟩

private theorem checked61 : pos61.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos62 : SearchPosition := ⟨5,12,[(1,0,4),(7,0,10),(6,1,11)],[0, 2, 3, 4, 5],621116928⟩

private theorem checked62 : pos62.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos63 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(6,1,5)],[0, 2, 3, 4, 5],622030848⟩

private theorem checked63 : pos63.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos64 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(6,1,3)],[0, 2, 3, 4, 5],622030848⟩

private theorem checked64 : pos64.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos65 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(6,1,8)],[0, 2, 3, 4, 5],614197248⟩

private theorem checked65 : pos65.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos66 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(6,1,6)],[0, 2, 3, 4, 5],617269248⟩

private theorem checked66 : pos66.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos67 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(6,1,4)],[0, 2, 3, 4, 5],613106688⟩

private theorem checked67 : pos67.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos68 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(6,1,2)],[0, 2, 3, 4, 5],614197248⟩

private theorem checked68 : pos68.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos69 : SearchPosition := ⟨6,11,[(1,0,4),(7,0,10)],[0, 2, 3, 4, 5, 6],443768832⟩

private def saved69 : Saved ledger ranks :=
  Saved.insert pos59 checked59 (Saved.insert pos60 checked60 (Saved.insert pos61 checked61 (Saved.insert pos62 checked62 (Saved.insert pos63 checked63 (Saved.insert pos64 checked64 (Saved.insert pos65 checked65 (Saved.insert pos66 checked66 (Saved.insert pos67 checked67 (Saved.insert pos68 checked68 (Saved.empty ledger ranks))))))))))

private theorem checked69 : pos69.Tested ledger ranks :=
  saved69.completes pos69 (by kernel_check_true)

private def pos70 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,8),(6,1,7),(3,0,2)],[0, 2, 4, 5],880668672⟩

private theorem checked70 : pos70.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos71 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,8),(6,1,7)],[0, 2, 3, 4, 5],658624512⟩

private def saved71 : Saved ledger ranks :=
  Saved.insert pos70 checked70 (Saved.empty ledger ranks)

private theorem checked71 : pos71.Tested ledger ranks :=
  saved71.completes pos71 (by kernel_check_true)

private def pos72 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,8),(6,1,9)],[0, 2, 3, 4, 5],647442432⟩

private theorem checked72 : pos72.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos73 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,8),(6,1,10)],[0, 2, 3, 4, 5],621539328⟩

private theorem checked73 : pos73.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos74 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,8),(6,1,3)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked74 : pos74.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos75 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,8),(6,1,6)],[0, 2, 3, 4, 5],617693184⟩

private theorem checked75 : pos75.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos76 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,8),(6,1,2)],[0, 2, 3, 4, 5],614750208⟩

private theorem checked76 : pos76.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos77 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,8)],[0, 2, 3, 4, 5, 6],441987072⟩

private def saved77 : Saved ledger ranks :=
  Saved.insert pos71 checked71 (Saved.insert pos72 checked72 (Saved.insert pos73 checked73 (Saved.insert pos74 checked74 (Saved.insert pos75 checked75 (Saved.insert pos76 checked76 (Saved.empty ledger ranks))))))

private theorem checked77 : pos77.Tested ledger ranks :=
  saved77.completes pos77 (by kernel_check_true)

private def pos78 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,2),(6,1,7),(3,0,2)],[0, 2, 4, 5],875507712⟩

private theorem checked78 : pos78.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos79 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,2),(6,1,7)],[0, 2, 3, 4, 5],658624512⟩

private def saved79 : Saved ledger ranks :=
  Saved.insert pos78 checked78 (Saved.empty ledger ranks)

private theorem checked79 : pos79.Tested ledger ranks :=
  saved79.completes pos79 (by kernel_check_true)

private def pos80 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,2),(6,1,9)],[0, 2, 3, 4, 5],647442432⟩

private theorem checked80 : pos80.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos81 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,2),(6,1,10)],[0, 2, 3, 4, 5],621539328⟩

private theorem checked81 : pos81.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos82 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,2),(6,1,5)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked82 : pos82.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos83 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,2),(6,1,3)],[0, 2, 3, 4, 5],623960064⟩

private theorem checked83 : pos83.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos84 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,2),(6,1,8)],[0, 2, 3, 4, 5],614750208⟩

private theorem checked84 : pos84.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos85 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,2),(6,1,6)],[0, 2, 3, 4, 5],617693184⟩

private theorem checked85 : pos85.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos86 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,2),(6,1,4)],[0, 2, 3, 4, 5],611303424⟩

private theorem checked86 : pos86.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos87 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,2),(6,1,2)],[0, 2, 3, 4, 5],610326528⟩

private theorem checked87 : pos87.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos88 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,2)],[0, 2, 3, 4, 5, 6],441987072⟩

private def saved88 : Saved ledger ranks :=
  Saved.insert pos79 checked79 (Saved.insert pos80 checked80 (Saved.insert pos81 checked81 (Saved.insert pos82 checked82 (Saved.insert pos83 checked83 (Saved.insert pos84 checked84 (Saved.insert pos85 checked85 (Saved.insert pos86 checked86 (Saved.insert pos87 checked87 (Saved.empty ledger ranks)))))))))

private theorem checked88 : pos88.Tested ledger ranks :=
  saved88.completes pos88 (by kernel_check_true)

private def pos89 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,5),(6,1,7),(3,0,2)],[0, 2, 4, 5],877535232⟩

private theorem checked89 : pos89.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos90 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,5),(6,1,7)],[0, 2, 3, 4, 5],652541952⟩

private def saved90 : Saved ledger ranks :=
  Saved.insert pos89 checked89 (Saved.empty ledger ranks)

private theorem checked90 : pos90.Tested ledger ranks :=
  saved90.completes pos90 (by kernel_check_true)

private def pos91 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,5),(6,1,9)],[0, 2, 3, 4, 5],640806912⟩

private theorem checked91 : pos91.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos92 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,5),(6,1,10)],[0, 2, 3, 4, 5],614688768⟩

private theorem checked92 : pos92.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos93 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,5),(6,1,3)],[0, 2, 3, 4, 5],615733248⟩

private theorem checked93 : pos93.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos94 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,5),(6,1,8)],[0, 2, 3, 4, 5],611401728⟩

private theorem checked94 : pos94.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos95 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,5),(6,1,6)],[0, 2, 3, 4, 5],608759808⟩

private theorem checked95 : pos95.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos96 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,5),(6,1,4)],[0, 2, 3, 4, 5],605810688⟩

private theorem checked96 : pos96.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos97 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,5),(6,1,2)],[0, 2, 3, 4, 5],608329728⟩

private theorem checked97 : pos97.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos98 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,5)],[0, 2, 3, 4, 5, 6],438177792⟩

private def saved98 : Saved ledger ranks :=
  Saved.insert pos90 checked90 (Saved.insert pos91 checked91 (Saved.insert pos92 checked92 (Saved.insert pos93 checked93 (Saved.insert pos94 checked94 (Saved.insert pos95 checked95 (Saved.insert pos96 checked96 (Saved.insert pos97 checked97 (Saved.empty ledger ranks))))))))

private theorem checked98 : pos98.Tested ledger ranks :=
  saved98.completes pos98 (by kernel_check_true)

private def pos99 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,3),(6,1,7),(3,0,2)],[0, 2, 4, 5],878825472⟩

private theorem checked99 : pos99.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos100 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,3),(6,1,7)],[0, 2, 3, 4, 5],652541952⟩

private def saved100 : Saved ledger ranks :=
  Saved.insert pos99 checked99 (Saved.empty ledger ranks)

private theorem checked100 : pos100.Tested ledger ranks :=
  saved100.completes pos100 (by kernel_check_true)

private def pos101 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,3),(6,1,9)],[0, 2, 3, 4, 5],640806912⟩

private theorem checked101 : pos101.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos102 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,3),(6,1,10)],[0, 2, 3, 4, 5],614688768⟩

private theorem checked102 : pos102.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos103 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,3),(6,1,5)],[0, 2, 3, 4, 5],615733248⟩

private theorem checked103 : pos103.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos104 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,3),(6,1,3)],[0, 2, 3, 4, 5],611309568⟩

private theorem checked104 : pos104.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos105 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,3),(6,1,8)],[0, 2, 3, 4, 5],608329728⟩

private theorem checked105 : pos105.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos106 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,3),(6,1,6)],[0, 2, 3, 4, 5],608759808⟩

private theorem checked106 : pos106.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos107 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,3),(6,1,4)],[0, 2, 3, 4, 5],605810688⟩

private theorem checked107 : pos107.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos108 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,3),(6,1,2)],[0, 2, 3, 4, 5],611401728⟩

private theorem checked108 : pos108.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos109 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,3)],[0, 2, 3, 4, 5, 6],438177792⟩

private def saved109 : Saved ledger ranks :=
  Saved.insert pos100 checked100 (Saved.insert pos101 checked101 (Saved.insert pos102 checked102 (Saved.insert pos103 checked103 (Saved.insert pos104 checked104 (Saved.insert pos105 checked105 (Saved.insert pos106 checked106 (Saved.insert pos107 checked107 (Saved.insert pos108 checked108 (Saved.empty ledger ranks)))))))))

private theorem checked109 : pos109.Tested ledger ranks :=
  saved109.completes pos109 (by kernel_check_true)

private def pos110 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,4),(6,1,7)],[0, 2, 3, 4, 5],617213952⟩

private theorem checked110 : pos110.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos111 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,4),(6,1,9)],[0, 2, 3, 4, 5],607506432⟩

private theorem checked111 : pos111.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos112 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,4)],[0, 2, 3, 4, 5, 6],415383552⟩

private def saved112 : Saved ledger ranks :=
  Saved.insert pos110 checked110 (Saved.insert pos111 checked111 (Saved.empty ledger ranks))

private theorem checked112 : pos112.Tested ledger ranks :=
  saved112.completes pos112 (by kernel_check_true)

private def pos113 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,7),(6,1,7),(3,0,2)],[0, 2, 4, 5],877166592⟩

private theorem checked113 : pos113.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos114 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(6,1,7)],[0, 2, 3, 4, 5],652541952⟩

private def saved114 : Saved ledger ranks :=
  Saved.insert pos113 checked113 (Saved.empty ledger ranks)

private theorem checked114 : pos114.Tested ledger ranks :=
  saved114.completes pos114 (by kernel_check_true)

private def pos115 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(6,1,9)],[0, 2, 3, 4, 5],643694592⟩

private theorem checked115 : pos115.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos116 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,7),(6,1,10)],[0, 2, 3, 4, 5],618467328⟩

private theorem checked116 : pos116.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos117 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(6,1,5)],[0, 2, 3, 4, 5],619266048⟩

private theorem checked117 : pos117.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos118 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(6,1,3)],[0, 2, 3, 4, 5],619266048⟩

private theorem checked118 : pos118.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos119 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(6,1,8)],[0, 2, 3, 4, 5],609804288⟩

private theorem checked119 : pos119.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos120 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(6,1,6)],[0, 2, 3, 4, 5],613060608⟩

private theorem checked120 : pos120.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos121 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(6,1,4)],[0, 2, 3, 4, 5],612384768⟩

private theorem checked121 : pos121.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos122 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(6,1,2)],[0, 2, 3, 4, 5],609804288⟩

private theorem checked122 : pos122.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos123 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,7)],[0, 2, 3, 4, 5, 6],439345152⟩

private def saved123 : Saved ledger ranks :=
  Saved.insert pos114 checked114 (Saved.insert pos115 checked115 (Saved.insert pos116 checked116 (Saved.insert pos117 checked117 (Saved.insert pos118 checked118 (Saved.insert pos119 checked119 (Saved.insert pos120 checked120 (Saved.insert pos121 checked121 (Saved.insert pos122 checked122 (Saved.empty ledger ranks)))))))))

private theorem checked123 : pos123.Tested ledger ranks :=
  saved123.completes pos123 (by kernel_check_true)

private def pos124 : SearchPosition := ⟨5,11,[(1,0,4),(7,10,6),(6,1,7)],[0, 2, 3, 4, 5],605601792⟩

private theorem checked124 : pos124.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos125 : SearchPosition := ⟨6,11,[(1,0,4),(7,10,6)],[0, 2, 3, 4, 5, 6],390868992⟩

private def saved125 : Saved ledger ranks :=
  Saved.insert pos124 checked124 (Saved.empty ledger ranks)

private theorem checked125 : pos125.Tested ledger ranks :=
  saved125.completes pos125 (by kernel_check_true)

private def pos126 : SearchPosition := ⟨5,10,[(1,0,4),(7,7,6),(6,1,7)],[0, 2, 3, 4, 5],603389952⟩

private theorem checked126 : pos126.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos127 : SearchPosition := ⟨6,10,[(1,0,4),(7,7,6)],[0, 2, 3, 4, 5, 6],386629632⟩

private def saved127 : Saved ledger ranks :=
  Saved.insert pos126 checked126 (Saved.empty ledger ranks)

private theorem checked127 : pos127.Tested ledger ranks :=
  saved127.completes pos127 (by kernel_check_true)

private def pos128 : SearchPosition := ⟨5,10,[(1,0,4),(7,8,6),(3,0,2)],[0, 2, 4, 5, 6],609964032⟩

private theorem checked128 : pos128.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos129 : SearchPosition := ⟨6,10,[(1,0,4),(7,8,6)],[0, 2, 3, 4, 5, 6],383311872⟩

private def saved129 : Saved ledger ranks :=
  Saved.insert pos128 checked128 (Saved.empty ledger ranks)

private theorem checked129 : pos129.Tested ledger ranks :=
  saved129.completes pos129 (by kernel_check_true)

private def pos130 : SearchPosition := ⟨5,10,[(1,0,4),(7,2,6),(3,0,2)],[0, 2, 4, 5, 6],610455552⟩

private theorem checked130 : pos130.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos131 : SearchPosition := ⟨6,10,[(1,0,4),(7,2,6)],[0, 2, 3, 4, 5, 6],383311872⟩

private def saved131 : Saved ledger ranks :=
  Saved.insert pos130 checked130 (Saved.empty ledger ranks)

private theorem checked131 : pos131.Tested ledger ranks :=
  saved131.completes pos131 (by kernel_check_true)

private def pos132 : SearchPosition := ⟨5,10,[(1,0,4),(7,9,6),(6,1,7)],[0, 2, 3, 4, 5],596815872⟩

private theorem checked132 : pos132.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos133 : SearchPosition := ⟨6,10,[(1,0,4),(7,9,6)],[0, 2, 3, 4, 5, 6],387366912⟩

private def saved133 : Saved ledger ranks :=
  Saved.insert pos132 checked132 (Saved.empty ledger ranks)

private theorem checked133 : pos133.Tested ledger ranks :=
  saved133.completes pos133 (by kernel_check_true)

private def pos134 : SearchPosition := ⟨5,10,[(1,0,4),(7,4,6),(6,1,7)],[0, 2, 3, 4, 5],613834752⟩

private theorem checked134 : pos134.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos135 : SearchPosition := ⟨6,10,[(1,0,4),(7,4,6)],[0, 2, 3, 4, 5, 6],387612672⟩

private def saved135 : Saved ledger ranks :=
  Saved.insert pos134 checked134 (Saved.empty ledger ranks)

private theorem checked135 : pos135.Tested ledger ranks :=
  saved135.completes pos135 (by kernel_check_true)

private def pos136 : SearchPosition := ⟨5,10,[(1,0,4),(7,5,6),(3,0,2)],[0, 2, 4, 5, 6],610332672⟩

private theorem checked136 : pos136.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos137 : SearchPosition := ⟨6,10,[(1,0,4),(7,5,6)],[0, 2, 3, 4, 5, 6],384172032⟩

private def saved137 : Saved ledger ranks :=
  Saved.insert pos136 checked136 (Saved.empty ledger ranks)

private theorem checked137 : pos137.Tested ledger ranks :=
  saved137.completes pos137 (by kernel_check_true)

private def pos138 : SearchPosition := ⟨5,10,[(1,0,4),(7,3,6),(3,0,2)],[0, 2, 4, 5, 6],612913152⟩

private theorem checked138 : pos138.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos139 : SearchPosition := ⟨6,10,[(1,0,4),(7,3,6)],[0, 2, 3, 4, 5, 6],384172032⟩

private def saved139 : Saved ledger ranks :=
  Saved.insert pos138 checked138 (Saved.empty ledger ranks)

private theorem checked139 : pos139.Tested ledger ranks :=
  saved139.completes pos139 (by kernel_check_true)

private def pos140 : SearchPosition := ⟨6,10,[(1,0,4),(7,1,6)],[0, 2, 3, 4, 5, 6],375693312⟩

private theorem checked140 : pos140.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos141 : SearchPosition := ⟨7,10,[(1,0,4)],[0, 2, 3, 4, 5, 6, 7],268050432⟩

private def saved141 : Saved ledger ranks :=
  Saved.insert pos35 checked35 (Saved.insert pos46 checked46 (Saved.insert pos57 checked57 (Saved.insert pos69 checked69 (Saved.insert pos77 checked77 (Saved.insert pos88 checked88 (Saved.insert pos98 checked98 (Saved.insert pos109 checked109 (Saved.insert pos112 checked112 (Saved.insert pos123 checked123 (Saved.insert pos125 checked125 (Saved.insert pos127 checked127 (Saved.insert pos129 checked129 (Saved.insert pos131 checked131 (Saved.insert pos133 checked133 (Saved.insert pos135 checked135 (Saved.insert pos137 checked137 (Saved.insert pos139 checked139 (Saved.insert pos140 checked140 (Saved.empty ledger ranks)))))))))))))))))))

private theorem checked141 : pos141.Tested ledger ranks :=
  saved141.completes pos141 (by kernel_check_true)

private def pos142 : SearchPosition := ⟨4,10,[(1,0,1),(7,0,6),(6,1,7),(3,0,2)],[0, 2, 4, 5],880238592⟩

private theorem checked142 : pos142.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos143 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,7)],[0, 2, 3, 4, 5],658132992⟩

private def saved143 : Saved ledger ranks :=
  Saved.insert pos142 checked142 (Saved.empty ledger ranks)

private theorem checked143 : pos143.Tested ledger ranks :=
  saved143.completes pos143 (by kernel_check_true)

private def pos144 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,9)],[0, 2, 3, 4, 5],642465792⟩

private theorem checked144 : pos144.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos145 : SearchPosition := ⟨5,11,[(1,0,1),(7,0,6),(6,1,10)],[0, 2, 3, 4, 5],622138368⟩

private theorem checked145 : pos145.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos146 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,5)],[0, 2, 3, 4, 5],622854144⟩

private theorem checked146 : pos146.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos147 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,3)],[0, 2, 3, 4, 5],622854144⟩

private theorem checked147 : pos147.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos148 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,8)],[0, 2, 3, 4, 5],611770368⟩

private theorem checked148 : pos148.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos149 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,6)],[0, 2, 3, 4, 5],622239744⟩

private theorem checked149 : pos149.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos150 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,4)],[0, 2, 3, 4, 5],619782144⟩

private theorem checked150 : pos150.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos151 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,6),(6,1,2)],[0, 2, 3, 4, 5],611770368⟩

private theorem checked151 : pos151.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos152 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,6)],[0, 2, 3, 4, 5, 6],442294272⟩

private def saved152 : Saved ledger ranks :=
  Saved.insert pos143 checked143 (Saved.insert pos144 checked144 (Saved.insert pos145 checked145 (Saved.insert pos146 checked146 (Saved.insert pos147 checked147 (Saved.insert pos148 checked148 (Saved.insert pos149 checked149 (Saved.insert pos150 checked150 (Saved.insert pos151 checked151 (Saved.empty ledger ranks)))))))))

private theorem checked152 : pos152.Tested ledger ranks :=
  saved152.completes pos152 (by kernel_check_true)

private def pos153 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,9),(6,1,7)],[0, 2, 3, 4, 5],611616768⟩

private theorem checked153 : pos153.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos154 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,9)],[0, 2, 3, 4, 5, 6],391323648⟩

private def saved154 : Saved ledger ranks :=
  Saved.insert pos153 checked153 (Saved.empty ledger ranks)

private theorem checked154 : pos154.Tested ledger ranks :=
  saved154.completes pos154 (by kernel_check_true)

private def pos155 : SearchPosition := ⟨5,11,[(1,0,1),(7,0,10),(6,1,7)],[0, 2, 3, 4, 5],608845824⟩

private theorem checked155 : pos155.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos156 : SearchPosition := ⟨6,11,[(1,0,1),(7,0,10)],[0, 2, 3, 4, 5, 6],397744128⟩

private def saved156 : Saved ledger ranks :=
  Saved.insert pos155 checked155 (Saved.empty ledger ranks)

private theorem checked156 : pos156.Tested ledger ranks :=
  saved156.completes pos156 (by kernel_check_true)

private def pos157 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,8)],[0, 2, 3, 4, 5, 6],396632064⟩

private theorem checked157 : pos157.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos158 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,2),(6,1,7)],[0, 2, 3, 4, 5],608722944⟩

private theorem checked158 : pos158.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos159 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,2)],[0, 2, 3, 4, 5, 6],396632064⟩

private def saved159 : Saved ledger ranks :=
  Saved.insert pos158 checked158 (Saved.empty ledger ranks)

private theorem checked159 : pos159.Tested ledger ranks :=
  saved159.completes pos159 (by kernel_check_true)

private def pos160 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,5)],[0, 2, 3, 4, 5, 6],388528128⟩

private theorem checked160 : pos160.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos161 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,3)],[0, 2, 3, 4, 5, 6],388528128⟩

private theorem checked161 : pos161.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos162 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,4)],[0, 2, 3, 4, 5, 6],387729408⟩

private theorem checked162 : pos162.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos163 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,7),(6,1,7)],[0, 2, 3, 4, 5],623837184⟩

private theorem checked163 : pos163.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos164 : SearchPosition := ⟨5,10,[(1,0,1),(7,0,7),(6,1,9)],[0, 2, 3, 4, 5],626786304⟩

private theorem checked164 : pos164.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos165 : SearchPosition := ⟨6,10,[(1,0,1),(7,0,7)],[0, 2, 3, 4, 5, 6],420999168⟩

private def saved165 : Saved ledger ranks :=
  Saved.insert pos163 checked163 (Saved.insert pos164 checked164 (Saved.empty ledger ranks))

private theorem checked165 : pos165.Tested ledger ranks :=
  saved165.completes pos165 (by kernel_check_true)

private def pos166 : SearchPosition := ⟨7,10,[(1,0,1)],[0, 2, 3, 4, 5, 6, 7],228360192⟩

private def saved166 : Saved ledger ranks :=
  Saved.insert pos152 checked152 (Saved.insert pos154 checked154 (Saved.insert pos156 checked156 (Saved.insert pos157 checked157 (Saved.insert pos159 checked159 (Saved.insert pos160 checked160 (Saved.insert pos161 checked161 (Saved.insert pos162 checked162 (Saved.insert pos165 checked165 (Saved.empty ledger ranks)))))))))

private theorem checked166 : pos166.Tested ledger ranks :=
  saved166.completes pos166 (by kernel_check_true)

private def pos167 : SearchPosition := ⟨4,10,[(1,0,9),(7,0,6),(6,1,7),(3,0,2)],[0, 2, 4, 5],880730112⟩

private theorem checked167 : pos167.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos168 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,7)],[0, 2, 3, 4, 5],657457152⟩

private def saved168 : Saved ledger ranks :=
  Saved.insert pos167 checked167 (Saved.empty ledger ranks)

private theorem checked168 : pos168.Tested ledger ranks :=
  saved168.completes pos168 (by kernel_check_true)

private def pos169 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,9)],[0, 2, 3, 4, 5],641851392⟩

private theorem checked169 : pos169.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos170 : SearchPosition := ⟨5,11,[(1,0,9),(7,0,6),(6,1,10)],[0, 2, 3, 4, 5],622467072⟩

private theorem checked170 : pos170.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos171 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,5)],[0, 2, 3, 4, 5],623566848⟩

private theorem checked171 : pos171.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos172 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,3)],[0, 2, 3, 4, 5],623566848⟩

private theorem checked172 : pos172.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos173 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,8)],[0, 2, 3, 4, 5],615616512⟩

private theorem checked173 : pos173.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos174 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,6)],[0, 2, 3, 4, 5],619051008⟩

private theorem checked174 : pos174.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos175 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,4)],[0, 2, 3, 4, 5],616439808⟩

private theorem checked175 : pos175.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos176 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,2)],[0, 2, 3, 4, 5],615616512⟩

private theorem checked176 : pos176.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos177 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,6)],[0, 2, 3, 4, 5, 6],437440512⟩

private def saved177 : Saved ledger ranks :=
  Saved.insert pos168 checked168 (Saved.insert pos169 checked169 (Saved.insert pos170 checked170 (Saved.insert pos171 checked171 (Saved.insert pos172 checked172 (Saved.insert pos173 checked173 (Saved.insert pos174 checked174 (Saved.insert pos175 checked175 (Saved.insert pos176 checked176 (Saved.empty ledger ranks)))))))))

private theorem checked177 : pos177.Tested ledger ranks :=
  saved177.completes pos177 (by kernel_check_true)

private def pos178 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,1),(6,1,7)],[0, 2, 3, 4, 5],611616768⟩

private theorem checked178 : pos178.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos179 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,1)],[0, 2, 3, 4, 5, 6],391323648⟩

private def saved179 : Saved ledger ranks :=
  Saved.insert pos178 checked178 (Saved.empty ledger ranks)

private theorem checked179 : pos179.Tested ledger ranks :=
  saved179.completes pos179 (by kernel_check_true)

private def pos180 : SearchPosition := ⟨5,11,[(1,0,9),(7,0,10),(6,1,7)],[0, 2, 3, 4, 5],608498688⟩

private theorem checked180 : pos180.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos181 : SearchPosition := ⟨6,11,[(1,0,9),(7,0,10)],[0, 2, 3, 4, 5, 6],394795008⟩

private def saved181 : Saved ledger ranks :=
  Saved.insert pos180 checked180 (Saved.empty ledger ranks)

private theorem checked181 : pos181.Tested ledger ranks :=
  saved181.completes pos181 (by kernel_check_true)

private def pos182 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,8)],[0, 2, 3, 4, 5, 6],395685888⟩

private theorem checked182 : pos182.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos183 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,2),(6,1,7)],[0, 2, 3, 4, 5],611303424⟩

private theorem checked183 : pos183.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos184 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,2)],[0, 2, 3, 4, 5, 6],395685888⟩

private def saved184 : Saved ledger ranks :=
  Saved.insert pos183 checked183 (Saved.empty ledger ranks)

private theorem checked184 : pos184.Tested ledger ranks :=
  saved184.completes pos184 (by kernel_check_true)

private def pos185 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,5),(6,1,7)],[0, 2, 3, 4, 5],602707968⟩

private theorem checked185 : pos185.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos186 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,5)],[0, 2, 3, 4, 5, 6],389332992⟩

private def saved186 : Saved ledger ranks :=
  Saved.insert pos185 checked185 (Saved.empty ledger ranks)

private theorem checked186 : pos186.Tested ledger ranks :=
  saved186.completes pos186 (by kernel_check_true)

private def pos187 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,3),(6,1,7)],[0, 2, 3, 4, 5],602707968⟩

private theorem checked187 : pos187.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos188 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,3)],[0, 2, 3, 4, 5, 6],389332992⟩

private def saved188 : Saved ledger ranks :=
  Saved.insert pos187 checked187 (Saved.empty ledger ranks)

private theorem checked188 : pos188.Tested ledger ranks :=
  saved188.completes pos188 (by kernel_check_true)

private def pos189 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,4)],[0, 2, 3, 4, 5, 6],385210368⟩

private theorem checked189 : pos189.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos190 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(6,1,7)],[0, 2, 3, 4, 5],599998464⟩

private theorem checked190 : pos190.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos191 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,7)],[0, 2, 3, 4, 5, 6],394272768⟩

private def saved191 : Saved ledger ranks :=
  Saved.insert pos190 checked190 (Saved.empty ledger ranks)

private theorem checked191 : pos191.Tested ledger ranks :=
  saved191.completes pos191 (by kernel_check_true)

private def pos192 : SearchPosition := ⟨7,10,[(1,0,9)],[0, 2, 3, 4, 5, 6, 7],227131392⟩

private def saved192 : Saved ledger ranks :=
  Saved.insert pos177 checked177 (Saved.insert pos179 checked179 (Saved.insert pos181 checked181 (Saved.insert pos182 checked182 (Saved.insert pos184 checked184 (Saved.insert pos186 checked186 (Saved.insert pos188 checked188 (Saved.insert pos189 checked189 (Saved.insert pos191 checked191 (Saved.empty ledger ranks)))))))))

private theorem checked192 : pos192.Tested ledger ranks :=
  saved192.completes pos192 (by kernel_check_true)

private def pos193 : SearchPosition := ⟨4,11,[(1,0,10),(6,1,7),(7,0,6),(3,0,2)],[0, 2, 4, 5],882020352⟩

private theorem checked193 : pos193.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos194 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,7),(7,0,6)],[0, 2, 3, 4, 5],658286592⟩

private def saved194 : Saved ledger ranks :=
  Saved.insert pos193 checked193 (Saved.empty ledger ranks)

private theorem checked194 : pos194.Tested ledger ranks :=
  saved194.completes pos194 (by kernel_check_true)

private def pos195 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,7),(7,0,1)],[0, 2, 3, 4, 5],608845824⟩

private theorem checked195 : pos195.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos196 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,7),(7,0,9)],[0, 2, 3, 4, 5],608498688⟩

private theorem checked196 : pos196.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos197 : SearchPosition := ⟨5,12,[(1,0,10),(6,1,7),(7,0,11)],[0, 2, 3, 4, 5],608099328⟩

private theorem checked197 : pos197.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos198 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,7),(7,0,2)],[0, 2, 3, 4, 5],608600064⟩

private theorem checked198 : pos198.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos199 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,7),(7,0,5)],[0, 2, 3, 4, 5],601863168⟩

private theorem checked199 : pos199.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos200 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,7),(7,0,3)],[0, 2, 3, 4, 5],601863168⟩

private theorem checked200 : pos200.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos201 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,7),(7,0,7)],[0, 2, 3, 4, 5],601227264⟩

private theorem checked201 : pos201.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos202 : SearchPosition := ⟨6,11,[(1,0,10),(6,1,7)],[0, 2, 3, 4, 5, 7],443676672⟩

private def saved202 : Saved ledger ranks :=
  Saved.insert pos194 checked194 (Saved.insert pos195 checked195 (Saved.insert pos196 checked196 (Saved.insert pos197 checked197 (Saved.insert pos198 checked198 (Saved.insert pos199 checked199 (Saved.insert pos200 checked200 (Saved.insert pos201 checked201 (Saved.empty ledger ranks))))))))

private theorem checked202 : pos202.Tested ledger ranks :=
  saved202.completes pos202 (by kernel_check_true)

private def pos203 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,9),(7,0,6)],[0, 2, 3, 4, 5],646060032⟩

private theorem checked203 : pos203.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos204 : SearchPosition := ⟨5,12,[(1,0,10),(6,1,9),(7,0,11)],[0, 2, 3, 4, 5],605434368⟩

private theorem checked204 : pos204.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos205 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,9),(7,0,2)],[0, 2, 3, 4, 5],607822848⟩

private theorem checked205 : pos205.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos206 : SearchPosition := ⟨6,11,[(1,0,10),(6,1,9)],[0, 2, 3, 4, 5, 7],437256192⟩

private def saved206 : Saved ledger ranks :=
  Saved.insert pos203 checked203 (Saved.insert pos204 checked204 (Saved.insert pos205 checked205 (Saved.empty ledger ranks)))

private theorem checked206 : pos206.Tested ledger ranks :=
  saved206.completes pos206 (by kernel_check_true)

private def pos207 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,10),(7,0,6)],[0, 2, 3, 4, 5],616823808⟩

private theorem checked207 : pos207.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos208 : SearchPosition := ⟨6,11,[(1,0,10),(6,1,10)],[0, 2, 3, 4, 5, 7],409110528⟩

private def saved208 : Saved ledger ranks :=
  Saved.insert pos207 checked207 (Saved.empty ledger ranks)

private theorem checked208 : pos208.Tested ledger ranks :=
  saved208.completes pos208 (by kernel_check_true)

private def pos209 : SearchPosition := ⟨5,12,[(1,0,10),(6,1,11),(7,0,6)],[0, 2, 3, 4, 5],621116928⟩

private theorem checked209 : pos209.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos210 : SearchPosition := ⟨6,12,[(1,0,10),(6,1,11)],[0, 2, 3, 4, 5, 7],409387008⟩

private def saved210 : Saved ledger ranks :=
  Saved.insert pos209 checked209 (Saved.empty ledger ranks)

private theorem checked210 : pos210.Tested ledger ranks :=
  saved210.completes pos210 (by kernel_check_true)

private def pos211 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,5),(7,0,6)],[0, 2, 3, 4, 5],622030848⟩

private theorem checked211 : pos211.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos212 : SearchPosition := ⟨6,11,[(1,0,10),(6,1,5)],[0, 2, 3, 4, 5, 7],408603648⟩

private def saved212 : Saved ledger ranks :=
  Saved.insert pos211 checked211 (Saved.empty ledger ranks)

private theorem checked212 : pos212.Tested ledger ranks :=
  saved212.completes pos212 (by kernel_check_true)

private def pos213 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,3),(7,0,6)],[0, 2, 3, 4, 5],622030848⟩

private theorem checked213 : pos213.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos214 : SearchPosition := ⟨6,11,[(1,0,10),(6,1,3)],[0, 2, 3, 4, 5, 7],408603648⟩

private def saved214 : Saved ledger ranks :=
  Saved.insert pos213 checked213 (Saved.empty ledger ranks)

private theorem checked214 : pos214.Tested ledger ranks :=
  saved214.completes pos214 (by kernel_check_true)

private def pos215 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,8),(7,0,6)],[0, 2, 3, 4, 5],614197248⟩

private theorem checked215 : pos215.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos216 : SearchPosition := ⟨6,11,[(1,0,10),(6,1,8)],[0, 2, 3, 4, 5, 7],402859008⟩

private def saved216 : Saved ledger ranks :=
  Saved.insert pos215 checked215 (Saved.empty ledger ranks)

private theorem checked216 : pos216.Tested ledger ranks :=
  saved216.completes pos216 (by kernel_check_true)

private def pos217 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,6),(7,0,6)],[0, 2, 3, 4, 5],613106688⟩

private theorem checked217 : pos217.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos218 : SearchPosition := ⟨6,11,[(1,0,10),(6,1,6)],[0, 2, 3, 4, 5, 7],405470208⟩

private def saved218 : Saved ledger ranks :=
  Saved.insert pos217 checked217 (Saved.empty ledger ranks)

private theorem checked218 : pos218.Tested ledger ranks :=
  saved218.completes pos218 (by kernel_check_true)

private def pos219 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,4),(7,0,6)],[0, 2, 3, 4, 5],617269248⟩

private theorem checked219 : pos219.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos220 : SearchPosition := ⟨6,11,[(1,0,10),(6,1,4)],[0, 2, 3, 4, 5, 7],403688448⟩

private def saved220 : Saved ledger ranks :=
  Saved.insert pos219 checked219 (Saved.empty ledger ranks)

private theorem checked220 : pos220.Tested ledger ranks :=
  saved220.completes pos220 (by kernel_check_true)

private def pos221 : SearchPosition := ⟨5,11,[(1,0,10),(6,1,2),(7,0,6)],[0, 2, 3, 4, 5],614197248⟩

private theorem checked221 : pos221.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos222 : SearchPosition := ⟨6,11,[(1,0,10),(6,1,2)],[0, 2, 3, 4, 5, 7],402859008⟩

private def saved222 : Saved ledger ranks :=
  Saved.insert pos221 checked221 (Saved.empty ledger ranks)

private theorem checked222 : pos222.Tested ledger ranks :=
  saved222.completes pos222 (by kernel_check_true)

private def pos223 : SearchPosition := ⟨6,11,[(1,0,10),(6,1,0)],[0, 2, 3, 4, 5, 7],382623744⟩

private theorem checked223 : pos223.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos224 : SearchPosition := ⟨7,11,[(1,0,10)],[0, 2, 3, 4, 5, 6, 7],225411072⟩

private def saved224 : Saved ledger ranks :=
  Saved.insert pos202 checked202 (Saved.insert pos206 checked206 (Saved.insert pos208 checked208 (Saved.insert pos210 checked210 (Saved.insert pos212 checked212 (Saved.insert pos214 checked214 (Saved.insert pos216 checked216 (Saved.insert pos218 checked218 (Saved.insert pos220 checked220 (Saved.insert pos222 checked222 (Saved.insert pos223 checked223 (Saved.empty ledger ranks)))))))))))

private theorem checked224 : pos224.Tested ledger ranks :=
  saved224.completes pos224 (by kernel_check_true)

private def pos225 : SearchPosition := ⟨4,10,[(1,0,8),(6,1,7),(7,0,6),(3,0,2)],[0, 2, 4, 5],880668672⟩

private theorem checked225 : pos225.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos226 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(7,0,6)],[0, 2, 3, 4, 5],658624512⟩

private def saved226 : Saved ledger ranks :=
  Saved.insert pos225 checked225 (Saved.empty ledger ranks)

private theorem checked226 : pos226.Tested ledger ranks :=
  saved226.completes pos226 (by kernel_check_true)

private def pos227 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(7,0,1)],[0, 2, 3, 4, 5],608722944⟩

private theorem checked227 : pos227.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos228 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(7,0,9)],[0, 2, 3, 4, 5],611303424⟩

private theorem checked228 : pos228.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos229 : SearchPosition := ⟨5,11,[(1,0,8),(6,1,7),(7,0,10)],[0, 2, 3, 4, 5],608600064⟩

private theorem checked229 : pos229.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos230 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(7,0,2)],[0, 2, 3, 4, 5],609337344⟩

private theorem checked230 : pos230.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos231 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(7,0,5)],[0, 2, 3, 4, 5],602701824⟩

private theorem checked231 : pos231.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos232 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(7,0,3)],[0, 2, 3, 4, 5],602701824⟩

private theorem checked232 : pos232.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos233 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(7,0,7)],[0, 2, 3, 4, 5],599752704⟩

private theorem checked233 : pos233.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos234 : SearchPosition := ⟨6,10,[(1,0,8),(6,1,7)],[0, 2, 3, 4, 5, 7],441556992⟩

private def saved234 : Saved ledger ranks :=
  Saved.insert pos226 checked226 (Saved.insert pos227 checked227 (Saved.insert pos228 checked228 (Saved.insert pos229 checked229 (Saved.insert pos230 checked230 (Saved.insert pos231 checked231 (Saved.insert pos232 checked232 (Saved.insert pos233 checked233 (Saved.empty ledger ranks))))))))

private theorem checked234 : pos234.Tested ledger ranks :=
  saved234.completes pos234 (by kernel_check_true)

private def pos235 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,9),(2,1,3)],[0, 3, 4, 5, 7],653156352⟩

private theorem checked235 : pos235.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos236 : SearchPosition := ⟨6,10,[(1,0,8),(6,1,9)],[0, 2, 3, 4, 5, 7],438239232⟩

private def saved236 : Saved ledger ranks :=
  Saved.insert pos235 checked235 (Saved.empty ledger ranks)

private theorem checked236 : pos236.Tested ledger ranks :=
  saved236.completes pos236 (by kernel_check_true)

private def pos237 : SearchPosition := ⟨5,11,[(1,0,8),(6,1,10),(7,0,6)],[0, 2, 3, 4, 5],621539328⟩

private theorem checked237 : pos237.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos238 : SearchPosition := ⟨6,11,[(1,0,8),(6,1,10)],[0, 2, 3, 4, 5, 7],408972288⟩

private def saved238 : Saved ledger ranks :=
  Saved.insert pos237 checked237 (Saved.empty ledger ranks)

private theorem checked238 : pos238.Tested ledger ranks :=
  saved238.completes pos238 (by kernel_check_true)

private def pos239 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,5),(7,0,6)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked239 : pos239.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos240 : SearchPosition := ⟨6,10,[(1,0,8),(6,1,5)],[0, 2, 3, 4, 5, 7],407076864⟩

private def saved240 : Saved ledger ranks :=
  Saved.insert pos239 checked239 (Saved.empty ledger ranks)

private theorem checked240 : pos240.Tested ledger ranks :=
  saved240.completes pos240 (by kernel_check_true)

private def pos241 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,3),(7,0,6)],[0, 2, 3, 4, 5],623960064⟩

private theorem checked241 : pos241.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos242 : SearchPosition := ⟨6,10,[(1,0,8),(6,1,3)],[0, 2, 3, 4, 5, 7],410640384⟩

private def saved242 : Saved ledger ranks :=
  Saved.insert pos241 checked241 (Saved.empty ledger ranks)

private theorem checked242 : pos242.Tested ledger ranks :=
  saved242.completes pos242 (by kernel_check_true)

private def pos243 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,8),(7,0,6)],[0, 2, 3, 4, 5],610326528⟩

private theorem checked243 : pos243.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos244 : SearchPosition := ⟨6,10,[(1,0,8),(6,1,8)],[0, 2, 3, 4, 5, 7],402167808⟩

private def saved244 : Saved ledger ranks :=
  Saved.insert pos243 checked243 (Saved.empty ledger ranks)

private theorem checked244 : pos244.Tested ledger ranks :=
  saved244.completes pos244 (by kernel_check_true)

private def pos245 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,6),(7,0,6)],[0, 2, 3, 4, 5],611303424⟩

private theorem checked245 : pos245.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos246 : SearchPosition := ⟨6,10,[(1,0,8),(6,1,6)],[0, 2, 3, 4, 5, 7],405110784⟩

private def saved246 : Saved ledger ranks :=
  Saved.insert pos245 checked245 (Saved.empty ledger ranks)

private theorem checked246 : pos246.Tested ledger ranks :=
  saved246.completes pos246 (by kernel_check_true)

private def pos247 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,4),(7,0,6)],[0, 2, 3, 4, 5],617693184⟩

private theorem checked247 : pos247.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos248 : SearchPosition := ⟨6,10,[(1,0,8),(6,1,4)],[0, 2, 3, 4, 5, 7],403550208⟩

private def saved248 : Saved ledger ranks :=
  Saved.insert pos247 checked247 (Saved.empty ledger ranks)

private theorem checked248 : pos248.Tested ledger ranks :=
  saved248.completes pos248 (by kernel_check_true)

private def pos249 : SearchPosition := ⟨5,10,[(1,0,8),(6,1,2),(7,0,6)],[0, 2, 3, 4, 5],614750208⟩

private theorem checked249 : pos249.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos250 : SearchPosition := ⟨6,10,[(1,0,8),(6,1,2)],[0, 2, 3, 4, 5, 7],400723968⟩

private def saved250 : Saved ledger ranks :=
  Saved.insert pos249 checked249 (Saved.empty ledger ranks)

private theorem checked250 : pos250.Tested ledger ranks :=
  saved250.completes pos250 (by kernel_check_true)

private def pos251 : SearchPosition := ⟨6,10,[(1,0,8),(6,1,0)],[0, 2, 3, 4, 5, 7],380289024⟩

private theorem checked251 : pos251.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos252 : SearchPosition := ⟨7,10,[(1,0,8)],[0, 2, 3, 4, 5, 6, 7],222216192⟩

private def saved252 : Saved ledger ranks :=
  Saved.insert pos234 checked234 (Saved.insert pos236 checked236 (Saved.insert pos238 checked238 (Saved.insert pos240 checked240 (Saved.insert pos242 checked242 (Saved.insert pos244 checked244 (Saved.insert pos246 checked246 (Saved.insert pos248 checked248 (Saved.insert pos250 checked250 (Saved.insert pos251 checked251 (Saved.empty ledger ranks))))))))))

private theorem checked252 : pos252.Tested ledger ranks :=
  saved252.completes pos252 (by kernel_check_true)

private def pos253 : SearchPosition := ⟨4,10,[(1,0,2),(6,1,7),(7,0,6),(3,0,2)],[0, 2, 4, 5],875507712⟩

private theorem checked253 : pos253.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos254 : SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(7,0,6)],[0, 2, 3, 4, 5],658624512⟩

private def saved254 : Saved ledger ranks :=
  Saved.insert pos253 checked253 (Saved.empty ledger ranks)

private theorem checked254 : pos254.Tested ledger ranks :=
  saved254.completes pos254 (by kernel_check_true)

private def pos255 : SearchPosition := ⟨6,10,[(1,0,2),(6,1,7)],[0, 2, 3, 4, 5, 7],441556992⟩

private def saved255 : Saved ledger ranks :=
  Saved.insert pos254 checked254 (Saved.empty ledger ranks)

private theorem checked255 : pos255.Tested ledger ranks :=
  saved255.completes pos255 (by kernel_check_true)

private def pos256 : SearchPosition := ⟨5,10,[(1,0,2),(6,1,9),(2,1,3)],[0, 3, 4, 5, 7],638349312⟩

private theorem checked256 : pos256.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos257 : SearchPosition := ⟨6,10,[(1,0,2),(6,1,9)],[0, 2, 3, 4, 5, 7],438239232⟩

private def saved257 : Saved ledger ranks :=
  Saved.insert pos256 checked256 (Saved.empty ledger ranks)

private theorem checked257 : pos257.Tested ledger ranks :=
  saved257.completes pos257 (by kernel_check_true)

private def pos258 : SearchPosition := ⟨5,11,[(1,0,2),(6,1,10),(7,0,6)],[0, 2, 3, 4, 5],621539328⟩

private theorem checked258 : pos258.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos259 : SearchPosition := ⟨6,11,[(1,0,2),(6,1,10)],[0, 2, 3, 4, 5, 7],408972288⟩

private def saved259 : Saved ledger ranks :=
  Saved.insert pos258 checked258 (Saved.empty ledger ranks)

private theorem checked259 : pos259.Tested ledger ranks :=
  saved259.completes pos259 (by kernel_check_true)

private def pos260 : SearchPosition := ⟨6,10,[(1,0,2),(6,1,5)],[0, 2, 3, 4, 5, 7],410640384⟩

private theorem checked260 : pos260.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos261 : SearchPosition := ⟨5,10,[(1,0,2),(6,1,3),(7,0,6)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked261 : pos261.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos262 : SearchPosition := ⟨6,10,[(1,0,2),(6,1,3)],[0, 2, 3, 4, 5, 7],407076864⟩

private def saved262 : Saved ledger ranks :=
  Saved.insert pos261 checked261 (Saved.empty ledger ranks)

private theorem checked262 : pos262.Tested ledger ranks :=
  saved262.completes pos262 (by kernel_check_true)

private def pos263 : SearchPosition := ⟨5,10,[(1,0,2),(6,1,8),(7,0,6)],[0, 2, 3, 4, 5],614750208⟩

private theorem checked263 : pos263.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos264 : SearchPosition := ⟨6,10,[(1,0,2),(6,1,8)],[0, 2, 3, 4, 5, 7],400723968⟩

private def saved264 : Saved ledger ranks :=
  Saved.insert pos263 checked263 (Saved.empty ledger ranks)

private theorem checked264 : pos264.Tested ledger ranks :=
  saved264.completes pos264 (by kernel_check_true)

private def pos265 : SearchPosition := ⟨6,10,[(1,0,2),(6,1,6)],[0, 2, 3, 4, 5, 7],405110784⟩

private theorem checked265 : pos265.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos266 : SearchPosition := ⟨5,10,[(1,0,2),(6,1,4),(7,0,6)],[0, 2, 3, 4, 5],617693184⟩

private theorem checked266 : pos266.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos267 : SearchPosition := ⟨6,10,[(1,0,2),(6,1,4)],[0, 2, 3, 4, 5, 7],403550208⟩

private def saved267 : Saved ledger ranks :=
  Saved.insert pos266 checked266 (Saved.empty ledger ranks)

private theorem checked267 : pos267.Tested ledger ranks :=
  saved267.completes pos267 (by kernel_check_true)

private def pos268 : SearchPosition := ⟨6,10,[(1,0,2),(6,1,2)],[0, 2, 3, 4, 5, 7],402167808⟩

private theorem checked268 : pos268.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos269 : SearchPosition := ⟨6,10,[(1,0,2),(6,1,0)],[0, 2, 3, 4, 5, 7],380289024⟩

private theorem checked269 : pos269.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos270 : SearchPosition := ⟨7,10,[(1,0,2)],[0, 2, 3, 4, 5, 6, 7],222216192⟩

private def saved270 : Saved ledger ranks :=
  Saved.insert pos255 checked255 (Saved.insert pos257 checked257 (Saved.insert pos259 checked259 (Saved.insert pos260 checked260 (Saved.insert pos262 checked262 (Saved.insert pos264 checked264 (Saved.insert pos265 checked265 (Saved.insert pos267 checked267 (Saved.insert pos268 checked268 (Saved.insert pos269 checked269 (Saved.empty ledger ranks))))))))))

private theorem checked270 : pos270.Tested ledger ranks :=
  saved270.completes pos270 (by kernel_check_true)

private def pos271 : SearchPosition := ⟨4,10,[(1,0,5),(6,1,7),(2,1,3),(4,1,5)],[0, 3, 5, 7],868749312⟩

private theorem checked271 : pos271.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos272 : SearchPosition := ⟨5,10,[(1,0,5),(6,1,7),(2,1,3)],[0, 3, 4, 5, 7],665014272⟩

private def saved272 : Saved ledger ranks :=
  Saved.insert pos271 checked271 (Saved.empty ledger ranks)

private theorem checked272 : pos272.Tested ledger ranks :=
  saved272.completes pos272 (by kernel_check_true)

private def pos273 : SearchPosition := ⟨5,11,[(1,0,5),(6,1,7),(2,1,10)],[0, 3, 4, 5, 7],613429248⟩

private theorem checked273 : pos273.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos274 : SearchPosition := ⟨6,10,[(1,0,5),(6,1,7)],[0, 2, 3, 4, 5, 7],438300672⟩

private def saved274 : Saved ledger ranks :=
  Saved.insert pos272 checked272 (Saved.insert pos273 checked273 (Saved.empty ledger ranks))

private theorem checked274 : pos274.Tested ledger ranks :=
  saved274.completes pos274 (by kernel_check_true)

private def pos275 : SearchPosition := ⟨5,10,[(1,0,5),(6,1,9),(7,0,6)],[0, 2, 3, 4, 5],640806912⟩

private theorem checked275 : pos275.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos276 : SearchPosition := ⟨6,10,[(1,0,5),(6,1,9)],[0, 2, 3, 4, 5, 7],432586752⟩

private def saved276 : Saved ledger ranks :=
  Saved.insert pos275 checked275 (Saved.empty ledger ranks)

private theorem checked276 : pos276.Tested ledger ranks :=
  saved276.completes pos276 (by kernel_check_true)

private def pos277 : SearchPosition := ⟨5,11,[(1,0,5),(6,1,10),(7,0,6)],[0, 2, 3, 4, 5],614688768⟩

private theorem checked277 : pos277.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos278 : SearchPosition := ⟨6,11,[(1,0,5),(6,1,10)],[0, 2, 3, 4, 5, 7],403227648⟩

private def saved278 : Saved ledger ranks :=
  Saved.insert pos277 checked277 (Saved.empty ledger ranks)

private theorem checked278 : pos278.Tested ledger ranks :=
  saved278.completes pos278 (by kernel_check_true)

private def pos279 : SearchPosition := ⟨6,10,[(1,0,5),(6,1,5)],[0, 2, 3, 4, 5, 7],402167808⟩

private theorem checked279 : pos279.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos280 : SearchPosition := ⟨5,10,[(1,0,5),(6,1,3),(7,0,6)],[0, 2, 3, 4, 5],615733248⟩

private theorem checked280 : pos280.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos281 : SearchPosition := ⟨6,10,[(1,0,5),(6,1,3)],[0, 2, 3, 4, 5, 7],400723968⟩

private def saved281 : Saved ledger ranks :=
  Saved.insert pos280 checked280 (Saved.empty ledger ranks)

private theorem checked281 : pos281.Tested ledger ranks :=
  saved281.completes pos281 (by kernel_check_true)

private def pos282 : SearchPosition := ⟨5,10,[(1,0,5),(6,1,8),(7,0,6)],[0, 2, 3, 4, 5],608329728⟩

private theorem checked282 : pos282.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos283 : SearchPosition := ⟨6,10,[(1,0,5),(6,1,8)],[0, 2, 3, 4, 5, 7],396668928⟩

private def saved283 : Saved ledger ranks :=
  Saved.insert pos282 checked282 (Saved.empty ledger ranks)

private theorem checked283 : pos283.Tested ledger ranks :=
  saved283.completes pos283 (by kernel_check_true)

private def pos284 : SearchPosition := ⟨5,10,[(1,0,5),(6,1,6),(7,0,6)],[0, 2, 3, 4, 5],605810688⟩

private theorem checked284 : pos284.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos285 : SearchPosition := ⟨6,10,[(1,0,5),(6,1,6)],[0, 2, 3, 4, 5, 7],398757888⟩

private def saved285 : Saved ledger ranks :=
  Saved.insert pos284 checked284 (Saved.empty ledger ranks)

private theorem checked285 : pos285.Tested ledger ranks :=
  saved285.completes pos285 (by kernel_check_true)

private def pos286 : SearchPosition := ⟨5,10,[(1,0,5),(6,1,4),(7,0,6)],[0, 2, 3, 4, 5],608759808⟩

private theorem checked286 : pos286.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos287 : SearchPosition := ⟨6,10,[(1,0,5),(6,1,4)],[0, 2, 3, 4, 5, 7],395778048⟩

private def saved287 : Saved ledger ranks :=
  Saved.insert pos286 checked286 (Saved.empty ledger ranks)

private theorem checked287 : pos287.Tested ledger ranks :=
  saved287.completes pos287 (by kernel_check_true)

private def pos288 : SearchPosition := ⟨5,10,[(1,0,5),(6,1,2),(7,0,6)],[0, 2, 3, 4, 5],611401728⟩

private theorem checked288 : pos288.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos289 : SearchPosition := ⟨6,10,[(1,0,5),(6,1,2)],[0, 2, 3, 4, 5, 7],401061888⟩

private def saved289 : Saved ledger ranks :=
  Saved.insert pos288 checked288 (Saved.empty ledger ranks)

private theorem checked289 : pos289.Tested ledger ranks :=
  saved289.completes pos289 (by kernel_check_true)

private def pos290 : SearchPosition := ⟨7,10,[(1,0,5)],[0, 2, 3, 4, 5, 6, 7],219758592⟩

private def saved290 : Saved ledger ranks :=
  Saved.insert pos274 checked274 (Saved.insert pos276 checked276 (Saved.insert pos278 checked278 (Saved.insert pos279 checked279 (Saved.insert pos281 checked281 (Saved.insert pos283 checked283 (Saved.insert pos285 checked285 (Saved.insert pos287 checked287 (Saved.insert pos289 checked289 (Saved.empty ledger ranks)))))))))

private theorem checked290 : pos290.Tested ledger ranks :=
  saved290.completes pos290 (by kernel_check_true)

private def pos291 : SearchPosition := ⟨4,10,[(1,0,3),(6,1,7),(2,1,3),(4,1,5)],[0, 3, 5, 7],868749312⟩

private theorem checked291 : pos291.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos292 : SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,1,3)],[0, 3, 4, 5, 7],666365952⟩

private def saved292 : Saved ledger ranks :=
  Saved.insert pos291 checked291 (Saved.empty ledger ranks)

private theorem checked292 : pos292.Tested ledger ranks :=
  saved292.completes pos292 (by kernel_check_true)

private def pos293 : SearchPosition := ⟨5,11,[(1,0,3),(6,1,7),(2,1,10)],[0, 3, 4, 5, 7],617945088⟩

private theorem checked293 : pos293.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos294 : SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,1,2)],[0, 3, 4, 5, 7],618467328⟩

private theorem checked294 : pos294.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos295 : SearchPosition := ⟨6,10,[(1,0,3),(6,1,7)],[0, 2, 3, 4, 5, 7],438300672⟩

private def saved295 : Saved ledger ranks :=
  Saved.insert pos292 checked292 (Saved.insert pos293 checked293 (Saved.insert pos294 checked294 (Saved.empty ledger ranks)))

private theorem checked295 : pos295.Tested ledger ranks :=
  saved295.completes pos295 (by kernel_check_true)

private def pos296 : SearchPosition := ⟨5,10,[(1,0,3),(6,1,9),(7,0,6)],[0, 2, 3, 4, 5],640806912⟩

private theorem checked296 : pos296.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos297 : SearchPosition := ⟨6,10,[(1,0,3),(6,1,9)],[0, 2, 3, 4, 5, 7],432586752⟩

private def saved297 : Saved ledger ranks :=
  Saved.insert pos296 checked296 (Saved.empty ledger ranks)

private theorem checked297 : pos297.Tested ledger ranks :=
  saved297.completes pos297 (by kernel_check_true)

private def pos298 : SearchPosition := ⟨5,11,[(1,0,3),(6,1,10),(7,0,6)],[0, 2, 3, 4, 5],614688768⟩

private theorem checked298 : pos298.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos299 : SearchPosition := ⟨6,11,[(1,0,3),(6,1,10)],[0, 2, 3, 4, 5, 7],403227648⟩

private def saved299 : Saved ledger ranks :=
  Saved.insert pos298 checked298 (Saved.empty ledger ranks)

private theorem checked299 : pos299.Tested ledger ranks :=
  saved299.completes pos299 (by kernel_check_true)

private def pos300 : SearchPosition := ⟨5,10,[(1,0,3),(6,1,5),(7,0,6)],[0, 2, 3, 4, 5],615733248⟩

private theorem checked300 : pos300.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos301 : SearchPosition := ⟨6,10,[(1,0,3),(6,1,5)],[0, 2, 3, 4, 5, 7],400723968⟩

private def saved301 : Saved ledger ranks :=
  Saved.insert pos300 checked300 (Saved.empty ledger ranks)

private theorem checked301 : pos301.Tested ledger ranks :=
  saved301.completes pos301 (by kernel_check_true)

private def pos302 : SearchPosition := ⟨5,10,[(1,0,3),(6,1,3),(7,0,6)],[0, 2, 3, 4, 5],611309568⟩

private theorem checked302 : pos302.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos303 : SearchPosition := ⟨6,10,[(1,0,3),(6,1,3)],[0, 2, 3, 4, 5, 7],402167808⟩

private def saved303 : Saved ledger ranks :=
  Saved.insert pos302 checked302 (Saved.empty ledger ranks)

private theorem checked303 : pos303.Tested ledger ranks :=
  saved303.completes pos303 (by kernel_check_true)

private def pos304 : SearchPosition := ⟨5,10,[(1,0,3),(6,1,8),(7,0,6)],[0, 2, 3, 4, 5],611401728⟩

private theorem checked304 : pos304.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos305 : SearchPosition := ⟨6,10,[(1,0,3),(6,1,8)],[0, 2, 3, 4, 5, 7],401061888⟩

private def saved305 : Saved ledger ranks :=
  Saved.insert pos304 checked304 (Saved.empty ledger ranks)

private theorem checked305 : pos305.Tested ledger ranks :=
  saved305.completes pos305 (by kernel_check_true)

private def pos306 : SearchPosition := ⟨5,10,[(1,0,3),(6,1,6),(7,0,6)],[0, 2, 3, 4, 5],605810688⟩

private theorem checked306 : pos306.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos307 : SearchPosition := ⟨6,10,[(1,0,3),(6,1,6)],[0, 2, 3, 4, 5, 7],398757888⟩

private def saved307 : Saved ledger ranks :=
  Saved.insert pos306 checked306 (Saved.empty ledger ranks)

private theorem checked307 : pos307.Tested ledger ranks :=
  saved307.completes pos307 (by kernel_check_true)

private def pos308 : SearchPosition := ⟨5,10,[(1,0,3),(6,1,4),(7,0,6)],[0, 2, 3, 4, 5],608759808⟩

private theorem checked308 : pos308.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos309 : SearchPosition := ⟨6,10,[(1,0,3),(6,1,4)],[0, 2, 3, 4, 5, 7],395778048⟩

private def saved309 : Saved ledger ranks :=
  Saved.insert pos308 checked308 (Saved.empty ledger ranks)

private theorem checked309 : pos309.Tested ledger ranks :=
  saved309.completes pos309 (by kernel_check_true)

private def pos310 : SearchPosition := ⟨5,10,[(1,0,3),(6,1,2),(7,0,6)],[0, 2, 3, 4, 5],608329728⟩

private theorem checked310 : pos310.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos311 : SearchPosition := ⟨6,10,[(1,0,3),(6,1,2)],[0, 2, 3, 4, 5, 7],396668928⟩

private def saved311 : Saved ledger ranks :=
  Saved.insert pos310 checked310 (Saved.empty ledger ranks)

private theorem checked311 : pos311.Tested ledger ranks :=
  saved311.completes pos311 (by kernel_check_true)

private def pos312 : SearchPosition := ⟨7,10,[(1,0,3)],[0, 2, 3, 4, 5, 6, 7],219758592⟩

private def saved312 : Saved ledger ranks :=
  Saved.insert pos295 checked295 (Saved.insert pos297 checked297 (Saved.insert pos299 checked299 (Saved.insert pos301 checked301 (Saved.insert pos303 checked303 (Saved.insert pos305 checked305 (Saved.insert pos307 checked307 (Saved.insert pos309 checked309 (Saved.insert pos311 checked311 (Saved.empty ledger ranks)))))))))

private theorem checked312 : pos312.Tested ledger ranks :=
  saved312.completes pos312 (by kernel_check_true)

private def pos313 : SearchPosition := ⟨5,10,[(1,0,6),(6,1,7),(7,0,6)],[0, 2, 3, 4, 5],617213952⟩

private theorem checked313 : pos313.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos314 : SearchPosition := ⟨6,10,[(1,0,6),(6,1,7)],[0, 2, 3, 4, 5, 7],423923712⟩

private def saved314 : Saved ledger ranks :=
  Saved.insert pos313 checked313 (Saved.empty ledger ranks)

private theorem checked314 : pos314.Tested ledger ranks :=
  saved314.completes pos314 (by kernel_check_true)

private def pos315 : SearchPosition := ⟨5,10,[(1,0,6),(6,1,9),(7,0,6)],[0, 2, 3, 4, 5],607506432⟩

private theorem checked315 : pos315.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos316 : SearchPosition := ⟨6,10,[(1,0,6),(6,1,9)],[0, 2, 3, 4, 5, 7],413786112⟩

private def saved316 : Saved ledger ranks :=
  Saved.insert pos315 checked315 (Saved.empty ledger ranks)

private theorem checked316 : pos316.Tested ledger ranks :=
  saved316.completes pos316 (by kernel_check_true)

private def pos317 : SearchPosition := ⟨6,11,[(1,0,6),(6,1,10)],[0, 2, 3, 4, 5, 7],385247232⟩

private theorem checked317 : pos317.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos318 : SearchPosition := ⟨6,10,[(1,0,6),(6,1,5)],[0, 2, 3, 4, 5, 7],384841728⟩

private theorem checked318 : pos318.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos319 : SearchPosition := ⟨6,10,[(1,0,6),(6,1,3)],[0, 2, 3, 4, 5, 7],384841728⟩

private theorem checked319 : pos319.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos320 : SearchPosition := ⟨6,10,[(1,0,6),(6,1,8)],[0, 2, 3, 4, 5, 7],379133952⟩

private theorem checked320 : pos320.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos321 : SearchPosition := ⟨6,10,[(1,0,6),(6,1,6)],[0, 2, 3, 4, 5, 7],381984768⟩

private theorem checked321 : pos321.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos322 : SearchPosition := ⟨6,10,[(1,0,6),(6,1,4)],[0, 2, 3, 4, 5, 7],378642432⟩

private theorem checked322 : pos322.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos323 : SearchPosition := ⟨6,10,[(1,0,6),(6,1,2)],[0, 2, 3, 4, 5, 7],379133952⟩

private theorem checked323 : pos323.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos324 : SearchPosition := ⟨7,10,[(1,0,6)],[0, 2, 3, 4, 5, 6, 7],216686592⟩

private def saved324 : Saved ledger ranks :=
  Saved.insert pos314 checked314 (Saved.insert pos316 checked316 (Saved.insert pos317 checked317 (Saved.insert pos318 checked318 (Saved.insert pos319 checked319 (Saved.insert pos320 checked320 (Saved.insert pos321 checked321 (Saved.insert pos322 checked322 (Saved.insert pos323 checked323 (Saved.empty ledger ranks)))))))))

private theorem checked324 : pos324.Tested ledger ranks :=
  saved324.completes pos324 (by kernel_check_true)

private def pos325 : SearchPosition := ⟨4,10,[(1,0,7),(6,1,7),(2,1,3),(4,1,5)],[0, 3, 5, 7],866598912⟩

private theorem checked325 : pos325.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos326 : SearchPosition := ⟨5,10,[(1,0,7),(6,1,7),(2,1,3)],[0, 3, 4, 5, 7],664645632⟩

private def saved326 : Saved ledger ranks :=
  Saved.insert pos325 checked325 (Saved.empty ledger ranks)

private theorem checked326 : pos326.Tested ledger ranks :=
  saved326.completes pos326 (by kernel_check_true)

private def pos327 : SearchPosition := ⟨5,11,[(1,0,7),(6,1,7),(2,1,10)],[0, 3, 4, 5, 7],612907008⟩

private theorem checked327 : pos327.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos328 : SearchPosition := ⟨5,10,[(1,0,7),(6,1,7),(2,1,8)],[0, 3, 4, 5, 7],612630528⟩

private theorem checked328 : pos328.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos329 : SearchPosition := ⟨6,10,[(1,0,7),(6,1,7)],[0, 2, 3, 4, 5, 7],438362112⟩

private def saved329 : Saved ledger ranks :=
  Saved.insert pos326 checked326 (Saved.insert pos327 checked327 (Saved.insert pos328 checked328 (Saved.empty ledger ranks)))

private theorem checked329 : pos329.Tested ledger ranks :=
  saved329.completes pos329 (by kernel_check_true)

private def pos330 : SearchPosition := ⟨5,10,[(1,0,7),(6,1,9),(7,0,6)],[0, 2, 3, 4, 5],643694592⟩

private theorem checked330 : pos330.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos331 : SearchPosition := ⟨5,10,[(1,0,7),(6,1,9),(7,0,1)],[0, 2, 3, 4, 5],626786304⟩

private theorem checked331 : pos331.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos332 : SearchPosition := ⟨5,10,[(1,0,7),(6,1,9),(7,0,2)],[0, 2, 3, 4, 5],605657088⟩

private theorem checked332 : pos332.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos333 : SearchPosition := ⟨6,10,[(1,0,7),(6,1,9)],[0, 2, 3, 4, 5, 7],429023232⟩

private def saved333 : Saved ledger ranks :=
  Saved.insert pos330 checked330 (Saved.insert pos331 checked331 (Saved.insert pos332 checked332 (Saved.empty ledger ranks)))

private theorem checked333 : pos333.Tested ledger ranks :=
  saved333.completes pos333 (by kernel_check_true)

private def pos334 : SearchPosition := ⟨5,11,[(1,0,7),(6,1,10),(7,0,6)],[0, 2, 3, 4, 5],618467328⟩

private theorem checked334 : pos334.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos335 : SearchPosition := ⟨6,11,[(1,0,7),(6,1,10)],[0, 2, 3, 4, 5, 7],404164608⟩

private def saved335 : Saved ledger ranks :=
  Saved.insert pos334 checked334 (Saved.empty ledger ranks)

private theorem checked335 : pos335.Tested ledger ranks :=
  saved335.completes pos335 (by kernel_check_true)

private def pos336 : SearchPosition := ⟨5,10,[(1,0,7),(6,1,5),(7,0,6)],[0, 2, 3, 4, 5],619266048⟩

private theorem checked336 : pos336.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos337 : SearchPosition := ⟨6,10,[(1,0,7),(6,1,5)],[0, 2, 3, 4, 5, 7],403021824⟩

private def saved337 : Saved ledger ranks :=
  Saved.insert pos336 checked336 (Saved.empty ledger ranks)

private theorem checked337 : pos337.Tested ledger ranks :=
  saved337.completes pos337 (by kernel_check_true)

private def pos338 : SearchPosition := ⟨5,10,[(1,0,7),(6,1,3),(7,0,6)],[0, 2, 3, 4, 5],619266048⟩

private theorem checked338 : pos338.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos339 : SearchPosition := ⟨6,10,[(1,0,7),(6,1,3)],[0, 2, 3, 4, 5, 7],403021824⟩

private def saved339 : Saved ledger ranks :=
  Saved.insert pos338 checked338 (Saved.empty ledger ranks)

private theorem checked339 : pos339.Tested ledger ranks :=
  saved339.completes pos339 (by kernel_check_true)

private def pos340 : SearchPosition := ⟨5,10,[(1,0,7),(6,1,8),(7,0,6)],[0, 2, 3, 4, 5],609804288⟩

private theorem checked340 : pos340.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos341 : SearchPosition := ⟨6,10,[(1,0,7),(6,1,8)],[0, 2, 3, 4, 5, 7],394795008⟩

private def saved341 : Saved ledger ranks :=
  Saved.insert pos340 checked340 (Saved.empty ledger ranks)

private theorem checked341 : pos341.Tested ledger ranks :=
  saved341.completes pos341 (by kernel_check_true)

private def pos342 : SearchPosition := ⟨5,10,[(1,0,7),(6,1,6),(7,0,6)],[0, 2, 3, 4, 5],612384768⟩

private theorem checked342 : pos342.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos343 : SearchPosition := ⟨6,10,[(1,0,7),(6,1,6)],[0, 2, 3, 4, 5, 7],404250624⟩

private def saved343 : Saved ledger ranks :=
  Saved.insert pos342 checked342 (Saved.empty ledger ranks)

private theorem checked343 : pos343.Tested ledger ranks :=
  saved343.completes pos343 (by kernel_check_true)

private def pos344 : SearchPosition := ⟨5,10,[(1,0,7),(6,1,4),(7,0,6)],[0, 2, 3, 4, 5],613060608⟩

private theorem checked344 : pos344.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos345 : SearchPosition := ⟨6,10,[(1,0,7),(6,1,4)],[0, 2, 3, 4, 5, 7],403826688⟩

private def saved345 : Saved ledger ranks :=
  Saved.insert pos344 checked344 (Saved.empty ledger ranks)

private theorem checked345 : pos345.Tested ledger ranks :=
  saved345.completes pos345 (by kernel_check_true)

private def pos346 : SearchPosition := ⟨5,10,[(1,0,7),(6,1,2),(7,0,6)],[0, 2, 3, 4, 5],609804288⟩

private theorem checked346 : pos346.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos347 : SearchPosition := ⟨6,10,[(1,0,7),(6,1,2)],[0, 2, 3, 4, 5, 7],394795008⟩

private def saved347 : Saved ledger ranks :=
  Saved.insert pos346 checked346 (Saved.empty ledger ranks)

private theorem checked347 : pos347.Tested ledger ranks :=
  saved347.completes pos347 (by kernel_check_true)

private def pos348 : SearchPosition := ⟨6,10,[(1,0,7),(6,1,0)],[0, 2, 3, 4, 5, 7],378568704⟩

private theorem checked348 : pos348.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos349 : SearchPosition := ⟨7,10,[(1,0,7)],[0, 2, 3, 4, 5, 6, 7],215457792⟩

private def saved349 : Saved ledger ranks :=
  Saved.insert pos329 checked329 (Saved.insert pos333 checked333 (Saved.insert pos335 checked335 (Saved.insert pos337 checked337 (Saved.insert pos339 checked339 (Saved.insert pos341 checked341 (Saved.insert pos343 checked343 (Saved.insert pos345 checked345 (Saved.insert pos347 checked347 (Saved.insert pos348 checked348 (Saved.empty ledger ranks))))))))))

private theorem checked349 : pos349.Tested ledger ranks :=
  saved349.completes pos349 (by kernel_check_true)

private def pos350 : SearchPosition := ⟨5,11,[(1,10,4),(6,1,7),(7,0,6)],[0, 2, 3, 4, 5],605601792⟩

private theorem checked350 : pos350.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos351 : SearchPosition := ⟨6,11,[(1,10,4),(6,1,7)],[0, 2, 3, 4, 5, 7],390531072⟩

private def saved351 : Saved ledger ranks :=
  Saved.insert pos350 checked350 (Saved.empty ledger ranks)

private theorem checked351 : pos351.Tested ledger ranks :=
  saved351.completes pos351 (by kernel_check_true)

private def pos352 : SearchPosition := ⟨6,11,[(1,10,4),(6,1,9)],[0, 2, 3, 4, 5, 7],372406272⟩

private theorem checked352 : pos352.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos353 : SearchPosition := ⟨7,11,[(1,10,4)],[0, 2, 3, 4, 5, 6, 7],167503872⟩

private def saved353 : Saved ledger ranks :=
  Saved.insert pos351 checked351 (Saved.insert pos352 checked352 (Saved.empty ledger ranks))

private theorem checked353 : pos353.Tested ledger ranks :=
  saved353.completes pos353 (by kernel_check_true)

private def pos354 : SearchPosition := ⟨5,10,[(1,7,4),(6,1,7),(7,0,6)],[0, 2, 3, 4, 5],603389952⟩

private theorem checked354 : pos354.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos355 : SearchPosition := ⟨6,10,[(1,7,4),(6,1,7)],[0, 2, 3, 4, 5, 7],388227072⟩

private def saved355 : Saved ledger ranks :=
  Saved.insert pos354 checked354 (Saved.empty ledger ranks)

private theorem checked355 : pos355.Tested ledger ranks :=
  saved355.completes pos355 (by kernel_check_true)

private def pos356 : SearchPosition := ⟨6,10,[(1,7,4),(6,1,9)],[0, 2, 3, 4, 5, 7],369303552⟩

private theorem checked356 : pos356.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos357 : SearchPosition := ⟨7,10,[(1,7,4)],[0, 2, 3, 4, 5, 6, 7],165138432⟩

private def saved357 : Saved ledger ranks :=
  Saved.insert pos355 checked355 (Saved.insert pos356 checked356 (Saved.empty ledger ranks))

private theorem checked357 : pos357.Tested ledger ranks :=
  saved357.completes pos357 (by kernel_check_true)

private def pos358 : SearchPosition := ⟨5,10,[(1,8,4),(7,0,6),(3,0,2)],[0, 2, 4, 5, 6],609964032⟩

private theorem checked358 : pos358.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos359 : SearchPosition := ⟨6,10,[(1,8,4),(7,0,6)],[0, 2, 3, 4, 5, 6],383311872⟩

private def saved359 : Saved ledger ranks :=
  Saved.insert pos358 checked358 (Saved.empty ledger ranks)

private theorem checked359 : pos359.Tested ledger ranks :=
  saved359.completes pos359 (by kernel_check_true)

private def pos360 : SearchPosition := ⟨7,10,[(1,8,4)],[0, 2, 3, 4, 5, 6, 7],160899072⟩

private def saved360 : Saved ledger ranks :=
  Saved.insert pos359 checked359 (Saved.empty ledger ranks)

private theorem checked360 : pos360.Tested ledger ranks :=
  saved360.completes pos360 (by kernel_check_true)

private def pos361 : SearchPosition := ⟨5,10,[(1,2,4),(7,0,6),(3,0,2)],[0, 2, 4, 5, 6],610455552⟩

private theorem checked361 : pos361.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos362 : SearchPosition := ⟨6,10,[(1,2,4),(7,0,6)],[0, 2, 3, 4, 5, 6],383311872⟩

private def saved362 : Saved ledger ranks :=
  Saved.insert pos361 checked361 (Saved.empty ledger ranks)

private theorem checked362 : pos362.Tested ledger ranks :=
  saved362.completes pos362 (by kernel_check_true)

private def pos363 : SearchPosition := ⟨7,10,[(1,2,4)],[0, 2, 3, 4, 5, 6, 7],160899072⟩

private def saved363 : Saved ledger ranks :=
  Saved.insert pos362 checked362 (Saved.empty ledger ranks)

private theorem checked363 : pos363.Tested ledger ranks :=
  saved363.completes pos363 (by kernel_check_true)

private def pos364 : SearchPosition := ⟨5,10,[(1,9,4),(7,0,6),(6,1,7)],[0, 2, 3, 4, 5],596815872⟩

private theorem checked364 : pos364.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos365 : SearchPosition := ⟨6,10,[(1,9,4),(7,0,6)],[0, 2, 3, 4, 5, 6],387366912⟩

private def saved365 : Saved ledger ranks :=
  Saved.insert pos364 checked364 (Saved.empty ledger ranks)

private theorem checked365 : pos365.Tested ledger ranks :=
  saved365.completes pos365 (by kernel_check_true)

private def pos366 : SearchPosition := ⟨7,10,[(1,9,4)],[0, 2, 3, 4, 5, 6, 7],160591872⟩

private def saved366 : Saved ledger ranks :=
  Saved.insert pos365 checked365 (Saved.empty ledger ranks)

private theorem checked366 : pos366.Tested ledger ranks :=
  saved366.completes pos366 (by kernel_check_true)

private def pos367 : SearchPosition := ⟨5,10,[(1,6,4),(7,0,6),(6,1,7)],[0, 2, 3, 4, 5],613834752⟩

private theorem checked367 : pos367.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos368 : SearchPosition := ⟨6,10,[(1,6,4),(7,0,6)],[0, 2, 3, 4, 5, 6],387612672⟩

private def saved368 : Saved ledger ranks :=
  Saved.insert pos367 checked367 (Saved.empty ledger ranks)

private theorem checked368 : pos368.Tested ledger ranks :=
  saved368.completes pos368 (by kernel_check_true)

private def pos369 : SearchPosition := ⟨7,10,[(1,6,4)],[0, 2, 3, 4, 5, 6, 7],160223232⟩

private def saved369 : Saved ledger ranks :=
  Saved.insert pos368 checked368 (Saved.empty ledger ranks)

private theorem checked369 : pos369.Tested ledger ranks :=
  saved369.completes pos369 (by kernel_check_true)

private def pos370 : SearchPosition := ⟨5,10,[(1,5,4),(7,0,6),(3,0,2)],[0, 2, 4, 5, 6],612913152⟩

private theorem checked370 : pos370.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos371 : SearchPosition := ⟨6,10,[(1,5,4),(7,0,6)],[0, 2, 3, 4, 5, 6],384172032⟩

private def saved371 : Saved ledger ranks :=
  Saved.insert pos370 checked370 (Saved.empty ledger ranks)

private theorem checked371 : pos371.Tested ledger ranks :=
  saved371.completes pos371 (by kernel_check_true)

private def pos372 : SearchPosition := ⟨7,10,[(1,5,4)],[0, 2, 3, 4, 5, 6, 7],159240192⟩

private def saved372 : Saved ledger ranks :=
  Saved.insert pos371 checked371 (Saved.empty ledger ranks)

private theorem checked372 : pos372.Tested ledger ranks :=
  saved372.completes pos372 (by kernel_check_true)

private def pos373 : SearchPosition := ⟨5,10,[(1,3,4),(7,0,6),(3,0,2)],[0, 2, 4, 5, 6],610332672⟩

private theorem checked373 : pos373.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos374 : SearchPosition := ⟨6,10,[(1,3,4),(7,0,6)],[0, 2, 3, 4, 5, 6],384172032⟩

private def saved374 : Saved ledger ranks :=
  Saved.insert pos373 checked373 (Saved.empty ledger ranks)

private theorem checked374 : pos374.Tested ledger ranks :=
  saved374.completes pos374 (by kernel_check_true)

private def pos375 : SearchPosition := ⟨7,10,[(1,3,4)],[0, 2, 3, 4, 5, 6, 7],159240192⟩

private def saved375 : Saved ledger ranks :=
  Saved.insert pos374 checked374 (Saved.empty ledger ranks)

private theorem checked375 : pos375.Tested ledger ranks :=
  saved375.completes pos375 (by kernel_check_true)

private def pos376 : SearchPosition := ⟨6,10,[(1,1,4),(7,0,6)],[0, 2, 3, 4, 5, 6],375693312⟩

private theorem checked376 : pos376.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos377 : SearchPosition := ⟨7,10,[(1,1,4)],[0, 2, 3, 4, 5, 6, 7],154324992⟩

private def saved377 : Saved ledger ranks :=
  Saved.insert pos376 checked376 (Saved.empty ledger ranks)

private theorem checked377 : pos377.Tested ledger ranks :=
  saved377.completes pos377 (by kernel_check_true)

private def pos378 : SearchPosition := ⟨7,10,[(1,6,9)],[0, 2, 3, 4, 5, 6, 7],124035072⟩

private theorem checked378 : pos378.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos379 : SearchPosition := ⟨7,10,[(1,7,9)],[0, 2, 3, 4, 5, 6, 7],122923008⟩

private theorem checked379 : pos379.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos380 : SearchPosition := ⟨7,10,[(1,6,5)],[0, 2, 3, 4, 5, 6, 7],119427072⟩

private theorem checked380 : pos380.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos381 : SearchPosition := ⟨7,10,[(1,6,3)],[0, 2, 3, 4, 5, 6, 7],119427072⟩

private theorem checked381 : pos381.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos382 : SearchPosition := ⟨7,10,[(1,8,9)],[0, 2, 3, 4, 5, 6, 7],118566912⟩

private theorem checked382 : pos382.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos383 : SearchPosition := ⟨7,10,[(1,2,9)],[0, 2, 3, 4, 5, 6, 7],118566912⟩

private theorem checked383 : pos383.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos384 : SearchPosition := ⟨7,11,[(1,6,10)],[0, 2, 3, 4, 5, 6, 7],118106112⟩

private theorem checked384 : pos384.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos385 : SearchPosition := ⟨7,10,[(1,7,1)],[0, 2, 3, 4, 5, 6, 7],117952512⟩

private theorem checked385 : pos385.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos386 : SearchPosition := ⟨7,11,[(1,10,9)],[0, 2, 3, 4, 5, 6, 7],117368832⟩

private theorem checked386 : pos386.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos387 : SearchPosition := ⟨7,10,[(1,8,3)],[0, 2, 3, 4, 5, 6, 7],117153792⟩

private theorem checked387 : pos387.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos388 : SearchPosition := ⟨7,10,[(1,2,5)],[0, 2, 3, 4, 5, 6, 7],117153792⟩

private theorem checked388 : pos388.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos389 : SearchPosition := ⟨7,10,[(1,1,7)],[0, 2, 3, 4, 5, 6, 7],117030912⟩

private theorem checked389 : pos389.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos390 : SearchPosition := ⟨7,11,[(1,10,5)],[0, 2, 3, 4, 5, 6, 7],117000192⟩

private theorem checked390 : pos390.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos391 : SearchPosition := ⟨7,11,[(1,10,3)],[0, 2, 3, 4, 5, 6, 7],117000192⟩

private theorem checked391 : pos391.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos392 : SearchPosition := ⟨7,10,[(1,8,5)],[0, 2, 3, 4, 5, 6, 7],116969472⟩

private theorem checked392 : pos392.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos393 : SearchPosition := ⟨7,10,[(1,2,3)],[0, 2, 3, 4, 5, 6, 7],116969472⟩

private theorem checked393 : pos393.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos394 : SearchPosition := ⟨7,10,[(1,7,5)],[0, 2, 3, 4, 5, 6, 7],116723712⟩

private theorem checked394 : pos394.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos395 : SearchPosition := ⟨7,10,[(1,7,3)],[0, 2, 3, 4, 5, 6, 7],116723712⟩

private theorem checked395 : pos395.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos396 : SearchPosition := ⟨7,10,[(1,6,7)],[0, 2, 3, 4, 5, 6, 7],115433472⟩

private theorem checked396 : pos396.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos397 : SearchPosition := ⟨7,11,[(1,7,10)],[0, 2, 3, 4, 5, 6, 7],114665472⟩

private theorem checked397 : pos397.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos398 : SearchPosition := ⟨7,10,[(1,9,7)],[0, 2, 3, 4, 5, 6, 7],114659328⟩

private theorem checked398 : pos398.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos399 : SearchPosition := ⟨7,10,[(1,1,5)],[0, 2, 3, 4, 5, 6, 7],114628608⟩

private theorem checked399 : pos399.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos400 : SearchPosition := ⟨7,10,[(1,1,3)],[0, 2, 3, 4, 5, 6, 7],114628608⟩

private theorem checked400 : pos400.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos401 : SearchPosition := ⟨7,11,[(1,1,10)],[0, 2, 3, 4, 5, 6, 7],114204672⟩

private theorem checked401 : pos401.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos402 : SearchPosition := ⟨7,11,[(1,8,10)],[0, 2, 3, 4, 5, 6, 7],113958912⟩

private theorem checked402 : pos402.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos403 : SearchPosition := ⟨7,11,[(1,2,10)],[0, 2, 3, 4, 5, 6, 7],113958912⟩

private theorem checked403 : pos403.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos404 : SearchPosition := ⟨7,12,[(1,10,11)],[0, 2, 3, 4, 5, 6, 7],113359872⟩

private theorem checked404 : pos404.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos405 : SearchPosition := ⟨7,11,[(1,10,8)],[0, 2, 3, 4, 5, 6, 7],112760832⟩

private theorem checked405 : pos405.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos406 : SearchPosition := ⟨7,11,[(1,10,2)],[0, 2, 3, 4, 5, 6, 7],112760832⟩

private theorem checked406 : pos406.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos407 : SearchPosition := ⟨7,10,[(1,6,8)],[0, 2, 3, 4, 5, 6, 7],112730112⟩

private theorem checked407 : pos407.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos408 : SearchPosition := ⟨7,10,[(1,6,2)],[0, 2, 3, 4, 5, 6, 7],112730112⟩

private theorem checked408 : pos408.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos409 : SearchPosition := ⟨7,11,[(1,10,1)],[0, 2, 3, 4, 5, 6, 7],112515072⟩

private theorem checked409 : pos409.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos410 : SearchPosition := ⟨7,11,[(1,10,7)],[0, 2, 3, 4, 5, 6, 7],112054272⟩

private theorem checked410 : pos410.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos411 : SearchPosition := ⟨7,10,[(1,2,7)],[0, 2, 3, 4, 5, 6, 7],111255552⟩

private theorem checked411 : pos411.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos412 : SearchPosition := ⟨7,10,[(1,5,9)],[0, 2, 3, 4, 5, 6, 7],111071232⟩

private theorem checked412 : pos412.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos413 : SearchPosition := ⟨7,10,[(1,3,9)],[0, 2, 3, 4, 5, 6, 7],111071232⟩

private theorem checked413 : pos413.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos414 : SearchPosition := ⟨7,11,[(1,5,10)],[0, 2, 3, 4, 5, 6, 7],109719552⟩

private theorem checked414 : pos414.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos415 : SearchPosition := ⟨7,11,[(1,3,10)],[0, 2, 3, 4, 5, 6, 7],109719552⟩

private theorem checked415 : pos415.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos416 : SearchPosition := ⟨7,11,[(1,9,10)],[0, 2, 3, 4, 5, 6, 7],109350912⟩

private theorem checked416 : pos416.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos417 : SearchPosition := ⟨7,10,[(1,9,8)],[0, 2, 3, 4, 5, 6, 7],109350912⟩

private theorem checked417 : pos417.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos418 : SearchPosition := ⟨7,10,[(1,9,2)],[0, 2, 3, 4, 5, 6, 7],109350912⟩

private theorem checked418 : pos418.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos419 : SearchPosition := ⟨7,10,[(1,3,5)],[0, 2, 3, 4, 5, 6, 7],108920832⟩

private theorem checked419 : pos419.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos420 : SearchPosition := ⟨7,10,[(1,2,8)],[0, 2, 3, 4, 5, 6, 7],108920832⟩

private theorem checked420 : pos420.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos421 : SearchPosition := ⟨7,10,[(1,3,8)],[0, 2, 3, 4, 5, 6, 7],108675072⟩

private theorem checked421 : pos421.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos422 : SearchPosition := ⟨7,10,[(1,5,8)],[0, 2, 3, 4, 5, 6, 7],108490752⟩

private theorem checked422 : pos422.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos423 : SearchPosition := ⟨7,10,[(1,5,7)],[0, 2, 3, 4, 5, 6, 7],106831872⟩

private theorem checked423 : pos423.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos424 : SearchPosition := ⟨7,10,[(1,3,7)],[0, 2, 3, 4, 5, 6, 7],106831872⟩

private theorem checked424 : pos424.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos425 : SearchPosition := ⟨7,10,[(1,6,1)],[0, 2, 3, 4, 5, 6, 7],106094592⟩

private theorem checked425 : pos425.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved426 : Saved ledger ranks :=
  Saved.insert pos141 checked141 (Saved.insert pos166 checked166 (Saved.insert pos192 checked192 (Saved.insert pos224 checked224 (Saved.insert pos252 checked252 (Saved.insert pos270 checked270 (Saved.insert pos290 checked290 (Saved.insert pos312 checked312 (Saved.insert pos324 checked324 (Saved.insert pos349 checked349 (Saved.insert pos353 checked353 (Saved.insert pos357 checked357 (Saved.insert pos360 checked360 (Saved.insert pos363 checked363 (Saved.insert pos366 checked366 (Saved.insert pos369 checked369 (Saved.insert pos372 checked372 (Saved.insert pos375 checked375 (Saved.insert pos377 checked377 (Saved.insert pos378 checked378 (Saved.insert pos379 checked379 (Saved.insert pos380 checked380 (Saved.insert pos381 checked381 (Saved.insert pos382 checked382 (Saved.insert pos383 checked383 (Saved.insert pos384 checked384 (Saved.insert pos385 checked385 (Saved.insert pos386 checked386 (Saved.insert pos387 checked387 (Saved.insert pos388 checked388 (Saved.insert pos389 checked389 (Saved.insert pos390 checked390 (Saved.insert pos391 checked391 (Saved.insert pos392 checked392 (Saved.insert pos393 checked393 (Saved.insert pos394 checked394 (Saved.insert pos395 checked395 (Saved.insert pos396 checked396 (Saved.insert pos397 checked397 (Saved.insert pos398 checked398 (Saved.insert pos399 checked399 (Saved.insert pos400 checked400 (Saved.insert pos401 checked401 (Saved.insert pos402 checked402 (Saved.insert pos403 checked403 (Saved.insert pos404 checked404 (Saved.insert pos405 checked405 (Saved.insert pos406 checked406 (Saved.insert pos407 checked407 (Saved.insert pos408 checked408 (Saved.insert pos409 checked409 (Saved.insert pos410 checked410 (Saved.insert pos411 checked411 (Saved.insert pos412 checked412 (Saved.insert pos413 checked413 (Saved.insert pos414 checked414 (Saved.insert pos415 checked415 (Saved.insert pos416 checked416 (Saved.insert pos417 checked417 (Saved.insert pos418 checked418 (Saved.insert pos419 checked419 (Saved.insert pos420 checked420 (Saved.insert pos421 checked421 (Saved.insert pos422 checked422 (Saved.insert pos423 checked423 (Saved.insert pos424 checked424 (Saved.insert pos425 checked425 (Saved.empty ledger ranks)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved426.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row8227
