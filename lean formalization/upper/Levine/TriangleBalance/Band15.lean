import Levine.TriangleBoxData

/-! Rational witnesses for 32 successive closed error intervals. Each row
is reduced by the Lean kernel. -/

namespace Levine.Triangle.Numerics.Band15

set_option maxRecDepth 100000
set_option maxHeartbeats 20000000

private def row480 : Slab :=
  ⟨(1/20), (317833/8388608), (24619/4194304), .leaf ⟨1, 6, (17140465/33554432), ⟨(317833/8388608), (24619/4194304), (-425), (5380747/536870912)⟩, ⟨(317833/8388608), (24619/4194304), (-489), (5380747/1073741824)⟩⟩⟩

private theorem checked480 : acceptedSlab 480 row480 = true := by decide +kernel

private def row481 : Slab :=
  ⟨(1/20), (635463/16777216), (96683/16777216), .leaf ⟨1, 6, (36411549/67108864), ⟨(635463/16777216), (96683/16777216), (-452), (32131835/4294967296)⟩, ⟨(635463/16777216), (96683/16777216), (-516), (32131835/8589934592)⟩⟩⟩

private theorem checked481 : acceptedSlab 481 row481 = true := by decide +kernel

private def row482 : Slab :=
  ⟨(1/20), (158815/4194304), (94873/16777216), .leaf ⟨1, 6, (38612037/67108864), ⟨(158815/4194304), (94873/16777216), (-480), (23726567/4294967296)⟩, ⟨(158815/4194304), (94873/16777216), (-544), (23726567/8589934592)⟩⟩⟩

private theorem checked482 : acceptedSlab 482 row482 = true := by decide +kernel

private def row483 : Slab :=
  ⟨(1/20), (317529/8388608), (23261/4194304), .leaf ⟨1, 6, (40887131/67108864), ⟨(317529/8388608), (23261/4194304), (-511), (4239977/1073741824)⟩, ⟨(317529/8388608), (23261/4194304), (-575), (4239977/2147483648)⟩⟩⟩

private theorem checked483 : acceptedSlab 483 row483 = true := by decide +kernel

private def row484 : Slab :=
  ⟨(1/20), (634855/16777216), (45597/8388608), .leaf ⟨1, 6, (21621035/33554432), ⟨(634855/16777216), (45597/8388608), (-544), (23726567/8589934592)⟩, ⟨(634855/16777216), (45597/8388608), (-608), (23726567/17179869184)⟩⟩⟩

private theorem checked484 : acceptedSlab 484 row484 = true := by decide +kernel

private def row485 : Slab :=
  ⟨(1/20), (158663/4194304), (89323/16777216), .leaf ⟨0, 6, (45682661/67108864), ⟨(158663/4194304), (89323/16777216), (-7), (31104609/33554432)⟩, ⟨(158663/4194304), (89323/16777216), (-71), (31104609/67108864)⟩⟩⟩

private theorem checked485 : acceptedSlab 485 row485 = true := by decide +kernel

private def row486 : Slab :=
  ⟨(1/20), (634449/16777216), (43715/8388608), .leaf ⟨0, 7, (424763/16777216), ⟨(634449/16777216), (43715/8388608), (-22), (6610143/8388608)⟩, ⟨(634449/16777216), (43715/8388608), (-86), (6610143/16777216)⟩⟩⟩

private theorem checked486 : acceptedSlab 486 row486 = true := by decide +kernel

private def row487 : Slab :=
  ⟨(1/20), (634245/16777216), (10689/2097152), .leaf ⟨0, 7, (4331109/67108864), ⟨(634245/16777216), (10689/2097152), (-37), (5618973/8388608)⟩, ⟨(634245/16777216), (10689/2097152), (-101), (5618973/16777216)⟩⟩⟩

private theorem checked487 : acceptedSlab 487 row487 = true := by decide +kernel

private def row488 : Slab :=
  ⟨(1/20), (317021/8388608), (5223/1048576), .leaf ⟨0, 7, (7070627/67108864), ⟨(317021/8388608), (5223/1048576), (-54), (4674077/8388608)⟩, ⟨(317021/8388608), (5223/1048576), (-118), (4674077/16777216)⟩⟩⟩

private theorem checked488 : acceptedSlab 488 row488 = true := by decide +kernel

private def row489 : Slab :=
  ⟨(1/20), (633839/16777216), (20399/4194304), .leaf ⟨0, 7, (4963377/33554432), ⟨(633839/16777216), (20399/4194304), (-72), (15384775/33554432)⟩, ⟨(633839/16777216), (20399/4194304), (-136), (15384775/67108864)⟩⟩⟩

private theorem checked489 : acceptedSlab 489 row489 = true := by decide +kernel

