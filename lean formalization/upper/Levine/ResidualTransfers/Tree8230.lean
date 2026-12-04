import Levine.ResidualTransfers.Data8230

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 8230. -/
namespace Levine.BookPair.ResidualTransfers.Row8230

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨4,9,[(2,1,3),(4,1,5),(1,0,4),(6,1,7)],[0, 3, 5, 7],919928832⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨5,9,[(2,1,3),(4,1,5),(1,0,4)],[0, 3, 5, 6, 7],718405632⟩

private def saved1 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.empty ledger ranks)

private theorem checked1 : pos1.Tested ledger ranks :=
  saved1.completes pos1 (by kernel_check_true)

private def pos2 : SearchPosition := ⟨5,9,[(2,1,3),(4,1,5),(1,0,1)],[0, 3, 5, 6, 7],676405248⟩

private theorem checked2 : pos2.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos3 : SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(1,0,9)],[0, 3, 5, 6, 7],667717632⟩

private theorem checked3 : pos3.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos4 : SearchPosition := ⟨5,9,[(2,1,3),(4,1,5),(1,0,8)],[0, 3, 5, 6, 7],654630912⟩

private theorem checked4 : pos4.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos5 : SearchPosition := ⟨5,9,[(2,1,3),(4,1,5),(1,0,6)],[0, 3, 5, 6, 7],666796032⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨5,9,[(2,1,3),(4,1,5),(1,0,7)],[0, 3, 5, 6, 7],660406272⟩

private theorem checked6 : pos6.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos7 : SearchPosition := ⟨5,9,[(2,1,3),(4,1,5),(1,0,5)],[0, 3, 5, 6, 7],662740992⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨5,9,[(2,1,3),(4,1,5),(1,0,3)],[0, 3, 5, 6, 7],665321472⟩

private theorem checked8 : pos8.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos9 : SearchPosition := ⟨6,9,[(2,1,3),(4,1,5)],[0, 1, 3, 5, 6, 7],487391232⟩

private def saved9 : Saved ledger ranks :=
  Saved.insert pos1 checked1 (Saved.insert pos2 checked2 (Saved.insert pos3 checked3 (Saved.insert pos4 checked4 (Saved.insert pos5 checked5 (Saved.insert pos6 checked6 (Saved.insert pos7 checked7 (Saved.insert pos8 checked8 (Saved.empty ledger ranks))))))))

private theorem checked9 : pos9.Tested ledger ranks :=
  saved9.completes pos9 (by kernel_check_true)

private def pos10 : SearchPosition := ⟨6,9,[(2,1,3),(4,1,3)],[0, 1, 3, 5, 6, 7],434921472⟩

private theorem checked10 : pos10.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos11 : SearchPosition := ⟨5,9,[(2,1,3),(4,1,8),(1,0,4)],[0, 3, 5, 6, 7],665038848⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨6,9,[(2,1,3),(4,1,8)],[0, 1, 3, 5, 6, 7],436727808⟩

private def saved12 : Saved ledger ranks :=
  Saved.insert pos11 checked11 (Saved.empty ledger ranks)

private theorem checked12 : pos12.Tested ledger ranks :=
  saved12.completes pos12 (by kernel_check_true)

private def pos13 : SearchPosition := ⟨5,9,[(2,1,3),(4,1,0),(1,0,4)],[0, 3, 5, 6, 7],666144768⟩

private theorem checked13 : pos13.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos14 : SearchPosition := ⟨6,9,[(2,1,3),(4,1,0)],[0, 1, 3, 5, 6, 7],433594368⟩

private def saved14 : Saved ledger ranks :=
  Saved.insert pos13 checked13 (Saved.empty ledger ranks)

private theorem checked14 : pos14.Tested ledger ranks :=
  saved14.completes pos14 (by kernel_check_true)

private def pos15 : SearchPosition := ⟨5,10,[(2,1,3),(4,1,9),(1,0,4)],[0, 3, 5, 6, 7],668639232⟩

private theorem checked15 : pos15.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos16 : SearchPosition := ⟨6,10,[(2,1,3),(4,1,9)],[0, 1, 3, 5, 6, 7],438976512⟩

private def saved16 : Saved ledger ranks :=
  Saved.insert pos15 checked15 (Saved.empty ledger ranks)

private theorem checked16 : pos16.Tested ledger ranks :=
  saved16.completes pos16 (by kernel_check_true)

private def pos17 : SearchPosition := ⟨5,9,[(2,1,3),(4,1,4),(1,0,4)],[0, 3, 5, 6, 7],660676608⟩

