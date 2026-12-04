import Levine.ResidualTransfers.Data8133

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 8133. -/
namespace Levine.BookPair.ResidualTransfers.Row8133

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨3,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,5),(7,0,7)],[0, 3, 4],1128579072⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,5)],[0, 3, 4, 7],932339712⟩

private def saved1 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.empty ledger ranks)

private theorem checked1 : pos1.Tested ledger ranks :=
  saved1.completes pos1 (by kernel_check_true)

private def pos2 : SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,8)],[0, 3, 4, 7],878702592⟩

private theorem checked2 : pos2.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos3 : SearchPosition := ⟨4,11,[(1,0,1),(6,0,6),(2,0,2),(5,0,10)],[0, 3, 4, 7],881805312⟩

private theorem checked3 : pos3.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos4 : SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,6)],[0, 3, 4, 7],877719552⟩

private theorem checked4 : pos4.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos5 : SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,2),(5,0,1)],[0, 3, 4, 7],877719552⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,2)],[0, 3, 4, 5, 7],715702272⟩

private def saved6 : Saved ledger ranks :=
  Saved.insert pos1 checked1 (Saved.insert pos2 checked2 (Saved.insert pos3 checked3 (Saved.insert pos4 checked4 (Saved.insert pos5 checked5 (Saved.empty ledger ranks)))))

private theorem checked6 : pos6.Tested ledger ranks :=
  saved6.completes pos6 (by kernel_check_true)

private def pos7 : SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,7),(7,0,7)],[0, 3, 4, 5],872804352⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,7)],[0, 3, 4, 5, 7],665935872⟩

private def saved8 : Saved ledger ranks :=
  Saved.insert pos7 checked7 (Saved.empty ledger ranks)

private theorem checked8 : pos8.Tested ledger ranks :=
  saved8.completes pos8 (by kernel_check_true)

private def pos9 : SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,8),(7,0,7)],[0, 3, 4, 5],866906112⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,8)],[0, 3, 4, 5, 7],659607552⟩

private def saved10 : Saved ledger ranks :=
  Saved.insert pos9 checked9 (Saved.empty ledger ranks)

private theorem checked10 : pos10.Tested ledger ranks :=
  saved10.completes pos10 (by kernel_check_true)

private def pos11 : SearchPosition := ⟨4,11,[(1,0,1),(6,0,6),(2,0,10),(7,0,7)],[0, 3, 4, 5],872036352⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,0,10)],[0, 3, 4, 5, 7],664891392⟩

private def saved12 : Saved ledger ranks :=
  Saved.insert pos11 checked11 (Saved.empty ledger ranks)

private theorem checked12 : pos12.Tested ledger ranks :=
  saved12.completes pos12 (by kernel_check_true)

private def pos13 : SearchPosition := ⟨4,10,[(1,0,1),(6,0,6),(2,0,6),(7,0,7)],[0, 3, 4, 5],866353152⟩

private theorem checked13 : pos13.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos14 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,6)],[0, 3, 4, 5, 7],656412672⟩

private def saved14 : Saved ledger ranks :=
  Saved.insert pos13 checked13 (Saved.empty ledger ranks)

private theorem checked14 : pos14.Tested ledger ranks :=
  saved14.completes pos14 (by kernel_check_true)

private def pos15 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,4)],[0, 3, 4, 5, 7],651313152⟩

private theorem checked15 : pos15.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos16 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,3)],[0, 3, 4, 5, 7],651313152⟩

private theorem checked16 : pos16.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos17 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,1)],[0, 3, 4, 5, 7],656412672⟩

private theorem checked17 : pos17.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos18 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,5)],[0, 3, 4, 5, 7],657948672⟩

private theorem checked18 : pos18.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos19 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,0,9)],[0, 3, 4, 5, 7],660897792⟩

private theorem checked19 : pos19.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos20 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,6),(2,10,2)],[0, 3, 4, 5, 7],614172672⟩

private theorem checked20 : pos20.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos21 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,9,2)],[0, 3, 4, 5, 7],613343232⟩

private theorem checked21 : pos21.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos22 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,7,2)],[0, 3, 4, 5, 7],607137792⟩

private theorem checked22 : pos22.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos23 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,4,2)],[0, 3, 4, 5, 7],611807232⟩

private theorem checked23 : pos23.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos24 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,3,2)],[0, 3, 4, 5, 7],611807232⟩

private theorem checked24 : pos24.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos25 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,6),(2,5,2)],[0, 3, 4, 5, 7],604680192⟩

private theorem checked25 : pos25.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos26 : SearchPosition := ⟨6,10,[(1,0,1),(6,0,6)],[0, 2, 3, 4, 5, 7],487391232⟩

private def saved26 : Saved ledger ranks :=
  Saved.insert pos6 checked6 (Saved.insert pos8 checked8 (Saved.insert pos10 checked10 (Saved.insert pos12 checked12 (Saved.insert pos14 checked14 (Saved.insert pos15 checked15 (Saved.insert pos16 checked16 (Saved.insert pos17 checked17 (Saved.insert pos18 checked18 (Saved.insert pos19 checked19 (Saved.insert pos20 checked20 (Saved.insert pos21 checked21 (Saved.insert pos22 checked22 (Saved.insert pos23 checked23 (Saved.insert pos24 checked24 (Saved.insert pos25 checked25 (Saved.empty ledger ranks))))))))))))))))

private theorem checked26 : pos26.Tested ledger ranks :=
  saved26.completes pos26 (by kernel_check_true)

private def pos27 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,7),(7,0,7)],[0, 2, 3, 4, 5],632082432⟩

private theorem checked27 : pos27.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos28 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,7),(7,0,9)],[0, 2, 3, 4, 5],626245632⟩

private theorem checked28 : pos28.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos29 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,7),(7,0,10)],[0, 2, 3, 4, 5],602376192⟩

private theorem checked29 : pos29.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos30 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,7),(7,0,4)],[0, 2, 3, 4, 5],603205632⟩

private theorem checked30 : pos30.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos31 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,7),(7,0,3)],[0, 2, 3, 4, 5],603205632⟩

private theorem checked31 : pos31.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos32 : SearchPosition := ⟨6,10,[(1,0,1),(6,0,7)],[0, 2, 3, 4, 5, 7],427548672⟩

private def saved32 : Saved ledger ranks :=
  Saved.insert pos27 checked27 (Saved.insert pos28 checked28 (Saved.insert pos29 checked29 (Saved.insert pos30 checked30 (Saved.insert pos31 checked31 (Saved.empty ledger ranks)))))

private theorem checked32 : pos32.Tested ledger ranks :=
  saved32.completes pos32 (by kernel_check_true)

private def pos33 : SearchPosition := ⟨4,10,[(1,0,1),(6,0,8),(7,0,7),(2,0,2)],[0, 3, 4, 5],880238592⟩

private theorem checked33 : pos33.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos34 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,7)],[0, 2, 3, 4, 5],658132992⟩

private def saved34 : Saved ledger ranks :=
  Saved.insert pos33 checked33 (Saved.empty ledger ranks)

private theorem checked34 : pos34.Tested ledger ranks :=
  saved34.completes pos34 (by kernel_check_true)

private def pos35 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,9)],[0, 2, 3, 4, 5],642465792⟩

private theorem checked35 : pos35.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos36 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,8),(7,0,10)],[0, 2, 3, 4, 5],622138368⟩

private theorem checked36 : pos36.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos37 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,6)],[0, 2, 3, 4, 5],604864512⟩

private theorem checked37 : pos37.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos38 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,5)],[0, 2, 3, 4, 5],622854144⟩

private theorem checked38 : pos38.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos39 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,4)],[0, 2, 3, 4, 5],622854144⟩

private theorem checked39 : pos39.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos40 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,3)],[0, 2, 3, 4, 5],622854144⟩

private theorem checked40 : pos40.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos41 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,8),(7,0,2)],[0, 2, 3, 4, 5],622854144⟩

private theorem checked41 : pos41.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos42 : SearchPosition := ⟨6,10,[(1,0,1),(6,0,8)],[0, 2, 3, 4, 5, 7],442294272⟩

private def saved42 : Saved ledger ranks :=
  Saved.insert pos34 checked34 (Saved.insert pos35 checked35 (Saved.insert pos36 checked36 (Saved.insert pos37 checked37 (Saved.insert pos38 checked38 (Saved.insert pos39 checked39 (Saved.insert pos40 checked40 (Saved.insert pos41 checked41 (Saved.empty ledger ranks))))))))

private theorem checked42 : pos42.Tested ledger ranks :=
  saved42.completes pos42 (by kernel_check_true)

private def pos43 : SearchPosition := ⟨4,11,[(1,0,1),(6,0,10),(7,0,7),(2,0,2)],[0, 3, 4, 5],882020352⟩

private theorem checked43 : pos43.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos44 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,7)],[0, 2, 3, 4, 5],658286592⟩

private def saved44 : Saved ledger ranks :=
  Saved.insert pos43 checked43 (Saved.empty ledger ranks)

private theorem checked44 : pos44.Tested ledger ranks :=
  saved44.completes pos44 (by kernel_check_true)

private def pos45 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,9)],[0, 2, 3, 4, 5],646060032⟩

private theorem checked45 : pos45.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos46 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,10)],[0, 2, 3, 4, 5],616086528⟩

private theorem checked46 : pos46.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos47 : SearchPosition := ⟨5,12,[(1,0,1),(6,0,10),(7,0,11)],[0, 2, 3, 4, 5],621116928⟩

private theorem checked47 : pos47.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos48 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,6)],[0, 2, 3, 4, 5],604311552⟩

private theorem checked48 : pos48.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos49 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,5)],[0, 2, 3, 4, 5],622030848⟩

private theorem checked49 : pos49.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos50 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,4)],[0, 2, 3, 4, 5],622030848⟩

private theorem checked50 : pos50.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos51 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,3)],[0, 2, 3, 4, 5],622030848⟩

private theorem checked51 : pos51.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos52 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,10),(7,0,2)],[0, 2, 3, 4, 5],622030848⟩

private theorem checked52 : pos52.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos53 : SearchPosition := ⟨6,11,[(1,0,1),(6,0,10)],[0, 2, 3, 4, 5, 7],443768832⟩

private def saved53 : Saved ledger ranks :=
  Saved.insert pos44 checked44 (Saved.insert pos45 checked45 (Saved.insert pos46 checked46 (Saved.insert pos47 checked47 (Saved.insert pos48 checked48 (Saved.insert pos49 checked49 (Saved.insert pos50 checked50 (Saved.insert pos51 checked51 (Saved.insert pos52 checked52 (Saved.empty ledger ranks)))))))))

private theorem checked53 : pos53.Tested ledger ranks :=
  saved53.completes pos53 (by kernel_check_true)

private def pos54 : SearchPosition := ⟨4,10,[(1,0,1),(6,0,5),(7,0,7),(2,0,2)],[0, 3, 4, 5],880668672⟩

private theorem checked54 : pos54.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos55 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,7)],[0, 2, 3, 4, 5],658624512⟩

private def saved55 : Saved ledger ranks :=
  Saved.insert pos54 checked54 (Saved.empty ledger ranks)

private theorem checked55 : pos55.Tested ledger ranks :=
  saved55.completes pos55 (by kernel_check_true)

private def pos56 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,9)],[0, 2, 3, 4, 5],647442432⟩

private theorem checked56 : pos56.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos57 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,5),(7,0,10)],[0, 2, 3, 4, 5],621539328⟩

private theorem checked57 : pos57.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos58 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,6)],[0, 2, 3, 4, 5],604372992⟩

private theorem checked58 : pos58.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos59 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,4)],[0, 2, 3, 4, 5],623960064⟩

