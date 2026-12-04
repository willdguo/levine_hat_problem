import Levine.ResidualTransfers.Data8131

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 8131. -/
namespace Levine.BookPair.ResidualTransfers.Row8131

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨3,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,4),(5,0,5)],[0, 6, 7],1162739712⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,4)],[0, 5, 6, 7],952369152⟩

private def saved1 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.empty ledger ranks)

private theorem checked1 : pos1.Tested ledger ranks :=
  saved1.completes pos1 (by kernel_check_true)

private def pos2 : SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,3),(4,0,9)],[0, 5, 6, 7],898793472⟩

private theorem checked2 : pos2.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos3 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,8)],[0, 5, 6, 7],890437632⟩

private theorem checked3 : pos3.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos4 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,3)],[0, 5, 6, 7],893386752⟩

private theorem checked4 : pos4.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos5 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,3),(4,0,2)],[0, 5, 6, 7],893386752⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],717422592⟩

private def saved6 : Saved ledger ranks :=
  Saved.insert pos1 checked1 (Saved.insert pos2 checked2 (Saved.insert pos3 checked3 (Saved.insert pos4 checked4 (Saved.insert pos5 checked5 (Saved.empty ledger ranks)))))

private theorem checked6 : pos6.Tested ledger ranks :=
  saved6.completes pos6 (by kernel_check_true)

private def pos7 : SearchPosition := ⟨4,10,[(1,0,1),(2,0,2),(3,0,9),(4,0,4)],[0, 5, 6, 7],909606912⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,0,9)],[0, 4, 5, 6, 7],683016192⟩

private def saved8 : Saved ledger ranks :=
  Saved.insert pos7 checked7 (Saved.empty ledger ranks)

private theorem checked8 : pos8.Tested ledger ranks :=
  saved8.completes pos8 (by kernel_check_true)

private def pos9 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,8),(4,0,4)],[0, 5, 6, 7],902234112⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,8)],[0, 4, 5, 6, 7],678100992⟩

private def saved10 : Saved ledger ranks :=
  Saved.insert pos9 checked9 (Saved.empty ledger ranks)

private theorem checked10 : pos10.Tested ledger ranks :=
  saved10.completes pos10 (by kernel_check_true)

private def pos11 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,7),(4,0,4)],[0, 5, 6, 7],897318912⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,7)],[0, 4, 5, 6, 7],682033152⟩

private def saved12 : Saved ledger ranks :=
  Saved.insert pos11 checked11 (Saved.empty ledger ranks)

private theorem checked12 : pos12.Tested ledger ranks :=
  saved12.completes pos12 (by kernel_check_true)

private def pos13 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,6),(4,0,4)],[0, 5, 6, 7],906166272⟩

private theorem checked13 : pos13.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos14 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,6)],[0, 4, 5, 6, 7],682033152⟩

private def saved14 : Saved ledger ranks :=
  Saved.insert pos13 checked13 (Saved.empty ledger ranks)

private theorem checked14 : pos14.Tested ledger ranks :=
  saved14.completes pos14 (by kernel_check_true)

private def pos15 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,5),(4,0,4)],[0, 5, 6, 7],906166272⟩

private theorem checked15 : pos15.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos16 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,5)],[0, 4, 5, 6, 7],682033152⟩

private def saved16 : Saved ledger ranks :=
  Saved.insert pos15 checked15 (Saved.empty ledger ranks)

private theorem checked16 : pos16.Tested ledger ranks :=
  saved16.completes pos16 (by kernel_check_true)

private def pos17 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,2),(3,0,4),(4,0,4)],[0, 5, 6, 7],901251072⟩

private theorem checked17 : pos17.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos18 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,4)],[0, 4, 5, 6, 7],682033152⟩

private def saved18 : Saved ledger ranks :=
  Saved.insert pos17 checked17 (Saved.empty ledger ranks)

private theorem checked18 : pos18.Tested ledger ranks :=
  saved18.completes pos18 (by kernel_check_true)

private def pos19 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,2)],[0, 4, 5, 6, 7],650575872⟩

private theorem checked19 : pos19.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos20 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,0,1)],[0, 4, 5, 6, 7],650575872⟩

private theorem checked20 : pos20.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos21 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,2),(3,9,3)],[0, 4, 5, 6, 7],635338752⟩

private theorem checked21 : pos21.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos22 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,7,3)],[0, 4, 5, 6, 7],625999872⟩

private theorem checked22 : pos22.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos23 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,6,3)],[0, 4, 5, 6, 7],625999872⟩

private theorem checked23 : pos23.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos24 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,5,3)],[0, 4, 5, 6, 7],625999872⟩

private theorem checked24 : pos24.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos25 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,4,3)],[0, 4, 5, 6, 7],625999872⟩

private theorem checked25 : pos25.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos26 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,2,3)],[0, 4, 5, 6, 7],645660672⟩

private theorem checked26 : pos26.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos27 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,1,3)],[0, 4, 5, 6, 7],645660672⟩

private theorem checked27 : pos27.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos28 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,2),(3,8,3)],[0, 4, 5, 6, 7],617152512⟩

private theorem checked28 : pos28.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos29 : SearchPosition := ⟨6,9,[(1,0,1),(2,0,2)],[0, 3, 4, 5, 6, 7],515899392⟩

private def saved29 : Saved ledger ranks :=
  Saved.insert pos6 checked6 (Saved.insert pos8 checked8 (Saved.insert pos10 checked10 (Saved.insert pos12 checked12 (Saved.insert pos14 checked14 (Saved.insert pos16 checked16 (Saved.insert pos18 checked18 (Saved.insert pos19 checked19 (Saved.insert pos20 checked20 (Saved.insert pos21 checked21 (Saved.insert pos22 checked22 (Saved.insert pos23 checked23 (Saved.insert pos24 checked24 (Saved.insert pos25 checked25 (Saved.insert pos26 checked26 (Saved.insert pos27 checked27 (Saved.insert pos28 checked28 (Saved.empty ledger ranks)))))))))))))))))

private theorem checked29 : pos29.Tested ledger ranks :=
  saved29.completes pos29 (by kernel_check_true)

private def pos30 : SearchPosition := ⟨4,10,[(1,0,1),(2,0,9),(3,0,3),(4,0,4)],[0, 5, 6, 7],909606912⟩

private theorem checked30 : pos30.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos31 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,3)],[0, 4, 5, 6, 7],683016192⟩

private def saved31 : Saved ledger ranks :=
  Saved.insert pos30 checked30 (Saved.empty ledger ranks)

private theorem checked31 : pos31.Tested ledger ranks :=
  saved31.completes pos31 (by kernel_check_true)

private def pos32 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,9)],[0, 4, 5, 6, 7],621576192⟩

private theorem checked32 : pos32.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos33 : SearchPosition := ⟨5,11,[(1,0,1),(2,0,9),(3,0,10)],[0, 4, 5, 6, 7],637550592⟩

private theorem checked33 : pos33.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos34 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,8)],[0, 4, 5, 6, 7],635338752⟩

private theorem checked34 : pos34.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos35 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,7)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked35 : pos35.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos36 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,6)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked36 : pos36.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos37 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,5)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked37 : pos37.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos38 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,4)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked38 : pos38.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos39 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,9),(3,0,2)],[0, 4, 5, 6, 7],621084672⟩

private theorem checked39 : pos39.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos40 : SearchPosition := ⟨6,10,[(1,0,1),(2,0,9)],[0, 3, 4, 5, 6, 7],465764352⟩

private def saved40 : Saved ledger ranks :=
  Saved.insert pos31 checked31 (Saved.insert pos32 checked32 (Saved.insert pos33 checked33 (Saved.insert pos34 checked34 (Saved.insert pos35 checked35 (Saved.insert pos36 checked36 (Saved.insert pos37 checked37 (Saved.insert pos38 checked38 (Saved.insert pos39 checked39 (Saved.empty ledger ranks)))))))))

private theorem checked40 : pos40.Tested ledger ranks :=
  saved40.completes pos40 (by kernel_check_true)

private def pos41 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,8),(3,0,3),(4,0,4)],[0, 5, 6, 7],902234112⟩

private theorem checked41 : pos41.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos42 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,0,3)],[0, 4, 5, 6, 7],678100992⟩

private def saved42 : Saved ledger ranks :=
  Saved.insert pos41 checked41 (Saved.empty ledger ranks)

private theorem checked42 : pos42.Tested ledger ranks :=
  saved42.completes pos42 (by kernel_check_true)

private def pos43 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,8),(3,0,9)],[0, 4, 5, 6, 7],635338752⟩

private theorem checked43 : pos43.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos44 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,0,6)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked44 : pos44.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos45 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,0,5)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked45 : pos45.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos46 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,8),(3,0,4)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked46 : pos46.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos47 : SearchPosition := ⟨6,9,[(1,0,1),(2,0,8)],[0, 3, 4, 5, 6, 7],459866112⟩

private def saved47 : Saved ledger ranks :=
  Saved.insert pos42 checked42 (Saved.insert pos43 checked43 (Saved.insert pos44 checked44 (Saved.insert pos45 checked45 (Saved.insert pos46 checked46 (Saved.empty ledger ranks)))))

private theorem checked47 : pos47.Tested ledger ranks :=
  saved47.completes pos47 (by kernel_check_true)

private def pos48 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,7),(3,0,3),(4,0,4)],[0, 5, 6, 7],906166272⟩

private theorem checked48 : pos48.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos49 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,0,3)],[0, 4, 5, 6, 7],682033152⟩

private def saved49 : Saved ledger ranks :=
  Saved.insert pos48 checked48 (Saved.empty ledger ranks)

private theorem checked49 : pos49.Tested ledger ranks :=
  saved49.completes pos49 (by kernel_check_true)

private def pos50 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,7),(3,0,9)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked50 : pos50.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos51 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,0,8)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked51 : pos51.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos52 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,0,6)],[0, 4, 5, 6, 7],643694592⟩

private theorem checked52 : pos52.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos53 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,0,5)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked53 : pos53.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos54 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,7),(3,0,4)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked54 : pos54.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos55 : SearchPosition := ⟨6,9,[(1,0,1),(2,0,7)],[0, 3, 4, 5, 6, 7],461832192⟩