private theorem checked17 : pos17.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos18 : SearchPosition := ⟨6,9,[(2,1,3),(4,1,4)],[0, 1, 3, 5, 6, 7],433655808⟩

private def saved18 : Saved ledger ranks :=
  Saved.insert pos17 checked17 (Saved.empty ledger ranks)

private theorem checked18 : pos18.Tested ledger ranks :=
  saved18.completes pos18 (by kernel_check_true)

private def pos19 : SearchPosition := ⟨6,9,[(2,1,3),(4,1,7)],[0, 1, 3, 5, 6, 7],419192832⟩

private theorem checked19 : pos19.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos20 : SearchPosition := ⟨5,9,[(2,1,3),(4,1,6),(1,0,4)],[0, 3, 5, 6, 7],662089728⟩

private theorem checked20 : pos20.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos21 : SearchPosition := ⟨6,9,[(2,1,3),(4,1,6)],[0, 1, 3, 5, 6, 7],431505408⟩

private def saved21 : Saved ledger ranks :=
  Saved.insert pos20 checked20 (Saved.empty ledger ranks)

private theorem checked21 : pos21.Tested ledger ranks :=
  saved21.completes pos21 (by kernel_check_true)

private def pos22 : SearchPosition := ⟨5,9,[(2,1,3),(4,1,2),(6,1,7)],[0, 1, 3, 5, 7],637108224⟩

private theorem checked22 : pos22.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos23 : SearchPosition := ⟨6,9,[(2,1,3),(4,1,2)],[0, 1, 3, 5, 6, 7],425852928⟩

private def saved23 : Saved ledger ranks :=
  Saved.insert pos22 checked22 (Saved.empty ledger ranks)

private theorem checked23 : pos23.Tested ledger ranks :=
  saved23.completes pos23 (by kernel_check_true)

private def pos24 : SearchPosition := ⟨7,9,[(2,1,3)],[0, 1, 3, 4, 5, 6, 7],251461632⟩

private def saved24 : Saved ledger ranks :=
  Saved.insert pos9 checked9 (Saved.insert pos10 checked10 (Saved.insert pos12 checked12 (Saved.insert pos14 checked14 (Saved.insert pos16 checked16 (Saved.insert pos18 checked18 (Saved.insert pos19 checked19 (Saved.insert pos21 checked21 (Saved.insert pos23 checked23 (Saved.empty ledger ranks)))))))))

private theorem checked24 : pos24.Tested ledger ranks :=
  saved24.completes pos24 (by kernel_check_true)

private def pos25 : SearchPosition := ⟨5,9,[(2,1,2),(1,0,4),(4,1,5)],[0, 3, 5, 6, 7],686333952⟩

private theorem checked25 : pos25.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos26 : SearchPosition := ⟨5,9,[(2,1,2),(1,0,4),(4,1,8)],[0, 3, 5, 6, 7],651952128⟩

private theorem checked26 : pos26.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos27 : SearchPosition := ⟨5,10,[(2,1,2),(1,0,4),(4,1,9)],[0, 3, 5, 6, 7],647135232⟩

private theorem checked27 : pos27.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos28 : SearchPosition := ⟨6,9,[(2,1,2),(1,0,4)],[0, 3, 4, 5, 6, 7],463921152⟩

private def saved28 : Saved ledger ranks :=
  Saved.insert pos25 checked25 (Saved.insert pos26 checked26 (Saved.insert pos27 checked27 (Saved.empty ledger ranks)))

private theorem checked28 : pos28.Tested ledger ranks :=
  saved28.completes pos28 (by kernel_check_true)

private def pos29 : SearchPosition := ⟨5,9,[(2,1,2),(1,0,1),(4,1,5)],[0, 3, 5, 6, 7],668418048⟩

private theorem checked29 : pos29.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos30 : SearchPosition := ⟨6,9,[(2,1,2),(1,0,1)],[0, 3, 4, 5, 6, 7],459890688⟩

private def saved30 : Saved ledger ranks :=
  Saved.insert pos29 checked29 (Saved.empty ledger ranks)

private theorem checked30 : pos30.Tested ledger ranks :=
  saved30.completes pos30 (by kernel_check_true)

private def pos31 : SearchPosition := ⟨5,10,[(2,1,2),(1,0,9),(5,0,8)],[0, 3, 4, 6, 7],645722112⟩

private theorem checked31 : pos31.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos32 : SearchPosition := ⟨6,10,[(2,1,2),(1,0,9)],[0, 3, 4, 5, 6, 7],432095232⟩