private theorem checked59 : pos59.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos60 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,3)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked60 : pos60.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos61 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,5),(7,0,2)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked61 : pos61.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos62 : SearchPosition := ⟨6,10,[(1,0,1),(6,0,5)],[0, 2, 3, 4, 5, 7],441987072⟩

private def saved62 : Saved ledger ranks :=
  Saved.insert pos55 checked55 (Saved.insert pos56 checked56 (Saved.insert pos57 checked57 (Saved.insert pos58 checked58 (Saved.insert pos59 checked59 (Saved.insert pos60 checked60 (Saved.insert pos61 checked61 (Saved.empty ledger ranks)))))))

private theorem checked62 : pos62.Tested ledger ranks :=
  saved62.completes pos62 (by kernel_check_true)

private def pos63 : SearchPosition := ⟨4,10,[(1,0,1),(6,0,4),(7,0,7),(2,0,2)],[0, 3, 4, 5],872189952⟩

private theorem checked63 : pos63.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos64 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,4),(7,0,7)],[0, 2, 3, 4, 5],658624512⟩

private def saved64 : Saved ledger ranks :=
  Saved.insert pos63 checked63 (Saved.empty ledger ranks)

private theorem checked64 : pos64.Tested ledger ranks :=
  saved64.completes pos64 (by kernel_check_true)

private def pos65 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,4),(7,0,9)],[0, 2, 3, 4, 5],647442432⟩

private theorem checked65 : pos65.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos66 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,4),(7,0,10)],[0, 2, 3, 4, 5],621539328⟩

private theorem checked66 : pos66.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos67 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,4),(7,0,3)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked67 : pos67.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos68 : SearchPosition := ⟨6,10,[(1,0,1),(6,0,4)],[0, 2, 3, 4, 5, 7],441987072⟩

private def saved68 : Saved ledger ranks :=
  Saved.insert pos64 checked64 (Saved.insert pos65 checked65 (Saved.insert pos66 checked66 (Saved.insert pos67 checked67 (Saved.empty ledger ranks))))

private theorem checked68 : pos68.Tested ledger ranks :=
  saved68.completes pos68 (by kernel_check_true)

private def pos69 : SearchPosition := ⟨4,10,[(1,0,1),(6,0,3),(7,0,7),(2,0,2)],[0, 3, 4, 5],880115712⟩

private theorem checked69 : pos69.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos70 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,7)],[0, 2, 3, 4, 5],658624512⟩

private def saved70 : Saved ledger ranks :=
  Saved.insert pos69 checked69 (Saved.empty ledger ranks)

private theorem checked70 : pos70.Tested ledger ranks :=
  saved70.completes pos70 (by kernel_check_true)

private def pos71 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,9)],[0, 2, 3, 4, 5],647442432⟩

private theorem checked71 : pos71.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos72 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,3),(7,0,10)],[0, 2, 3, 4, 5],621539328⟩

private theorem checked72 : pos72.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos73 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,6)],[0, 2, 3, 4, 5],604372992⟩

private theorem checked73 : pos73.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos74 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,5)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked74 : pos74.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos75 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,4)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked75 : pos75.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos76 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,3)],[0, 2, 3, 4, 5],617422848⟩

private theorem checked76 : pos76.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos77 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,3),(7,0,2)],[0, 2, 3, 4, 5],623960064⟩

private theorem checked77 : pos77.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos78 : SearchPosition := ⟨6,10,[(1,0,1),(6,0,3)],[0, 2, 3, 4, 5, 7],441987072⟩

private def saved78 : Saved ledger ranks :=
  Saved.insert pos70 checked70 (Saved.insert pos71 checked71 (Saved.insert pos72 checked72 (Saved.insert pos73 checked73 (Saved.insert pos74 checked74 (Saved.insert pos75 checked75 (Saved.insert pos76 checked76 (Saved.insert pos77 checked77 (Saved.empty ledger ranks))))))))

private theorem checked78 : pos78.Tested ledger ranks :=
  saved78.completes pos78 (by kernel_check_true)

private def pos79 : SearchPosition := ⟨4,10,[(1,0,1),(6,0,2),(7,0,7),(2,0,2)],[0, 3, 4, 5],875507712⟩

private theorem checked79 : pos79.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos80 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,7)],[0, 2, 3, 4, 5],658624512⟩

private def saved80 : Saved ledger ranks :=
  Saved.insert pos79 checked79 (Saved.empty ledger ranks)

private theorem checked80 : pos80.Tested ledger ranks :=
  saved80.completes pos80 (by kernel_check_true)

private def pos81 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,9)],[0, 2, 3, 4, 5],647442432⟩

private theorem checked81 : pos81.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos82 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,2),(7,0,10)],[0, 2, 3, 4, 5],621539328⟩

private theorem checked82 : pos82.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos83 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,6)],[0, 2, 3, 4, 5],604372992⟩

private theorem checked83 : pos83.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos84 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,5)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked84 : pos84.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos85 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,4)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked85 : pos85.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos86 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,3)],[0, 2, 3, 4, 5],623960064⟩

private theorem checked86 : pos86.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos87 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,2),(7,0,2)],[0, 2, 3, 4, 5],617422848⟩

private theorem checked87 : pos87.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos88 : SearchPosition := ⟨6,10,[(1,0,1),(6,0,2)],[0, 2, 3, 4, 5, 7],441987072⟩

private def saved88 : Saved ledger ranks :=
  Saved.insert pos80 checked80 (Saved.insert pos81 checked81 (Saved.insert pos82 checked82 (Saved.insert pos83 checked83 (Saved.insert pos84 checked84 (Saved.insert pos85 checked85 (Saved.insert pos86 checked86 (Saved.insert pos87 checked87 (Saved.empty ledger ranks))))))))

private theorem checked88 : pos88.Tested ledger ranks :=
  saved88.completes pos88 (by kernel_check_true)

private def pos89 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,1),(7,0,7)],[0, 2, 3, 4, 5],617213952⟩

private theorem checked89 : pos89.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos90 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,1),(7,0,9)],[0, 2, 3, 4, 5],607506432⟩

private theorem checked90 : pos90.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos91 : SearchPosition := ⟨6,10,[(1,0,1),(6,0,1)],[0, 2, 3, 4, 5, 7],415383552⟩

private def saved91 : Saved ledger ranks :=
  Saved.insert pos89 checked89 (Saved.insert pos90 checked90 (Saved.empty ledger ranks))

private theorem checked91 : pos91.Tested ledger ranks :=
  saved91.completes pos91 (by kernel_check_true)

private def pos92 : SearchPosition := ⟨4,10,[(1,0,1),(6,0,9),(7,0,7),(2,0,2)],[0, 3, 4, 5],875962368⟩

private theorem checked92 : pos92.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos93 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,9),(7,0,7)],[0, 2, 3, 4, 5],650569728⟩

private def saved93 : Saved ledger ranks :=
  Saved.insert pos92 checked92 (Saved.empty ledger ranks)

private theorem checked93 : pos93.Tested ledger ranks :=
  saved93.completes pos93 (by kernel_check_true)

private def pos94 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,9),(7,0,9)],[0, 2, 3, 4, 5],633495552⟩

private theorem checked94 : pos94.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos95 : SearchPosition := ⟨5,11,[(1,0,1),(6,0,9),(7,0,10)],[0, 2, 3, 4, 5],611708928⟩

private theorem checked95 : pos95.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos96 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,9),(7,0,4)],[0, 2, 3, 4, 5],612777984⟩

private theorem checked96 : pos96.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos97 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,9),(7,0,3)],[0, 2, 3, 4, 5],612777984⟩

private theorem checked97 : pos97.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos98 : SearchPosition := ⟨5,10,[(1,0,1),(6,0,9),(7,0,2)],[0, 2, 3, 4, 5],612777984⟩

private theorem checked98 : pos98.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos99 : SearchPosition := ⟨6,10,[(1,0,1),(6,0,9)],[0, 2, 3, 4, 5, 7],432771072⟩

private def saved99 : Saved ledger ranks :=
  Saved.insert pos93 checked93 (Saved.insert pos94 checked94 (Saved.insert pos95 checked95 (Saved.insert pos96 checked96 (Saved.insert pos97 checked97 (Saved.insert pos98 checked98 (Saved.empty ledger ranks))))))

private theorem checked99 : pos99.Tested ledger ranks :=
  saved99.completes pos99 (by kernel_check_true)

private def pos100 : SearchPosition := ⟨5,11,[(1,0,1),(6,10,6),(7,0,7)],[0, 2, 3, 4, 5],605601792⟩

private theorem checked100 : pos100.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos101 : SearchPosition := ⟨6,11,[(1,0,1),(6,10,6)],[0, 2, 3, 4, 5, 7],390868992⟩

private def saved101 : Saved ledger ranks :=
  Saved.insert pos100 checked100 (Saved.empty ledger ranks)

private theorem checked101 : pos101.Tested ledger ranks :=
  saved101.completes pos101 (by kernel_check_true)

private def pos102 : SearchPosition := ⟨5,10,[(1,0,1),(6,9,6),(7,0,7)],[0, 2, 3, 4, 5],605786112⟩

private theorem checked102 : pos102.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos103 : SearchPosition := ⟨6,10,[(1,0,1),(6,9,6)],[0, 2, 3, 4, 5, 7],393142272⟩

private def saved103 : Saved ledger ranks :=
  Saved.insert pos102 checked102 (Saved.empty ledger ranks)

private theorem checked103 : pos103.Tested ledger ranks :=
  saved103.completes pos103 (by kernel_check_true)

private def pos104 : SearchPosition := ⟨5,10,[(1,0,1),(6,7,6),(7,0,7)],[0, 2, 3, 4, 5],619364352⟩

private theorem checked104 : pos104.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos105 : SearchPosition := ⟨6,10,[(1,0,1),(6,7,6)],[0, 2, 3, 4, 5, 7],397320192⟩

private def saved105 : Saved ledger ranks :=
  Saved.insert pos104 checked104 (Saved.empty ledger ranks)

private theorem checked105 : pos105.Tested ledger ranks :=
  saved105.completes pos105 (by kernel_check_true)

private def pos106 : SearchPosition := ⟨5,10,[(1,0,1),(6,5,6),(2,0,2)],[0, 3, 4, 5, 7],609964032⟩

private theorem checked106 : pos106.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos107 : SearchPosition := ⟨6,10,[(1,0,1),(6,5,6)],[0, 2, 3, 4, 5, 7],383311872⟩

private def saved107 : Saved ledger ranks :=
  Saved.insert pos106 checked106 (Saved.empty ledger ranks)

private theorem checked107 : pos107.Tested ledger ranks :=
  saved107.completes pos107 (by kernel_check_true)

private def pos108 : SearchPosition := ⟨5,10,[(1,0,1),(6,4,6),(2,0,2)],[0, 3, 4, 5, 7],617766912⟩

private theorem checked108 : pos108.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos109 : SearchPosition := ⟨6,10,[(1,0,1),(6,4,6)],[0, 2, 3, 4, 5, 7],383311872⟩

private def saved109 : Saved ledger ranks :=
  Saved.insert pos108 checked108 (Saved.empty ledger ranks)

private theorem checked109 : pos109.Tested ledger ranks :=
  saved109.completes pos109 (by kernel_check_true)

private def pos110 : SearchPosition := ⟨5,10,[(1,0,1),(6,3,6),(2,0,2)],[0, 3, 4, 5, 7],609288192⟩

private theorem checked110 : pos110.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos111 : SearchPosition := ⟨6,10,[(1,0,1),(6,3,6)],[0, 2, 3, 4, 5, 7],383311872⟩