private def saved55 : Saved ledger ranks :=
  Saved.insert pos49 checked49 (Saved.insert pos50 checked50 (Saved.insert pos51 checked51 (Saved.insert pos52 checked52 (Saved.insert pos53 checked53 (Saved.insert pos54 checked54 (Saved.empty ledger ranks))))))

private theorem checked55 : pos55.Tested ledger ranks :=
  saved55.completes pos55 (by kernel_check_true)

private def pos56 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,6),(3,0,3),(4,0,4)],[0, 5, 6, 7],897318912⟩

private theorem checked56 : pos56.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos57 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,6),(3,0,3)],[0, 4, 5, 6, 7],682033152⟩

private def saved57 : Saved ledger ranks :=
  Saved.insert pos56 checked56 (Saved.empty ledger ranks)

private theorem checked57 : pos57.Tested ledger ranks :=
  saved57.completes pos57 (by kernel_check_true)

private def pos58 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,6),(3,0,9)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked58 : pos58.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos59 : SearchPosition := ⟨6,9,[(1,0,1),(2,0,6)],[0, 3, 4, 5, 6, 7],461832192⟩

private def saved59 : Saved ledger ranks :=
  Saved.insert pos57 checked57 (Saved.insert pos58 checked58 (Saved.empty ledger ranks))

private theorem checked59 : pos59.Tested ledger ranks :=
  saved59.completes pos59 (by kernel_check_true)

private def pos60 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,5),(3,0,3),(4,0,4)],[0, 5, 6, 7],906166272⟩

private theorem checked60 : pos60.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos61 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,0,3)],[0, 4, 5, 6, 7],682033152⟩

private def saved61 : Saved ledger ranks :=
  Saved.insert pos60 checked60 (Saved.empty ledger ranks)

private theorem checked61 : pos61.Tested ledger ranks :=
  saved61.completes pos61 (by kernel_check_true)

private def pos62 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,5),(3,0,9)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked62 : pos62.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos63 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,0,8)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked63 : pos63.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos64 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,0,6)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked64 : pos64.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos65 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,5),(3,0,4)],[0, 4, 5, 6, 7],643694592⟩

private theorem checked65 : pos65.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos66 : SearchPosition := ⟨6,9,[(1,0,1),(2,0,5)],[0, 3, 4, 5, 6, 7],461832192⟩

private def saved66 : Saved ledger ranks :=
  Saved.insert pos61 checked61 (Saved.insert pos62 checked62 (Saved.insert pos63 checked63 (Saved.insert pos64 checked64 (Saved.insert pos65 checked65 (Saved.empty ledger ranks)))))

private theorem checked66 : pos66.Tested ledger ranks :=
  saved66.completes pos66 (by kernel_check_true)

private def pos67 : SearchPosition := ⟨4,9,[(1,0,1),(2,0,4),(3,0,3),(4,0,4)],[0, 5, 6, 7],901251072⟩

private theorem checked67 : pos67.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos68 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,0,3)],[0, 4, 5, 6, 7],682033152⟩

private def saved68 : Saved ledger ranks :=
  Saved.insert pos67 checked67 (Saved.empty ledger ranks)

private theorem checked68 : pos68.Tested ledger ranks :=
  saved68.completes pos68 (by kernel_check_true)

private def pos69 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,4),(3,0,9)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked69 : pos69.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos70 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,0,8)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked70 : pos70.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos71 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,0,6)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked71 : pos71.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos72 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,0,5)],[0, 4, 5, 6, 7],643694592⟩

private theorem checked72 : pos72.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos73 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,4),(3,0,2)],[0, 4, 5, 6, 7],620101632⟩

private theorem checked73 : pos73.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos74 : SearchPosition := ⟨6,9,[(1,0,1),(2,0,4)],[0, 3, 4, 5, 6, 7],461832192⟩

private def saved74 : Saved ledger ranks :=
  Saved.insert pos68 checked68 (Saved.insert pos69 checked69 (Saved.insert pos70 checked70 (Saved.insert pos71 checked71 (Saved.insert pos72 checked72 (Saved.insert pos73 checked73 (Saved.empty ledger ranks))))))

private theorem checked74 : pos74.Tested ledger ranks :=
  saved74.completes pos74 (by kernel_check_true)

private def pos75 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,3),(3,0,3)],[0, 4, 5, 6, 7],650575872⟩

private theorem checked75 : pos75.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos76 : SearchPosition := ⟨5,10,[(1,0,1),(2,0,3),(3,0,9)],[0, 4, 5, 6, 7],621084672⟩

private theorem checked76 : pos76.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos77 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,3),(3,0,4)],[0, 4, 5, 6, 7],620101632⟩

private theorem checked77 : pos77.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos78 : SearchPosition := ⟨6,9,[(1,0,1),(2,0,3)],[0, 3, 4, 5, 6, 7],453967872⟩

private def saved78 : Saved ledger ranks :=
  Saved.insert pos75 checked75 (Saved.insert pos76 checked76 (Saved.insert pos77 checked77 (Saved.empty ledger ranks)))

private theorem checked78 : pos78.Tested ledger ranks :=
  saved78.completes pos78 (by kernel_check_true)

private def pos79 : SearchPosition := ⟨5,9,[(1,0,1),(2,0,1),(3,0,3)],[0, 4, 5, 6, 7],650575872⟩

private theorem checked79 : pos79.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos80 : SearchPosition := ⟨6,9,[(1,0,1),(2,0,1)],[0, 3, 4, 5, 6, 7],456916992⟩

private def saved80 : Saved ledger ranks :=
  Saved.insert pos79 checked79 (Saved.empty ledger ranks)

private theorem checked80 : pos80.Tested ledger ranks :=
  saved80.completes pos80 (by kernel_check_true)

private def pos81 : SearchPosition := ⟨5,10,[(1,0,1),(2,9,2),(3,0,3)],[0, 4, 5, 6, 7],635338752⟩

private theorem checked81 : pos81.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos82 : SearchPosition := ⟨6,10,[(1,0,1),(2,9,2)],[0, 3, 4, 5, 6, 7],415629312⟩

private def saved82 : Saved ledger ranks :=
  Saved.insert pos81 checked81 (Saved.empty ledger ranks)

private theorem checked82 : pos82.Tested ledger ranks :=
  saved82.completes pos82 (by kernel_check_true)

private def pos83 : SearchPosition := ⟨5,9,[(1,0,1),(2,7,2),(3,0,3)],[0, 4, 5, 6, 7],625999872⟩

private theorem checked83 : pos83.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos84 : SearchPosition := ⟨6,9,[(1,0,1),(2,7,2)],[0, 3, 4, 5, 6, 7],407764992⟩

private def saved84 : Saved ledger ranks :=
  Saved.insert pos83 checked83 (Saved.empty ledger ranks)

private theorem checked84 : pos84.Tested ledger ranks :=
  saved84.completes pos84 (by kernel_check_true)

private def pos85 : SearchPosition := ⟨5,9,[(1,0,1),(2,6,2),(3,0,3)],[0, 4, 5, 6, 7],625999872⟩

private theorem checked85 : pos85.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos86 : SearchPosition := ⟨6,9,[(1,0,1),(2,6,2)],[0, 3, 4, 5, 6, 7],407764992⟩

private def saved86 : Saved ledger ranks :=
  Saved.insert pos85 checked85 (Saved.empty ledger ranks)

private theorem checked86 : pos86.Tested ledger ranks :=
  saved86.completes pos86 (by kernel_check_true)

private def pos87 : SearchPosition := ⟨5,9,[(1,0,1),(2,5,2),(3,0,3)],[0, 4, 5, 6, 7],625999872⟩

private theorem checked87 : pos87.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos88 : SearchPosition := ⟨6,9,[(1,0,1),(2,5,2)],[0, 3, 4, 5, 6, 7],407764992⟩

private def saved88 : Saved ledger ranks :=
  Saved.insert pos87 checked87 (Saved.empty ledger ranks)

private theorem checked88 : pos88.Tested ledger ranks :=
  saved88.completes pos88 (by kernel_check_true)

private def pos89 : SearchPosition := ⟨5,9,[(1,0,1),(2,4,2),(3,0,3)],[0, 4, 5, 6, 7],625999872⟩

private theorem checked89 : pos89.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos90 : SearchPosition := ⟨6,9,[(1,0,1),(2,4,2)],[0, 3, 4, 5, 6, 7],407764992⟩

private def saved90 : Saved ledger ranks :=
  Saved.insert pos89 checked89 (Saved.empty ledger ranks)

private theorem checked90 : pos90.Tested ledger ranks :=
  saved90.completes pos90 (by kernel_check_true)

private def pos91 : SearchPosition := ⟨5,9,[(1,0,1),(2,3,2),(3,0,3)],[0, 4, 5, 6, 7],645660672⟩

private theorem checked91 : pos91.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos92 : SearchPosition := ⟨6,9,[(1,0,1),(2,3,2)],[0, 3, 4, 5, 6, 7],407764992⟩

private def saved92 : Saved ledger ranks :=
  Saved.insert pos91 checked91 (Saved.empty ledger ranks)

private theorem checked92 : pos92.Tested ledger ranks :=
  saved92.completes pos92 (by kernel_check_true)

private def pos93 : SearchPosition := ⟨5,9,[(1,0,1),(2,1,2),(3,0,3)],[0, 4, 5, 6, 7],645660672⟩

private theorem checked93 : pos93.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos94 : SearchPosition := ⟨6,9,[(1,0,1),(2,1,2)],[0, 3, 4, 5, 6, 7],407764992⟩

private def saved94 : Saved ledger ranks :=
  Saved.insert pos93 checked93 (Saved.empty ledger ranks)

private theorem checked94 : pos94.Tested ledger ranks :=
  saved94.completes pos94 (by kernel_check_true)

private def pos95 : SearchPosition := ⟨5,9,[(1,0,1),(2,8,2),(3,0,3)],[0, 4, 5, 6, 7],617152512⟩