private def saved32 : Saved ledger ranks :=
  Saved.insert pos31 checked31 (Saved.empty ledger ranks)

private theorem checked32 : pos32.Tested ledger ranks :=
  saved32.completes pos32 (by kernel_check_true)

private def pos33 : SearchPosition := ⟨6,9,[(2,1,2),(1,0,8)],[0, 3, 4, 5, 6, 7],432095232⟩

private theorem checked33 : pos33.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos34 : SearchPosition := ⟨6,9,[(2,1,2),(1,0,6)],[0, 3, 4, 5, 6, 7],432095232⟩

private theorem checked34 : pos34.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos35 : SearchPosition := ⟨6,9,[(2,1,2),(1,0,7)],[0, 3, 4, 5, 6, 7],424931328⟩

private theorem checked35 : pos35.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos36 : SearchPosition := ⟨6,9,[(2,1,2),(1,0,5)],[0, 3, 4, 5, 6, 7],424931328⟩

private theorem checked36 : pos36.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos37 : SearchPosition := ⟨6,9,[(2,1,2),(1,0,2)],[0, 3, 4, 5, 6, 7],411205632⟩

private theorem checked37 : pos37.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos38 : SearchPosition := ⟨5,9,[(2,1,2),(1,0,3),(5,0,8)],[0, 3, 4, 6, 7],648081408⟩

private theorem checked38 : pos38.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos39 : SearchPosition := ⟨6,9,[(2,1,2),(1,0,3)],[0, 3, 4, 5, 6, 7],431628288⟩

private def saved39 : Saved ledger ranks :=
  Saved.insert pos38 checked38 (Saved.empty ledger ranks)

private theorem checked39 : pos39.Tested ledger ranks :=
  saved39.completes pos39 (by kernel_check_true)

private def pos40 : SearchPosition := ⟨7,9,[(2,1,2)],[0, 1, 3, 4, 5, 6, 7],236961792⟩

private def saved40 : Saved ledger ranks :=
  Saved.insert pos28 checked28 (Saved.insert pos30 checked30 (Saved.insert pos32 checked32 (Saved.insert pos33 checked33 (Saved.insert pos34 checked34 (Saved.insert pos35 checked35 (Saved.insert pos36 checked36 (Saved.insert pos37 checked37 (Saved.insert pos39 checked39 (Saved.empty ledger ranks)))))))))

private theorem checked40 : pos40.Tested ledger ranks :=
  saved40.completes pos40 (by kernel_check_true)

private def pos41 : SearchPosition := ⟨5,10,[(2,1,9),(1,0,4),(4,1,5)],[0, 3, 5, 6, 7],673738752⟩

private theorem checked41 : pos41.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos42 : SearchPosition := ⟨6,10,[(2,1,9),(1,0,4)],[0, 3, 4, 5, 6, 7],448806912⟩

private def saved42 : Saved ledger ranks :=
  Saved.insert pos41 checked41 (Saved.empty ledger ranks)

private theorem checked42 : pos42.Tested ledger ranks :=
  saved42.completes pos42 (by kernel_check_true)

private def pos43 : SearchPosition := ⟨6,10,[(2,1,9),(1,0,1)],[0, 3, 4, 5, 6, 7],421890048⟩

private theorem checked43 : pos43.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos44 : SearchPosition := ⟨6,10,[(2,1,9),(1,0,9)],[0, 3, 4, 5, 6, 7],408035328⟩

private theorem checked44 : pos44.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos45 : SearchPosition := ⟨6,11,[(2,1,9),(1,0,10)],[0, 3, 4, 5, 6, 7],405040128⟩

private theorem checked45 : pos45.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos46 : SearchPosition := ⟨7,10,[(2,1,9)],[0, 1, 3, 4, 5, 6, 7],218284032⟩

private def saved46 : Saved ledger ranks :=
  Saved.insert pos42 checked42 (Saved.insert pos43 checked43 (Saved.insert pos44 checked44 (Saved.insert pos45 checked45 (Saved.empty ledger ranks))))

private theorem checked46 : pos46.Tested ledger ranks :=
  saved46.completes pos46 (by kernel_check_true)

private def pos47 : SearchPosition := ⟨5,9,[(2,1,4),(1,0,4),(4,1,5)],[0, 3, 5, 6, 7],667656192⟩

private theorem checked47 : pos47.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos48 : SearchPosition := ⟨6,9,[(2,1,4),(1,0,4)],[0, 3, 4, 5, 6, 7],446840832⟩

private def saved48 : Saved ledger ranks :=
  Saved.insert pos47 checked47 (Saved.empty ledger ranks)