private def saved111 : Saved ledger ranks :=
  Saved.insert pos110 checked110 (Saved.empty ledger ranks)

private theorem checked111 : pos111.Tested ledger ranks :=
  saved111.completes pos111 (by kernel_check_true)

private def pos112 : SearchPosition := ⟨5,10,[(1,0,1),(6,2,6),(2,0,2)],[0, 3, 4, 5, 7],610455552⟩

private theorem checked112 : pos112.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos113 : SearchPosition := ⟨6,10,[(1,0,1),(6,2,6)],[0, 2, 3, 4, 5, 7],383311872⟩

private def saved113 : Saved ledger ranks :=
  Saved.insert pos112 checked112 (Saved.empty ledger ranks)

private theorem checked113 : pos113.Tested ledger ranks :=
  saved113.completes pos113 (by kernel_check_true)

private def pos114 : SearchPosition := ⟨5,10,[(1,0,1),(6,1,6),(2,0,2)],[0, 3, 4, 5, 7],614879232⟩

private theorem checked114 : pos114.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos115 : SearchPosition := ⟨6,10,[(1,0,1),(6,1,6)],[0, 2, 3, 4, 5, 7],387612672⟩

private def saved115 : Saved ledger ranks :=
  Saved.insert pos114 checked114 (Saved.empty ledger ranks)

private theorem checked115 : pos115.Tested ledger ranks :=
  saved115.completes pos115 (by kernel_check_true)

private def pos116 : SearchPosition := ⟨6,10,[(1,0,1),(6,8,6)],[0, 2, 3, 4, 5, 7],375693312⟩

private theorem checked116 : pos116.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos117 : SearchPosition := ⟨7,10,[(1,0,1)],[0, 2, 3, 4, 5, 6, 7],268050432⟩

private def saved117 : Saved ledger ranks :=
  Saved.insert pos26 checked26 (Saved.insert pos32 checked32 (Saved.insert pos42 checked42 (Saved.insert pos53 checked53 (Saved.insert pos62 checked62 (Saved.insert pos68 checked68 (Saved.insert pos78 checked78 (Saved.insert pos88 checked88 (Saved.insert pos91 checked91 (Saved.insert pos99 checked99 (Saved.insert pos101 checked101 (Saved.insert pos103 checked103 (Saved.insert pos105 checked105 (Saved.insert pos107 checked107 (Saved.insert pos109 checked109 (Saved.insert pos111 checked111 (Saved.insert pos113 checked113 (Saved.insert pos115 checked115 (Saved.insert pos116 checked116 (Saved.empty ledger ranks)))))))))))))))))))

private theorem checked117 : pos117.Tested ledger ranks :=
  saved117.completes pos117 (by kernel_check_true)

private def pos118 : SearchPosition := ⟨5,10,[(1,0,7),(6,0,6),(7,0,7)],[0, 2, 3, 4, 5],632082432⟩

private theorem checked118 : pos118.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos119 : SearchPosition := ⟨5,10,[(1,0,7),(6,0,6),(7,0,9)],[0, 2, 3, 4, 5],626245632⟩

private theorem checked119 : pos119.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos120 : SearchPosition := ⟨5,11,[(1,0,7),(6,0,6),(7,0,10)],[0, 2, 3, 4, 5],602376192⟩

private theorem checked120 : pos120.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos121 : SearchPosition := ⟨5,10,[(1,0,7),(6,0,6),(7,0,4)],[0, 2, 3, 4, 5],603205632⟩

private theorem checked121 : pos121.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos122 : SearchPosition := ⟨5,10,[(1,0,7),(6,0,6),(7,0,3)],[0, 2, 3, 4, 5],603205632⟩

private theorem checked122 : pos122.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos123 : SearchPosition := ⟨6,10,[(1,0,7),(6,0,6)],[0, 2, 3, 4, 5, 7],427548672⟩

private def saved123 : Saved ledger ranks :=
  Saved.insert pos118 checked118 (Saved.insert pos119 checked119 (Saved.insert pos120 checked120 (Saved.insert pos121 checked121 (Saved.insert pos122 checked122 (Saved.empty ledger ranks)))))

private theorem checked123 : pos123.Tested ledger ranks :=
  saved123.completes pos123 (by kernel_check_true)

private def pos124 : SearchPosition := ⟨6,11,[(1,0,7),(6,0,10)],[0, 2, 3, 4, 5, 7],376246272⟩

private theorem checked124 : pos124.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos125 : SearchPosition := ⟨6,10,[(1,0,7),(6,0,5)],[0, 2, 3, 4, 5, 7],376799232⟩

private theorem checked125 : pos125.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos126 : SearchPosition := ⟨6,10,[(1,0,7),(6,0,3)],[0, 2, 3, 4, 5, 7],376799232⟩

private theorem checked126 : pos126.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos127 : SearchPosition := ⟨6,10,[(1,0,7),(6,0,2)],[0, 2, 3, 4, 5, 7],376799232⟩

private theorem checked127 : pos127.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos128 : SearchPosition := ⟨6,10,[(1,0,7),(6,0,1)],[0, 2, 3, 4, 5, 7],376184832⟩

private theorem checked128 : pos128.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos129 : SearchPosition := ⟨7,10,[(1,0,7)],[0, 2, 3, 4, 5, 6, 7],229711872⟩

private def saved129 : Saved ledger ranks :=
  Saved.insert pos123 checked123 (Saved.insert pos124 checked124 (Saved.insert pos125 checked125 (Saved.insert pos126 checked126 (Saved.insert pos127 checked127 (Saved.insert pos128 checked128 (Saved.empty ledger ranks))))))

private theorem checked129 : pos129.Tested ledger ranks :=
  saved129.completes pos129 (by kernel_check_true)

private def pos130 : SearchPosition := ⟨4,10,[(1,0,8),(6,0,6),(7,0,7),(2,0,2)],[0, 3, 4, 5],880238592⟩

private theorem checked130 : pos130.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos131 : SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,7)],[0, 2, 3, 4, 5],658132992⟩

private def saved131 : Saved ledger ranks :=
  Saved.insert pos130 checked130 (Saved.empty ledger ranks)

private theorem checked131 : pos131.Tested ledger ranks :=
  saved131.completes pos131 (by kernel_check_true)

private def pos132 : SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,9)],[0, 2, 3, 4, 5],642465792⟩

private theorem checked132 : pos132.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos133 : SearchPosition := ⟨5,11,[(1,0,8),(6,0,6),(7,0,10)],[0, 2, 3, 4, 5],622138368⟩

private theorem checked133 : pos133.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos134 : SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,5)],[0, 2, 3, 4, 5],622854144⟩

private theorem checked134 : pos134.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos135 : SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,4)],[0, 2, 3, 4, 5],622854144⟩

private theorem checked135 : pos135.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos136 : SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,3)],[0, 2, 3, 4, 5],622854144⟩

private theorem checked136 : pos136.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos137 : SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,2)],[0, 2, 3, 4, 5],622854144⟩

private theorem checked137 : pos137.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos138 : SearchPosition := ⟨5,10,[(1,0,8),(6,0,6),(7,0,1)],[0, 2, 3, 4, 5],604864512⟩

private theorem checked138 : pos138.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos139 : SearchPosition := ⟨6,10,[(1,0,8),(6,0,6)],[0, 2, 3, 4, 5, 7],442294272⟩

private def saved139 : Saved ledger ranks :=
  Saved.insert pos131 checked131 (Saved.insert pos132 checked132 (Saved.insert pos133 checked133 (Saved.insert pos134 checked134 (Saved.insert pos135 checked135 (Saved.insert pos136 checked136 (Saved.insert pos137 checked137 (Saved.insert pos138 checked138 (Saved.empty ledger ranks))))))))

private theorem checked139 : pos139.Tested ledger ranks :=
  saved139.completes pos139 (by kernel_check_true)

private def pos140 : SearchPosition := ⟨5,11,[(1,0,8),(6,0,10),(7,0,7)],[0, 2, 3, 4, 5],608845824⟩

private theorem checked140 : pos140.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos141 : SearchPosition := ⟨6,11,[(1,0,8),(6,0,10)],[0, 2, 3, 4, 5, 7],397744128⟩

private def saved141 : Saved ledger ranks :=
  Saved.insert pos140 checked140 (Saved.empty ledger ranks)

private theorem checked141 : pos141.Tested ledger ranks :=
  saved141.completes pos141 (by kernel_check_true)

private def pos142 : SearchPosition := ⟨5,10,[(1,0,8),(6,0,5),(7,0,7)],[0, 2, 3, 4, 5],608722944⟩

private theorem checked142 : pos142.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos143 : SearchPosition := ⟨6,10,[(1,0,8),(6,0,5)],[0, 2, 3, 4, 5, 7],396632064⟩

private def saved143 : Saved ledger ranks :=
  Saved.insert pos142 checked142 (Saved.empty ledger ranks)

private theorem checked143 : pos143.Tested ledger ranks :=
  saved143.completes pos143 (by kernel_check_true)

private def pos144 : SearchPosition := ⟨6,10,[(1,0,8),(6,0,4)],[0, 2, 3, 4, 5, 7],396632064⟩

private theorem checked144 : pos144.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos145 : SearchPosition := ⟨5,10,[(1,0,8),(6,0,3),(7,0,7)],[0, 2, 3, 4, 5],608722944⟩

private theorem checked145 : pos145.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos146 : SearchPosition := ⟨6,10,[(1,0,8),(6,0,3)],[0, 2, 3, 4, 5, 7],396632064⟩

private def saved146 : Saved ledger ranks :=
  Saved.insert pos145 checked145 (Saved.empty ledger ranks)

private theorem checked146 : pos146.Tested ledger ranks :=
  saved146.completes pos146 (by kernel_check_true)

private def pos147 : SearchPosition := ⟨5,10,[(1,0,8),(6,0,2),(7,0,7)],[0, 2, 3, 4, 5],608722944⟩

private theorem checked147 : pos147.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos148 : SearchPosition := ⟨6,10,[(1,0,8),(6,0,2)],[0, 2, 3, 4, 5, 7],396632064⟩

private def saved148 : Saved ledger ranks :=
  Saved.insert pos147 checked147 (Saved.empty ledger ranks)

private theorem checked148 : pos148.Tested ledger ranks :=
  saved148.completes pos148 (by kernel_check_true)

private def pos149 : SearchPosition := ⟨6,10,[(1,0,8),(6,0,1)],[0, 2, 3, 4, 5, 7],387729408⟩

private theorem checked149 : pos149.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos150 : SearchPosition := ⟨6,10,[(1,0,8),(6,0,9)],[0, 2, 3, 4, 5, 7],392982528⟩

private theorem checked150 : pos150.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos151 : SearchPosition := ⟨7,10,[(1,0,8)],[0, 2, 3, 4, 5, 6, 7],228360192⟩

private def saved151 : Saved ledger ranks :=
  Saved.insert pos139 checked139 (Saved.insert pos141 checked141 (Saved.insert pos143 checked143 (Saved.insert pos144 checked144 (Saved.insert pos146 checked146 (Saved.insert pos148 checked148 (Saved.insert pos149 checked149 (Saved.insert pos150 checked150 (Saved.empty ledger ranks))))))))

private theorem checked151 : pos151.Tested ledger ranks :=
  saved151.completes pos151 (by kernel_check_true)

private def pos152 : SearchPosition := ⟨4,11,[(1,0,10),(7,0,7),(6,0,6),(2,0,2)],[0, 3, 4, 5],882020352⟩

private theorem checked152 : pos152.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos153 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(6,0,6)],[0, 2, 3, 4, 5],658286592⟩

