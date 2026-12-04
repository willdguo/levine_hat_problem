import Levine.ResidualTransfers.Data8228

/-! A subtree is reused only after all fields of its search position agree.
Every saved position is a prefix of the actual endpoint tree of diagram 8228. -/
namespace Levine.BookPair.ResidualTransfers.Row8228

open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def pos0 : SearchPosition := ⟨4,9,[(1,0,4),(4,1,5),(5,0,8),(6,1,7)],[0, 2, 3, 7],920788992⟩

private theorem checked0 : pos0.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos1 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,8)],[0, 2, 3, 6, 7],691740672⟩

private def saved1 : Saved ledger ranks :=
  Saved.insert pos0 checked0 (Saved.empty ledger ranks)

private theorem checked1 : pos1.Tested ledger ranks :=
  saved1.completes pos1 (by kernel_check_true)

private def pos2 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,6)],[0, 2, 3, 6, 7],656523264⟩

private theorem checked2 : pos2.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos3 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,1)],[0, 2, 3, 6, 7],653242368⟩

private theorem checked3 : pos3.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos4 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,4)],[0, 2, 3, 6, 7],627597312⟩

private theorem checked4 : pos4.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos5 : SearchPosition := ⟨5,10,[(1,0,4),(4,1,5),(5,0,9)],[0, 2, 3, 6, 7],655177728⟩

private theorem checked5 : pos5.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos6 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,7)],[0, 2, 3, 6, 7],649248768⟩

private theorem checked6 : pos6.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos7 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,3)],[0, 2, 3, 6, 7],651214848⟩

private theorem checked7 : pos7.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos8 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,5)],[0, 2, 3, 6, 7],643411968⟩

private theorem checked8 : pos8.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos9 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,2)],[0, 2, 3, 6, 7],640794624⟩

private theorem checked9 : pos9.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos10 : SearchPosition := ⟨6,9,[(1,0,4),(4,1,5)],[0, 2, 3, 5, 6, 7],488742912⟩

private def saved10 : Saved ledger ranks :=
  Saved.insert pos1 checked1 (Saved.insert pos2 checked2 (Saved.insert pos3 checked3 (Saved.insert pos4 checked4 (Saved.insert pos5 checked5 (Saved.insert pos6 checked6 (Saved.insert pos7 checked7 (Saved.insert pos8 checked8 (Saved.insert pos9 checked9 (Saved.empty ledger ranks)))))))))

private theorem checked10 : pos10.Tested ledger ranks :=
  saved10.completes pos10 (by kernel_check_true)

private def pos11 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,7),(5,0,8)],[0, 2, 3, 6, 7],656523264⟩

private theorem checked11 : pos11.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos12 : SearchPosition := ⟨6,9,[(1,0,4),(4,1,7)],[0, 2, 3, 5, 6, 7],440254464⟩

private def saved12 : Saved ledger ranks :=
  Saved.insert pos11 checked11 (Saved.empty ledger ranks)

private theorem checked12 : pos12.Tested ledger ranks :=
  saved12.completes pos12 (by kernel_check_true)

private def pos13 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,0),(5,0,8)],[0, 2, 3, 6, 7],653242368⟩

private theorem checked13 : pos13.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos14 : SearchPosition := ⟨6,9,[(1,0,4),(4,1,0)],[0, 2, 3, 5, 6, 7],436076544⟩

private def saved14 : Saved ledger ranks :=
  Saved.insert pos13 checked13 (Saved.empty ledger ranks)

private theorem checked14 : pos14.Tested ledger ranks :=
  saved14.completes pos14 (by kernel_check_true)

private def pos15 : SearchPosition := ⟨5,10,[(1,0,4),(4,1,9),(5,0,8)],[0, 2, 3, 6, 7],655177728⟩

private theorem checked15 : pos15.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos16 : SearchPosition := ⟨6,10,[(1,0,4),(4,1,9)],[0, 2, 3, 5, 6, 7],440690688⟩

private def saved16 : Saved ledger ranks :=
  Saved.insert pos15 checked15 (Saved.empty ledger ranks)

private theorem checked16 : pos16.Tested ledger ranks :=
  saved16.completes pos16 (by kernel_check_true)

private def pos17 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,3),(5,0,8)],[0, 2, 3, 6, 7],654802944⟩