private def row490 : Slab :=
  ⟨(1/20), (158409/4194304), (79595/16777216), .leaf ⟨0, 7, (6454931/33554432), ⟨(158409/4194304), (79595/16777216), (-92), (3097129/8388608)⟩, ⟨(158409/4194304), (79595/16777216), (-156), (3097129/16777216)⟩⟩⟩

private theorem checked490 : acceptedSlab 490 row490 = true := by decide +kernel

private def row491 : Slab :=
  ⟨(1/20), (79179/2097152), (77561/16777216), .leaf ⟨0, 7, (16031767/67108864), ⟨(79179/2097152), (77561/16777216), (-114), (610127/2097152)⟩, ⟨(79179/2097152), (77561/16777216), (-178), (610127/4194304)⟩⟩⟩

private theorem checked491 : acceptedSlab 491 row491 = true := by decide +kernel

private def row492 : Slab :=
  ⟨(1/20), (633229/16777216), (75493/16777216), .leaf ⟨0, 7, (4826505/16777216), ⟨(633229/16777216), (75493/16777216), (-138), (15055111/67108864)⟩, ⟨(633229/16777216), (75493/16777216), (-202), (15055111/134217728)⟩⟩⟩

private theorem checked492 : acceptedSlab 492 row492 = true := by decide +kernel

private def row493 : Slab :=
  ⟨(1/20), (633025/16777216), (36693/8388608), .leaf ⟨0, 7, (11374127/33554432), ⟨(633025/16777216), (36693/8388608), (-165), (5618973/33554432)⟩, ⟨(633025/16777216), (36693/8388608), (-229), (5618973/67108864)⟩⟩⟩

private theorem checked493 : acceptedSlab 493 row493 = true := by decide +kernel

private def row494 : Slab :=
  ⟨(1/20), (316411/8388608), (71239/16777216), .leaf ⟨0, 7, (6594161/16777216), ⟨(316411/8388608), (71239/16777216), (-195), (32481727/268435456)⟩, ⟨(316411/8388608), (71239/16777216), (-259), (32481727/536870912)⟩⟩⟩

private theorem checked494 : acceptedSlab 494 row494 = true := by decide +kernel

private def row495 : Slab :=
  ⟨(1/20), (316309/8388608), (69047/16777216), .leaf ⟨0, 7, (236035/524288), ⟨(316309/8388608), (69047/16777216), (-228), (11360319/134217728)⟩, ⟨(316309/8388608), (69047/16777216), (-292), (11360319/268435456)⟩⟩⟩

private theorem checked495 : acceptedSlab 495 row495 = true := by decide +kernel

private def row496 : Slab :=
  ⟨(1/20), (316207/8388608), (66805/16777216), .leaf ⟨0, 7, (17140465/33554432), ⟨(316207/8388608), (66805/16777216), (-265), (30438101/536870912)⟩, ⟨(316207/8388608), (66805/16777216), (-329), (30438101/1073741824)⟩⟩⟩

private theorem checked496 : acceptedSlab 496 row496 = true := by decide +kernel

private def row497 : Slab :=
  ⟨(1/20), (632211/16777216), (32255/8388608), .leaf ⟨0, 7, (38612037/67108864), ⟨(632211/16777216), (32255/8388608), (-307), (19313751/536870912)⟩, ⟨(632211/16777216), (32255/8388608), (-371), (19313751/1073741824)⟩⟩⟩

private theorem checked497 : acceptedSlab 497 row497 = true := by decide +kernel

private def row498 : Slab :=
  ⟨(1/20), (632007/16777216), (62153/16777216), .leaf ⟨0, 7, (21621035/33554432), ⟨(632007/16777216), (62153/16777216), (-356), (11360319/536870912)⟩, ⟨(632007/16777216), (62153/16777216), (-420), (11360319/1073741824)⟩⟩⟩

private theorem checked498 : acceptedSlab 498 row498 = true := by decide +kernel

private def row499 : Slab :=
  ⟨(1/20), (631803/16777216), (59729/16777216), .leaf ⟨0, 8, (424763/16777216), ⟨(631803/16777216), (59729/16777216), (-412), (3097129/268435456)⟩, ⟨(631803/16777216), (59729/16777216), (-476), (3097129/536870912)⟩⟩⟩

private theorem checked499 : acceptedSlab 499 row499 = true := by decide +kernel

private def row500 : Slab :=
  ⟨(1/20), (631599/16777216), (57229/16777216), .leaf ⟨0, 8, (7070627/67108864), ⟨(631599/16777216), (57229/16777216), (-477), (12255067/2147483648)⟩, ⟨(631599/16777216), (57229/16777216), (-541), (12255067/4294967296)⟩⟩⟩

private theorem checked500 : acceptedSlab 500 row500 = true := by decide +kernel