private def saved153 : Saved ledger ranks :=
  Saved.insert pos152 checked152 (Saved.empty ledger ranks)

private theorem checked153 : pos153.Tested ledger ranks :=
  saved153.completes pos153 (by kernel_check_true)

private def pos154 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(6,0,8)],[0, 2, 3, 4, 5],608845824⟩

private theorem checked154 : pos154.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos155 : SearchPosition := ⟨5,12,[(1,0,10),(7,0,7),(6,0,11)],[0, 2, 3, 4, 5],608099328⟩

private theorem checked155 : pos155.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos156 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(6,0,5)],[0, 2, 3, 4, 5],608600064⟩

private theorem checked156 : pos156.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos157 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(6,0,3)],[0, 2, 3, 4, 5],608600064⟩

private theorem checked157 : pos157.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos158 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(6,0,2)],[0, 2, 3, 4, 5],608600064⟩

private theorem checked158 : pos158.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos159 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(6,0,9)],[0, 2, 3, 4, 5],597602304⟩

private theorem checked159 : pos159.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos160 : SearchPosition := ⟨6,11,[(1,0,10),(7,0,7)],[0, 2, 3, 4, 5, 6],443676672⟩

private def saved160 : Saved ledger ranks :=
  Saved.insert pos153 checked153 (Saved.insert pos154 checked154 (Saved.insert pos155 checked155 (Saved.insert pos156 checked156 (Saved.insert pos157 checked157 (Saved.insert pos158 checked158 (Saved.insert pos159 checked159 (Saved.empty ledger ranks)))))))

private theorem checked160 : pos160.Tested ledger ranks :=
  saved160.completes pos160 (by kernel_check_true)

private def pos161 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(6,0,6)],[0, 2, 3, 4, 5],646060032⟩

private theorem checked161 : pos161.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos162 : SearchPosition := ⟨5,12,[(1,0,10),(7,0,9),(6,0,11)],[0, 2, 3, 4, 5],605434368⟩

private theorem checked162 : pos162.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos163 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(6,0,5)],[0, 2, 3, 4, 5],607822848⟩

private theorem checked163 : pos163.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos164 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(6,0,3)],[0, 2, 3, 4, 5],607822848⟩

private theorem checked164 : pos164.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos165 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(6,0,2)],[0, 2, 3, 4, 5],607822848⟩

private theorem checked165 : pos165.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos166 : SearchPosition := ⟨6,11,[(1,0,10),(7,0,9)],[0, 2, 3, 4, 5, 6],437256192⟩

private def saved166 : Saved ledger ranks :=
  Saved.insert pos161 checked161 (Saved.insert pos162 checked162 (Saved.insert pos163 checked163 (Saved.insert pos164 checked164 (Saved.insert pos165 checked165 (Saved.empty ledger ranks)))))

private theorem checked166 : pos166.Tested ledger ranks :=
  saved166.completes pos166 (by kernel_check_true)

private def pos167 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,10),(6,0,6)],[0, 2, 3, 4, 5],616086528⟩

private theorem checked167 : pos167.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos168 : SearchPosition := ⟨6,11,[(1,0,10),(7,0,10)],[0, 2, 3, 4, 5, 6],402997248⟩

private def saved168 : Saved ledger ranks :=
  Saved.insert pos167 checked167 (Saved.empty ledger ranks)

private theorem checked168 : pos168.Tested ledger ranks :=
  saved168.completes pos168 (by kernel_check_true)

private def pos169 : SearchPosition := ⟨5,12,[(1,0,10),(7,0,11),(6,0,6)],[0, 2, 3, 4, 5],621116928⟩

private theorem checked169 : pos169.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos170 : SearchPosition := ⟨6,12,[(1,0,10),(7,0,11)],[0, 2, 3, 4, 5, 6],409387008⟩

private def saved170 : Saved ledger ranks :=
  Saved.insert pos169 checked169 (Saved.empty ledger ranks)

private theorem checked170 : pos170.Tested ledger ranks :=
  saved170.completes pos170 (by kernel_check_true)

private def pos171 : SearchPosition := ⟨6,11,[(1,0,10),(7,0,6)],[0, 2, 3, 4, 5, 6],390531072⟩

private theorem checked171 : pos171.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos172 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,5),(6,0,6)],[0, 2, 3, 4, 5],622030848⟩

private theorem checked172 : pos172.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos173 : SearchPosition := ⟨6,11,[(1,0,10),(7,0,5)],[0, 2, 3, 4, 5, 6],408603648⟩

private def saved173 : Saved ledger ranks :=
  Saved.insert pos172 checked172 (Saved.empty ledger ranks)

private theorem checked173 : pos173.Tested ledger ranks :=
  saved173.completes pos173 (by kernel_check_true)

private def pos174 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,4),(6,0,6)],[0, 2, 3, 4, 5],622030848⟩

private theorem checked174 : pos174.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos175 : SearchPosition := ⟨6,11,[(1,0,10),(7,0,4)],[0, 2, 3, 4, 5, 6],408603648⟩

private def saved175 : Saved ledger ranks :=
  Saved.insert pos174 checked174 (Saved.empty ledger ranks)

private theorem checked175 : pos175.Tested ledger ranks :=
  saved175.completes pos175 (by kernel_check_true)

private def pos176 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,3),(6,0,6)],[0, 2, 3, 4, 5],622030848⟩

private theorem checked176 : pos176.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos177 : SearchPosition := ⟨6,11,[(1,0,10),(7,0,3)],[0, 2, 3, 4, 5, 6],408603648⟩

private def saved177 : Saved ledger ranks :=
  Saved.insert pos176 checked176 (Saved.empty ledger ranks)

private theorem checked177 : pos177.Tested ledger ranks :=
  saved177.completes pos177 (by kernel_check_true)

private def pos178 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,2),(6,0,6)],[0, 2, 3, 4, 5],622030848⟩

private theorem checked178 : pos178.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos179 : SearchPosition := ⟨6,11,[(1,0,10),(7,0,2)],[0, 2, 3, 4, 5, 6],408603648⟩

private def saved179 : Saved ledger ranks :=
  Saved.insert pos178 checked178 (Saved.empty ledger ranks)

private theorem checked179 : pos179.Tested ledger ranks :=
  saved179.completes pos179 (by kernel_check_true)

private def pos180 : SearchPosition := ⟨5,11,[(1,0,10),(7,0,1),(6,0,6)],[0, 2, 3, 4, 5],604311552⟩

private theorem checked180 : pos180.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos181 : SearchPosition := ⟨6,11,[(1,0,10),(7,0,1)],[0, 2, 3, 4, 5, 6],405654528⟩

private def saved181 : Saved ledger ranks :=
  Saved.insert pos180 checked180 (Saved.empty ledger ranks)

private theorem checked181 : pos181.Tested ledger ranks :=
  saved181.completes pos181 (by kernel_check_true)

private def pos182 : SearchPosition := ⟨6,11,[(1,0,10),(7,0,8)],[0, 2, 3, 4, 5, 6],382623744⟩

private theorem checked182 : pos182.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos183 : SearchPosition := ⟨7,11,[(1,0,10)],[0, 2, 3, 4, 5, 6, 7],225411072⟩

private def saved183 : Saved ledger ranks :=
  Saved.insert pos160 checked160 (Saved.insert pos166 checked166 (Saved.insert pos168 checked168 (Saved.insert pos170 checked170 (Saved.insert pos171 checked171 (Saved.insert pos173 checked173 (Saved.insert pos175 checked175 (Saved.insert pos177 checked177 (Saved.insert pos179 checked179 (Saved.insert pos181 checked181 (Saved.insert pos182 checked182 (Saved.empty ledger ranks)))))))))))

private theorem checked183 : pos183.Tested ledger ranks :=
  saved183.completes pos183 (by kernel_check_true)

private def pos184 : SearchPosition := ⟨4,10,[(1,0,5),(7,0,7),(6,0,6),(2,0,2)],[0, 3, 4, 5],880668672⟩

private theorem checked184 : pos184.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos185 : SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(6,0,6)],[0, 2, 3, 4, 5],658624512⟩

private def saved185 : Saved ledger ranks :=
  Saved.insert pos184 checked184 (Saved.empty ledger ranks)

private theorem checked185 : pos185.Tested ledger ranks :=
  saved185.completes pos185 (by kernel_check_true)

private def pos186 : SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(6,0,8)],[0, 2, 3, 4, 5],608722944⟩

private theorem checked186 : pos186.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos187 : SearchPosition := ⟨5,11,[(1,0,5),(7,0,7),(6,0,10)],[0, 2, 3, 4, 5],608600064⟩

private theorem checked187 : pos187.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos188 : SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(6,0,3)],[0, 2, 3, 4, 5],608845824⟩

private theorem checked188 : pos188.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos189 : SearchPosition := ⟨5,10,[(1,0,5),(7,0,7),(6,0,2)],[0, 2, 3, 4, 5],609337344⟩

private theorem checked189 : pos189.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos190 : SearchPosition := ⟨6,10,[(1,0,5),(7,0,7)],[0, 2, 3, 4, 5, 6],441556992⟩

private def saved190 : Saved ledger ranks :=
  Saved.insert pos185 checked185 (Saved.insert pos186 checked186 (Saved.insert pos187 checked187 (Saved.insert pos188 checked188 (Saved.insert pos189 checked189 (Saved.empty ledger ranks)))))

private theorem checked190 : pos190.Tested ledger ranks :=
  saved190.completes pos190 (by kernel_check_true)

private def pos191 : SearchPosition := ⟨5,10,[(1,0,5),(7,0,9),(6,0,6)],[0, 2, 3, 4, 5],647442432⟩

private theorem checked191 : pos191.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos192 : SearchPosition := ⟨5,11,[(1,0,5),(7,0,9),(6,0,10)],[0, 2, 3, 4, 5],607822848⟩

private theorem checked192 : pos192.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos193 : SearchPosition := ⟨5,10,[(1,0,5),(7,0,9),(6,0,2)],[0, 2, 3, 4, 5],615333888⟩

private theorem checked193 : pos193.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos194 : SearchPosition := ⟨6,10,[(1,0,5),(7,0,9)],[0, 2, 3, 4, 5, 6],438239232⟩

private def saved194 : Saved ledger ranks :=
  Saved.insert pos191 checked191 (Saved.insert pos192 checked192 (Saved.insert pos193 checked193 (Saved.empty ledger ranks)))

private theorem checked194 : pos194.Tested ledger ranks :=
  saved194.completes pos194 (by kernel_check_true)

private def pos195 : SearchPosition := ⟨5,11,[(1,0,5),(7,0,10),(6,0,6)],[0, 2, 3, 4, 5],621539328⟩

private theorem checked195 : pos195.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos196 : SearchPosition := ⟨6,11,[(1,0,5),(7,0,10)],[0, 2, 3, 4, 5, 6],408972288⟩

private def saved196 : Saved ledger ranks :=
  Saved.insert pos195 checked195 (Saved.empty ledger ranks)

private theorem checked196 : pos196.Tested ledger ranks :=
  saved196.completes pos196 (by kernel_check_true)

private def pos197 : SearchPosition := ⟨6,10,[(1,0,5),(7,0,6)],[0, 2, 3, 4, 5, 6],391170048⟩

private theorem checked197 : pos197.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos198 : SearchPosition := ⟨6,10,[(1,0,5),(7,0,5)],[0, 2, 3, 4, 5, 6],401799168⟩

