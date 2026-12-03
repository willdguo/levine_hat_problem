import Levine.BookPairClassNumbers.Part074
import Levine.BookPairNumerals
import Levine.BookPairPriceData.Part074
import Levine.BookPairProgress.SiblingCandidates
import Levine.BookPairSiblingKeyMachine
import Levine.Quotient.CensusBoolean

namespace Levine.BookPair.Verified.Orbit8227
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def family16Prefix : List Projected.Edge := [(1,0,2),(6,1,9)]
private def family16Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family16Prefix 3 10 2
def family16 : Sibling.Group := ⟨family16Prefix,2,3,10,family16Caps⟩
theorem family16Valid : family16.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family16Shape0 : Sibling.KeyShape := ⟨[(1,0,2),(6,1,9)],[],10740615426,4194304⟩
theorem family16Shape0Valid : family16Shape0.valid family16 10=true := by kernel_check_true
def family16Shape0Rows : List Nat := [781828,784390,788233,789514,790800,838162,910356,960022,984855,1032216,1057049,1058586,1130020,1132582,1133863,1136425,1137706,1140288,1141570,1145670,1146951,1148232,1149513,1150794,1152080,1156180,1157462,1162586,1163872,1165154,1167972,1170535,1173097,1174378,1175664,1176946,1179764,1183608,1184889,1186170,1187456,1188738,1191556,1194118,1195399,1196681,1197962,1199248,1200530,1203348,1204629,1205910,1208472,1209754,1211040,1212322,1215140,1217702,1221545,1222827]
theorem family16Shape0Accepted : family16Shape0Rows.all (fun z=>family16Shape0.accept family16 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family17Prefix : List Projected.Edge := [(1,0,4),(3,10,2)]
private def family17Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family17Prefix 2 11 6
def family17 : Sibling.Group := ⟨family17Prefix,6,2,11,family17Caps⟩
theorem family17Valid : family17.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family17Shape0 : Sibling.KeyShape := ⟨[(1,0,4),(3,10,2)],[],15034290436,4194304⟩
theorem family17Shape0Valid : family17Shape0.valid family17 10=true := by kernel_check_true
def family17Shape0Rows : List Nat := [4992514,5002243,5011972,5021701,5031430,5055240,5077002,5084683,5447193,5560616,5566505,5574698,5578027,5581874,5586996,5592117,5596470,5611320,5617977,5626170,5631291,5640262,5657417,5665610,5668939,5672786,5677907,5682260,5687382,5702232,5708889,5717082,5722203,5729892,5748329,5756522,5759851,5764217,5772930,5794185,5802378,5805707,5808791,5816226,5820323,5823396,5827493,5830566,5844648,5850537,5858731,5863090,5865139,5866932,5868981,5870774,5876152,5878201,5881530,5883580]
theorem family17Shape0Accepted : family17Shape0Rows.all (fun z=>family17Shape0.accept family17 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family18Prefix : List Projected.Edge := [(1,0,10),(3,0,2),(6,1,7),(7,0,6)]
private def family18Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family18Prefix 2 11 5
def family18 : Sibling.Group := ⟨family18Prefix,5,2,11,family18Caps⟩
theorem family18Valid : family18.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family18Shape0 : Sibling.KeyShape := ⟨[(1,0,10),(7,0,6),(6,1,7),(3,0,2)],[],58553415948054794,17592186044416⟩
theorem family18Shape0Valid : family18Shape0.valid family18 10=true := by kernel_check_true
def family18Shape0Rows : List Nat := [16410376,17627666,17629203,17630740,17632277,17633814,17635351,17662233,17667107,17670181,17673255,17707561,17709354,17709611,17711153,17712690,17715765,17717302,17752633,17755969,17757506,17759043,17760581,17797961,17799498,17799755,17801297,17802834,17804371,17807446,17846113,17847650,17849187,17850724,17852261,17853799,17888105,17889642,17889899,17892978,17937273,17940625,17942162,17943699,17949847,17985953,17987490,17989027,17992101,17995175,18035881,18037681,18037938,18038195,18038709,18039223,18052025]
theorem family18Shape0Accepted : family18Shape0Rows.all (fun z=>family18Shape0.accept family18 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family19Prefix : List Projected.Edge := [(1,0,2),(3,0,2),(6,1,9)]
private def family19Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family19Prefix 2 10 2
def family19 : Sibling.Group := ⟨family19Prefix,2,2,10,family19Caps⟩
theorem family19Valid : family19.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family19Shape0 : Sibling.KeyShape := ⟨[(1,0,2),(6,1,9)],[(3,0,2)],24208586361090,4194304⟩
theorem family19Shape0Valid : family19Shape0.valid family19 10=true := by kernel_check_true
def family19Shape0Rows : List Nat := [6558724,6559750,6560519,6561800,6562569,6563594,6598165,6600215,6602521,6610474,6611776,6613058,6615366,6616647,6617928,6619209,6620490,6621776,6623058,6624339,6625876,6627158,6628439,6629464,6630745,6632026,6633056,6634338,6636644,6637927,6639208,6640489,6641514,6647936,6648706,6650500,6651526,6652551,6654090,6655120,6656402,6657683,6659220,6659989,6661270,6662551,6663576,6664858,6666144,6667426,6668707,6670244,6671526,6672807,6674088,6676139]
theorem family19Shape0Accepted : family19Shape0Rows.all (fun z=>family19Shape0.accept family19 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family20Prefix : List Projected.Edge := [(1,0,7),(6,1,10)]
private def family20Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family20Prefix 2 11 3
def family20 : Sibling.Group := ⟨family20Prefix,3,2,11,family20Caps⟩
theorem family20Valid : family20.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family20Shape0 : Sibling.KeyShape := ⟨[(1,0,7),(6,1,10)],[],11814359303,4194304⟩
theorem family20Shape0Valid : family20Shape0.valid family20 10=true := by kernel_check_true
def family20Shape0Rows : List Nat := [3657236,3679254,3701016,3712025,3737649,3769140,3780149,3791158,3802167,3813176,3824185,3835194,3836731,3847745,3901254,3912263,3923272,3958097,3989587,4000596,4011606,4022615,4033624,4044633,4055642,4057179,4068193,4110692,4132711,4143720,4226676,4248694,4259704,4295553,4408465,4439955,4450964,4461973,4472982,4495000,4506010,4507547,4518561,4566948,4588966,4599975,4610984,4633003,4634545,4644020,4647094,4648631,4650168,4653242,4654780]
theorem family20Shape0Accepted : family20Shape0Rows.all (fun z=>family20Shape0.accept family20 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family21Prefix : List Projected.Edge := [(1,0,8),(3,0,2),(6,1,9)]
private def family21Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family21Prefix 2 10 2
def family21 : Sibling.Group := ⟨family21Prefix,2,2,10,family21Caps⟩
theorem family21Valid : family21.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family21Shape0 : Sibling.KeyShape := ⟨[(1,0,8),(6,1,9)],[(3,0,2)],24208586361096,4194304⟩
theorem family21Shape0Valid : family21Shape0.valid family21 10=true := by kernel_check_true
def family21Shape0Rows : List Nat := [6557442,6558980,6560006,6560775,6563850,6604576,6606372,6607142,6608167,6608936,6610730,6612032,6613314,6614339,6615622,6616903,6618184,6619465,6620746,6622032,6623314,6624595,6626132,6627414,6629720,6631001,6632282,6633312,6634594,6635619,6636900,6638183,6639464,6641770,6648962,6650756,6651782,6652807,6654346,6655376,6656658,6657939,6659476,6660245,6661526,6663832,6665114,6666400,6667682,6668963,6670500,6671782,6673063,6674344,6676395]
theorem family21Shape0Accepted : family21Shape0Rows.all (fun z=>family21Shape0.accept family21 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family22Prefix : List Projected.Edge := [(1,0,8),(5,0,8),(6,1,7)]
private def family22Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family22Prefix 2 10 3
def family22 : Sibling.Group := ⟨family22Prefix,3,2,10,family22Caps⟩
theorem family22Valid : family22.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family22Shape0 : Sibling.KeyShape := ⟨[(1,0,8),(6,1,7)],[(5,0,8)],28659246217480,4194304⟩
theorem family22Shape0Valid : family22Shape0.valid family22 10=true := by kernel_check_true
def family22Shape0Rows : List Nat := [10586388,10587413,10588182,10589207,10591537,10598962,10604596,10605877,10606646,10607415,10608185,10608954,10609473,10616898,10621507,10622533,10623302,10623815,10624585,10625098,10625617,10633298,10638163,10638676,10639702,10640727,10641753,10642778,10650978,10656099,10657124,10658405,10659689,10660458,10675060,10677110,10678136,10678649,10693763,10696325,10699143,10700681,10702218,10703505,10716563,10718869,10720919,10722202,10723233,10730914,10736547,10739109,10741415,10742441,10743467]
theorem family22Shape0Accepted : family22Shape0Rows.all (fun z=>family22Shape0.accept family22 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family23Prefix : List Projected.Edge := [(1,0,4),(5,0,8),(6,1,2)]
private def family23Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family23Prefix 2 10 3
def family23 : Sibling.Group := ⟨family23Prefix,3,2,10,family23Caps⟩
theorem family23Valid : family23.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family23Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,2),(5,0,8)],28662541320452,2048⟩
theorem family23Shape0Valid : family23Shape0.valid family23 10=true := by kernel_check_true
def family23Shape0Rows : List Nat := [10757908,10758170,10758450,10758721,10758978,10759235,10759494,10759753,10760010,10760273,10760530,10760787,10761044,10761302,10761561,10761818,10762082,10762339,10762601,10762858,10763121,10763378,10763635,10763892,10764149,10764406,10764664,10764921,10765178,10765699,10766213,10766729,10766986,10767507,10768280,10768538,10768801,10769058,10769315,10769829,10770343,10770600,10770857,10771115]
theorem family23Shape0Accepted : family23Shape0Rows.all (fun z=>family23Shape0.accept family23 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
def family23Shape1 : Sibling.KeyShape := ⟨[(1,0,4)],[(5,0,8),(6,1,2)],30946348237060,2048⟩
theorem family23Shape1Valid : family23Shape1.valid family23 10=true := by kernel_check_true
def family23Shape1Rows : List Nat := [11889170,11889431,11889718,11889975,11890234,11890501,11890775,11891044,11891301,11891559,11891861]
theorem family23Shape1Accepted : family23Shape1Rows.all (fun z=>family23Shape1.accept family23 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family24Prefix : List Projected.Edge := [(1,0,4),(5,0,8),(6,1,6)]
private def family24Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family24Prefix 2 10 3
def family24 : Sibling.Group := ⟨family24Prefix,3,2,10,family24Caps⟩
theorem family24Valid : family24.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family24Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,6),(5,0,8)],28662558097668,2048⟩
theorem family24Shape0Valid : family24Shape0.valid family24 10=true := by kernel_check_true
def family24Shape0Rows : List Nat := [10812180,10812442,10812722,10812993,10813250,10813507,10813766,10814025,10814282,10814545,10814802,10815059,10815316,10815574,10815833,10816090,10816354,10816611,10816873,10817130,10817393,10817650,10817907,10818164,10818421,10818678,10818936,10819193,10819450,10819971,10820485,10821001,10821258,10821779,10822552,10822810,10823073,10823330,10823587,10824101,10824615,10824872,10825129,10825387]
theorem family24Shape0Accepted : family24Shape0Rows.all (fun z=>family24Shape0.accept family24 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
def family24Shape1 : Sibling.KeyShape := ⟨[(1,0,4)],[(5,0,8),(6,1,6)],30980707975428,2048⟩
theorem family24Shape1Valid : family24Shape1.valid family24 10=true := by kernel_check_true
def family24Shape1Rows : List Nat := [12099090,12099351,12099638,12099895,12100154,12100421,12100695,12100964,12101221,12101479,12101781]
theorem family24Shape1Accepted : family24Shape1Rows.all (fun z=>family24Shape1.accept family24 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family25Prefix : List Projected.Edge := [(1,0,5),(6,1,7)]
private def family25Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family25Prefix 3 10 2
def family25 : Sibling.Group := ⟨family25Prefix,2,3,10,family25Caps⟩
theorem family25Valid : family25.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family25Shape0 : Sibling.KeyShape := ⟨[(1,0,5),(6,1,7)],[],10740611333,4194304⟩
theorem family25Shape0Valid : family25Shape0.valid family25 10=true := by kernel_check_true
def family25Shape0Rows : List Nat := [779779,790288,837650,909844,934677,984343,1031704,1058074,1126688,1127971,1129508,1133351,1134632,1135913,1137194,1139776,1141058,1143877,1145158,1146439,1149001,1150282,1151568,1154131,1160793,1163360,1164642,1167460,1170023,1171304,1172585,1173866,1175152,1176434,1179252,1180533,1183096,1185658,1186944,1188226,1189507,1191044,1194887,1196169,1197450,1198736,1201299,1204117,1209242,1210528,1213091,1215909,1221033,1222315]
theorem family25Shape0Accepted : family25Shape0Rows.all (fun z=>family25Shape0.accept family25 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family26Prefix : List Projected.Edge := [(1,0,5),(6,1,10)]
private def family26Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family26Prefix 2 11 3
def family26 : Sibling.Group := ⟨family26Prefix,3,2,11,family26Caps⟩
theorem family26Valid : family26.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family26Shape0 : Sibling.KeyShape := ⟨[(1,0,5),(6,1,10)],[],11814359301,4194304⟩
theorem family26Shape0Valid : family26Shape0.valid family26 10=true := by kernel_check_true
def family26Shape0Rows : List Nat := [3656980,3678998,3700760,3711769,3737393,3768884,3779893,3790902,3801911,3812920,3823929,3834938,3836475,3847489,3900998,3912007,3923016,3957841,3989331,4000340,4011350,4022359,4033368,4044377,4055386,4056923,4067937,4110436,4132455,4143464,4226420,4248438,4259448,4295297,4408209,4439699,4450708,4461717,4472726,4494744,4505754,4507291,4518305,4566692,4588710,4610728,4632747,4634289,4643764,4646838,4648375,4649912,4652986,4654524]
theorem family26Shape0Accepted : family26Shape0Rows.all (fun z=>family26Shape0.accept family26 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family27Prefix : List Projected.Edge := [(1,0,6),(6,1,10)]
private def family27Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family27Prefix 2 11 7
def family27 : Sibling.Group := ⟨family27Prefix,7,2,11,family27Caps⟩
theorem family27Valid : family27.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family27Shape0 : Sibling.KeyShape := ⟨[(1,0,6),(6,1,10)],[],16109326598,4194304⟩
theorem family27Shape0Valid : family27Shape0.valid family27 10=true := by kernel_check_true
def family27Shape0Rows : List Nat := [6106387,6112790,6115607,6118938,6119195,6122019,6125093,6129702,6130983,6132008,6135337,6138154,6138411,6139698,6140725,6145078,6146360,6147641,6148666,6148923,6150978,6154307,6164807,6170185,6173514,6173771,6187633,6189426,6192243,6193268,6201718,6207097,6209914,6210171,6230418,6231443,6239895,6241946,6242203,6244001,6245794,6248611,6249636,6260903,6265513,6267819,6268081,6268338,6268595,6268852,6271159,6271673,6271930,6272188]
theorem family27Shape0Accepted : family27Shape0Rows.all (fun z=>family27Shape0.accept family27 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family28Prefix : List Projected.Edge := [(1,0,3),(6,1,10)]
private def family28Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family28Prefix 2 11 3
def family28 : Sibling.Group := ⟨family28Prefix,3,2,11,family28Caps⟩
theorem family28Valid : family28.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family28Shape0 : Sibling.KeyShape := ⟨[(1,0,3),(6,1,10)],[],11814359299,4194304⟩
theorem family28Shape0Valid : family28Shape0.valid family28 10=true := by kernel_check_true
def family28Shape0Rows : List Nat := [3656724,3678742,3700504,3711513,3737137,3768628,3779637,3790646,3801655,3812664,3823673,3834682,3836219,3847233,3900742,3911751,3922760,3957585,3989075,4000084,4011094,4022103,4033112,4044121,4055130,4056667,4067681,4110180,4132199,4143208,4226164,4248182,4259192,4407953,4439443,4450452,4461461,4472470,4494488,4505498,4507035,4518049,4566436,4588454,4599463,4610472,4632491,4643508,4646582,4648119,4649656,4652730,4654268]
theorem family28Shape0Accepted : family28Shape0Rows.all (fun z=>family28Shape0.accept family28 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family29Prefix : List Projected.Edge := [(1,0,6),(3,0,2),(6,1,7)]
private def family29Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family29Prefix 2 10 5
def family29 : Sibling.Group := ⟨family29Prefix,5,2,10,family29Caps⟩
theorem family29Valid : family29.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family29Shape0 : Sibling.KeyShape := ⟨[(1,0,6),(6,1,7),(3,0,2)],[],28590535129350,8589934592⟩
theorem family29Shape0Valid : family29Shape0.valid family29 10=true := by kernel_check_true
def family29Shape0Rows : List Nat := [8747522,10049800,11421459,11424021,11426583,11453209,11454234,11457059,11460389,11463719,11495985,11497780,11499061,11500342,11501623,11528249,11529530,11532355,11534405,11536454,11537735,11565641,11567690,11569233,11571027,11572308,11573590,11574871,11601497,11602778,11605603,11607652,11608933,11610983,11638889,11640938,11642481,11644530,11647860,11651190,11680633,11685266,11686291,11688853,11691415,11719834,11721121,11722402,11723683,11727013,11730343,11760809,11762859]
theorem family29Shape0Accepted : family29Shape0Rows.all (fun z=>family29Shape0.accept family29 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family30Prefix : List Projected.Edge := [(1,0,7),(3,0,2),(6,1,7)]
private def family30Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family30Prefix 2 10 2
def family30 : Sibling.Group := ⟨family30Prefix,2,2,10,family30Caps⟩
theorem family30Valid : family30.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family30Shape0 : Sibling.KeyShape := ⟨[(1,0,7),(6,1,7)],[(3,0,2)],24208586356999,4194304⟩
theorem family30Shape0Valid : family30Shape0.valid family30 10=true := by kernel_check_true
def family30Shape0Rows : List Nat := [6557955,6561544,6563338,6605347,6606116,6607911,6608680,6610218,6611520,6612802,6614083,6615110,6616391,6617672,6618953,6620234,6621520,6622802,6624083,6625620,6626902,6628183,6629208,6630489,6631770,6632800,6634082,6635363,6636388,6637671,6638952,6640233,6641258,6643058,6643827,6645880,6647162,6656146,6658964,6661014,6662295,6663320,6664602,6665888,6667170,6668451,6669988,6671270,6672551,6673832,6675113,6675883]
theorem family30Shape0Accepted : family30Shape0Rows.all (fun z=>family30Shape0.accept family30 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family31Prefix : List Projected.Edge := [(1,0,4),(5,0,2),(6,1,7)]
private def family31Caps := book_nat% SiblingCandidates.propose 10 2 ClassNumbers.base8227 family31Prefix 2 10 3
def family31 : Sibling.Group := ⟨family31Prefix,3,2,10,family31Caps⟩
theorem family31Valid : family31.valid 10 2 ClassNumbers.base8227=true := by kernel_check_true
def family31Shape0 : Sibling.KeyShape := ⟨[(1,0,4)],[(6,1,7),(5,0,2)],28611022684420,2048⟩
theorem family31Shape0Valid : family31Shape0.valid family31 10=true := by kernel_check_true
def family31Shape0Rows : List Nat := [8891412,8891674,8891954,8892225,8892482,8892739,8892998,8893257,8893514,8893777,8894034,8894291,8894548,8894806,8895065,8895322,8895586,8895843,8896105,8896362,8896625,8897139,8897396,8897653,8897910,8898168,8898425,8898682,8898946,8899203,8899460,8899717,8899974,8900233,8900490,8901011,8901268,8901526,8901784,8902042,8902305,8902562,8902819,8903076,8903333,8903590,8903847,8904104,8904361,8904619]
theorem family31Shape0Accepted : family31Shape0Rows.all (fun z=>family31Shape0.accept family31 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
def family31Shape1 : Sibling.KeyShape := ⟨[(1,0,4)],[(5,0,2),(6,1,7)],30989272744196,2048⟩
theorem family31Shape1Valid : family31Shape1.valid family31 10=true := by kernel_check_true
def family31Shape1Rows : List Nat := [12138248]
theorem family31Shape1Accepted : family31Shape1Rows.all (fun z=>family31Shape1.accept family31 PriceData.ledger8227 ((0+z/256)%PriceData.ledger8227.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true

end Levine.BookPair.Verified.Orbit8227
