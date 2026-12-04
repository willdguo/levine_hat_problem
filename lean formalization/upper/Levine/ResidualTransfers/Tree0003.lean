import Levine.ResidualTransfers.Data0003

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 3. -/
namespace Levine.BookPair.ResidualTransfers.Row0003

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(4,1,3),(6,1,4),(5,0,4),(7,0,3),(2,1,2)],[0],1564606464⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(4,1,3),(6,1,4),(5,0,4),(7,0,3)],[0, 2],1374093312⟩

private def saved1 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.empty ledger ranks)

private theorem checked1 : pos1.Tested ledger ranks :=
  saved1.completes pos1 (by kernel_check_true)

private def pos2 : SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(4,1,3),(6,1,4),(5,0,4)],[0, 2, 7],1156841472⟩

private def saved2 : Saved ledger ranks :=
  Saved.insert pos1 checked1 (Saved.empty ledger ranks)

private theorem checked2 : pos2.Tested ledger ranks :=
  saved2.completes pos2 (by kernel_check_true)

private def pos3 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(6,1,4)],[0, 2, 5, 7],931725312⟩

private def saved3 : Saved ledger ranks :=
  Saved.insert pos2 checked2 (Saved.empty ledger ranks)

private theorem checked3 : pos3.Tested ledger ranks :=
  saved3.completes pos3 (by kernel_check_true)

private def pos4 : SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(4,1,3),(6,1,10)],[0, 2, 5, 7],879624192⟩

private theorem checked4 : pos4.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos5 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(6,1,9)],[0, 2, 5, 7],876675072⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(6,1,7)],[0, 2, 5, 7],876675072⟩

private theorem checked6 : pos6.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos7 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,3)],[0, 2, 5, 6, 7],714473472⟩

private def saved7 : Saved ledger ranks :=
  Saved.insert pos3 checked3 (Saved.insert pos4 checked4 (Saved.insert pos5 checked5 (Saved.insert pos6 checked6 (Saved.empty ledger ranks))))

private theorem checked7 : pos7.Tested ledger ranks :=
  saved7.completes pos7 (by kernel_check_true)

private def pos8 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,4)],[0, 2, 5, 6, 7],657457152⟩

private theorem checked8 : pos8.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos9 : SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(4,1,10),(6,1,4),(5,0,4)],[0, 2, 7],1113391104⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(4,1,10)],[0, 2, 5, 6, 7],656474112⟩

private def saved10 : Saved ledger ranks :=
  Saved.insert pos9 checked9 (Saved.empty ledger ranks)

private theorem checked10 : pos10.Tested ledger ranks :=
  saved10.completes pos10 (by kernel_check_true)

private def pos11 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,0)],[0, 2, 5, 6, 7],646643712⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,9)],[0, 2, 5, 6, 7],653524992⟩

private theorem checked12 : pos12.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos13 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,7)],[0, 2, 5, 6, 7],653524992⟩

private theorem checked13 : pos13.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos14 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,8)],[0, 2, 5, 6, 7],650575872⟩

private theorem checked14 : pos14.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos15 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,6)],[0, 2, 5, 6, 7],649592832⟩

private theorem checked15 : pos15.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos16 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,5)],[0, 2, 5, 6, 7],649592832⟩

private theorem checked16 : pos16.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos17 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0, 2, 4, 5, 6, 7],479526912⟩

private def saved17 : Saved ledger ranks :=
  Saved.insert pos7 checked7 (Saved.insert pos8 checked8 (Saved.insert pos10 checked10 (Saved.insert pos11 checked11 (Saved.insert pos12 checked12 (Saved.insert pos13 checked13 (Saved.insert pos14 checked14 (Saved.insert pos15 checked15 (Saved.insert pos16 checked16 (Saved.empty ledger ranks)))))))))

private theorem checked17 : pos17.Tested ledger ranks :=
  saved17.completes pos17 (by kernel_check_true)

private def pos18 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,1),(5,0,4),(7,0,3)],[0, 2, 4, 6],887488512⟩

private theorem checked18 : pos18.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos19 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(5,0,4)],[0, 2, 4, 6, 7],662372352⟩

private def saved19 : Saved ledger ranks :=
  Saved.insert pos18 checked18 (Saved.empty ledger ranks)

private theorem checked19 : pos19.Tested ledger ranks :=
  saved19.completes pos19 (by kernel_check_true)

private def pos20 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,1),(5,0,3)],[0, 2, 4, 6, 7],650575872⟩

private theorem checked20 : pos20.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos21 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0, 2, 4, 5, 6, 7],433324032⟩

private def saved21 : Saved ledger ranks :=
  Saved.insert pos19 checked19 (Saved.insert pos20 checked20 (Saved.empty ledger ranks))

private theorem checked21 : pos21.Tested ledger ranks :=
  saved21.completes pos21 (by kernel_check_true)

private def pos22 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(5,0,4)],[0, 2, 4, 6, 7],653524992⟩

private theorem checked22 : pos22.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos23 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,4)],[0, 2, 4, 5, 6, 7],436273152⟩