private theorem checked198 : pos198.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos199 : SearchPosition := ⟨5,10,[(1,0,5),(7,0,4),(6,0,6)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked199 : pos199.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos200 : SearchPosition := ⟨6,10,[(1,0,5),(7,0,4)],[0, 2, 3, 4, 5, 6],407076864⟩

private def saved200 : Saved ledger ranks :=
  Saved.insert pos199 checked199 (Saved.empty ledger ranks)

private theorem checked200 : pos200.Tested ledger ranks :=
  saved200.completes pos200 (by kernel_check_true)

private def pos201 : SearchPosition := ⟨5,10,[(1,0,5),(7,0,3),(6,0,6)],[0, 2, 3, 4, 5],623960064⟩

private theorem checked201 : pos201.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos202 : SearchPosition := ⟨6,10,[(1,0,5),(7,0,3)],[0, 2, 3, 4, 5, 6],410640384⟩

private def saved202 : Saved ledger ranks :=
  Saved.insert pos201 checked201 (Saved.empty ledger ranks)

private theorem checked202 : pos202.Tested ledger ranks :=
  saved202.completes pos202 (by kernel_check_true)

private def pos203 : SearchPosition := ⟨5,10,[(1,0,5),(7,0,2),(6,0,6)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked203 : pos203.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos204 : SearchPosition := ⟨6,10,[(1,0,5),(7,0,2)],[0, 2, 3, 4, 5, 6],408059904⟩

private def saved204 : Saved ledger ranks :=
  Saved.insert pos203 checked203 (Saved.empty ledger ranks)

private theorem checked204 : pos204.Tested ledger ranks :=
  saved204.completes pos204 (by kernel_check_true)

private def pos205 : SearchPosition := ⟨5,10,[(1,0,5),(7,0,1),(6,0,6)],[0, 2, 3, 4, 5],604372992⟩

private theorem checked205 : pos205.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos206 : SearchPosition := ⟨6,10,[(1,0,5),(7,0,1)],[0, 2, 3, 4, 5, 6],403488768⟩

private def saved206 : Saved ledger ranks :=
  Saved.insert pos205 checked205 (Saved.empty ledger ranks)

private theorem checked206 : pos206.Tested ledger ranks :=
  saved206.completes pos206 (by kernel_check_true)

private def pos207 : SearchPosition := ⟨6,10,[(1,0,5),(7,0,8)],[0, 2, 3, 4, 5, 6],380289024⟩

private theorem checked207 : pos207.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos208 : SearchPosition := ⟨7,10,[(1,0,5)],[0, 2, 3, 4, 5, 6, 7],222216192⟩

private def saved208 : Saved ledger ranks :=
  Saved.insert pos190 checked190 (Saved.insert pos194 checked194 (Saved.insert pos196 checked196 (Saved.insert pos197 checked197 (Saved.insert pos198 checked198 (Saved.insert pos200 checked200 (Saved.insert pos202 checked202 (Saved.insert pos204 checked204 (Saved.insert pos206 checked206 (Saved.insert pos207 checked207 (Saved.empty ledger ranks))))))))))

private theorem checked208 : pos208.Tested ledger ranks :=
  saved208.completes pos208 (by kernel_check_true)

private def pos209 : SearchPosition := ⟨4,10,[(1,0,4),(7,0,7),(6,0,6),(2,0,2)],[0, 3, 4, 5],880115712⟩

private theorem checked209 : pos209.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos210 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(6,0,6)],[0, 2, 3, 4, 5],658624512⟩

private def saved210 : Saved ledger ranks :=
  Saved.insert pos209 checked209 (Saved.empty ledger ranks)

private theorem checked210 : pos210.Tested ledger ranks :=
  saved210.completes pos210 (by kernel_check_true)

private def pos211 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(6,0,8)],[0, 2, 3, 4, 5],608722944⟩

private theorem checked211 : pos211.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos212 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,7),(6,0,10)],[0, 2, 3, 4, 5],608600064⟩

private theorem checked212 : pos212.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos213 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(6,0,5)],[0, 2, 3, 4, 5],608845824⟩

private theorem checked213 : pos213.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos214 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(6,0,3)],[0, 2, 3, 4, 5],609337344⟩

private theorem checked214 : pos214.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos215 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(6,0,2)],[0, 2, 3, 4, 5],608845824⟩

private theorem checked215 : pos215.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos216 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,7)],[0, 2, 3, 4, 5, 6],441556992⟩

private def saved216 : Saved ledger ranks :=
  Saved.insert pos210 checked210 (Saved.insert pos211 checked211 (Saved.insert pos212 checked212 (Saved.insert pos213 checked213 (Saved.insert pos214 checked214 (Saved.insert pos215 checked215 (Saved.empty ledger ranks))))))

private theorem checked216 : pos216.Tested ledger ranks :=
  saved216.completes pos216 (by kernel_check_true)

private def pos217 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(6,0,6)],[0, 2, 3, 4, 5],647442432⟩

private theorem checked217 : pos217.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos218 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,9),(6,0,10)],[0, 2, 3, 4, 5],607822848⟩

private theorem checked218 : pos218.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos219 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,9)],[0, 2, 3, 4, 5, 6],438239232⟩

private def saved219 : Saved ledger ranks :=
  Saved.insert pos217 checked217 (Saved.insert pos218 checked218 (Saved.empty ledger ranks))

private theorem checked219 : pos219.Tested ledger ranks :=
  saved219.completes pos219 (by kernel_check_true)

private def pos220 : SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(6,0,6)],[0, 2, 3, 4, 5],621539328⟩

private theorem checked220 : pos220.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos221 : SearchPosition := ⟨6,11,[(1,0,4),(7,0,10)],[0, 2, 3, 4, 5, 6],408972288⟩

private def saved221 : Saved ledger ranks :=
  Saved.insert pos220 checked220 (Saved.empty ledger ranks)

private theorem checked221 : pos221.Tested ledger ranks :=
  saved221.completes pos221 (by kernel_check_true)

private def pos222 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,6)],[0, 2, 3, 4, 5, 6],391170048⟩

private theorem checked222 : pos222.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos223 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,5),(6,0,6)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked223 : pos223.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos224 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,5)],[0, 2, 3, 4, 5, 6],407076864⟩

private def saved224 : Saved ledger ranks :=
  Saved.insert pos223 checked223 (Saved.empty ledger ranks)

private theorem checked224 : pos224.Tested ledger ranks :=
  saved224.completes pos224 (by kernel_check_true)

private def pos225 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,4),(6,0,6)],[0, 2, 3, 4, 5],617422848⟩

private theorem checked225 : pos225.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos226 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,4)],[0, 2, 3, 4, 5, 6],401799168⟩

private def saved226 : Saved ledger ranks :=
  Saved.insert pos225 checked225 (Saved.empty ledger ranks)

private theorem checked226 : pos226.Tested ledger ranks :=
  saved226.completes pos226 (by kernel_check_true)

private def pos227 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,3),(6,0,6)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked227 : pos227.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos228 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,3)],[0, 2, 3, 4, 5, 6],408059904⟩

private def saved228 : Saved ledger ranks :=
  Saved.insert pos227 checked227 (Saved.empty ledger ranks)

private theorem checked228 : pos228.Tested ledger ranks :=
  saved228.completes pos228 (by kernel_check_true)

private def pos229 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,2),(6,0,6)],[0, 2, 3, 4, 5],623960064⟩

private theorem checked229 : pos229.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos230 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,2)],[0, 2, 3, 4, 5, 6],410640384⟩

private def saved230 : Saved ledger ranks :=
  Saved.insert pos229 checked229 (Saved.empty ledger ranks)

private theorem checked230 : pos230.Tested ledger ranks :=
  saved230.completes pos230 (by kernel_check_true)

private def pos231 : SearchPosition := ⟨5,10,[(1,0,4),(7,0,1),(6,0,6)],[0, 2, 3, 4, 5],604372992⟩

private theorem checked231 : pos231.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos232 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,1)],[0, 2, 3, 4, 5, 6],403488768⟩

private def saved232 : Saved ledger ranks :=
  Saved.insert pos231 checked231 (Saved.empty ledger ranks)

private theorem checked232 : pos232.Tested ledger ranks :=
  saved232.completes pos232 (by kernel_check_true)

private def pos233 : SearchPosition := ⟨6,10,[(1,0,4),(7,0,8)],[0, 2, 3, 4, 5, 6],380289024⟩

private theorem checked233 : pos233.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos234 : SearchPosition := ⟨7,10,[(1,0,4)],[0, 2, 3, 4, 5, 6, 7],222216192⟩

private def saved234 : Saved ledger ranks :=
  Saved.insert pos216 checked216 (Saved.insert pos219 checked219 (Saved.insert pos221 checked221 (Saved.insert pos222 checked222 (Saved.insert pos224 checked224 (Saved.insert pos226 checked226 (Saved.insert pos228 checked228 (Saved.insert pos230 checked230 (Saved.insert pos232 checked232 (Saved.insert pos233 checked233 (Saved.empty ledger ranks))))))))))

private theorem checked234 : pos234.Tested ledger ranks :=
  saved234.completes pos234 (by kernel_check_true)

private def pos235 : SearchPosition := ⟨4,10,[(1,0,3),(7,0,7),(6,0,6),(2,0,2)],[0, 3, 4, 5],872189952⟩

private theorem checked235 : pos235.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos236 : SearchPosition := ⟨5,10,[(1,0,3),(7,0,7),(6,0,6)],[0, 2, 3, 4, 5],658624512⟩

private def saved236 : Saved ledger ranks :=
  Saved.insert pos235 checked235 (Saved.empty ledger ranks)

private theorem checked236 : pos236.Tested ledger ranks :=
  saved236.completes pos236 (by kernel_check_true)

private def pos237 : SearchPosition := ⟨6,10,[(1,0,3),(7,0,7)],[0, 2, 3, 4, 5, 6],441556992⟩

private def saved237 : Saved ledger ranks :=
  Saved.insert pos236 checked236 (Saved.empty ledger ranks)

private theorem checked237 : pos237.Tested ledger ranks :=
  saved237.completes pos237 (by kernel_check_true)

private def pos238 : SearchPosition := ⟨5,10,[(1,0,3),(7,0,9),(6,0,6)],[0, 2, 3, 4, 5],647442432⟩

private theorem checked238 : pos238.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos239 : SearchPosition := ⟨6,10,[(1,0,3),(7,0,9)],[0, 2, 3, 4, 5, 6],438239232⟩

private def saved239 : Saved ledger ranks :=
  Saved.insert pos238 checked238 (Saved.empty ledger ranks)

private theorem checked239 : pos239.Tested ledger ranks :=
  saved239.completes pos239 (by kernel_check_true)

private def pos240 : SearchPosition := ⟨5,11,[(1,0,3),(7,0,10),(6,0,6)],[0, 2, 3, 4, 5],621539328⟩

private theorem checked240 : pos240.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos241 : SearchPosition := ⟨6,11,[(1,0,3),(7,0,10)],[0, 2, 3, 4, 5, 6],408972288⟩

private def saved241 : Saved ledger ranks :=
  Saved.insert pos240 checked240 (Saved.empty ledger ranks)

private theorem checked241 : pos241.Tested ledger ranks :=
  saved241.completes pos241 (by kernel_check_true)

private def pos242 : SearchPosition := ⟨6,10,[(1,0,3),(7,0,6)],[0, 2, 3, 4, 5, 6],391170048⟩

private theorem checked242 : pos242.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos243 : SearchPosition := ⟨6,10,[(1,0,3),(7,0,5)],[0, 2, 3, 4, 5, 6],410640384⟩