private theorem checked48 : pos48.Tested ledger ranks :=
  saved48.completes pos48 (by kernel_check_true)

private def pos49 : SearchPosition := ⟨6,9,[(2,1,4),(1,0,1)],[0, 3, 4, 5, 6, 7],414695424⟩

private theorem checked49 : pos49.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos50 : SearchPosition := ⟨7,9,[(2,1,4)],[0, 1, 3, 4, 5, 6, 7],218062848⟩

private def saved50 : Saved ledger ranks :=
  Saved.insert pos48 checked48 (Saved.insert pos49 checked49 (Saved.empty ledger ranks))

private theorem checked50 : pos50.Tested ledger ranks :=
  saved50.completes pos50 (by kernel_check_true)

private def pos51 : SearchPosition := ⟨5,9,[(2,1,7),(1,0,4),(4,1,5)],[0, 3, 5, 6, 7],660529152⟩

private theorem checked51 : pos51.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos52 : SearchPosition := ⟨6,9,[(2,1,7),(1,0,4)],[0, 3, 4, 5, 6, 7],447332352⟩

private def saved52 : Saved ledger ranks :=
  Saved.insert pos51 checked51 (Saved.empty ledger ranks)

private theorem checked52 : pos52.Tested ledger ranks :=
  saved52.completes pos52 (by kernel_check_true)

private def pos53 : SearchPosition := ⟨6,9,[(2,1,7),(1,0,1)],[0, 3, 4, 5, 6, 7],419610624⟩

private theorem checked53 : pos53.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos54 : SearchPosition := ⟨7,9,[(2,1,7)],[0, 1, 3, 4, 5, 6, 7],214843392⟩

private def saved54 : Saved ledger ranks :=
  Saved.insert pos52 checked52 (Saved.insert pos53 checked53 (Saved.empty ledger ranks))

private theorem checked54 : pos54.Tested ledger ranks :=
  saved54.completes pos54 (by kernel_check_true)

private def pos55 : SearchPosition := ⟨5,9,[(2,1,5),(1,0,4),(4,1,5)],[0, 3, 5, 6, 7],665567232⟩

private theorem checked55 : pos55.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos56 : SearchPosition := ⟨6,9,[(2,1,5),(1,0,4)],[0, 3, 4, 5, 6, 7],447332352⟩

private def saved56 : Saved ledger ranks :=
  Saved.insert pos55 checked55 (Saved.empty ledger ranks)

private theorem checked56 : pos56.Tested ledger ranks :=
  saved56.completes pos56 (by kernel_check_true)

private def pos57 : SearchPosition := ⟨6,9,[(2,1,5),(1,0,1)],[0, 3, 4, 5, 6, 7],419610624⟩

private theorem checked57 : pos57.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos58 : SearchPosition := ⟨7,9,[(2,1,5)],[0, 1, 3, 4, 5, 6, 7],214843392⟩

private def saved58 : Saved ledger ranks :=
  Saved.insert pos56 checked56 (Saved.insert pos57 checked57 (Saved.empty ledger ranks))

private theorem checked58 : pos58.Tested ledger ranks :=
  saved58.completes pos58 (by kernel_check_true)

private def pos59 : SearchPosition := ⟨5,9,[(2,1,8),(1,0,4),(4,1,5)],[0, 3, 5, 6, 7],665321472⟩

private theorem checked59 : pos59.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos60 : SearchPosition := ⟨6,9,[(2,1,8),(1,0,4)],[0, 3, 4, 5, 6, 7],442908672⟩

private def saved60 : Saved ledger ranks :=
  Saved.insert pos59 checked59 (Saved.empty ledger ranks)

private theorem checked60 : pos60.Tested ledger ranks :=
  saved60.completes pos60 (by kernel_check_true)

private def pos61 : SearchPosition := ⟨6,9,[(2,1,8),(1,0,1)],[0, 3, 4, 5, 6, 7],410800128⟩

private theorem checked61 : pos61.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos62 : SearchPosition := ⟨7,9,[(2,1,8)],[0, 1, 3, 4, 5, 6, 7],211034112⟩

private def saved62 : Saved ledger ranks :=
  Saved.insert pos60 checked60 (Saved.insert pos61 checked61 (Saved.empty ledger ranks))

private theorem checked62 : pos62.Tested ledger ranks :=
  saved62.completes pos62 (by kernel_check_true)

private def pos63 : SearchPosition := ⟨5,9,[(2,1,6),(1,0,4),(4,1,5)],[0, 3, 5, 6, 7],670973952⟩