private theorem checked17 : pos17.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos18 : SearchPosition := ⟨6,9,[(1,0,4),(4,1,3)],[0, 2, 3, 5, 6, 7],436813824⟩

private def saved18 : Saved ledger ranks :=
  Saved.insert pos17 checked17 (Saved.empty ledger ranks)

private theorem checked18 : pos18.Tested ledger ranks :=
  saved18.completes pos18 (by kernel_check_true)

private def pos19 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,6),(5,0,8)],[0, 2, 3, 6, 7],649248768⟩

private theorem checked19 : pos19.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos20 : SearchPosition := ⟨6,9,[(1,0,4),(4,1,6)],[0, 2, 3, 5, 6, 7],435437568⟩

private def saved20 : Saved ledger ranks :=
  Saved.insert pos19 checked19 (Saved.empty ledger ranks)

private theorem checked20 : pos20.Tested ledger ranks :=
  saved20.completes pos20 (by kernel_check_true)

private def pos21 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,2),(5,0,8)],[0, 2, 3, 6, 7],649187328⟩

private theorem checked21 : pos21.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos22 : SearchPosition := ⟨6,9,[(1,0,4),(4,1,2)],[0, 2, 3, 5, 6, 7],434577408⟩

private def saved22 : Saved ledger ranks :=
  Saved.insert pos21 checked21 (Saved.empty ledger ranks)

private theorem checked22 : pos22.Tested ledger ranks :=
  saved22.completes pos22 (by kernel_check_true)

private def pos23 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,4),(5,0,8)],[0, 2, 3, 6, 7],647184384⟩

private theorem checked23 : pos23.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos24 : SearchPosition := ⟨6,9,[(1,0,4),(4,1,4)],[0, 2, 3, 5, 6, 7],434601984⟩

private def saved24 : Saved ledger ranks :=
  Saved.insert pos23 checked23 (Saved.empty ledger ranks)

private theorem checked24 : pos24.Tested ledger ranks :=
  saved24.completes pos24 (by kernel_check_true)

private def pos25 : SearchPosition := ⟨5,9,[(1,0,4),(4,1,8),(5,0,8)],[0, 2, 3, 6, 7],643411968⟩

private theorem checked25 : pos25.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos26 : SearchPosition := ⟨6,9,[(1,0,4),(4,1,8)],[0, 2, 3, 5, 6, 7],431013888⟩

private def saved26 : Saved ledger ranks :=
  Saved.insert pos25 checked25 (Saved.empty ledger ranks)

private theorem checked26 : pos26.Tested ledger ranks :=
  saved26.completes pos26 (by kernel_check_true)

private def pos27 : SearchPosition := ⟨7,9,[(1,0,4)],[0, 2, 3, 4, 5, 6, 7],251707392⟩

private def saved27 : Saved ledger ranks :=
  Saved.insert pos10 checked10 (Saved.insert pos12 checked12 (Saved.insert pos14 checked14 (Saved.insert pos16 checked16 (Saved.insert pos18 checked18 (Saved.insert pos20 checked20 (Saved.insert pos22 checked22 (Saved.insert pos24 checked24 (Saved.insert pos26 checked26 (Saved.empty ledger ranks)))))))))

private theorem checked27 : pos27.Tested ledger ranks :=
  saved27.completes pos27 (by kernel_check_true)

private def pos28 : SearchPosition := ⟨5,9,[(1,0,2),(4,1,5),(5,0,8)],[0, 2, 3, 6, 7],682524672⟩

private theorem checked28 : pos28.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos29 : SearchPosition := ⟨5,9,[(1,0,2),(4,1,5),(5,0,6)],[0, 2, 3, 6, 7],658464768⟩

private theorem checked29 : pos29.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos30 : SearchPosition := ⟨5,10,[(1,0,2),(4,1,5),(5,0,9)],[0, 2, 3, 6, 7],648486912⟩

private theorem checked30 : pos30.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos31 : SearchPosition := ⟨5,9,[(1,0,2),(4,1,5),(5,0,7)],[0, 2, 3, 6, 7],644431872⟩

private theorem checked31 : pos31.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos32 : SearchPosition := ⟨6,9,[(1,0,2),(4,1,5)],[0, 2, 3, 5, 6, 7],469082112⟩

private def saved32 : Saved ledger ranks :=
  Saved.insert pos28 checked28 (Saved.insert pos29 checked29 (Saved.insert pos30 checked30 (Saved.insert pos31 checked31 (Saved.empty ledger ranks))))