private theorem checked243 : pos243.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos244 : SearchPosition := ⟨5,10,[(1,0,3),(7,0,4),(6,0,6)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked244 : pos244.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos245 : SearchPosition := ⟨6,10,[(1,0,3),(7,0,4)],[0, 2, 3, 4, 5, 6],408059904⟩

private def saved245 : Saved ledger ranks :=
  Saved.insert pos244 checked244 (Saved.empty ledger ranks)

private theorem checked245 : pos245.Tested ledger ranks :=
  saved245.completes pos245 (by kernel_check_true)

private def pos246 : SearchPosition := ⟨6,10,[(1,0,3),(7,0,3)],[0, 2, 3, 4, 5, 6],401799168⟩

private theorem checked246 : pos246.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos247 : SearchPosition := ⟨6,10,[(1,0,3),(7,0,2)],[0, 2, 3, 4, 5, 6],407076864⟩

private theorem checked247 : pos247.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos248 : SearchPosition := ⟨6,10,[(1,0,3),(7,0,1)],[0, 2, 3, 4, 5, 6],403488768⟩

private theorem checked248 : pos248.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos249 : SearchPosition := ⟨6,10,[(1,0,3),(7,0,8)],[0, 2, 3, 4, 5, 6],380289024⟩

private theorem checked249 : pos249.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos250 : SearchPosition := ⟨7,10,[(1,0,3)],[0, 2, 3, 4, 5, 6, 7],222216192⟩

private def saved250 : Saved ledger ranks :=
  Saved.insert pos237 checked237 (Saved.insert pos239 checked239 (Saved.insert pos241 checked241 (Saved.insert pos242 checked242 (Saved.insert pos243 checked243 (Saved.insert pos245 checked245 (Saved.insert pos246 checked246 (Saved.insert pos247 checked247 (Saved.insert pos248 checked248 (Saved.insert pos249 checked249 (Saved.empty ledger ranks))))))))))

private theorem checked250 : pos250.Tested ledger ranks :=
  saved250.completes pos250 (by kernel_check_true)

private def pos251 : SearchPosition := ⟨4,10,[(1,0,2),(7,0,7),(6,0,6),(2,0,2)],[0, 3, 4, 5],875507712⟩

private theorem checked251 : pos251.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos252 : SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(6,0,6)],[0, 2, 3, 4, 5],658624512⟩

private def saved252 : Saved ledger ranks :=
  Saved.insert pos251 checked251 (Saved.empty ledger ranks)

private theorem checked252 : pos252.Tested ledger ranks :=
  saved252.completes pos252 (by kernel_check_true)

private def pos253 : SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(6,0,8)],[0, 2, 3, 4, 5],608722944⟩

private theorem checked253 : pos253.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos254 : SearchPosition := ⟨5,11,[(1,0,2),(7,0,7),(6,0,10)],[0, 2, 3, 4, 5],608600064⟩

private theorem checked254 : pos254.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos255 : SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(6,0,5)],[0, 2, 3, 4, 5],609337344⟩

private theorem checked255 : pos255.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos256 : SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(6,0,3)],[0, 2, 3, 4, 5],608845824⟩

private theorem checked256 : pos256.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos257 : SearchPosition := ⟨6,10,[(1,0,2),(7,0,7)],[0, 2, 3, 4, 5, 6],441556992⟩

private def saved257 : Saved ledger ranks :=
  Saved.insert pos252 checked252 (Saved.insert pos253 checked253 (Saved.insert pos254 checked254 (Saved.insert pos255 checked255 (Saved.insert pos256 checked256 (Saved.empty ledger ranks)))))

private theorem checked257 : pos257.Tested ledger ranks :=
  saved257.completes pos257 (by kernel_check_true)

private def pos258 : SearchPosition := ⟨5,10,[(1,0,2),(7,0,9),(6,0,6)],[0, 2, 3, 4, 5],647442432⟩

private theorem checked258 : pos258.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos259 : SearchPosition := ⟨5,11,[(1,0,2),(7,0,9),(6,0,10)],[0, 2, 3, 4, 5],607822848⟩

private theorem checked259 : pos259.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos260 : SearchPosition := ⟨5,10,[(1,0,2),(7,0,9),(6,0,5)],[0, 2, 3, 4, 5],615333888⟩

private theorem checked260 : pos260.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos261 : SearchPosition := ⟨6,10,[(1,0,2),(7,0,9)],[0, 2, 3, 4, 5, 6],438239232⟩

private def saved261 : Saved ledger ranks :=
  Saved.insert pos258 checked258 (Saved.insert pos259 checked259 (Saved.insert pos260 checked260 (Saved.empty ledger ranks)))

private theorem checked261 : pos261.Tested ledger ranks :=
  saved261.completes pos261 (by kernel_check_true)

private def pos262 : SearchPosition := ⟨5,11,[(1,0,2),(7,0,10),(6,0,6)],[0, 2, 3, 4, 5],621539328⟩

private theorem checked262 : pos262.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos263 : SearchPosition := ⟨6,11,[(1,0,2),(7,0,10)],[0, 2, 3, 4, 5, 6],408972288⟩

private def saved263 : Saved ledger ranks :=
  Saved.insert pos262 checked262 (Saved.empty ledger ranks)

private theorem checked263 : pos263.Tested ledger ranks :=
  saved263.completes pos263 (by kernel_check_true)

private def pos264 : SearchPosition := ⟨6,10,[(1,0,2),(7,0,6)],[0, 2, 3, 4, 5, 6],391170048⟩

private theorem checked264 : pos264.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos265 : SearchPosition := ⟨5,10,[(1,0,2),(7,0,5),(6,0,6)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked265 : pos265.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos266 : SearchPosition := ⟨6,10,[(1,0,2),(7,0,5)],[0, 2, 3, 4, 5, 6],408059904⟩

private def saved266 : Saved ledger ranks :=
  Saved.insert pos265 checked265 (Saved.empty ledger ranks)

private theorem checked266 : pos266.Tested ledger ranks :=
  saved266.completes pos266 (by kernel_check_true)

private def pos267 : SearchPosition := ⟨5,10,[(1,0,2),(7,0,4),(6,0,6)],[0, 2, 3, 4, 5],623960064⟩

private theorem checked267 : pos267.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos268 : SearchPosition := ⟨6,10,[(1,0,2),(7,0,4)],[0, 2, 3, 4, 5, 6],410640384⟩

private def saved268 : Saved ledger ranks :=
  Saved.insert pos267 checked267 (Saved.empty ledger ranks)

private theorem checked268 : pos268.Tested ledger ranks :=
  saved268.completes pos268 (by kernel_check_true)

private def pos269 : SearchPosition := ⟨5,10,[(1,0,2),(7,0,3),(6,0,6)],[0, 2, 3, 4, 5],621502464⟩

private theorem checked269 : pos269.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos270 : SearchPosition := ⟨6,10,[(1,0,2),(7,0,3)],[0, 2, 3, 4, 5, 6],407076864⟩

private def saved270 : Saved ledger ranks :=
  Saved.insert pos269 checked269 (Saved.empty ledger ranks)

private theorem checked270 : pos270.Tested ledger ranks :=
  saved270.completes pos270 (by kernel_check_true)

private def pos271 : SearchPosition := ⟨5,10,[(1,0,2),(7,0,2),(6,0,6)],[0, 2, 3, 4, 5],617422848⟩

private theorem checked271 : pos271.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos272 : SearchPosition := ⟨6,10,[(1,0,2),(7,0,2)],[0, 2, 3, 4, 5, 6],401799168⟩

private def saved272 : Saved ledger ranks :=
  Saved.insert pos271 checked271 (Saved.empty ledger ranks)

private theorem checked272 : pos272.Tested ledger ranks :=
  saved272.completes pos272 (by kernel_check_true)

private def pos273 : SearchPosition := ⟨5,10,[(1,0,2),(7,0,1),(6,0,6)],[0, 2, 3, 4, 5],604372992⟩

private theorem checked273 : pos273.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos274 : SearchPosition := ⟨6,10,[(1,0,2),(7,0,1)],[0, 2, 3, 4, 5, 6],403488768⟩

private def saved274 : Saved ledger ranks :=
  Saved.insert pos273 checked273 (Saved.empty ledger ranks)

private theorem checked274 : pos274.Tested ledger ranks :=
  saved274.completes pos274 (by kernel_check_true)

private def pos275 : SearchPosition := ⟨6,10,[(1,0,2),(7,0,8)],[0, 2, 3, 4, 5, 6],380289024⟩

private theorem checked275 : pos275.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos276 : SearchPosition := ⟨7,10,[(1,0,2)],[0, 2, 3, 4, 5, 6, 7],222216192⟩

private def saved276 : Saved ledger ranks :=
  Saved.insert pos257 checked257 (Saved.insert pos261 checked261 (Saved.insert pos263 checked263 (Saved.insert pos264 checked264 (Saved.insert pos266 checked266 (Saved.insert pos268 checked268 (Saved.insert pos270 checked270 (Saved.insert pos272 checked272 (Saved.insert pos274 checked274 (Saved.insert pos275 checked275 (Saved.empty ledger ranks))))))))))

private theorem checked276 : pos276.Tested ledger ranks :=
  saved276.completes pos276 (by kernel_check_true)

private def pos277 : SearchPosition := ⟨5,10,[(1,0,6),(7,0,7),(6,0,6)],[0, 2, 3, 4, 5],617213952⟩

private theorem checked277 : pos277.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos278 : SearchPosition := ⟨6,10,[(1,0,6),(7,0,7)],[0, 2, 3, 4, 5, 6],423923712⟩

private def saved278 : Saved ledger ranks :=
  Saved.insert pos277 checked277 (Saved.empty ledger ranks)

private theorem checked278 : pos278.Tested ledger ranks :=
  saved278.completes pos278 (by kernel_check_true)

private def pos279 : SearchPosition := ⟨5,10,[(1,0,6),(7,0,9),(6,0,6)],[0, 2, 3, 4, 5],607506432⟩

private theorem checked279 : pos279.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos280 : SearchPosition := ⟨6,10,[(1,0,6),(7,0,9)],[0, 2, 3, 4, 5, 6],413786112⟩

private def saved280 : Saved ledger ranks :=
  Saved.insert pos279 checked279 (Saved.empty ledger ranks)

private theorem checked280 : pos280.Tested ledger ranks :=
  saved280.completes pos280 (by kernel_check_true)

private def pos281 : SearchPosition := ⟨6,11,[(1,0,6),(7,0,10)],[0, 2, 3, 4, 5, 6],385247232⟩

private theorem checked281 : pos281.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos282 : SearchPosition := ⟨6,10,[(1,0,6),(7,0,5)],[0, 2, 3, 4, 5, 6],384841728⟩

private theorem checked282 : pos282.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos283 : SearchPosition := ⟨6,10,[(1,0,6),(7,0,4)],[0, 2, 3, 4, 5, 6],384841728⟩

private theorem checked283 : pos283.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos284 : SearchPosition := ⟨6,10,[(1,0,6),(7,0,3)],[0, 2, 3, 4, 5, 6],384841728⟩

private theorem checked284 : pos284.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos285 : SearchPosition := ⟨6,10,[(1,0,6),(7,0,2)],[0, 2, 3, 4, 5, 6],384841728⟩

private theorem checked285 : pos285.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos286 : SearchPosition := ⟨6,10,[(1,0,6),(7,0,1)],[0, 2, 3, 4, 5, 6],387612672⟩

private theorem checked286 : pos286.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos287 : SearchPosition := ⟨7,10,[(1,0,6)],[0, 2, 3, 4, 5, 6, 7],216686592⟩

private def saved287 : Saved ledger ranks :=
  Saved.insert pos278 checked278 (Saved.insert pos280 checked280 (Saved.insert pos281 checked281 (Saved.insert pos282 checked282 (Saved.insert pos283 checked283 (Saved.insert pos284 checked284 (Saved.insert pos285 checked285 (Saved.insert pos286 checked286 (Saved.empty ledger ranks))))))))

private theorem checked287 : pos287.Tested ledger ranks :=
  saved287.completes pos287 (by kernel_check_true)

private def pos288 : SearchPosition := ⟨4,10,[(1,0,9),(7,0,7),(6,0,6),(2,0,2)],[0, 3, 4, 5],875962368⟩

private theorem checked288 : pos288.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos289 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(6,0,6)],[0, 2, 3, 4, 5],650569728⟩