private theorem checked95 : pos95.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos96 : SearchPosition := ⟨6,9,[(1,0,1),(2,8,2)],[0, 3, 4, 5, 6, 7],397934592⟩

private def saved96 : Saved ledger ranks :=
  Saved.insert pos95 checked95 (Saved.empty ledger ranks)

private theorem checked96 : pos96.Tested ledger ranks :=
  saved96.completes pos96 (by kernel_check_true)

private def pos97 : SearchPosition := ⟨6,10,[(1,0,1),(2,1,9)],[0, 3, 4, 5, 6, 7],349765632⟩

private theorem checked97 : pos97.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos98 : SearchPosition := ⟨7,9,[(1,0,1)],[0, 2, 3, 4, 5, 6, 7],278003712⟩

private def saved98 : Saved ledger ranks :=
  Saved.insert pos29 checked29 (Saved.insert pos40 checked40 (Saved.insert pos47 checked47 (Saved.insert pos55 checked55 (Saved.insert pos59 checked59 (Saved.insert pos66 checked66 (Saved.insert pos74 checked74 (Saved.insert pos78 checked78 (Saved.insert pos80 checked80 (Saved.insert pos82 checked82 (Saved.insert pos84 checked84 (Saved.insert pos86 checked86 (Saved.insert pos88 checked88 (Saved.insert pos90 checked90 (Saved.insert pos92 checked92 (Saved.insert pos94 checked94 (Saved.insert pos96 checked96 (Saved.insert pos97 checked97 (Saved.empty ledger ranks))))))))))))))))))

private theorem checked98 : pos98.Tested ledger ranks :=
  saved98.completes pos98 (by kernel_check_true)

private def pos99 : SearchPosition := ⟨4,10,[(1,0,9),(2,0,2),(3,0,3),(4,0,4)],[0, 5, 6, 7],909606912⟩

private theorem checked99 : pos99.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos100 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],683016192⟩

private def saved100 : Saved ledger ranks :=
  Saved.insert pos99 checked99 (Saved.empty ledger ranks)

private theorem checked100 : pos100.Tested ledger ranks :=
  saved100.completes pos100 (by kernel_check_true)

private def pos101 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,9)],[0, 4, 5, 6, 7],621576192⟩

private theorem checked101 : pos101.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos102 : SearchPosition := ⟨5,11,[(1,0,9),(2,0,2),(3,0,10)],[0, 4, 5, 6, 7],637550592⟩

private theorem checked102 : pos102.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos103 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,8)],[0, 4, 5, 6, 7],635338752⟩

private theorem checked103 : pos103.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos104 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,7)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked104 : pos104.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos105 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,6)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked105 : pos105.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos106 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,5)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked106 : pos106.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos107 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,4)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked107 : pos107.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos108 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,2),(3,0,1)],[0, 4, 5, 6, 7],621084672⟩

private theorem checked108 : pos108.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos109 : SearchPosition := ⟨6,10,[(1,0,9),(2,0,2)],[0, 3, 4, 5, 6, 7],465764352⟩

private def saved109 : Saved ledger ranks :=
  Saved.insert pos100 checked100 (Saved.insert pos101 checked101 (Saved.insert pos102 checked102 (Saved.insert pos103 checked103 (Saved.insert pos104 checked104 (Saved.insert pos105 checked105 (Saved.insert pos106 checked106 (Saved.insert pos107 checked107 (Saved.insert pos108 checked108 (Saved.empty ledger ranks)))))))))

private theorem checked109 : pos109.Tested ledger ranks :=
  saved109.completes pos109 (by kernel_check_true)

private def pos110 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,9),(3,0,3)],[0, 4, 5, 6, 7],621576192⟩

private theorem checked110 : pos110.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos111 : SearchPosition := ⟨6,10,[(1,0,9),(2,0,9)],[0, 3, 4, 5, 6, 7],408748032⟩

private def saved111 : Saved ledger ranks :=
  Saved.insert pos110 checked110 (Saved.empty ledger ranks)

private theorem checked111 : pos111.Tested ledger ranks :=
  saved111.completes pos111 (by kernel_check_true)

private def pos112 : SearchPosition := ⟨5,11,[(1,0,9),(2,0,10),(3,0,3)],[0, 4, 5, 6, 7],637550592⟩

private theorem checked112 : pos112.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos113 : SearchPosition := ⟨6,11,[(1,0,9),(2,0,10)],[0, 3, 4, 5, 6, 7],415137792⟩

private def saved113 : Saved ledger ranks :=
  Saved.insert pos112 checked112 (Saved.empty ledger ranks)

private theorem checked113 : pos113.Tested ledger ranks :=
  saved113.completes pos113 (by kernel_check_true)

private def pos114 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,8),(3,0,3)],[0, 4, 5, 6, 7],635338752⟩

private theorem checked114 : pos114.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos115 : SearchPosition := ⟨6,10,[(1,0,9),(2,0,8)],[0, 3, 4, 5, 6, 7],412188672⟩

private def saved115 : Saved ledger ranks :=
  Saved.insert pos114 checked114 (Saved.empty ledger ranks)

private theorem checked115 : pos115.Tested ledger ranks :=
  saved115.completes pos115 (by kernel_check_true)

private def pos116 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,7),(3,0,3)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked116 : pos116.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos117 : SearchPosition := ⟨6,10,[(1,0,9),(2,0,7)],[0, 3, 4, 5, 6, 7],414646272⟩

private def saved117 : Saved ledger ranks :=
  Saved.insert pos116 checked116 (Saved.empty ledger ranks)

private theorem checked117 : pos117.Tested ledger ranks :=
  saved117.completes pos117 (by kernel_check_true)

private def pos118 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,6),(3,0,3)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked118 : pos118.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos119 : SearchPosition := ⟨6,10,[(1,0,9),(2,0,6)],[0, 3, 4, 5, 6, 7],414646272⟩

private def saved119 : Saved ledger ranks :=
  Saved.insert pos118 checked118 (Saved.empty ledger ranks)

private theorem checked119 : pos119.Tested ledger ranks :=
  saved119.completes pos119 (by kernel_check_true)

private def pos120 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,5),(3,0,3)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked120 : pos120.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos121 : SearchPosition := ⟨6,10,[(1,0,9),(2,0,5)],[0, 3, 4, 5, 6, 7],414646272⟩

private def saved121 : Saved ledger ranks :=
  Saved.insert pos120 checked120 (Saved.empty ledger ranks)

private theorem checked121 : pos121.Tested ledger ranks :=
  saved121.completes pos121 (by kernel_check_true)

private def pos122 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,4),(3,0,3)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked122 : pos122.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos123 : SearchPosition := ⟨6,10,[(1,0,9),(2,0,4)],[0, 3, 4, 5, 6, 7],414646272⟩

private def saved123 : Saved ledger ranks :=
  Saved.insert pos122 checked122 (Saved.empty ledger ranks)

private theorem checked123 : pos123.Tested ledger ranks :=
  saved123.completes pos123 (by kernel_check_true)

private def pos124 : SearchPosition := ⟨6,10,[(1,0,9),(2,0,3)],[0, 3, 4, 5, 6, 7],393510912⟩

private theorem checked124 : pos124.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos125 : SearchPosition := ⟨5,10,[(1,0,9),(2,0,1),(3,0,3)],[0, 4, 5, 6, 7],621084672⟩

private theorem checked125 : pos125.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos126 : SearchPosition := ⟨6,10,[(1,0,9),(2,0,1)],[0, 3, 4, 5, 6, 7],412680192⟩

private def saved126 : Saved ledger ranks :=
  Saved.insert pos125 checked125 (Saved.empty ledger ranks)

private theorem checked126 : pos126.Tested ledger ranks :=
  saved126.completes pos126 (by kernel_check_true)

private def pos127 : SearchPosition := ⟨6,10,[(1,0,9),(2,1,2)],[0, 3, 4, 5, 6, 7],358121472⟩

private theorem checked127 : pos127.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos128 : SearchPosition := ⟨7,10,[(1,0,9)],[0, 2, 3, 4, 5, 6, 7],230817792⟩

private def saved128 : Saved ledger ranks :=
  Saved.insert pos109 checked109 (Saved.insert pos111 checked111 (Saved.insert pos113 checked113 (Saved.insert pos115 checked115 (Saved.insert pos117 checked117 (Saved.insert pos119 checked119 (Saved.insert pos121 checked121 (Saved.insert pos123 checked123 (Saved.insert pos124 checked124 (Saved.insert pos126 checked126 (Saved.insert pos127 checked127 (Saved.empty ledger ranks)))))))))))

private theorem checked128 : pos128.Tested ledger ranks :=
  saved128.completes pos128 (by kernel_check_true)

private def pos129 : SearchPosition := ⟨4,9,[(1,0,8),(2,0,2),(3,0,3),(4,0,4)],[0, 5, 6, 7],902234112⟩

private theorem checked129 : pos129.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos130 : SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],678100992⟩

private def saved130 : Saved ledger ranks :=
  Saved.insert pos129 checked129 (Saved.empty ledger ranks)

private theorem checked130 : pos130.Tested ledger ranks :=
  saved130.completes pos130 (by kernel_check_true)

private def pos131 : SearchPosition := ⟨5,10,[(1,0,8),(2,0,2),(3,0,9)],[0, 4, 5, 6, 7],635338752⟩