private theorem checked32 : pos32.Tested ledger ranks :=
  saved32.completes pos32 (by kernel_check_true)

private def pos33 : SearchPosition := ⟨5,9,[(1,0,2),(4,1,7),(5,0,8)],[0, 2, 3, 6, 7],658464768⟩

private theorem checked33 : pos33.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos34 : SearchPosition := ⟨6,9,[(1,0,2),(4,1,7)],[0, 2, 3, 5, 6, 7],446644224⟩

private def saved34 : Saved ledger ranks :=
  Saved.insert pos33 checked33 (Saved.empty ledger ranks)

private theorem checked34 : pos34.Tested ledger ranks :=
  saved34.completes pos34 (by kernel_check_true)

private def pos35 : SearchPosition := ⟨6,9,[(1,0,2),(4,1,0)],[0, 2, 3, 5, 6, 7],436322304⟩

private theorem checked35 : pos35.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos36 : SearchPosition := ⟨5,10,[(1,0,2),(4,1,9),(5,0,8)],[0, 2, 3, 6, 7],648486912⟩

private theorem checked36 : pos36.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos37 : SearchPosition := ⟨6,10,[(1,0,2),(4,1,9)],[0, 2, 3, 5, 6, 7],436604928⟩

private def saved37 : Saved ledger ranks :=
  Saved.insert pos36 checked36 (Saved.empty ledger ranks)

private theorem checked37 : pos37.Tested ledger ranks :=
  saved37.completes pos37 (by kernel_check_true)

private def pos38 : SearchPosition := ⟨6,9,[(1,0,2),(4,1,3)],[0, 2, 3, 5, 6, 7],439615488⟩

private theorem checked38 : pos38.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos39 : SearchPosition := ⟨5,9,[(1,0,2),(4,1,6),(5,0,8)],[0, 2, 3, 6, 7],644431872⟩

private theorem checked39 : pos39.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos40 : SearchPosition := ⟨6,9,[(1,0,2),(4,1,6)],[0, 2, 3, 5, 6, 7],433655808⟩

private def saved40 : Saved ledger ranks :=
  Saved.insert pos39 checked39 (Saved.empty ledger ranks)

private theorem checked40 : pos40.Tested ledger ranks :=
  saved40.completes pos40 (by kernel_check_true)

private def pos41 : SearchPosition := ⟨6,9,[(1,0,2),(4,1,2)],[0, 2, 3, 5, 6, 7],435621888⟩

private theorem checked41 : pos41.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos42 : SearchPosition := ⟨5,9,[(1,0,2),(4,1,4),(5,0,8)],[0, 2, 3, 6, 7],645292032⟩

private theorem checked42 : pos42.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos43 : SearchPosition := ⟨6,9,[(1,0,2),(4,1,4)],[0, 2, 3, 5, 6, 7],425852928⟩

private def saved43 : Saved ledger ranks :=
  Saved.insert pos42 checked42 (Saved.empty ledger ranks)

private theorem checked43 : pos43.Tested ledger ranks :=
  saved43.completes pos43 (by kernel_check_true)

private def pos44 : SearchPosition := ⟨6,9,[(1,0,2),(4,1,8)],[0, 2, 3, 5, 6, 7],423825408⟩

private theorem checked44 : pos44.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos45 : SearchPosition := ⟨7,9,[(1,0,2)],[0, 2, 3, 4, 5, 6, 7],241876992⟩

private def saved45 : Saved ledger ranks :=
  Saved.insert pos32 checked32 (Saved.insert pos34 checked34 (Saved.insert pos35 checked35 (Saved.insert pos37 checked37 (Saved.insert pos38 checked38 (Saved.insert pos40 checked40 (Saved.insert pos41 checked41 (Saved.insert pos43 checked43 (Saved.insert pos44 checked44 (Saved.empty ledger ranks)))))))))

private theorem checked45 : pos45.Tested ledger ranks :=
  saved45.completes pos45 (by kernel_check_true)

private def pos46 : SearchPosition := ⟨5,10,[(1,0,9),(4,1,5),(5,0,8)],[0, 2, 3, 6, 7],660590592⟩

private theorem checked46 : pos46.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos47 : SearchPosition := ⟨6,10,[(1,0,9),(4,1,5)],[0, 2, 3, 5, 6, 7],451325952⟩