private theorem checked63 : pos63.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos64 : SearchPosition := ⟨6,9,[(2,1,6),(1,0,4)],[0, 3, 4, 5, 6, 7],442908672⟩

private def saved64 : Saved ledger ranks :=
  Saved.insert pos63 checked63 (Saved.empty ledger ranks)

private theorem checked64 : pos64.Tested ledger ranks :=
  saved64.completes pos64 (by kernel_check_true)

private def pos65 : SearchPosition := ⟨6,9,[(2,1,6),(1,0,1)],[0, 3, 4, 5, 6, 7],410800128⟩

private theorem checked65 : pos65.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos66 : SearchPosition := ⟨7,9,[(2,1,6)],[0, 1, 3, 4, 5, 6, 7],211034112⟩

private def saved66 : Saved ledger ranks :=
  Saved.insert pos64 checked64 (Saved.insert pos65 checked65 (Saved.empty ledger ranks))

private theorem checked66 : pos66.Tested ledger ranks :=
  saved66.completes pos66 (by kernel_check_true)

private def pos67 : SearchPosition := ⟨5,9,[(2,1,0),(1,0,4),(5,0,8)],[0, 3, 4, 6, 7],651706368⟩

private theorem checked67 : pos67.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos68 : SearchPosition := ⟨6,9,[(2,1,0),(1,0,4)],[0, 3, 4, 5, 6, 7],426491904⟩

private def saved68 : Saved ledger ranks :=
  Saved.insert pos67 checked67 (Saved.empty ledger ranks)

private theorem checked68 : pos68.Tested ledger ranks :=
  saved68.completes pos68 (by kernel_check_true)

private def pos69 : SearchPosition := ⟨7,9,[(2,1,0)],[0, 1, 3, 4, 5, 6, 7],191545344⟩

private def saved69 : Saved ledger ranks :=
  Saved.insert pos68 checked68 (Saved.empty ledger ranks)

private theorem checked69 : pos69.Tested ledger ranks :=
  saved69.completes pos69 (by kernel_check_true)

private def pos70 : SearchPosition := ⟨7,9,[(2,0,2)],[0, 1, 3, 4, 5, 6, 7],144187392⟩

private theorem checked70 : pos70.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos71 : SearchPosition := ⟨7,9,[(2,0,3)],[0, 1, 3, 4, 5, 6, 7],142958592⟩

private theorem checked71 : pos71.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos72 : SearchPosition := ⟨7,9,[(2,4,3)],[0, 1, 3, 4, 5, 6, 7],141361152⟩

private theorem checked72 : pos72.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos73 : SearchPosition := ⟨7,10,[(2,9,2)],[0, 1, 3, 4, 5, 6, 7],138743808⟩

private theorem checked73 : pos73.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos74 : SearchPosition := ⟨7,10,[(2,9,3)],[0, 1, 3, 4, 5, 6, 7],138473472⟩

private theorem checked74 : pos74.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos75 : SearchPosition := ⟨7,9,[(2,4,2)],[0, 1, 3, 4, 5, 6, 7],137674752⟩

private theorem checked75 : pos75.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos76 : SearchPosition := ⟨7,9,[(2,7,3)],[0, 1, 3, 4, 5, 6, 7],134479872⟩

private theorem checked76 : pos76.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos77 : SearchPosition := ⟨7,9,[(2,5,3)],[0, 1, 3, 4, 5, 6, 7],134479872⟩

private theorem checked77 : pos77.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos78 : SearchPosition := ⟨7,9,[(2,8,3)],[0, 1, 3, 4, 5, 6, 7],132145152⟩

private theorem checked78 : pos78.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos79 : SearchPosition := ⟨7,9,[(2,6,3)],[0, 1, 3, 4, 5, 6, 7],132145152⟩

private theorem checked79 : pos79.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved80 : Saved ledger ranks :=
  Saved.insert pos24 checked24 (Saved.insert pos40 checked40 (Saved.insert pos46 checked46 (Saved.insert pos50 checked50 (Saved.insert pos54 checked54 (Saved.insert pos58 checked58 (Saved.insert pos62 checked62 (Saved.insert pos66 checked66 (Saved.insert pos69 checked69 (Saved.insert pos70 checked70 (Saved.insert pos71 checked71 (Saved.insert pos72 checked72 (Saved.insert pos73 checked73 (Saved.insert pos74 checked74 (Saved.insert pos75 checked75 (Saved.insert pos76 checked76 (Saved.insert pos77 checked77 (Saved.insert pos78 checked78 (Saved.insert pos79 checked79 (Saved.empty ledger ranks)))))))))))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved80.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row8230
