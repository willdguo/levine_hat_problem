import Levine.BookPairClassNumbers.Part065
import Levine.BookPairNumerals
import Levine.BookPairPriceData.Part065
import Levine.BookPairProgress.SiblingCandidates
import Levine.BookPairSiblingKeyMachine
import Levine.Quotient.CensusBoolean

namespace Levine.BookPair.Verified.Orbit8131
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def family16Prefix : List Projected.Edge := [(1,0,1),(3,0,1),(4,0,4)]
private def family16Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family16Prefix 2 9 2
def family16 : Sibling.Group := ⟨family16Prefix,2,2,9,family16Caps⟩
theorem family16Valid : family16.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family16Shape0 : Sibling.KeyShape := ⟨[(1,0,1)],[(3,0,1),(4,0,4)],26425865273601,2048⟩
theorem family16Shape0Valid : family16Shape0.valid family16 9=true := by kernel_check_true
def family16Shape0Rows : List Nat := [8435457,8461572,8465925,8470278,8474631,8478984,8483337,8488210,8490515,8490772,8491285,8491798,8492311,8492824,8493081,8493361,8493618,8496436,8496693,8496950,8497207,8497464,8497721,8497986,8500291,8500549,8500806,8501063,8501320,8501577,8501842,8504147,8504404,8504662,8504919,8505176,8505433,8505698,8508003,8508260,8508517,8508775,8509032,8509289,8509554,8511859,8512116,8512373,8512630,8512888,8513145,8513410,8515715,8515972,8516229,8516486,8516743,8517001,8517265,8517522,8519827,8520084,8520341,8520598,8520855,8521112,8521370]
theorem family16Shape0Accepted : family16Shape0Rows.all (fun z=>family16Shape0.accept family16 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family17Prefix : List Projected.Edge := [(2,0,8),(3,0,3),(4,0,4)]
private def family17Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family17Prefix 2 9 1
def family17 : Sibling.Group := ⟨family17Prefix,1,2,9,family17Caps⟩
theorem family17Valid : family17.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family17Shape0 : Sibling.KeyShape := ⟨[],[(2,0,8),(3,0,3),(4,0,4)],26425873678592,1⟩
theorem family17Shape0Valid : family17Shape0.valid family17 9=true := by kernel_check_true
def family17Shape0Rows : List Nat := [8743176,8743433,8743713,8743971,8744228,8744485,8744742,8744999,8745256,8745513,8745777,8746034,8746292,8746549,8746806,8747063,8747320,8747577,8747841,8748098,8748355,8748613,8748870,8749127,8749384,8749641,8749905,8750162,8750419,8750676,8750934,8751191,8751448,8751705,8751969,8752226,8752483,8752740,8752997,8753255,8753512,8753769,8754033,8754290,8754547,8754804,8755061,8755318,8755576,8755833,8756097,8756354,8756611,8756868,8757125,8757382,8757639,8757897,8758161,8758418,8758675,8758932,8759189,8759446,8759703,8759960,8760218]
theorem family17Shape0Accepted : family17Shape0Rows.all (fun z=>family17Shape0.accept family17 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family18Prefix : List Projected.Edge := [(2,0,9),(3,0,3),(4,0,4)]
private def family18Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family18Prefix 2 10 1
def family18 : Sibling.Group := ⟨family18Prefix,1,2,10,family18Caps⟩
theorem family18Valid : family18.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family18Shape0 : Sibling.KeyShape := ⟨[],[(2,0,9),(3,0,3),(4,0,4)],26425873680640,1⟩
theorem family18Shape0Valid : family18Shape0.valid family18 9=true := by kernel_check_true
def family18Shape0Rows : List Nat := [8762377,8762657,8762915,8763172,8763429,8763686,8763943,8764200,8764457,8764721,8764978,8765236,8765493,8765750,8766007,8766264,8766521,8766785,8767042,8767299,8767557,8767814,8768071,8768328,8768585,8768849,8769106,8769363,8769620,8769878,8770135,8770392,8770649,8770913,8771170,8771427,8771684,8771941,8772199,8772456,8772713,8772977,8773234,8773491,8773748,8774005,8774262,8774520,8774777,8775041,8775298,8775555,8775812,8776069,8776326,8776583,8776841,8777105,8777362,8777619,8777876,8778133,8778390,8778647,8778904,8779162]
theorem family18Shape0Accepted : family18Shape0Rows.all (fun z=>family18Shape0.accept family18 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family19Prefix : List Projected.Edge := [(2,0,2),(3,0,3),(4,0,4),(5,0,6)]
private def family19Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family19Prefix 2 9 1
def family19 : Sibling.Group := ⟨family19Prefix,1,2,9,family19Caps⟩
theorem family19Valid : family19.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family19Shape0 : Sibling.KeyShape := ⟨[],[(2,0,2),(3,0,3),(4,0,4),(5,0,6)],58661181959704832,1⟩
theorem family19Shape0Valid : family19Shape0.valid family19 9=true := by kernel_check_true
def family19Shape0Rows : List Nat := [18129955,18130212,18130469,18130726,18130983,18131240,18131497,18132018,18132276,18132533,18132790,18133047,18133304,18133561,18134082,18134339,18134597,18134854,18135111,18135368,18135625,18136146,18136403,18136660,18136918,18137175,18137432,18137689,18138210,18138467,18138724,18138981,18139239,18139496,18139753,18140274,18140531,18140788,18141045,18141302,18141560,18141817,18142338,18142595,18142852,18143109,18143366,18143623,18143881,18144402,18144659,18144916,18145173,18145430,18145687,18145944,18146202]
theorem family19Shape0Accepted : family19Shape0Rows.all (fun z=>family19Shape0.accept family19 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family20Prefix : List Projected.Edge := [(1,0,1),(2,0,2),(4,0,4),(5,0,6)]
private def family20Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family20Prefix 2 9 3
def family20 : Sibling.Group := ⟨family20Prefix,3,2,9,family20Caps⟩
theorem family20Valid : family20.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family20Shape0 : Sibling.KeyShape := ⟨[(1,0,1),(2,0,2)],[(4,0,4),(5,0,6)],58661181947121921,4194304⟩
theorem family20Shape0Valid : family20Shape0.valid family20 9=true := by kernel_check_true
def family20Shape0Rows : List Nat := [18341906,18347028,18347285,18347542,18347799,18348056,18348313,18348577,18353700,18353957,18354214,18354471,18354728,18354985,18355265,18355522,18360133,18360390,18360647,18360904,18361161,18361425,18361682,18366292,18366550,18366807,18367064,18367321,18367585,18367842,18372452,18372709,18372967,18373224,18373481,18373745,18374002,18379124,18379381,18379638,18379896,18380153,18380417,18380674,18385284,18385541,18385798,18386055,18386313,18386577,18386834,18391956,18392213,18392470,18392727,18392984,18393242]
theorem family20Shape0Accepted : family20Shape0Rows.all (fun z=>family20Shape0.accept family20 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family21Prefix : List Projected.Edge := [(1,0,1),(3,0,3),(4,0,4),(5,0,8)]
private def family21Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family21Prefix 2 9 2
def family21 : Sibling.Group := ⟨family21Prefix,2,2,9,family21Caps⟩
theorem family21Valid : family21.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family21Shape0 : Sibling.KeyShape := ⟨[(1,0,1)],[(3,0,3),(4,0,4),(5,0,8)],58696366331789569,2048⟩
theorem family21Shape0Valid : family21Shape0.valid family21 9=true := by kernel_check_true
def family21Shape0Rows : List Nat := [19639315,19639572,19639829,19640086,19640343,19640600,19640857,19641137,19643700,19643957,19644214,19644471,19644728,19644985,19645249,19647811,19648069,19648326,19648583,19648840,19649097,19649361,19651923,19652180,19652438,19652695,19652952,19653209,19653473,19656291,19656548,19656805,19657063,19657320,19657577,19657841,19660403,19660660,19660917,19661174,19661432,19661689,19661953,19664515,19664772,19665029,19665286,19665543,19665801,19666065,19668883,19669140,19669397,19669654,19669911,19670168,19670426]
theorem family21Shape0Accepted : family21Shape0Rows.all (fun z=>family21Shape0.accept family21 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family22Prefix : List Projected.Edge := [(1,0,1),(3,0,3),(4,0,4),(5,0,9)]
private def family22Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family22Prefix 2 10 2
def family22 : Sibling.Group := ⟨family22Prefix,2,2,10,family22Caps⟩
theorem family22Valid : family22.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family22Shape0 : Sibling.KeyShape := ⟨[(1,0,1)],[(3,0,3),(4,0,4),(5,0,9)],58713958517833985,2048⟩
theorem family22Shape0Valid : family22Shape0.valid family22 9=true := by kernel_check_true
def family22Shape0Rows : List Nat := [20393747,20394004,20394261,20394518,20394775,20395032,20395289,20395569,20398132,20398389,20398646,20398903,20399160,20399417,20399681,20402243,20402501,20402758,20403015,20403272,20403529,20403793,20406355,20406612,20406870,20407127,20407384,20407641,20407905,20410979,20411236,20411493,20411751,20412008,20412265,20412529,20415091,20415348,20415605,20415862,20416120,20416377,20416641,20419203,20419460,20419717,20419974,20420231,20420489,20420753,20423827,20424084,20424341,20424598,20424855,20425112,20425370]
theorem family22Shape0Accepted : family22Shape0Rows.all (fun z=>family22Shape0.accept family22 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family23Prefix : List Projected.Edge := [(1,0,1),(3,0,3),(4,0,4),(5,0,6)]
private def family23Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family23Prefix 2 9 2
def family23 : Sibling.Group := ⟨family23Prefix,2,2,9,family23Caps⟩
theorem family23Valid : family23.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family23Shape0 : Sibling.KeyShape := ⟨[(1,0,1)],[(3,0,3),(4,0,4),(5,0,6)],58661181959700737,2048⟩
theorem family23Shape0Valid : family23Shape0.valid family23 9=true := by kernel_check_true
def family23Shape0Rows : List Nat := [18180115,18180372,18180629,18180886,18181143,18181400,18181657,18184500,18184757,18185014,18185271,18185528,18185785,18186049,18188611,18188869,18189126,18189383,18189640,18189897,18190161,18192723,18192980,18193238,18193495,18193752,18194009,18194273,18197091,18197348,18197605,18197863,18198120,18198377,18198641,18201203,18201460,18201974,18202232,18202489,18202753,18205315,18205572,18205829,18206086,18206343,18206601,18206865,18209683,18209940,18210197,18210454,18210711,18210968,18211226]
theorem family23Shape0Accepted : family23Shape0Rows.all (fun z=>family23Shape0.accept family23 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family24Prefix : List Projected.Edge := [(2,0,8),(3,0,4)]
private def family24Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family24Prefix 2 9 1
def family24 : Sibling.Group := ⟨family24Prefix,1,2,9,family24Caps⟩
theorem family24Valid : family24.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family24Shape0 : Sibling.KeyShape := ⟨[],[(2,0,8),(3,0,4)],11829002496,1⟩
theorem family24Shape0Valid : family24Shape0.valid family24 9=true := by kernel_check_true
def family24Shape0Rows : List Nat := [2324744,2325001,2325281,2325539,2327345,2327602,2328888,2329409,2329666,2329923,2330181,2330438,2330695,2330952,2331209,2331473,2331730,2331987,2332244,2332502,2332759,2333016,2333273,2333537,2333794,2334051,2334308,2334565,2334823,2335080,2335337,2335601,2335858,2336115,2336372,2336629,2337144,2337401,2337665,2337922,2338179,2338436,2338693,2338950,2339207,2339465,2339729,2339986,2340243,2340500,2340757,2341271,2341528,2341786]
theorem family24Shape0Accepted : family24Shape0Rows.all (fun z=>family24Shape0.accept family24 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family25Prefix : List Projected.Edge := [(2,0,9),(3,0,4)]
private def family25Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family25Prefix 2 10 1
def family25 : Sibling.Group := ⟨family25Prefix,1,2,10,family25Caps⟩
theorem family25Valid : family25.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family25Shape0 : Sibling.KeyShape := ⟨[],[(2,0,9),(3,0,4)],11829004544,1⟩
theorem family25Shape0Valid : family25Shape0.valid family25 9=true := by kernel_check_true
def family25Shape0Rows : List Nat := [2343945,2344225,2344483,2345768,2346289,2346546,2347832,2348089,2348353,2348610,2348867,2349125,2349382,2349639,2349896,2350153,2350417,2350674,2350931,2351188,2351446,2351703,2351960,2352217,2352481,2352738,2352995,2353252,2353509,2353767,2354024,2354281,2354545,2354802,2355059,2355316,2355573,2356088,2356345,2356609,2356866,2357123,2357380,2357637,2357894,2358151,2358409,2358673,2358930,2359187,2359701,2360215,2360472,2360730]
theorem family25Shape0Accepted : family25Shape0Rows.all (fun z=>family25Shape0.accept family25 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family26Prefix : List Projected.Edge := [(2,0,2),(3,0,3),(4,0,4)]
private def family26Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family26Prefix 2 9 1
def family26 : Sibling.Group := ⟨family26Prefix,1,2,9,family26Caps⟩
theorem family26Valid : family26.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family26Shape0 : Sibling.KeyShape := ⟨[],[(2,0,2),(3,0,3),(4,0,4)],26425873666304,1⟩
theorem family26Shape0Valid : family26Shape0.valid family26 9=true := by kernel_check_true
def family26Shape0Rows : List Nat := [8626945,8627716,8627973,8628230,8628744,8629001,8629266,8629780,8630037,8630294,8630808,8631065,8631329,8631587,8631844,8632101,8632358,8632615,8632872,8633129,8635457,8635714,8636229,8636486,8637000,8637257,8637521,8637778,8638292,8638550,8639064,8639321,8639585,8639842,8640099,8640356,8640613,8640871,8641128,8641385,8643713,8643970,8644484,8644741,8644998,8645513,8645777,8646034,8646548,8646805,8647062,8647576,8647834]
theorem family26Shape0Accepted : family26Shape0Rows.all (fun z=>family26Shape0.accept family26 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family27Prefix : List Projected.Edge := [(1,0,1),(2,0,2),(3,0,3),(5,0,6)]
private def family27Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family27Prefix 2 9 4
def family27 : Sibling.Group := ⟨family27Prefix,4,2,9,family27Caps⟩
theorem family27Valid : family27.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family27Shape0 : Sibling.KeyShape := ⟨[(1,0,1),(2,0,2),(3,0,3)],[(5,0,6)],58661147599966465,8589934592⟩
theorem family27Shape0Valid : family27Shape0.valid family27 9=true := by kernel_check_true
def family27Shape0Rows : List Nat := [18604818,18605075,18610197,18610454,18610711,18610968,18611225,18611489,18611747,18616869,18617126,18617383,18617640,18617897,18618161,18618418,18623541,18623798,18624055,18624312,18624569,18624849,18625106,18625363,18632534,18632791,18633048,18633305,18633569,18633826,18634083,18641253,18641768,18642025,18642289,18642546,18642803,18649973,18650230,18650488,18650745,18651009,18651266,18651523,18656649,18656913,18657170,18657427,18665621,18665878,18666135,18666392,18666650]
theorem family27Shape0Accepted : family27Shape0Rows.all (fun z=>family27Shape0.accept family27 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family28Prefix : List Projected.Edge := [(1,0,9),(2,0,2),(3,0,3),(4,0,4)]
private def family28Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family28Prefix 2 10 5
def family28 : Sibling.Group := ⟨family28Prefix,5,2,10,family28Caps⟩
theorem family28Valid : family28.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family28Shape0 : Sibling.KeyShape := ⟨[(1,0,9),(2,0,2),(3,0,3),(4,0,4)],[],58555628843438345,17592186044416⟩
theorem family28Shape0Valid : family28Shape0.valid family28 9=true := by kernel_check_true
def family28Shape0Rows : List Nat := [14244353,16433156,17246725,21263378,21275668,21374486,21386776,21392921,21397530,21400865,21407011,21413156,21511206,21517351,21524264,21530409,21535018,21675841,21682754,21786950,21799240,21809994,21813601,21819746,21825891,21832804,21930855,21937000,21943145,21947754,22087809,22092930,22103172,22178438,22189449,22194058,22197393,22203538,22215828,22326934,22339224,22346138,22350753,22351778,22353828,22381478,22383528,22384553,22385579]
theorem family28Shape0Accepted : family28Shape0Rows.all (fun z=>family28Shape0.accept family28 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family29Prefix : List Projected.Edge := [(2,0,6),(3,0,4)]
private def family29Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family29Prefix 2 9 1
def family29 : Sibling.Group := ⟨family29Prefix,1,2,9,family29Caps⟩
theorem family29Valid : family29.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family29Shape0 : Sibling.KeyShape := ⟨[],[(2,0,6),(3,0,4)],11828998400,1⟩
theorem family29Shape0Valid : family29Shape0.valid family29 9=true := by kernel_check_true
def family29Shape0Rows : List Nat := [2287393,2287651,2289457,2289714,2291521,2291778,2292035,2292807,2293064,2293321,2293585,2293842,2294099,2294356,2294614,2294871,2295128,2295385,2295649,2295906,2296163,2296420,2296677,2296935,2297192,2297449,2297713,2297970,2298227,2298484,2298741,2299256,2299513,2299777,2300034,2300291,2300548,2300805,2301062,2301319,2301577,2301841,2302098,2302355,2302612,2303383,2303640,2303898]
theorem family29Shape0Accepted : family29Shape0Rows.all (fun z=>family29Shape0.accept family29 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family30Prefix : List Projected.Edge := [(2,0,2),(3,0,3),(4,0,1)]
private def family30Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family30Prefix 2 9 1
def family30 : Sibling.Group := ⟨family30Prefix,1,2,9,family30Caps⟩
theorem family30Valid : family30.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family30Shape0 : Sibling.KeyShape := ⟨[],[(2,0,2),(3,0,3),(4,0,1)],26400103862528,1⟩
theorem family30Shape0Valid : family30Shape0.valid family30 9=true := by kernel_check_true
def family30Shape0Rows : List Nat := [7147266,7147780,7148037,7148294,7148808,7149065,7149345,7149603,7149860,7150117,7150374,7150631,7150888,7151145,7153473,7153730,7154245,7154502,7155016,7155273,7155537,7155794,7156308,7156566,7157080,7157337,7157601,7157858,7158115,7158372,7158629,7158887,7159144,7159401,7161729,7161986,7162500,7162757,7163014,7163529,7163793,7164050,7164564,7164821,7165078,7165592,7165850]
theorem family30Shape0Accepted : family30Shape0Rows.all (fun z=>family30Shape0.accept family30 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family31Prefix : List Projected.Edge := [(2,0,2),(3,0,3),(4,0,5)]
private def family31Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family31Prefix 2 9 1
def family31 : Sibling.Group := ⟨family31Prefix,1,2,9,family31Caps⟩
theorem family31Valid : family31.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family31Shape0 : Sibling.KeyShape := ⟨[],[(2,0,2),(3,0,3),(4,0,5)],26434463600896,1⟩
theorem family31Shape0Valid : family31Shape0.valid family31 9=true := by kernel_check_true
def family31Shape0Rows : List Nat := [10352386,10352900,10353157,10353414,10353928,10354185,10354465,10354723,10354980,10355237,10355494,10355751,10356008,10356265,10358593,10358850,10359365,10359622,10360136,10360393,10360657,10360914,10361428,10361686,10362200,10362457,10362721,10362978,10363235,10363492,10363749,10364007,10364264,10364521,10366849,10367106,10367620,10367877,10368134,10368649,10368913,10369170,10369684,10369941,10370198,10370712,10370970]
theorem family31Shape0Accepted : family31Shape0Rows.all (fun z=>family31Shape0.accept family31 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true

end Levine.BookPair.Verified.Orbit8131