private def saved47 : Saved ledger ranks :=
  Saved.insert pos46 checked46 (Saved.empty ledger ranks)

private theorem checked47 : pos47.Tested ledger ranks :=
  saved47.completes pos47 (by kernel_check_true)

private def pos48 : SearchPosition := ⟨7,10,[(1,0,9)],[0, 2, 3, 4, 5, 6, 7],220741632⟩

private def saved48 : Saved ledger ranks :=
  Saved.insert pos47 checked47 (Saved.empty ledger ranks)

private theorem checked48 : pos48.Tested ledger ranks :=
  saved48.completes pos48 (by kernel_check_true)

private def pos49 : SearchPosition := ⟨5,9,[(1,0,3),(4,1,5),(5,0,8)],[0, 2, 3, 6, 7],655736832⟩

private theorem checked49 : pos49.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos50 : SearchPosition := ⟨6,9,[(1,0,3),(4,1,5)],[0, 2, 3, 5, 6, 7],447086592⟩

private def saved50 : Saved ledger ranks :=
  Saved.insert pos49 checked49 (Saved.empty ledger ranks)

private theorem checked50 : pos50.Tested ledger ranks :=
  saved50.completes pos50 (by kernel_check_true)

private def pos51 : SearchPosition := ⟨7,9,[(1,0,3)],[0, 2, 3, 4, 5, 6, 7],216440832⟩

private def saved51 : Saved ledger ranks :=
  Saved.insert pos50 checked50 (Saved.empty ledger ranks)

private theorem checked51 : pos51.Tested ledger ranks :=
  saved51.completes pos51 (by kernel_check_true)

private def pos52 : SearchPosition := ⟨5,9,[(1,0,8),(4,1,5),(5,0,8)],[0, 2, 3, 6, 7],635461632⟩

private theorem checked52 : pos52.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos53 : SearchPosition := ⟨6,9,[(1,0,8),(4,1,5)],[0, 2, 3, 5, 6, 7],437379072⟩

private def saved53 : Saved ledger ranks :=
  Saved.insert pos52 checked52 (Saved.empty ledger ranks)

private theorem checked53 : pos53.Tested ledger ranks :=
  saved53.completes pos53 (by kernel_check_true)

private def pos54 : SearchPosition := ⟨7,9,[(1,0,8)],[0, 2, 3, 4, 5, 6, 7],215912448⟩

private def saved54 : Saved ledger ranks :=
  Saved.insert pos53 checked53 (Saved.empty ledger ranks)

private theorem checked54 : pos54.Tested ledger ranks :=
  saved54.completes pos54 (by kernel_check_true)

private def pos55 : SearchPosition := ⟨5,9,[(1,0,6),(4,1,5),(5,0,8)],[0, 2, 3, 6, 7],660246528⟩

private theorem checked55 : pos55.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos56 : SearchPosition := ⟨6,9,[(1,0,6),(4,1,5)],[0, 2, 3, 5, 6, 7],450772992⟩

private def saved56 : Saved ledger ranks :=
  Saved.insert pos55 checked55 (Saved.empty ledger ranks)

private theorem checked56 : pos56.Tested ledger ranks :=
  saved56.completes pos56 (by kernel_check_true)

private def pos57 : SearchPosition := ⟨7,9,[(1,0,6)],[0, 2, 3, 4, 5, 6, 7],215912448⟩

private def saved57 : Saved ledger ranks :=
  Saved.insert pos56 checked56 (Saved.empty ledger ranks)

private theorem checked57 : pos57.Tested ledger ranks :=
  saved57.completes pos57 (by kernel_check_true)

private def pos58 : SearchPosition := ⟨5,9,[(1,0,7),(4,1,5),(5,0,8)],[0, 2, 3, 6, 7],655859712⟩

private theorem checked58 : pos58.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos59 : SearchPosition := ⟨6,9,[(1,0,7),(4,1,5)],[0, 2, 3, 5, 6, 7],445489152⟩

private def saved59 : Saved ledger ranks :=
  Saved.insert pos58 checked58 (Saved.empty ledger ranks)

private theorem checked59 : pos59.Tested ledger ranks :=
  saved59.completes pos59 (by kernel_check_true)

private def pos60 : SearchPosition := ⟨7,9,[(1,0,7)],[0, 2, 3, 4, 5, 6, 7],214843392⟩

private def saved60 : Saved ledger ranks :=
  Saved.insert pos59 checked59 (Saved.empty ledger ranks)