private def saved23 : Saved ledger ranks :=
  Saved.insert pos22 checked22 (Saved.empty ledger ranks)

private theorem checked23 : pos23.Tested ledger ranks :=
  saved23.completes pos23 (by kernel_check_true)

private def pos24 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(5,0,4)],[0, 2, 4, 6, 7],653524992⟩

private theorem checked24 : pos24.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos25 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0, 2, 4, 5, 6, 7],436273152⟩

private def saved25 : Saved ledger ranks :=
  Saved.insert pos24 checked24 (Saved.empty ledger ranks)

private theorem checked25 : pos25.Tested ledger ranks :=
  saved25.completes pos25 (by kernel_check_true)

private def pos26 : SearchPosition := ⟨2,11,[(3,0,1),(1,0,10),(5,0,4),(7,0,3),(4,1,3),(6,1,4)],[0, 2],1326710784⟩

private theorem checked26 : pos26.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos27 : SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(5,0,4)],[0, 2, 4, 6, 7],657457152⟩

private def saved27 : Saved ledger ranks :=
  Saved.insert pos26 checked26 (Saved.empty ledger ranks)

private theorem checked27 : pos27.Tested ledger ranks :=
  saved27.completes pos27 (by kernel_check_true)

private def pos28 : SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0, 2, 4, 5, 6, 7],433324032⟩

private def saved28 : Saved ledger ranks :=
  Saved.insert pos27 checked27 (Saved.empty ledger ranks)

private theorem checked28 : pos28.Tested ledger ranks :=
  saved28.completes pos28 (by kernel_check_true)

private def pos29 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(4,1,3),(6,1,4)],[0, 2, 5, 7],876675072⟩

private theorem checked29 : pos29.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos30 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,3)],[0, 2, 5, 6, 7],654508032⟩

private def saved30 : Saved ledger ranks :=
  Saved.insert pos29 checked29 (Saved.empty ledger ranks)

private theorem checked30 : pos30.Tested ledger ranks :=
  saved30.completes pos30 (by kernel_check_true)

private def pos31 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0, 2, 4, 5, 6, 7],430374912⟩

private def saved31 : Saved ledger ranks :=
  Saved.insert pos30 checked30 (Saved.empty ledger ranks)

private theorem checked31 : pos31.Tested ledger ranks :=
  saved31.completes pos31 (by kernel_check_true)

private def pos32 : SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(4,1,3),(6,1,4)],[0, 2, 5, 7],876675072⟩

private theorem checked32 : pos32.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos33 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(4,1,3)],[0, 2, 5, 6, 7],654508032⟩

private def saved33 : Saved ledger ranks :=
  Saved.insert pos32 checked32 (Saved.empty ledger ranks)

private theorem checked33 : pos33.Tested ledger ranks :=
  saved33.completes pos33 (by kernel_check_true)

private def pos34 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0, 2, 4, 5, 6, 7],430374912⟩

private def saved34 : Saved ledger ranks :=
  Saved.insert pos33 checked33 (Saved.empty ledger ranks)

private theorem checked34 : pos34.Tested ledger ranks :=
  saved34.completes pos34 (by kernel_check_true)

private def pos35 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(4,1,3)],[0, 2, 5, 6, 7],652541952⟩

private theorem checked35 : pos35.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos36 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0, 2, 4, 5, 6, 7],427425792⟩

private def saved36 : Saved ledger ranks :=
  Saved.insert pos35 checked35 (Saved.empty ledger ranks)

private theorem checked36 : pos36.Tested ledger ranks :=
  saved36.completes pos36 (by kernel_check_true)

private def pos37 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(4,1,3)],[0, 2, 5, 6, 7],652541952⟩

private theorem checked37 : pos37.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos38 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0, 2, 4, 5, 6, 7],427425792⟩

private def saved38 : Saved ledger ranks :=
  Saved.insert pos37 checked37 (Saved.empty ledger ranks)

private theorem checked38 : pos38.Tested ledger ranks :=
  saved38.completes pos38 (by kernel_check_true)

private def pos39 : SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(4,1,3)],[0, 2, 5, 6, 7],649592832⟩

private theorem checked39 : pos39.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos40 : SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0, 2, 4, 5, 6, 7],424476672⟩

private def saved40 : Saved ledger ranks :=
  Saved.insert pos39 checked39 (Saved.empty ledger ranks)

private theorem checked40 : pos40.Tested ledger ranks :=
  saved40.completes pos40 (by kernel_check_true)

private def pos41 : SearchPosition := ⟨7,10,[(3,0,1)],[0, 1, 2, 4, 5, 6, 7],268173312⟩

private def saved41 : Saved ledger ranks :=
  Saved.insert pos17 checked17 (Saved.insert pos21 checked21 (Saved.insert pos23 checked23 (Saved.insert pos25 checked25 (Saved.insert pos28 checked28 (Saved.insert pos31 checked31 (Saved.insert pos34 checked34 (Saved.insert pos36 checked36 (Saved.insert pos38 checked38 (Saved.insert pos40 checked40 (Saved.empty ledger ranks))))))))))