private theorem checked131 : pos131.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos132 : SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,0,6)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked132 : pos132.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos133 : SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,0,5)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked133 : pos133.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos134 : SearchPosition := ⟨5,9,[(1,0,8),(2,0,2),(3,0,4)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked134 : pos134.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos135 : SearchPosition := ⟨6,9,[(1,0,8),(2,0,2)],[0, 3, 4, 5, 6, 7],459866112⟩

private def saved135 : Saved ledger ranks :=
  Saved.insert pos130 checked130 (Saved.insert pos131 checked131 (Saved.insert pos132 checked132 (Saved.insert pos133 checked133 (Saved.insert pos134 checked134 (Saved.empty ledger ranks)))))

private theorem checked135 : pos135.Tested ledger ranks :=
  saved135.completes pos135 (by kernel_check_true)

private def pos136 : SearchPosition := ⟨5,10,[(1,0,8),(2,0,9),(3,0,3)],[0, 4, 5, 6, 7],635338752⟩

private theorem checked136 : pos136.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos137 : SearchPosition := ⟨6,10,[(1,0,8),(2,0,9)],[0, 3, 4, 5, 6, 7],412188672⟩

private def saved137 : Saved ledger ranks :=
  Saved.insert pos136 checked136 (Saved.empty ledger ranks)

private theorem checked137 : pos137.Tested ledger ranks :=
  saved137.completes pos137 (by kernel_check_true)

private def pos138 : SearchPosition := ⟨6,9,[(1,0,8),(2,0,8)],[0, 3, 4, 5, 6, 7],402849792⟩

private theorem checked138 : pos138.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos139 : SearchPosition := ⟨5,9,[(1,0,8),(2,0,7),(3,0,3)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked139 : pos139.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos140 : SearchPosition := ⟨6,9,[(1,0,8),(2,0,7)],[0, 3, 4, 5, 6, 7],413663232⟩

private def saved140 : Saved ledger ranks :=
  Saved.insert pos139 checked139 (Saved.empty ledger ranks)

private theorem checked140 : pos140.Tested ledger ranks :=
  saved140.completes pos140 (by kernel_check_true)

private def pos141 : SearchPosition := ⟨6,9,[(1,0,8),(2,0,6)],[0, 3, 4, 5, 6, 7],413663232⟩

private theorem checked141 : pos141.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos142 : SearchPosition := ⟨5,9,[(1,0,8),(2,0,5),(3,0,3)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked142 : pos142.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos143 : SearchPosition := ⟨6,9,[(1,0,8),(2,0,5)],[0, 3, 4, 5, 6, 7],413663232⟩

private def saved143 : Saved ledger ranks :=
  Saved.insert pos142 checked142 (Saved.empty ledger ranks)

private theorem checked143 : pos143.Tested ledger ranks :=
  saved143.completes pos143 (by kernel_check_true)

private def pos144 : SearchPosition := ⟨5,9,[(1,0,8),(2,0,4),(3,0,3)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked144 : pos144.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos145 : SearchPosition := ⟨6,9,[(1,0,8),(2,0,4)],[0, 3, 4, 5, 6, 7],413663232⟩

private def saved145 : Saved ledger ranks :=
  Saved.insert pos144 checked144 (Saved.empty ledger ranks)

private theorem checked145 : pos145.Tested ledger ranks :=
  saved145.completes pos145 (by kernel_check_true)

private def pos146 : SearchPosition := ⟨6,9,[(1,0,8),(2,0,3)],[0, 3, 4, 5, 6, 7],390070272⟩

private theorem checked146 : pos146.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos147 : SearchPosition := ⟨6,9,[(1,0,8),(2,0,1)],[0, 3, 4, 5, 6, 7],406781952⟩

private theorem checked147 : pos147.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos148 : SearchPosition := ⟨7,9,[(1,0,8)],[0, 2, 3, 4, 5, 6, 7],224919552⟩

private def saved148 : Saved ledger ranks :=
  Saved.insert pos135 checked135 (Saved.insert pos137 checked137 (Saved.insert pos138 checked138 (Saved.insert pos140 checked140 (Saved.insert pos141 checked141 (Saved.insert pos143 checked143 (Saved.insert pos145 checked145 (Saved.insert pos146 checked146 (Saved.insert pos147 checked147 (Saved.empty ledger ranks)))))))))

private theorem checked148 : pos148.Tested ledger ranks :=
  saved148.completes pos148 (by kernel_check_true)

private def pos149 : SearchPosition := ⟨4,9,[(1,0,7),(2,0,2),(3,0,3),(4,0,4)],[0, 5, 6, 7],906166272⟩

private theorem checked149 : pos149.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos150 : SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],682033152⟩

private def saved150 : Saved ledger ranks :=
  Saved.insert pos149 checked149 (Saved.empty ledger ranks)

private theorem checked150 : pos150.Tested ledger ranks :=
  saved150.completes pos150 (by kernel_check_true)

private def pos151 : SearchPosition := ⟨5,10,[(1,0,7),(2,0,2),(3,0,9)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked151 : pos151.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos152 : SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,8)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked152 : pos152.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos153 : SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,6)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked153 : pos153.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos154 : SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,5)],[0, 4, 5, 6, 7],643694592⟩

private theorem checked154 : pos154.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos155 : SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,4)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked155 : pos155.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos156 : SearchPosition := ⟨5,9,[(1,0,7),(2,0,2),(3,0,1)],[0, 4, 5, 6, 7],620101632⟩

private theorem checked156 : pos156.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos157 : SearchPosition := ⟨6,9,[(1,0,7),(2,0,2)],[0, 3, 4, 5, 6, 7],461832192⟩

private def saved157 : Saved ledger ranks :=
  Saved.insert pos150 checked150 (Saved.insert pos151 checked151 (Saved.insert pos152 checked152 (Saved.insert pos153 checked153 (Saved.insert pos154 checked154 (Saved.insert pos155 checked155 (Saved.insert pos156 checked156 (Saved.empty ledger ranks)))))))

private theorem checked157 : pos157.Tested ledger ranks :=
  saved157.completes pos157 (by kernel_check_true)