private theorem checked60 : pos60.Tested ledger ranks :=
  saved60.completes pos60 (by kernel_check_true)

private def pos61 : SearchPosition := ⟨5,9,[(1,0,5),(4,1,5),(5,0,8)],[0, 2, 3, 6, 7],652591104⟩

private theorem checked61 : pos61.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos62 : SearchPosition := ⟨6,9,[(1,0,5),(4,1,5)],[0, 2, 3, 5, 6, 7],446103552⟩

private def saved62 : Saved ledger ranks :=
  Saved.insert pos61 checked61 (Saved.empty ledger ranks)

private theorem checked62 : pos62.Tested ledger ranks :=
  saved62.completes pos62 (by kernel_check_true)

private def pos63 : SearchPosition := ⟨7,9,[(1,0,5)],[0, 2, 3, 4, 5, 6, 7],214843392⟩

private def saved63 : Saved ledger ranks :=
  Saved.insert pos62 checked62 (Saved.empty ledger ranks)

private theorem checked63 : pos63.Tested ledger ranks :=
  saved63.completes pos63 (by kernel_check_true)

private def pos64 : SearchPosition := ⟨5,9,[(1,0,1),(5,0,8),(4,1,5)],[0, 2, 3, 6, 7],640548864⟩

private theorem checked64 : pos64.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos65 : SearchPosition := ⟨6,9,[(1,0,1),(5,0,8)],[0, 2, 3, 4, 6, 7],427229184⟩

private def saved65 : Saved ledger ranks :=
  Saved.insert pos64 checked64 (Saved.empty ledger ranks)

private theorem checked65 : pos65.Tested ledger ranks :=
  saved65.completes pos65 (by kernel_check_true)

private def pos66 : SearchPosition := ⟨7,9,[(1,0,1)],[0, 2, 3, 4, 5, 6, 7],192528384⟩

private def saved66 : Saved ledger ranks :=
  Saved.insert pos65 checked65 (Saved.empty ledger ranks)

private theorem checked66 : pos66.Tested ledger ranks :=
  saved66.completes pos66 (by kernel_check_true)

private def pos67 : SearchPosition := ⟨7,9,[(1,1,4)],[0, 2, 3, 4, 5, 6, 7],148451328⟩

private theorem checked67 : pos67.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos68 : SearchPosition := ⟨7,10,[(1,9,4)],[0, 2, 3, 4, 5, 6, 7],140863488⟩

private theorem checked68 : pos68.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos69 : SearchPosition := ⟨7,9,[(1,3,4)],[0, 2, 3, 4, 5, 6, 7],139272192⟩

private theorem checked69 : pos69.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos70 : SearchPosition := ⟨7,9,[(1,8,4)],[0, 2, 3, 4, 5, 6, 7],138436608⟩

private theorem checked70 : pos70.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos71 : SearchPosition := ⟨7,10,[(1,9,2)],[0, 2, 3, 4, 5, 6, 7],137883648⟩

private theorem checked71 : pos71.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos72 : SearchPosition := ⟨7,9,[(1,5,4)],[0, 2, 3, 4, 5, 6, 7],133742592⟩

private theorem checked72 : pos72.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def pos73 : SearchPosition := ⟨7,9,[(1,8,2)],[0, 2, 3, 4, 5, 6, 7],131407872⟩

private theorem checked73 : pos73.Tested ledger ranks := by
  unfold SearchPosition.Tested
  kernel_check_true

private def saved74 : Saved ledger ranks :=
  Saved.insert pos27 checked27 (Saved.insert pos45 checked45 (Saved.insert pos48 checked48 (Saved.insert pos51 checked51 (Saved.insert pos54 checked54 (Saved.insert pos57 checked57 (Saved.insert pos60 checked60 (Saved.insert pos63 checked63 (Saved.insert pos66 checked66 (Saved.insert pos67 checked67 (Saved.insert pos68 checked68 (Saved.insert pos69 checked69 (Saved.insert pos70 checked70 (Saved.insert pos71 checked71 (Saved.insert pos72 checked72 (Saved.insert pos73 checked73 (Saved.empty ledger ranks))))))))))))))))

theorem rootChecked : ledger.rootPosition.Tested ledger ranks :=
  saved74.completes ledger.rootPosition (by kernel_check_true)

end Levine.BookPair.ResidualTransfers.Row8228