private def row501 : Slab :=
  ⟨(1/20), (631395/16777216), (27321/8388608), .leaf ⟨0, 8, (6454931/33554432), ⟨(631395/16777216), (27321/8388608), (-554), (21291143/8589934592)⟩, ⟨(631395/16777216), (27321/8388608), (-618), (21291143/17179869184)⟩⟩⟩

private theorem checked501 : acceptedSlab 501 row501 = true := by decide +kernel

private def row502 : Slab :=
  ⟨(1/20), (631191/16777216), (51955/16777216), .leaf ⟨0, 8, (4826505/16777216), ⟨(631191/16777216), (51955/16777216), (-647), (31104609/34359738368)⟩, ⟨(631191/16777216), (51955/16777216), (-711), (31104609/68719476736)⟩⟩⟩

private theorem checked502 : acceptedSlab 502 row502 = true := by decide +kernel

private def row503 : Slab :=
  ⟨(1/20), (630987/16777216), (49153/16777216), .leaf ⟨0, 8, (6594161/16777216), ⟨(630987/16777216), (49153/16777216), (-760), (4573921/17179869184)⟩, ⟨(630987/16777216), (49153/16777216), (-824), (4573921/34359738368)⟩⟩⟩

private theorem checked503 : acceptedSlab 503 row503 = true := by decide +kernel

private def row504 : Slab :=
  ⟨(1/20), (315391/8388608), (46213/16777216), .leaf ⟨0, 8, (17140465/33554432), ⟨(315391/8388608), (46213/16777216), (-902), (7860829/137438953472)⟩, ⟨(315391/8388608), (46213/16777216), (-966), (7860829/274877906944)⟩⟩⟩

private theorem checked504 : acceptedSlab 504 row504 = true := by decide +kernel

private def row505 : Slab :=
  ⟨(1/20), (315289/8388608), (10777/4194304), .leaf ⟨0, 8, (21621035/33554432), ⟨(315289/8388608), (10777/4194304), (-1085), (8665641/1099511627776)⟩, ⟨(315289/8388608), (10777/4194304), (-1149), (8665641/2199023255552)⟩⟩⟩

private theorem checked505 : acceptedSlab 505 row505 = true := by decide +kernel

private def row506 : Slab :=
  ⟨(1/20), (315187/8388608), (39799/16777216), .leaf ⟨0, 9, (7070627/67108864), ⟨(315187/8388608), (39799/16777216), (-1329), (19736667/35184372088832)⟩, ⟨(315187/8388608), (39799/16777216), (-1393), (19736667/70368744177664)⟩⟩⟩

private theorem checked506 : acceptedSlab 506 row506 = true := by decide +kernel

private def row507 : Slab :=
  ⟨(1/20), (630169/16777216), (36231/16777216), .leaf ⟨0, 9, (4826505/16777216), ⟨(630169/16777216), (36231/16777216), (-1670), (7860829/562949953421312)⟩, ⟨(630169/16777216), (36231/16777216), (-1734), (7860829/1125899906842624)⟩⟩⟩

private theorem checked507 : acceptedSlab 507 row507 = true := by decide +kernel

private def row508 : Slab :=
  ⟨(1/20), (629965/16777216), (32317/16777216), .leaf ⟨0, 9, (17140465/33554432), ⟨(629965/16777216), (32317/16777216), (-1920), (1/1073741824)⟩, ⟨(629965/16777216), (32317/16777216), (-1920), (1/1073741824)⟩⟩⟩

private theorem checked508 : acceptedSlab 508 row508 = true := by decide +kernel

private def row509 : Slab :=
  ⟨(1/20), (615/16384), (27913/16777216), .leaf ⟨0, 10, (7070627/67108864), ⟨(615/16384), (27913/16777216), (-1920), (1/1073741824)⟩, ⟨(615/16384), (27913/16777216), (-1920), (1/1073741824)⟩⟩⟩

private theorem checked509 : acceptedSlab 509 row509 = true := by decide +kernel

private def row510 : Slab :=
  ⟨(1/20), (157389/4194304), (1421/1048576), .leaf ⟨0, 10, (17140465/33554432), ⟨(157389/4194304), (1421/1048576), (-1920), (1/1073741824)⟩, ⟨(157389/4194304), (1421/1048576), (-1920), (1/1073741824)⟩⟩⟩

private theorem checked510 : acceptedSlab 510 row510 = true := by decide +kernel

private def row511 : Slab :=
  ⟨(1/20), (629351/16777216), (16053/16777216), .leaf ⟨0, 11, (17140465/33554432), ⟨(629351/16777216), (16053/16777216), (-1920), (1/1073741824)⟩, ⟨(629351/16777216), (16053/16777216), (-1920), (1/1073741824)⟩⟩⟩

private theorem checked511 : acceptedSlab 511 row511 = true := by decide +kernel