private def saved289 : Saved ledger ranks :=
  Saved.insert pos288 checked288 (Saved.empty ledger ranks)

private theorem checked289 : pos289.Tested ledger ranks :=
  saved289.completes pos289 (by kernel_check_true)

private def pos290 : SearchPosition := ⟨5,11,[(1,0,9),(7,0,7),(6,0,10)],[0, 2, 3, 4, 5],597602304⟩

private theorem checked290 : pos290.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos291 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,7)],[0, 2, 3, 4, 5, 6],438607872⟩

private def saved291 : Saved ledger ranks :=
  Saved.insert pos289 checked289 (Saved.insert pos290 checked290 (Saved.empty ledger ranks))

private theorem checked291 : pos291.Tested ledger ranks :=
  saved291.completes pos291 (by kernel_check_true)

private def pos292 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,9),(6,0,6)],[0, 2, 3, 4, 5],633495552⟩

private theorem checked292 : pos292.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos293 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,9)],[0, 2, 3, 4, 5, 6],419561472⟩

private def saved293 : Saved ledger ranks :=
  Saved.insert pos292 checked292 (Saved.empty ledger ranks)

private theorem checked293 : pos293.Tested ledger ranks :=
  saved293.completes pos293 (by kernel_check_true)

private def pos294 : SearchPosition := ⟨5,11,[(1,0,9),(7,0,10),(6,0,6)],[0, 2, 3, 4, 5],611708928⟩

private theorem checked294 : pos294.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos295 : SearchPosition := ⟨6,11,[(1,0,9),(7,0,10)],[0, 2, 3, 4, 5, 6],399771648⟩

private def saved295 : Saved ledger ranks :=
  Saved.insert pos294 checked294 (Saved.empty ledger ranks)

private theorem checked295 : pos295.Tested ledger ranks :=
  saved295.completes pos295 (by kernel_check_true)

private def pos296 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,6)],[0, 2, 3, 4, 5, 6],382943232⟩

private theorem checked296 : pos296.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos297 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,5)],[0, 2, 3, 4, 5, 6],400601088⟩

private theorem checked297 : pos297.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos298 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,4),(6,0,6)],[0, 2, 3, 4, 5],612777984⟩

private theorem checked298 : pos298.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos299 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,4)],[0, 2, 3, 4, 5, 6],400601088⟩

private def saved299 : Saved ledger ranks :=
  Saved.insert pos298 checked298 (Saved.empty ledger ranks)

private theorem checked299 : pos299.Tested ledger ranks :=
  saved299.completes pos299 (by kernel_check_true)

private def pos300 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,3),(6,0,6)],[0, 2, 3, 4, 5],612777984⟩

private theorem checked300 : pos300.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos301 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,3)],[0, 2, 3, 4, 5, 6],400601088⟩

private def saved301 : Saved ledger ranks :=
  Saved.insert pos300 checked300 (Saved.empty ledger ranks)

private theorem checked301 : pos301.Tested ledger ranks :=
  saved301.completes pos301 (by kernel_check_true)

private def pos302 : SearchPosition := ⟨5,10,[(1,0,9),(7,0,2),(6,0,6)],[0, 2, 3, 4, 5],612777984⟩

private theorem checked302 : pos302.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos303 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,2)],[0, 2, 3, 4, 5, 6],400601088⟩

private def saved303 : Saved ledger ranks :=
  Saved.insert pos302 checked302 (Saved.empty ledger ranks)

private theorem checked303 : pos303.Tested ledger ranks :=
  saved303.completes pos303 (by kernel_check_true)

private def pos304 : SearchPosition := ⟨6,10,[(1,0,9),(7,0,1)],[0, 2, 3, 4, 5, 6],388743168⟩

private theorem checked304 : pos304.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos305 : SearchPosition := ⟨7,10,[(1,0,9)],[0, 2, 3, 4, 5, 6, 7],213860352⟩

private def saved305 : Saved ledger ranks :=
  Saved.insert pos291 checked291 (Saved.insert pos293 checked293 (Saved.insert pos295 checked295 (Saved.insert pos296 checked296 (Saved.insert pos297 checked297 (Saved.insert pos299 checked299 (Saved.insert pos301 checked301 (Saved.insert pos303 checked303 (Saved.insert pos304 checked304 (Saved.empty ledger ranks)))))))))

private theorem checked305 : pos305.Tested ledger ranks :=
  saved305.completes pos305 (by kernel_check_true)

private def pos306 : SearchPosition := ⟨5,11,[(1,10,1),(7,0,7),(6,0,6)],[0, 2, 3, 4, 5],605601792⟩

private theorem checked306 : pos306.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos307 : SearchPosition := ⟨6,11,[(1,10,1),(7,0,7)],[0, 2, 3, 4, 5, 6],390531072⟩

private def saved307 : Saved ledger ranks :=
  Saved.insert pos306 checked306 (Saved.empty ledger ranks)

private theorem checked307 : pos307.Tested ledger ranks :=
  saved307.completes pos307 (by kernel_check_true)

private def pos308 : SearchPosition := ⟨6,11,[(1,10,1),(7,0,9)],[0, 2, 3, 4, 5, 6],372406272⟩

private theorem checked308 : pos308.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos309 : SearchPosition := ⟨7,11,[(1,10,1)],[0, 2, 3, 4, 5, 6, 7],167503872⟩

private def saved309 : Saved ledger ranks :=
  Saved.insert pos307 checked307 (Saved.insert pos308 checked308 (Saved.empty ledger ranks))

private theorem checked309 : pos309.Tested ledger ranks :=
  saved309.completes pos309 (by kernel_check_true)

private def pos310 : SearchPosition := ⟨5,10,[(1,9,1),(6,0,6),(7,0,7)],[0, 2, 3, 4, 5],605786112⟩

private theorem checked310 : pos310.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos311 : SearchPosition := ⟨6,10,[(1,9,1),(6,0,6)],[0, 2, 3, 4, 5, 7],393142272⟩

private def saved311 : Saved ledger ranks :=
  Saved.insert pos310 checked310 (Saved.empty ledger ranks)

private theorem checked311 : pos311.Tested ledger ranks :=
  saved311.completes pos311 (by kernel_check_true)

private def pos312 : SearchPosition := ⟨7,10,[(1,9,1)],[0, 2, 3, 4, 5, 6, 7],166060032⟩

private def saved312 : Saved ledger ranks :=
  Saved.insert pos311 checked311 (Saved.empty ledger ranks)

private theorem checked312 : pos312.Tested ledger ranks :=
  saved312.completes pos312 (by kernel_check_true)

private def pos313 : SearchPosition := ⟨5,10,[(1,7,1),(6,0,6),(7,0,7)],[0, 2, 3, 4, 5],619364352⟩

private theorem checked313 : pos313.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos314 : SearchPosition := ⟨6,10,[(1,7,1),(6,0,6)],[0, 2, 3, 4, 5, 7],397320192⟩

private def saved314 : Saved ledger ranks :=
  Saved.insert pos313 checked313 (Saved.empty ledger ranks)

private theorem checked314 : pos314.Tested ledger ranks :=
  saved314.completes pos314 (by kernel_check_true)

private def pos315 : SearchPosition := ⟨7,10,[(1,7,1)],[0, 2, 3, 4, 5, 6, 7],162004992⟩

private def saved315 : Saved ledger ranks :=
  Saved.insert pos314 checked314 (Saved.empty ledger ranks)

private theorem checked315 : pos315.Tested ledger ranks :=
  saved315.completes pos315 (by kernel_check_true)

private def pos316 : SearchPosition := ⟨5,10,[(1,5,1),(6,0,6),(2,0,2)],[0, 3, 4, 5, 7],609964032⟩

private theorem checked316 : pos316.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos317 : SearchPosition := ⟨6,10,[(1,5,1),(6,0,6)],[0, 2, 3, 4, 5, 7],383311872⟩

private def saved317 : Saved ledger ranks :=
  Saved.insert pos316 checked316 (Saved.empty ledger ranks)

private theorem checked317 : pos317.Tested ledger ranks :=
  saved317.completes pos317 (by kernel_check_true)

private def pos318 : SearchPosition := ⟨7,10,[(1,5,1)],[0, 2, 3, 4, 5, 6, 7],160899072⟩

private def saved318 : Saved ledger ranks :=
  Saved.insert pos317 checked317 (Saved.empty ledger ranks)

private theorem checked318 : pos318.Tested ledger ranks :=
  saved318.completes pos318 (by kernel_check_true)

private def pos319 : SearchPosition := ⟨5,10,[(1,4,1),(6,0,6),(2,0,2)],[0, 3, 4, 5, 7],609288192⟩

private theorem checked319 : pos319.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos320 : SearchPosition := ⟨6,10,[(1,4,1),(6,0,6)],[0, 2, 3, 4, 5, 7],383311872⟩

private def saved320 : Saved ledger ranks :=
  Saved.insert pos319 checked319 (Saved.empty ledger ranks)

private theorem checked320 : pos320.Tested ledger ranks :=
  saved320.completes pos320 (by kernel_check_true)

private def pos321 : SearchPosition := ⟨7,10,[(1,4,1)],[0, 2, 3, 4, 5, 6, 7],160899072⟩

private def saved321 : Saved ledger ranks :=
  Saved.insert pos320 checked320 (Saved.empty ledger ranks)

private theorem checked321 : pos321.Tested ledger ranks :=
  saved321.completes pos321 (by kernel_check_true)

private def pos322 : SearchPosition := ⟨5,10,[(1,3,1),(6,0,6),(2,0,2)],[0, 3, 4, 5, 7],617766912⟩

private theorem checked322 : pos322.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos323 : SearchPosition := ⟨6,10,[(1,3,1),(6,0,6)],[0, 2, 3, 4, 5, 7],383311872⟩

private def saved323 : Saved ledger ranks :=
  Saved.insert pos322 checked322 (Saved.empty ledger ranks)

private theorem checked323 : pos323.Tested ledger ranks :=
  saved323.completes pos323 (by kernel_check_true)

private def pos324 : SearchPosition := ⟨7,10,[(1,3,1)],[0, 2, 3, 4, 5, 6, 7],160899072⟩

private def saved324 : Saved ledger ranks :=
  Saved.insert pos323 checked323 (Saved.empty ledger ranks)

private theorem checked324 : pos324.Tested ledger ranks :=
  saved324.completes pos324 (by kernel_check_true)

private def pos325 : SearchPosition := ⟨5,10,[(1,2,1),(6,0,6),(2,0,2)],[0, 3, 4, 5, 7],610455552⟩

private theorem checked325 : pos325.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos326 : SearchPosition := ⟨6,10,[(1,2,1),(6,0,6)],[0, 2, 3, 4, 5, 7],383311872⟩

private def saved326 : Saved ledger ranks :=
  Saved.insert pos325 checked325 (Saved.empty ledger ranks)

private theorem checked326 : pos326.Tested ledger ranks :=
  saved326.completes pos326 (by kernel_check_true)

private def pos327 : SearchPosition := ⟨7,10,[(1,2,1)],[0, 2, 3, 4, 5, 6, 7],160899072⟩