private def pos158 : SearchPosition := ⟨5,10,[(1,0,7),(2,0,9),(3,0,3)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked158 : pos158.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos159 : SearchPosition := ⟨6,10,[(1,0,7),(2,0,9)],[0, 3, 4, 5, 6, 7],414646272⟩

private def saved159 : Saved ledger ranks :=
  Saved.insert pos158 checked158 (Saved.empty ledger ranks)

private theorem checked159 : pos159.Tested ledger ranks :=
  saved159.completes pos159 (by kernel_check_true)

private def pos160 : SearchPosition := ⟨5,9,[(1,0,7),(2,0,8),(3,0,3)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked160 : pos160.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos161 : SearchPosition := ⟨6,9,[(1,0,7),(2,0,8)],[0, 3, 4, 5, 6, 7],413663232⟩

private def saved161 : Saved ledger ranks :=
  Saved.insert pos160 checked160 (Saved.empty ledger ranks)

private theorem checked161 : pos161.Tested ledger ranks :=
  saved161.completes pos161 (by kernel_check_true)

private def pos162 : SearchPosition := ⟨6,9,[(1,0,7),(2,0,7)],[0, 3, 4, 5, 6, 7],407764992⟩

private theorem checked162 : pos162.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos163 : SearchPosition := ⟨5,9,[(1,0,7),(2,0,6),(3,0,3)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked163 : pos163.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos164 : SearchPosition := ⟨6,9,[(1,0,7),(2,0,6)],[0, 3, 4, 5, 6, 7],415629312⟩

private def saved164 : Saved ledger ranks :=
  Saved.insert pos163 checked163 (Saved.empty ledger ranks)

private theorem checked164 : pos164.Tested ledger ranks :=
  saved164.completes pos164 (by kernel_check_true)

private def pos165 : SearchPosition := ⟨5,9,[(1,0,7),(2,0,5),(3,0,3)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked165 : pos165.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos166 : SearchPosition := ⟨6,9,[(1,0,7),(2,0,5)],[0, 3, 4, 5, 6, 7],415629312⟩

private def saved166 : Saved ledger ranks :=
  Saved.insert pos165 checked165 (Saved.empty ledger ranks)

private theorem checked166 : pos166.Tested ledger ranks :=
  saved166.completes pos166 (by kernel_check_true)

private def pos167 : SearchPosition := ⟨5,9,[(1,0,7),(2,0,4),(3,0,3)],[0, 4, 5, 6, 7],643694592⟩

private theorem checked167 : pos167.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos168 : SearchPosition := ⟨6,9,[(1,0,7),(2,0,4)],[0, 3, 4, 5, 6, 7],419561472⟩

private def saved168 : Saved ledger ranks :=
  Saved.insert pos167 checked167 (Saved.empty ledger ranks)

private theorem checked168 : pos168.Tested ledger ranks :=
  saved168.completes pos168 (by kernel_check_true)

private def pos169 : SearchPosition := ⟨6,9,[(1,0,7),(2,0,3)],[0, 3, 4, 5, 6, 7],392036352⟩

private theorem checked169 : pos169.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos170 : SearchPosition := ⟨5,9,[(1,0,7),(2,0,1),(3,0,3)],[0, 4, 5, 6, 7],620101632⟩

private theorem checked170 : pos170.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos171 : SearchPosition := ⟨6,9,[(1,0,7),(2,0,1)],[0, 3, 4, 5, 6, 7],408748032⟩

private def saved171 : Saved ledger ranks :=
  Saved.insert pos170 checked170 (Saved.empty ledger ranks)

private theorem checked171 : pos171.Tested ledger ranks :=
  saved171.completes pos171 (by kernel_check_true)

private def pos172 : SearchPosition := ⟨7,9,[(1,0,7)],[0, 2, 3, 4, 5, 6, 7],224919552⟩

private def saved172 : Saved ledger ranks :=
  Saved.insert pos157 checked157 (Saved.insert pos159 checked159 (Saved.insert pos161 checked161 (Saved.insert pos162 checked162 (Saved.insert pos164 checked164 (Saved.insert pos166 checked166 (Saved.insert pos168 checked168 (Saved.insert pos169 checked169 (Saved.insert pos171 checked171 (Saved.empty ledger ranks)))))))))

private theorem checked172 : pos172.Tested ledger ranks :=
  saved172.completes pos172 (by kernel_check_true)

private def pos173 : SearchPosition := ⟨4,9,[(1,0,6),(2,0,2),(3,0,3),(4,0,4)],[0, 5, 6, 7],906166272⟩

private theorem checked173 : pos173.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos174 : SearchPosition := ⟨5,9,[(1,0,6),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],682033152⟩

private def saved174 : Saved ledger ranks :=
  Saved.insert pos173 checked173 (Saved.empty ledger ranks)

private theorem checked174 : pos174.Tested ledger ranks :=
  saved174.completes pos174 (by kernel_check_true)

private def pos175 : SearchPosition := ⟨5,10,[(1,0,6),(2,0,2),(3,0,9)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked175 : pos175.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos176 : SearchPosition := ⟨5,9,[(1,0,6),(2,0,2),(3,0,8)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked176 : pos176.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos177 : SearchPosition := ⟨5,9,[(1,0,6),(2,0,2),(3,0,7)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked177 : pos177.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos178 : SearchPosition := ⟨5,9,[(1,0,6),(2,0,2),(3,0,5)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked178 : pos178.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos179 : SearchPosition := ⟨5,9,[(1,0,6),(2,0,2),(3,0,4)],[0, 4, 5, 6, 7],643694592⟩

private theorem checked179 : pos179.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos180 : SearchPosition := ⟨5,9,[(1,0,6),(2,0,2),(3,0,1)],[0, 4, 5, 6, 7],620101632⟩

private theorem checked180 : pos180.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos181 : SearchPosition := ⟨6,9,[(1,0,6),(2,0,2)],[0, 3, 4, 5, 6, 7],461832192⟩

private def saved181 : Saved ledger ranks :=
  Saved.insert pos174 checked174 (Saved.insert pos175 checked175 (Saved.insert pos176 checked176 (Saved.insert pos177 checked177 (Saved.insert pos178 checked178 (Saved.insert pos179 checked179 (Saved.insert pos180 checked180 (Saved.empty ledger ranks)))))))

private theorem checked181 : pos181.Tested ledger ranks :=
  saved181.completes pos181 (by kernel_check_true)

private def pos182 : SearchPosition := ⟨5,10,[(1,0,6),(2,0,9),(3,0,3)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked182 : pos182.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos183 : SearchPosition := ⟨6,10,[(1,0,6),(2,0,9)],[0, 3, 4, 5, 6, 7],414646272⟩

private def saved183 : Saved ledger ranks :=
  Saved.insert pos182 checked182 (Saved.empty ledger ranks)

private theorem checked183 : pos183.Tested ledger ranks :=
  saved183.completes pos183 (by kernel_check_true)

private def pos184 : SearchPosition := ⟨5,9,[(1,0,6),(2,0,8),(3,0,3)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked184 : pos184.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos185 : SearchPosition := ⟨6,9,[(1,0,6),(2,0,8)],[0, 3, 4, 5, 6, 7],413663232⟩

private def saved185 : Saved ledger ranks :=
  Saved.insert pos184 checked184 (Saved.empty ledger ranks)

private theorem checked185 : pos185.Tested ledger ranks :=
  saved185.completes pos185 (by kernel_check_true)

private def pos186 : SearchPosition := ⟨5,9,[(1,0,6),(2,0,7),(3,0,3)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked186 : pos186.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos187 : SearchPosition := ⟨6,9,[(1,0,6),(2,0,7)],[0, 3, 4, 5, 6, 7],415629312⟩

private def saved187 : Saved ledger ranks :=
  Saved.insert pos186 checked186 (Saved.empty ledger ranks)

private theorem checked187 : pos187.Tested ledger ranks :=
  saved187.completes pos187 (by kernel_check_true)

private def pos188 : SearchPosition := ⟨6,9,[(1,0,6),(2,0,6)],[0, 3, 4, 5, 6, 7],407764992⟩

private theorem checked188 : pos188.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos189 : SearchPosition := ⟨5,9,[(1,0,6),(2,0,5),(3,0,3)],[0, 4, 5, 6, 7],643694592⟩

private theorem checked189 : pos189.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos190 : SearchPosition := ⟨6,9,[(1,0,6),(2,0,5)],[0, 3, 4, 5, 6, 7],419561472⟩

private def saved190 : Saved ledger ranks :=
  Saved.insert pos189 checked189 (Saved.empty ledger ranks)

private theorem checked190 : pos190.Tested ledger ranks :=
  saved190.completes pos190 (by kernel_check_true)

private def pos191 : SearchPosition := ⟨5,9,[(1,0,6),(2,0,4),(3,0,3)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked191 : pos191.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos192 : SearchPosition := ⟨6,9,[(1,0,6),(2,0,4)],[0, 3, 4, 5, 6, 7],415629312⟩

private def saved192 : Saved ledger ranks :=
  Saved.insert pos191 checked191 (Saved.empty ledger ranks)

private theorem checked192 : pos192.Tested ledger ranks :=
  saved192.completes pos192 (by kernel_check_true)

private def pos193 : SearchPosition := ⟨6,9,[(1,0,6),(2,0,3)],[0, 3, 4, 5, 6, 7],392036352⟩

private theorem checked193 : pos193.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos194 : SearchPosition := ⟨5,9,[(1,0,6),(2,0,1),(3,0,3)],[0, 4, 5, 6, 7],620101632⟩

private theorem checked194 : pos194.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos195 : SearchPosition := ⟨6,9,[(1,0,6),(2,0,1)],[0, 3, 4, 5, 6, 7],408748032⟩

private def saved195 : Saved ledger ranks :=
  Saved.insert pos194 checked194 (Saved.empty ledger ranks)

private theorem checked195 : pos195.Tested ledger ranks :=
  saved195.completes pos195 (by kernel_check_true)

private def pos196 : SearchPosition := ⟨7,9,[(1,0,6)],[0, 2, 3, 4, 5, 6, 7],224919552⟩

private def saved196 : Saved ledger ranks :=
  Saved.insert pos181 checked181 (Saved.insert pos183 checked183 (Saved.insert pos185 checked185 (Saved.insert pos187 checked187 (Saved.insert pos188 checked188 (Saved.insert pos190 checked190 (Saved.insert pos192 checked192 (Saved.insert pos193 checked193 (Saved.insert pos195 checked195 (Saved.empty ledger ranks)))))))))

private theorem checked196 : pos196.Tested ledger ranks :=
  saved196.completes pos196 (by kernel_check_true)

private def pos197 : SearchPosition := ⟨4,9,[(1,0,5),(2,0,2),(3,0,3),(4,0,4)],[0, 5, 6, 7],897318912⟩

private theorem checked197 : pos197.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos198 : SearchPosition := ⟨5,9,[(1,0,5),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],682033152⟩

private def saved198 : Saved ledger ranks :=
  Saved.insert pos197 checked197 (Saved.empty ledger ranks)

private theorem checked198 : pos198.Tested ledger ranks :=
  saved198.completes pos198 (by kernel_check_true)

private def pos199 : SearchPosition := ⟨5,10,[(1,0,5),(2,0,2),(3,0,9)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked199 : pos199.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos200 : SearchPosition := ⟨6,9,[(1,0,5),(2,0,2)],[0, 3, 4, 5, 6, 7],461832192⟩

private def saved200 : Saved ledger ranks :=
  Saved.insert pos198 checked198 (Saved.insert pos199 checked199 (Saved.empty ledger ranks))

private theorem checked200 : pos200.Tested ledger ranks :=
  saved200.completes pos200 (by kernel_check_true)

private def pos201 : SearchPosition := ⟨5,10,[(1,0,5),(2,0,9),(3,0,3)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked201 : pos201.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos202 : SearchPosition := ⟨6,10,[(1,0,5),(2,0,9)],[0, 3, 4, 5, 6, 7],414646272⟩

private def saved202 : Saved ledger ranks :=
  Saved.insert pos201 checked201 (Saved.empty ledger ranks)

private theorem checked202 : pos202.Tested ledger ranks :=
  saved202.completes pos202 (by kernel_check_true)

private def pos203 : SearchPosition := ⟨6,9,[(1,0,5),(2,0,8)],[0, 3, 4, 5, 6, 7],413663232⟩

private theorem checked203 : pos203.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos204 : SearchPosition := ⟨6,9,[(1,0,5),(2,0,7)],[0, 3, 4, 5, 6, 7],415629312⟩

private theorem checked204 : pos204.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos205 : SearchPosition := ⟨6,9,[(1,0,5),(2,0,6)],[0, 3, 4, 5, 6, 7],419561472⟩

private theorem checked205 : pos205.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos206 : SearchPosition := ⟨6,9,[(1,0,5),(2,0,5)],[0, 3, 4, 5, 6, 7],407764992⟩

private theorem checked206 : pos206.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos207 : SearchPosition := ⟨6,9,[(1,0,5),(2,0,4)],[0, 3, 4, 5, 6, 7],415629312⟩

private theorem checked207 : pos207.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos208 : SearchPosition := ⟨6,9,[(1,0,5),(2,0,3)],[0, 3, 4, 5, 6, 7],392036352⟩

private theorem checked208 : pos208.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos209 : SearchPosition := ⟨6,9,[(1,0,5),(2,0,1)],[0, 3, 4, 5, 6, 7],408748032⟩

private theorem checked209 : pos209.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos210 : SearchPosition := ⟨7,9,[(1,0,5)],[0, 2, 3, 4, 5, 6, 7],224919552⟩

private def saved210 : Saved ledger ranks :=
  Saved.insert pos200 checked200 (Saved.insert pos202 checked202 (Saved.insert pos203 checked203 (Saved.insert pos204 checked204 (Saved.insert pos205 checked205 (Saved.insert pos206 checked206 (Saved.insert pos207 checked207 (Saved.insert pos208 checked208 (Saved.insert pos209 checked209 (Saved.empty ledger ranks)))))))))

private theorem checked210 : pos210.Tested ledger ranks :=
  saved210.completes pos210 (by kernel_check_true)

private def pos211 : SearchPosition := ⟨4,9,[(1,0,4),(2,0,2),(3,0,3),(4,0,4)],[0, 5, 6, 7],901251072⟩

private theorem checked211 : pos211.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos212 : SearchPosition := ⟨5,9,[(1,0,4),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],682033152⟩

private def saved212 : Saved ledger ranks :=
  Saved.insert pos211 checked211 (Saved.empty ledger ranks)

private theorem checked212 : pos212.Tested ledger ranks :=
  saved212.completes pos212 (by kernel_check_true)

private def pos213 : SearchPosition := ⟨5,10,[(1,0,4),(2,0,2),(3,0,9)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked213 : pos213.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos214 : SearchPosition := ⟨5,9,[(1,0,4),(2,0,2),(3,0,8)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked214 : pos214.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos215 : SearchPosition := ⟨5,9,[(1,0,4),(2,0,2),(3,0,6)],[0, 4, 5, 6, 7],643694592⟩

private theorem checked215 : pos215.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos216 : SearchPosition := ⟨5,9,[(1,0,4),(2,0,2),(3,0,5)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked216 : pos216.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos217 : SearchPosition := ⟨6,9,[(1,0,4),(2,0,2)],[0, 3, 4, 5, 6, 7],461832192⟩

private def saved217 : Saved ledger ranks :=
  Saved.insert pos212 checked212 (Saved.insert pos213 checked213 (Saved.insert pos214 checked214 (Saved.insert pos215 checked215 (Saved.insert pos216 checked216 (Saved.empty ledger ranks)))))

private theorem checked217 : pos217.Tested ledger ranks :=
  saved217.completes pos217 (by kernel_check_true)

private def pos218 : SearchPosition := ⟨5,10,[(1,0,4),(2,0,9),(3,0,3)],[0, 4, 5, 6, 7],638779392⟩

private theorem checked218 : pos218.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos219 : SearchPosition := ⟨6,10,[(1,0,4),(2,0,9)],[0, 3, 4, 5, 6, 7],414646272⟩

private def saved219 : Saved ledger ranks :=
  Saved.insert pos218 checked218 (Saved.empty ledger ranks)

private theorem checked219 : pos219.Tested ledger ranks :=
  saved219.completes pos219 (by kernel_check_true)

private def pos220 : SearchPosition := ⟨5,9,[(1,0,4),(2,0,8),(3,0,3)],[0, 4, 5, 6, 7],637796352⟩

private theorem checked220 : pos220.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos221 : SearchPosition := ⟨6,9,[(1,0,4),(2,0,8)],[0, 3, 4, 5, 6, 7],413663232⟩

private def saved221 : Saved ledger ranks :=
  Saved.insert pos220 checked220 (Saved.empty ledger ranks)

private theorem checked221 : pos221.Tested ledger ranks :=
  saved221.completes pos221 (by kernel_check_true)

private def pos222 : SearchPosition := ⟨5,9,[(1,0,4),(2,0,7),(3,0,3)],[0, 4, 5, 6, 7],643694592⟩

private theorem checked222 : pos222.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos223 : SearchPosition := ⟨6,9,[(1,0,4),(2,0,7)],[0, 3, 4, 5, 6, 7],419561472⟩

private def saved223 : Saved ledger ranks :=
  Saved.insert pos222 checked222 (Saved.empty ledger ranks)

private theorem checked223 : pos223.Tested ledger ranks :=
  saved223.completes pos223 (by kernel_check_true)

private def pos224 : SearchPosition := ⟨6,9,[(1,0,4),(2,0,6)],[0, 3, 4, 5, 6, 7],415629312⟩

private theorem checked224 : pos224.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos225 : SearchPosition := ⟨5,9,[(1,0,4),(2,0,5),(3,0,3)],[0, 4, 5, 6, 7],640745472⟩

private theorem checked225 : pos225.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos226 : SearchPosition := ⟨6,9,[(1,0,4),(2,0,5)],[0, 3, 4, 5, 6, 7],415629312⟩

private def saved226 : Saved ledger ranks :=
  Saved.insert pos225 checked225 (Saved.empty ledger ranks)

private theorem checked226 : pos226.Tested ledger ranks :=
  saved226.completes pos226 (by kernel_check_true)

private def pos227 : SearchPosition := ⟨6,9,[(1,0,4),(2,0,4)],[0, 3, 4, 5, 6, 7],407764992⟩

private theorem checked227 : pos227.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos228 : SearchPosition := ⟨6,9,[(1,0,4),(2,0,3)],[0, 3, 4, 5, 6, 7],392036352⟩

private theorem checked228 : pos228.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos229 : SearchPosition := ⟨6,9,[(1,0,4),(2,0,1)],[0, 3, 4, 5, 6, 7],408748032⟩

private theorem checked229 : pos229.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos230 : SearchPosition := ⟨7,9,[(1,0,4)],[0, 2, 3, 4, 5, 6, 7],224919552⟩

private def saved230 : Saved ledger ranks :=
  Saved.insert pos217 checked217 (Saved.insert pos219 checked219 (Saved.insert pos221 checked221 (Saved.insert pos223 checked223 (Saved.insert pos224 checked224 (Saved.insert pos226 checked226 (Saved.insert pos227 checked227 (Saved.insert pos228 checked228 (Saved.insert pos229 checked229 (Saved.empty ledger ranks)))))))))

private theorem checked230 : pos230.Tested ledger ranks :=
  saved230.completes pos230 (by kernel_check_true)

private def pos231 : SearchPosition := ⟨5,9,[(1,0,3),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],650575872⟩

private theorem checked231 : pos231.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos232 : SearchPosition := ⟨5,10,[(1,0,3),(2,0,2),(3,0,9)],[0, 4, 5, 6, 7],621084672⟩

private theorem checked232 : pos232.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos233 : SearchPosition := ⟨5,9,[(1,0,3),(2,0,2),(3,0,5)],[0, 4, 5, 6, 7],620101632⟩

private theorem checked233 : pos233.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos234 : SearchPosition := ⟨5,9,[(1,0,3),(2,0,2),(3,0,4)],[0, 4, 5, 6, 7],620101632⟩

private theorem checked234 : pos234.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos235 : SearchPosition := ⟨6,9,[(1,0,3),(2,0,2)],[0, 3, 4, 5, 6, 7],453967872⟩

private def saved235 : Saved ledger ranks :=
  Saved.insert pos231 checked231 (Saved.insert pos232 checked232 (Saved.insert pos233 checked233 (Saved.insert pos234 checked234 (Saved.empty ledger ranks))))

private theorem checked235 : pos235.Tested ledger ranks :=
  saved235.completes pos235 (by kernel_check_true)

private def pos236 : SearchPosition := ⟨6,10,[(1,0,3),(2,0,9)],[0, 3, 4, 5, 6, 7],393510912⟩

private theorem checked236 : pos236.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos237 : SearchPosition := ⟨6,9,[(1,0,3),(2,0,8)],[0, 3, 4, 5, 6, 7],390070272⟩

private theorem checked237 : pos237.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos238 : SearchPosition := ⟨6,9,[(1,0,3),(2,0,7)],[0, 3, 4, 5, 6, 7],392036352⟩

private theorem checked238 : pos238.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos239 : SearchPosition := ⟨6,9,[(1,0,3),(2,0,6)],[0, 3, 4, 5, 6, 7],392036352⟩

private theorem checked239 : pos239.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos240 : SearchPosition := ⟨6,9,[(1,0,3),(2,0,5)],[0, 3, 4, 5, 6, 7],392036352⟩

private theorem checked240 : pos240.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos241 : SearchPosition := ⟨6,9,[(1,0,3),(2,0,4)],[0, 3, 4, 5, 6, 7],392036352⟩

private theorem checked241 : pos241.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos242 : SearchPosition := ⟨6,9,[(1,0,3),(2,0,1)],[0, 3, 4, 5, 6, 7],400883712⟩

private theorem checked242 : pos242.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos243 : SearchPosition := ⟨7,9,[(1,0,3)],[0, 2, 3, 4, 5, 6, 7],224919552⟩

private def saved243 : Saved ledger ranks :=
  Saved.insert pos235 checked235 (Saved.insert pos236 checked236 (Saved.insert pos237 checked237 (Saved.insert pos238 checked238 (Saved.insert pos239 checked239 (Saved.insert pos240 checked240 (Saved.insert pos241 checked241 (Saved.insert pos242 checked242 (Saved.empty ledger ranks))))))))

private theorem checked243 : pos243.Tested ledger ranks :=
  saved243.completes pos243 (by kernel_check_true)

private def pos244 : SearchPosition := ⟨5,9,[(1,0,2),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],650575872⟩

private theorem checked244 : pos244.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos245 : SearchPosition := ⟨6,9,[(1,0,2),(2,0,2)],[0, 3, 4, 5, 6, 7],456916992⟩

private def saved245 : Saved ledger ranks :=
  Saved.insert pos244 checked244 (Saved.empty ledger ranks)

private theorem checked245 : pos245.Tested ledger ranks :=
  saved245.completes pos245 (by kernel_check_true)

private def pos246 : SearchPosition := ⟨5,10,[(1,0,2),(2,0,9),(3,0,3)],[0, 4, 5, 6, 7],621084672⟩

private theorem checked246 : pos246.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos247 : SearchPosition := ⟨6,10,[(1,0,2),(2,0,9)],[0, 3, 4, 5, 6, 7],412680192⟩

private def saved247 : Saved ledger ranks :=
  Saved.insert pos246 checked246 (Saved.empty ledger ranks)

private theorem checked247 : pos247.Tested ledger ranks :=
  saved247.completes pos247 (by kernel_check_true)

private def pos248 : SearchPosition := ⟨6,9,[(1,0,2),(2,0,8)],[0, 3, 4, 5, 6, 7],406781952⟩

private theorem checked248 : pos248.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos249 : SearchPosition := ⟨6,9,[(1,0,2),(2,0,7)],[0, 3, 4, 5, 6, 7],408748032⟩

private theorem checked249 : pos249.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos250 : SearchPosition := ⟨6,9,[(1,0,2),(2,0,6)],[0, 3, 4, 5, 6, 7],408748032⟩

private theorem checked250 : pos250.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos251 : SearchPosition := ⟨5,9,[(1,0,2),(2,0,5),(3,0,3)],[0, 4, 5, 6, 7],620101632⟩

private theorem checked251 : pos251.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos252 : SearchPosition := ⟨6,9,[(1,0,2),(2,0,5)],[0, 3, 4, 5, 6, 7],408748032⟩

private def saved252 : Saved ledger ranks :=
  Saved.insert pos251 checked251 (Saved.empty ledger ranks)

private theorem checked252 : pos252.Tested ledger ranks :=
  saved252.completes pos252 (by kernel_check_true)

private def pos253 : SearchPosition := ⟨5,9,[(1,0,2),(2,0,4),(3,0,3)],[0, 4, 5, 6, 7],620101632⟩

private theorem checked253 : pos253.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos254 : SearchPosition := ⟨6,9,[(1,0,2),(2,0,4)],[0, 3, 4, 5, 6, 7],408748032⟩

private def saved254 : Saved ledger ranks :=
  Saved.insert pos253 checked253 (Saved.empty ledger ranks)

private theorem checked254 : pos254.Tested ledger ranks :=
  saved254.completes pos254 (by kernel_check_true)

private def pos255 : SearchPosition := ⟨6,9,[(1,0,2),(2,0,3)],[0, 3, 4, 5, 6, 7],400883712⟩

private theorem checked255 : pos255.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos256 : SearchPosition := ⟨6,9,[(1,0,2),(2,0,1)],[0, 3, 4, 5, 6, 7],409731072⟩

private theorem checked256 : pos256.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos257 : SearchPosition := ⟨7,9,[(1,0,2)],[0, 2, 3, 4, 5, 6, 7],224919552⟩

private def saved257 : Saved ledger ranks :=
  Saved.insert pos245 checked245 (Saved.insert pos247 checked247 (Saved.insert pos248 checked248 (Saved.insert pos249 checked249 (Saved.insert pos250 checked250 (Saved.insert pos252 checked252 (Saved.insert pos254 checked254 (Saved.insert pos255 checked255 (Saved.insert pos256 checked256 (Saved.empty ledger ranks)))))))))

private theorem checked257 : pos257.Tested ledger ranks :=
  saved257.completes pos257 (by kernel_check_true)

private def pos258 : SearchPosition := ⟨5,10,[(1,9,1),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],635338752⟩

private theorem checked258 : pos258.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos259 : SearchPosition := ⟨6,10,[(1,9,1),(2,0,2)],[0, 3, 4, 5, 6, 7],415629312⟩

private def saved259 : Saved ledger ranks :=
  Saved.insert pos258 checked258 (Saved.empty ledger ranks)

private theorem checked259 : pos259.Tested ledger ranks :=
  saved259.completes pos259 (by kernel_check_true)

private def pos260 : SearchPosition := ⟨7,10,[(1,9,1)],[0, 2, 3, 4, 5, 6, 7],178225152⟩

private def saved260 : Saved ledger ranks :=
  Saved.insert pos259 checked259 (Saved.empty ledger ranks)

private theorem checked260 : pos260.Tested ledger ranks :=
  saved260.completes pos260 (by kernel_check_true)

private def pos261 : SearchPosition := ⟨5,9,[(1,7,1),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],625999872⟩

private theorem checked261 : pos261.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos262 : SearchPosition := ⟨6,9,[(1,7,1),(2,0,2)],[0, 3, 4, 5, 6, 7],407764992⟩

private def saved262 : Saved ledger ranks :=
  Saved.insert pos261 checked261 (Saved.empty ledger ranks)

private theorem checked262 : pos262.Tested ledger ranks :=
  saved262.completes pos262 (by kernel_check_true)

private def pos263 : SearchPosition := ⟨7,9,[(1,7,1)],[0, 2, 3, 4, 5, 6, 7],170852352⟩

private def saved263 : Saved ledger ranks :=
  Saved.insert pos262 checked262 (Saved.empty ledger ranks)

private theorem checked263 : pos263.Tested ledger ranks :=
  saved263.completes pos263 (by kernel_check_true)

private def pos264 : SearchPosition := ⟨5,9,[(1,6,1),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],625999872⟩

private theorem checked264 : pos264.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos265 : SearchPosition := ⟨6,9,[(1,6,1),(2,0,2)],[0, 3, 4, 5, 6, 7],407764992⟩

private def saved265 : Saved ledger ranks :=
  Saved.insert pos264 checked264 (Saved.empty ledger ranks)

private theorem checked265 : pos265.Tested ledger ranks :=
  saved265.completes pos265 (by kernel_check_true)

private def pos266 : SearchPosition := ⟨7,9,[(1,6,1)],[0, 2, 3, 4, 5, 6, 7],170852352⟩

private def saved266 : Saved ledger ranks :=
  Saved.insert pos265 checked265 (Saved.empty ledger ranks)

private theorem checked266 : pos266.Tested ledger ranks :=
  saved266.completes pos266 (by kernel_check_true)

private def pos267 : SearchPosition := ⟨5,9,[(1,5,1),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],625999872⟩

private theorem checked267 : pos267.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos268 : SearchPosition := ⟨6,9,[(1,5,1),(2,0,2)],[0, 3, 4, 5, 6, 7],407764992⟩

private def saved268 : Saved ledger ranks :=
  Saved.insert pos267 checked267 (Saved.empty ledger ranks)

private theorem checked268 : pos268.Tested ledger ranks :=
  saved268.completes pos268 (by kernel_check_true)

private def pos269 : SearchPosition := ⟨7,9,[(1,5,1)],[0, 2, 3, 4, 5, 6, 7],170852352⟩

private def saved269 : Saved ledger ranks :=
  Saved.insert pos268 checked268 (Saved.empty ledger ranks)

private theorem checked269 : pos269.Tested ledger ranks :=
  saved269.completes pos269 (by kernel_check_true)

private def pos270 : SearchPosition := ⟨5,9,[(1,4,1),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],625999872⟩

private theorem checked270 : pos270.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos271 : SearchPosition := ⟨6,9,[(1,4,1),(2,0,2)],[0, 3, 4, 5, 6, 7],407764992⟩

private def saved271 : Saved ledger ranks :=
  Saved.insert pos270 checked270 (Saved.empty ledger ranks)

private theorem checked271 : pos271.Tested ledger ranks :=
  saved271.completes pos271 (by kernel_check_true)

private def pos272 : SearchPosition := ⟨7,9,[(1,4,1)],[0, 2, 3, 4, 5, 6, 7],170852352⟩

private def saved272 : Saved ledger ranks :=
  Saved.insert pos271 checked271 (Saved.empty ledger ranks)

private theorem checked272 : pos272.Tested ledger ranks :=
  saved272.completes pos272 (by kernel_check_true)

private def pos273 : SearchPosition := ⟨5,9,[(1,3,1),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],645660672⟩

private theorem checked273 : pos273.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos274 : SearchPosition := ⟨6,9,[(1,3,1),(2,0,2)],[0, 3, 4, 5, 6, 7],407764992⟩

private def saved274 : Saved ledger ranks :=
  Saved.insert pos273 checked273 (Saved.empty ledger ranks)

private theorem checked274 : pos274.Tested ledger ranks :=
  saved274.completes pos274 (by kernel_check_true)

private def pos275 : SearchPosition := ⟨7,9,[(1,3,1)],[0, 2, 3, 4, 5, 6, 7],170852352⟩

private def saved275 : Saved ledger ranks :=
  Saved.insert pos274 checked274 (Saved.empty ledger ranks)

private theorem checked275 : pos275.Tested ledger ranks :=
  saved275.completes pos275 (by kernel_check_true)

private def pos276 : SearchPosition := ⟨5,9,[(1,2,1),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],645660672⟩

private theorem checked276 : pos276.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos277 : SearchPosition := ⟨6,9,[(1,2,1),(2,0,2)],[0, 3, 4, 5, 6, 7],407764992⟩

private def saved277 : Saved ledger ranks :=
  Saved.insert pos276 checked276 (Saved.empty ledger ranks)

private theorem checked277 : pos277.Tested ledger ranks :=
  saved277.completes pos277 (by kernel_check_true)

private def pos278 : SearchPosition := ⟨6,10,[(1,2,1),(2,0,9)],[0, 3, 4, 5, 6, 7],358121472⟩

private theorem checked278 : pos278.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos279 : SearchPosition := ⟨7,9,[(1,2,1)],[0, 2, 3, 4, 5, 6, 7],170852352⟩

private def saved279 : Saved ledger ranks :=
  Saved.insert pos277 checked277 (Saved.insert pos278 checked278 (Saved.empty ledger ranks))

private theorem checked279 : pos279.Tested ledger ranks :=
  saved279.completes pos279 (by kernel_check_true)

private def pos280 : SearchPosition := ⟨5,9,[(1,8,1),(2,0,2),(3,0,3)],[0, 4, 5, 6, 7],617152512⟩

private theorem checked280 : pos280.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos281 : SearchPosition := ⟨6,9,[(1,8,1),(2,0,2)],[0, 3, 4, 5, 6, 7],397934592⟩

private def saved281 : Saved ledger ranks :=
  Saved.insert pos280 checked280 (Saved.empty ledger ranks)

private theorem checked281 : pos281.Tested ledger ranks :=
  saved281.completes pos281 (by kernel_check_true)

private def pos282 : SearchPosition := ⟨7,9,[(1,8,1)],[0, 2, 3, 4, 5, 6, 7],161021952⟩

private def saved282 : Saved ledger ranks :=
  Saved.insert pos281 checked281 (Saved.empty ledger ranks)

private theorem checked282 : pos282.Tested ledger ranks :=
  saved282.completes pos282 (by kernel_check_true)

private def pos283 : SearchPosition := ⟨7,10,[(1,7,9)],[0, 2, 3, 4, 5, 6, 7],115802112⟩

private theorem checked283 : pos283.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos284 : SearchPosition := ⟨7,9,[(1,7,6)],[0, 2, 3, 4, 5, 6, 7],115802112⟩

private theorem checked284 : pos284.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos285 : SearchPosition := ⟨7,10,[(1,6,9)],[0, 2, 3, 4, 5, 6, 7],115802112⟩

private theorem checked285 : pos285.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos286 : SearchPosition := ⟨7,9,[(1,6,7)],[0, 2, 3, 4, 5, 6, 7],115802112⟩

private theorem checked286 : pos286.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos287 : SearchPosition := ⟨7,10,[(1,5,9)],[0, 2, 3, 4, 5, 6, 7],115802112⟩

private theorem checked287 : pos287.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos288 : SearchPosition := ⟨7,9,[(1,5,4)],[0, 2, 3, 4, 5, 6, 7],115802112⟩

private theorem checked288 : pos288.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos289 : SearchPosition := ⟨7,10,[(1,4,9)],[0, 2, 3, 4, 5, 6, 7],115802112⟩

private theorem checked289 : pos289.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos290 : SearchPosition := ⟨7,9,[(1,4,5)],[0, 2, 3, 4, 5, 6, 7],115802112⟩

private theorem checked290 : pos290.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos291 : SearchPosition := ⟨7,10,[(1,3,9)],[0, 2, 3, 4, 5, 6, 7],115802112⟩

private theorem checked291 : pos291.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos292 : SearchPosition := ⟨7,9,[(1,3,2)],[0, 2, 3, 4, 5, 6, 7],115802112⟩

private theorem checked292 : pos292.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos293 : SearchPosition := ⟨6,10,[(1,2,9),(2,0,2)],[0, 3, 4, 5, 6, 7],349765632⟩

private theorem checked293 : pos293.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos294 : SearchPosition := ⟨7,10,[(1,2,9)],[0, 2, 3, 4, 5, 6, 7],115802112⟩

private def saved294 : Saved ledger ranks :=
  Saved.insert pos293 checked293 (Saved.empty ledger ranks)

private theorem checked294 : pos294.Tested ledger ranks :=
  saved294.completes pos294 (by kernel_check_true)

private def pos295 : SearchPosition := ⟨7,9,[(1,2,3)],[0, 2, 3, 4, 5, 6, 7],115802112⟩

private theorem checked295 : pos295.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos296 : SearchPosition := ⟨7,10,[(1,9,8)],[0, 2, 3, 4, 5, 6, 7],113836032⟩

private theorem checked296 : pos296.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos297 : SearchPosition := ⟨7,11,[(1,9,10)],[0, 2, 3, 4, 5, 6, 7],113590272⟩

private theorem checked297 : pos297.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos298 : SearchPosition := ⟨7,10,[(1,8,9)],[0, 2, 3, 4, 5, 6, 7],113344512⟩

private theorem checked298 : pos298.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos299 : SearchPosition := ⟨7,10,[(1,9,7)],[0, 2, 3, 4, 5, 6, 7],111378432⟩

private theorem checked299 : pos299.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos300 : SearchPosition := ⟨7,10,[(1,9,6)],[0, 2, 3, 4, 5, 6, 7],111378432⟩

private theorem checked300 : pos300.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos301 : SearchPosition := ⟨7,10,[(1,9,5)],[0, 2, 3, 4, 5, 6, 7],111378432⟩

private theorem checked301 : pos301.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos302 : SearchPosition := ⟨7,10,[(1,9,4)],[0, 2, 3, 4, 5, 6, 7],111378432⟩

private theorem checked302 : pos302.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos303 : SearchPosition := ⟨7,10,[(1,9,3)],[0, 2, 3, 4, 5, 6, 7],111378432⟩

private theorem checked303 : pos303.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos304 : SearchPosition := ⟨7,10,[(1,9,2)],[0, 2, 3, 4, 5, 6, 7],111378432⟩

private theorem checked304 : pos304.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos305 : SearchPosition := ⟨7,9,[(1,7,5)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked305 : pos305.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos306 : SearchPosition := ⟨7,9,[(1,7,4)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked306 : pos306.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos307 : SearchPosition := ⟨7,9,[(1,7,3)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked307 : pos307.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos308 : SearchPosition := ⟨7,9,[(1,7,2)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked308 : pos308.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos309 : SearchPosition := ⟨7,9,[(1,6,5)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked309 : pos309.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos310 : SearchPosition := ⟨7,9,[(1,6,4)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked310 : pos310.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos311 : SearchPosition := ⟨7,9,[(1,6,3)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked311 : pos311.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos312 : SearchPosition := ⟨7,9,[(1,6,2)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked312 : pos312.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos313 : SearchPosition := ⟨7,9,[(1,5,7)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked313 : pos313.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos314 : SearchPosition := ⟨7,9,[(1,5,6)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked314 : pos314.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos315 : SearchPosition := ⟨7,9,[(1,5,3)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked315 : pos315.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos316 : SearchPosition := ⟨7,9,[(1,5,2)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked316 : pos316.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos317 : SearchPosition := ⟨7,9,[(1,4,7)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked317 : pos317.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos318 : SearchPosition := ⟨7,9,[(1,4,6)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked318 : pos318.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos319 : SearchPosition := ⟨7,9,[(1,4,3)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked319 : pos319.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos320 : SearchPosition := ⟨7,9,[(1,4,2)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked320 : pos320.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos321 : SearchPosition := ⟨7,9,[(1,3,7)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked321 : pos321.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos322 : SearchPosition := ⟨7,9,[(1,3,6)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked322 : pos322.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos323 : SearchPosition := ⟨7,9,[(1,3,5)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked323 : pos323.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos324 : SearchPosition := ⟨7,9,[(1,3,4)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked324 : pos324.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos325 : SearchPosition := ⟨7,9,[(1,2,7)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked325 : pos325.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos326 : SearchPosition := ⟨7,9,[(1,2,6)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked326 : pos326.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos327 : SearchPosition := ⟨7,9,[(1,2,5)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked327 : pos327.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos328 : SearchPosition := ⟨7,9,[(1,2,4)],[0, 2, 3, 4, 5, 6, 7],109903872⟩

private theorem checked328 : pos328.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos329 : SearchPosition := ⟨7,9,[(1,7,8)],[0, 2, 3, 4, 5, 6, 7],108920832⟩

private theorem checked329 : pos329.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos330 : SearchPosition := ⟨7,9,[(1,6,8)],[0, 2, 3, 4, 5, 6, 7],108920832⟩

private theorem checked330 : pos330.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos331 : SearchPosition := ⟨7,9,[(1,5,8)],[0, 2, 3, 4, 5, 6, 7],108920832⟩

private theorem checked331 : pos331.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos332 : SearchPosition := ⟨7,9,[(1,4,8)],[0, 2, 3, 4, 5, 6, 7],108920832⟩

private theorem checked332 : pos332.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos333 : SearchPosition := ⟨7,9,[(1,3,8)],[0, 2, 3, 4, 5, 6, 7],108920832⟩

private theorem checked333 : pos333.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos334 : SearchPosition := ⟨7,9,[(1,2,8)],[0, 2, 3, 4, 5, 6, 7],108920832⟩

private theorem checked334 : pos334.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos335 : SearchPosition := ⟨7,9,[(1,8,7)],[0, 2, 3, 4, 5, 6, 7],104005632⟩

private theorem checked335 : pos335.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos336 : SearchPosition := ⟨7,9,[(1,8,6)],[0, 2, 3, 4, 5, 6, 7],104005632⟩

private theorem checked336 : pos336.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos337 : SearchPosition := ⟨7,9,[(1,8,5)],[0, 2, 3, 4, 5, 6, 7],104005632⟩

private theorem checked337 : pos337.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos338 : SearchPosition := ⟨7,9,[(1,8,4)],[0, 2, 3, 4, 5, 6, 7],104005632⟩

private theorem checked338 : pos338.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos339 : SearchPosition := ⟨7,9,[(1,8,3)],[0, 2, 3, 4, 5, 6, 7],104005632⟩

private theorem checked339 : pos339.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos340 : SearchPosition := ⟨7,9,[(1,8,2)],[0, 2, 3, 4, 5, 6, 7],104005632⟩

private theorem checked340 : pos340.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved341 : Saved ledger ranks :=
  Saved.insert pos98 checked98 (Saved.insert pos128 checked128 (Saved.insert pos148 checked148 (Saved.insert pos172 checked172 (Saved.insert pos196 checked196 (Saved.insert pos210 checked210 (Saved.insert pos230 checked230 (Saved.insert pos243 checked243 (Saved.insert pos257 checked257 (Saved.insert pos260 checked260 (Saved.insert pos263 checked263 (Saved.insert pos266 checked266 (Saved.insert pos269 checked269 (Saved.insert pos272 checked272 (Saved.insert pos275 checked275 (Saved.insert pos279 checked279 (Saved.insert pos282 checked282 (Saved.insert pos283 checked283 (Saved.insert pos284 checked284 (Saved.insert pos285 checked285 (Saved.insert pos286 checked286 (Saved.insert pos287 checked287 (Saved.insert pos288 checked288 (Saved.insert pos289 checked289 (Saved.insert pos290 checked290 (Saved.insert pos291 checked291 (Saved.insert pos292 checked292 (Saved.insert pos294 checked294 (Saved.insert pos295 checked295 (Saved.insert pos296 checked296 (Saved.insert pos297 checked297 (Saved.insert pos298 checked298 (Saved.insert pos299 checked299 (Saved.insert pos300 checked300 (Saved.insert pos301 checked301 (Saved.insert pos302 checked302 (Saved.insert pos303 checked303 (Saved.insert pos304 checked304 (Saved.insert pos305 checked305 (Saved.insert pos306 checked306 (Saved.insert pos307 checked307 (Saved.insert pos308 checked308 (Saved.insert pos309 checked309 (Saved.insert pos310 checked310 (Saved.insert pos311 checked311 (Saved.insert pos312 checked312 (Saved.insert pos313 checked313 (Saved.insert pos314 checked314 (Saved.insert pos315 checked315 (Saved.insert pos316 checked316 (Saved.insert pos317 checked317 (Saved.insert pos318 checked318 (Saved.insert pos319 checked319 (Saved.insert pos320 checked320 (Saved.insert pos321 checked321 (Saved.insert pos322 checked322 (Saved.insert pos323 checked323 (Saved.insert pos324 checked324 (Saved.insert pos325 checked325 (Saved.insert pos326 checked326 (Saved.insert pos327 checked327 (Saved.insert pos328 checked328 (Saved.insert pos329 checked329 (Saved.insert pos330 checked330 (Saved.insert pos331 checked331 (Saved.insert pos332 checked332 (Saved.insert pos333 checked333 (Saved.insert pos334 checked334 (Saved.insert pos335 checked335 (Saved.insert pos336 checked336 (Saved.insert pos337 checked337 (Saved.insert pos338 checked338 (Saved.insert pos339 checked339 (Saved.insert pos340 checked340 (Saved.empty ledger ranks))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved341.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row8131