theorem cover {η : ℝ} (hlo : (gridEta 480 : ℝ) ≤ η) (hhi : η ≤ (gridEta 512 : ℝ)) : Certified η := by
  rcases le_total η (gridEta 496 : ℝ) with h496 | h496
  · rcases le_total η (gridEta 488 : ℝ) with h488 | h488
    · rcases le_total η (gridEta 484 : ℝ) with h484 | h484
      · rcases le_total η (gridEta 482 : ℝ) with h482 | h482
        · rcases le_total η (gridEta 481 : ℝ) with h481 | h481
          · exact ⟨480, row480, checked480, hlo, h481⟩
          · exact ⟨481, row481, checked481, h481, h482⟩
        · rcases le_total η (gridEta 483 : ℝ) with h483 | h483
          · exact ⟨482, row482, checked482, h482, h483⟩
          · exact ⟨483, row483, checked483, h483, h484⟩
      · rcases le_total η (gridEta 486 : ℝ) with h486 | h486
        · rcases le_total η (gridEta 485 : ℝ) with h485 | h485
          · exact ⟨484, row484, checked484, h484, h485⟩
          · exact ⟨485, row485, checked485, h485, h486⟩
        · rcases le_total η (gridEta 487 : ℝ) with h487 | h487
          · exact ⟨486, row486, checked486, h486, h487⟩
          · exact ⟨487, row487, checked487, h487, h488⟩
    · rcases le_total η (gridEta 492 : ℝ) with h492 | h492
      · rcases le_total η (gridEta 490 : ℝ) with h490 | h490
        · rcases le_total η (gridEta 489 : ℝ) with h489 | h489
          · exact ⟨488, row488, checked488, h488, h489⟩
          · exact ⟨489, row489, checked489, h489, h490⟩
        · rcases le_total η (gridEta 491 : ℝ) with h491 | h491
          · exact ⟨490, row490, checked490, h490, h491⟩
          · exact ⟨491, row491, checked491, h491, h492⟩
      · rcases le_total η (gridEta 494 : ℝ) with h494 | h494
        · rcases le_total η (gridEta 493 : ℝ) with h493 | h493
          · exact ⟨492, row492, checked492, h492, h493⟩
          · exact ⟨493, row493, checked493, h493, h494⟩
        · rcases le_total η (gridEta 495 : ℝ) with h495 | h495
          · exact ⟨494, row494, checked494, h494, h495⟩
          · exact ⟨495, row495, checked495, h495, h496⟩
  · rcases le_total η (gridEta 504 : ℝ) with h504 | h504
    · rcases le_total η (gridEta 500 : ℝ) with h500 | h500
      · rcases le_total η (gridEta 498 : ℝ) with h498 | h498
        · rcases le_total η (gridEta 497 : ℝ) with h497 | h497
          · exact ⟨496, row496, checked496, h496, h497⟩
          · exact ⟨497, row497, checked497, h497, h498⟩
        · rcases le_total η (gridEta 499 : ℝ) with h499 | h499
          · exact ⟨498, row498, checked498, h498, h499⟩
          · exact ⟨499, row499, checked499, h499, h500⟩
      · rcases le_total η (gridEta 502 : ℝ) with h502 | h502
        · rcases le_total η (gridEta 501 : ℝ) with h501 | h501
          · exact ⟨500, row500, checked500, h500, h501⟩
          · exact ⟨501, row501, checked501, h501, h502⟩
        · rcases le_total η (gridEta 503 : ℝ) with h503 | h503
          · exact ⟨502, row502, checked502, h502, h503⟩
          · exact ⟨503, row503, checked503, h503, h504⟩
    · rcases le_total η (gridEta 508 : ℝ) with h508 | h508
      · rcases le_total η (gridEta 506 : ℝ) with h506 | h506
        · rcases le_total η (gridEta 505 : ℝ) with h505 | h505
          · exact ⟨504, row504, checked504, h504, h505⟩
          · exact ⟨505, row505, checked505, h505, h506⟩
        · rcases le_total η (gridEta 507 : ℝ) with h507 | h507
          · exact ⟨506, row506, checked506, h506, h507⟩
          · exact ⟨507, row507, checked507, h507, h508⟩
      · rcases le_total η (gridEta 510 : ℝ) with h510 | h510
        · rcases le_total η (gridEta 509 : ℝ) with h509 | h509
          · exact ⟨508, row508, checked508, h508, h509⟩
          · exact ⟨509, row509, checked509, h509, h510⟩
        · rcases le_total η (gridEta 511 : ℝ) with h511 | h511
          · exact ⟨510, row510, checked510, h510, h511⟩
          · exact ⟨511, row511, checked511, h511, hhi⟩

end Levine.Triangle.Numerics.Band15