private theorem checked41 : pos41.Tested ledger ranks :=
  saved41.completes pos41 (by kernel_check_true)

private def pos42 : SearchPosition := ⟨5,10,[(3,0,2),(1,0,1),(5,0,3)],[0, 2, 4, 6, 7],668073984⟩

private theorem checked42 : pos42.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos43 : SearchPosition := ⟨6,10,[(3,0,2),(1,0,1)],[0, 2, 4, 5, 6, 7],432340992⟩

private def saved43 : Saved ledger ranks :=
  Saved.insert pos42 checked42 (Saved.empty ledger ranks)

private theorem checked43 : pos43.Tested ledger ranks :=
  saved43.completes pos43 (by kernel_check_true)

private def pos44 : SearchPosition := ⟨6,10,[(3,0,2),(1,0,3)],[0, 2, 4, 5, 6, 7],395968512⟩

private theorem checked44 : pos44.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos45 : SearchPosition := ⟨7,10,[(3,0,2)],[0, 1, 2, 4, 5, 6, 7],227868672⟩

private def saved45 : Saved ledger ranks :=
  Saved.insert pos43 checked43 (Saved.insert pos44 checked44 (Saved.empty ledger ranks))

private theorem checked45 : pos45.Tested ledger ranks :=
  saved45.completes pos45 (by kernel_check_true)

private def pos46 : SearchPosition := ⟨6,10,[(3,0,4),(1,0,2)],[0, 2, 4, 5, 6, 7],411697152⟩

private theorem checked46 : pos46.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos47 : SearchPosition := ⟨6,10,[(3,0,4),(1,0,1)],[0, 2, 4, 5, 6, 7],404815872⟩

private theorem checked47 : pos47.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos48 : SearchPosition := ⟨7,10,[(3,0,4)],[0, 1, 2, 4, 5, 6, 7],216072192⟩

private def saved48 : Saved ledger ranks :=
  Saved.insert pos46 checked46 (Saved.insert pos47 checked47 (Saved.empty ledger ranks))

private theorem checked48 : pos48.Tested ledger ranks :=
  saved48.completes pos48 (by kernel_check_true)

private def pos49 : SearchPosition := ⟨6,10,[(3,0,3),(1,0,4)],[0, 2, 4, 5, 6, 7],415629312⟩

private theorem checked49 : pos49.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos50 : SearchPosition := ⟨7,10,[(3,0,3)],[0, 1, 2, 4, 5, 6, 7],216072192⟩

private def saved50 : Saved ledger ranks :=
  Saved.insert pos49 checked49 (Saved.empty ledger ranks)

private theorem checked50 : pos50.Tested ledger ranks :=
  saved50.completes pos50 (by kernel_check_true)

private def pos51 : SearchPosition := ⟨6,11,[(3,0,10),(1,0,2)],[0, 2, 4, 5, 6, 7],400392192⟩

private theorem checked51 : pos51.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos52 : SearchPosition := ⟨6,11,[(3,0,10),(1,0,1)],[0, 2, 4, 5, 6, 7],399900672⟩

private theorem checked52 : pos52.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos53 : SearchPosition := ⟨7,11,[(3,0,10)],[0, 1, 2, 4, 5, 6, 7],211156992⟩

private def saved53 : Saved ledger ranks :=
  Saved.insert pos51 checked51 (Saved.insert pos52 checked52 (Saved.empty ledger ranks))

private theorem checked53 : pos53.Tested ledger ranks :=
  saved53.completes pos53 (by kernel_check_true)

private def pos54 : SearchPosition := ⟨7,10,[(3,0,9)],[0, 1, 2, 4, 5, 6, 7],209190912⟩

private theorem checked54 : pos54.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos55 : SearchPosition := ⟨7,10,[(3,0,7)],[0, 1, 2, 4, 5, 6, 7],209190912⟩

private theorem checked55 : pos55.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos56 : SearchPosition := ⟨7,10,[(3,0,8)],[0, 1, 2, 4, 5, 6, 7],205258752⟩

private theorem checked56 : pos56.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos57 : SearchPosition := ⟨7,10,[(3,0,6)],[0, 1, 2, 4, 5, 6, 7],204275712⟩

private theorem checked57 : pos57.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos58 : SearchPosition := ⟨7,10,[(3,0,5)],[0, 1, 2, 4, 5, 6, 7],204275712⟩

private theorem checked58 : pos58.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos59 : SearchPosition := ⟨7,11,[(3,10,1)],[0, 1, 2, 4, 5, 6, 7],156106752⟩

private theorem checked59 : pos59.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved60 : Saved ledger ranks :=
  Saved.insert pos41 checked41 (Saved.insert pos45 checked45 (Saved.insert pos48 checked48 (Saved.insert pos50 checked50 (Saved.insert pos53 checked53 (Saved.insert pos54 checked54 (Saved.insert pos55 checked55 (Saved.insert pos56 checked56 (Saved.insert pos57 checked57 (Saved.insert pos58 checked58 (Saved.insert pos59 checked59 (Saved.empty ledger ranks)))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved60.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row0003