private def saved327 : Saved ledger ranks :=
  Saved.insert pos326 checked326 (Saved.empty ledger ranks)

private theorem checked327 : pos327.Tested ledger ranks :=
  saved327.completes pos327 (by kernel_check_true)

private def pos328 : SearchPosition := ⟨5,10,[(1,6,1),(6,0,6),(2,0,2)],[0, 3, 4, 5, 7],614879232⟩

private theorem checked328 : pos328.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos329 : SearchPosition := ⟨6,10,[(1,6,1),(6,0,6)],[0, 2, 3, 4, 5, 7],387612672⟩

private def saved329 : Saved ledger ranks :=
  Saved.insert pos328 checked328 (Saved.empty ledger ranks)

private theorem checked329 : pos329.Tested ledger ranks :=
  saved329.completes pos329 (by kernel_check_true)

private def pos330 : SearchPosition := ⟨7,10,[(1,6,1)],[0, 2, 3, 4, 5, 6, 7],160223232⟩

private def saved330 : Saved ledger ranks :=
  Saved.insert pos329 checked329 (Saved.empty ledger ranks)

private theorem checked330 : pos330.Tested ledger ranks :=
  saved330.completes pos330 (by kernel_check_true)

private def pos331 : SearchPosition := ⟨6,10,[(1,8,1),(6,0,6)],[0, 2, 3, 4, 5, 7],375693312⟩

private theorem checked331 : pos331.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos332 : SearchPosition := ⟨7,10,[(1,8,1)],[0, 2, 3, 4, 5, 6, 7],154324992⟩

private def saved332 : Saved ledger ranks :=
  Saved.insert pos331 checked331 (Saved.empty ledger ranks)

private theorem checked332 : pos332.Tested ledger ranks :=
  saved332.completes pos332 (by kernel_check_true)

private def pos333 : SearchPosition := ⟨7,10,[(1,6,7)],[0, 2, 3, 4, 5, 6, 7],119918592⟩

private theorem checked333 : pos333.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos334 : SearchPosition := ⟨7,10,[(1,9,7)],[0, 2, 3, 4, 5, 6, 7],119697408⟩

private theorem checked334 : pos334.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos335 : SearchPosition := ⟨7,11,[(1,6,10)],[0, 2, 3, 4, 5, 6, 7],118106112⟩

private theorem checked335 : pos335.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos336 : SearchPosition := ⟨7,10,[(1,7,9)],[0, 2, 3, 4, 5, 6, 7],116723712⟩

private theorem checked336 : pos336.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos337 : SearchPosition := ⟨7,11,[(1,9,10)],[0, 2, 3, 4, 5, 6, 7],116600832⟩

private theorem checked337 : pos337.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos338 : SearchPosition := ⟨7,10,[(1,6,9)],[0, 2, 3, 4, 5, 6, 7],115249152⟩

private theorem checked338 : pos338.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos339 : SearchPosition := ⟨7,11,[(1,8,10)],[0, 2, 3, 4, 5, 6, 7],114204672⟩

private theorem checked339 : pos339.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos340 : SearchPosition := ⟨7,10,[(1,5,4)],[0, 2, 3, 4, 5, 6, 7],114081792⟩

private theorem checked340 : pos340.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos341 : SearchPosition := ⟨7,10,[(1,4,5)],[0, 2, 3, 4, 5, 6, 7],114081792⟩

private theorem checked341 : pos341.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos342 : SearchPosition := ⟨7,10,[(1,3,2)],[0, 2, 3, 4, 5, 6, 7],114081792⟩

private theorem checked342 : pos342.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos343 : SearchPosition := ⟨7,10,[(1,2,3)],[0, 2, 3, 4, 5, 6, 7],114081792⟩

private theorem checked343 : pos343.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos344 : SearchPosition := ⟨7,11,[(1,5,10)],[0, 2, 3, 4, 5, 6, 7],113958912⟩

private theorem checked344 : pos344.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos345 : SearchPosition := ⟨7,11,[(1,4,10)],[0, 2, 3, 4, 5, 6, 7],113958912⟩

private theorem checked345 : pos345.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos346 : SearchPosition := ⟨7,11,[(1,3,10)],[0, 2, 3, 4, 5, 6, 7],113958912⟩

private theorem checked346 : pos346.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos347 : SearchPosition := ⟨7,11,[(1,2,10)],[0, 2, 3, 4, 5, 6, 7],113958912⟩

private theorem checked347 : pos347.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos348 : SearchPosition := ⟨7,12,[(1,10,11)],[0, 2, 3, 4, 5, 6, 7],113359872⟩

private theorem checked348 : pos348.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos349 : SearchPosition := ⟨7,10,[(1,9,5)],[0, 2, 3, 4, 5, 6, 7],113344512⟩

private theorem checked349 : pos349.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos350 : SearchPosition := ⟨7,10,[(1,9,4)],[0, 2, 3, 4, 5, 6, 7],113344512⟩

private theorem checked350 : pos350.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos351 : SearchPosition := ⟨7,10,[(1,9,3)],[0, 2, 3, 4, 5, 6, 7],113344512⟩

private theorem checked351 : pos351.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos352 : SearchPosition := ⟨7,10,[(1,9,2)],[0, 2, 3, 4, 5, 6, 7],113344512⟩

private theorem checked352 : pos352.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos353 : SearchPosition := ⟨7,11,[(1,7,10)],[0, 2, 3, 4, 5, 6, 7],113190912⟩

private theorem checked353 : pos353.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos354 : SearchPosition := ⟨7,11,[(1,10,5)],[0, 2, 3, 4, 5, 6, 7],112760832⟩

private theorem checked354 : pos354.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos355 : SearchPosition := ⟨7,11,[(1,10,4)],[0, 2, 3, 4, 5, 6, 7],112760832⟩

private theorem checked355 : pos355.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos356 : SearchPosition := ⟨7,11,[(1,10,3)],[0, 2, 3, 4, 5, 6, 7],112760832⟩

private theorem checked356 : pos356.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos357 : SearchPosition := ⟨7,11,[(1,10,2)],[0, 2, 3, 4, 5, 6, 7],112760832⟩

private theorem checked357 : pos357.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos358 : SearchPosition := ⟨7,10,[(1,6,5)],[0, 2, 3, 4, 5, 6, 7],112730112⟩

private theorem checked358 : pos358.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos359 : SearchPosition := ⟨7,10,[(1,6,4)],[0, 2, 3, 4, 5, 6, 7],112730112⟩

private theorem checked359 : pos359.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos360 : SearchPosition := ⟨7,10,[(1,6,3)],[0, 2, 3, 4, 5, 6, 7],112730112⟩

private theorem checked360 : pos360.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos361 : SearchPosition := ⟨7,10,[(1,6,2)],[0, 2, 3, 4, 5, 6, 7],112730112⟩

private theorem checked361 : pos361.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos362 : SearchPosition := ⟨7,11,[(1,10,8)],[0, 2, 3, 4, 5, 6, 7],112515072⟩

private theorem checked362 : pos362.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos363 : SearchPosition := ⟨7,10,[(1,9,6)],[0, 2, 3, 4, 5, 6, 7],112238592⟩

private theorem checked363 : pos363.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos364 : SearchPosition := ⟨7,10,[(1,7,5)],[0, 2, 3, 4, 5, 6, 7],111009792⟩

private theorem checked364 : pos364.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos365 : SearchPosition := ⟨7,10,[(1,7,4)],[0, 2, 3, 4, 5, 6, 7],111009792⟩

private theorem checked365 : pos365.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos366 : SearchPosition := ⟨7,10,[(1,7,3)],[0, 2, 3, 4, 5, 6, 7],111009792⟩

private theorem checked366 : pos366.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos367 : SearchPosition := ⟨7,10,[(1,7,2)],[0, 2, 3, 4, 5, 6, 7],111009792⟩

private theorem checked367 : pos367.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos368 : SearchPosition := ⟨7,11,[(1,10,9)],[0, 2, 3, 4, 5, 6, 7],110118912⟩

private theorem checked368 : pos368.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos369 : SearchPosition := ⟨7,10,[(1,7,6)],[0, 2, 3, 4, 5, 6, 7],110088192⟩

private theorem checked369 : pos369.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos370 : SearchPosition := ⟨7,10,[(1,5,2)],[0, 2, 3, 4, 5, 6, 7],108920832⟩

private theorem checked370 : pos370.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos371 : SearchPosition := ⟨7,10,[(1,3,4)],[0, 2, 3, 4, 5, 6, 7],108920832⟩

private theorem checked371 : pos371.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos372 : SearchPosition := ⟨7,10,[(1,2,5)],[0, 2, 3, 4, 5, 6, 7],108920832⟩

private theorem checked372 : pos372.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos373 : SearchPosition := ⟨7,11,[(1,10,6)],[0, 2, 3, 4, 5, 6, 7],108613632⟩

private theorem checked373 : pos373.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos374 : SearchPosition := ⟨7,10,[(1,6,8)],[0, 2, 3, 4, 5, 6, 7],106094592⟩

private theorem checked374 : pos374.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos375 : SearchPosition := ⟨7,10,[(1,7,8)],[0, 2, 3, 4, 5, 6, 7],103698432⟩

private theorem checked375 : pos375.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved376 : Saved ledger ranks :=
  Saved.insert pos117 checked117 (Saved.insert pos129 checked129 (Saved.insert pos151 checked151 (Saved.insert pos183 checked183 (Saved.insert pos208 checked208 (Saved.insert pos234 checked234 (Saved.insert pos250 checked250 (Saved.insert pos276 checked276 (Saved.insert pos287 checked287 (Saved.insert pos305 checked305 (Saved.insert pos309 checked309 (Saved.insert pos312 checked312 (Saved.insert pos315 checked315 (Saved.insert pos318 checked318 (Saved.insert pos321 checked321 (Saved.insert pos324 checked324 (Saved.insert pos327 checked327 (Saved.insert pos330 checked330 (Saved.insert pos332 checked332 (Saved.insert pos333 checked333 (Saved.insert pos334 checked334 (Saved.insert pos335 checked335 (Saved.insert pos336 checked336 (Saved.insert pos337 checked337 (Saved.insert pos338 checked338 (Saved.insert pos339 checked339 (Saved.insert pos340 checked340 (Saved.insert pos341 checked341 (Saved.insert pos342 checked342 (Saved.insert pos343 checked343 (Saved.insert pos344 checked344 (Saved.insert pos345 checked345 (Saved.insert pos346 checked346 (Saved.insert pos347 checked347 (Saved.insert pos348 checked348 (Saved.insert pos349 checked349 (Saved.insert pos350 checked350 (Saved.insert pos351 checked351 (Saved.insert pos352 checked352 (Saved.insert pos353 checked353 (Saved.insert pos354 checked354 (Saved.insert pos355 checked355 (Saved.insert pos356 checked356 (Saved.insert pos357 checked357 (Saved.insert pos358 checked358 (Saved.insert pos359 checked359 (Saved.insert pos360 checked360 (Saved.insert pos361 checked361 (Saved.insert pos362 checked362 (Saved.insert pos363 checked363 (Saved.insert pos364 checked364 (Saved.insert pos365 checked365 (Saved.insert pos366 checked366 (Saved.insert pos367 checked367 (Saved.insert pos368 checked368 (Saved.insert pos369 checked369 (Saved.insert pos370 checked370 (Saved.insert pos371 checked371 (Saved.insert pos372 checked372 (Saved.insert pos373 checked373 (Saved.insert pos374 checked374 (Saved.insert pos375 checked375 (Saved.empty ledger ranks))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved376.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row8133
