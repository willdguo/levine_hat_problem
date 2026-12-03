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

private def family32Prefix : List Projected.Edge := [(2,0,2),(3,0,3),(4,0,8)]
private def family32Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family32Prefix 2 9 1
def family32 : Sibling.Group := ⟨family32Prefix,1,2,9,family32Caps⟩
theorem family32Valid : family32.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family32Shape0 : Sibling.KeyShape := ⟨[],[(2,0,2),(3,0,3),(4,0,8)],26460233404672,1⟩
theorem family32Shape0Valid : family32Shape0.valid family32 9=true := by kernel_check_true
def family32Shape0Rows : List Nat := [11689985,11690756,11691013,11691270,11691784,11692041,11692321,11692579,11692836,11693093,11693350,11693607,11693864,11694121,11696449,11696706,11697221,11697478,11697992,11698249,11698513,11698770,11699284,11699542,11700056,11700313,11700577,11700834,11701091,11701348,11701605,11701863,11702120,11702377,11704705,11704962,11705476,11705733,11705990,11706505,11706769,11707026,11707540,11707797,11708054,11708568,11708826]
theorem family32Shape0Accepted : family32Shape0Rows.all (fun z=>family32Shape0.accept family32 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family33Prefix : List Projected.Edge := [(2,0,2),(3,0,3),(4,0,9)]
private def family33Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family33Prefix 2 10 1
def family33 : Sibling.Group := ⟨family33Prefix,1,2,10,family33Caps⟩
theorem family33Valid : family33.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family33Shape0 : Sibling.KeyShape := ⟨[],[(2,0,2),(3,0,3),(4,0,9)],26468823339264,1⟩
theorem family33Shape0Valid : family33Shape0.valid family33 9=true := by kernel_check_true
def family33Shape0Rows : List Nat := [12137473,12138244,12138501,12138758,12139272,12139529,12139809,12140067,12140324,12140581,12140838,12141095,12141352,12141609,12143937,12144194,12144709,12144966,12145480,12145737,12146001,12146258,12146772,12147030,12147544,12147801,12148065,12148322,12148579,12148836,12149093,12149351,12149608,12149865,12152193,12152450,12152964,12153221,12153478,12153993,12154257,12154514,12155028,12155285,12155542,12156056,12156314]
theorem family33Shape0Accepted : family33Shape0Rows.all (fun z=>family33Shape0.accept family33 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family34Prefix : List Projected.Edge := [(2,0,2),(3,0,3),(4,0,4),(5,0,1)]
private def family34Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family34Prefix 2 9 1
def family34 : Sibling.Group := ⟨family34Prefix,1,2,9,family34Caps⟩
theorem family34Valid : family34.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family34Shape0 : Sibling.KeyShape := ⟨[],[(2,0,2),(3,0,3),(4,0,4),(5,0,1)],58573221029482752,1⟩
theorem family34Shape0Valid : family34Shape0.valid family34 9=true := by kernel_check_true
def family34Shape0Rows : List Nat := [14242562,14243076,14243333,14243590,14244104,14244641,14244899,14245156,14245413,14245670,14245927,14246184,14246441,14248769,14249026,14249541,14249798,14250312,14250569,14250833,14251090,14251604,14251862,14252376,14252633,14252897,14253154,14253411,14253668,14253925,14254183,14254440,14254697,14257025,14257282,14257796,14258053,14258310,14258825,14259089,14259346,14259860,14260117,14260374,14260888,14261146]
theorem family34Shape0Accepted : family34Shape0Rows.all (fun z=>family34Shape0.accept family34 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family35Prefix : List Projected.Edge := [(2,0,2),(3,0,3),(4,0,4),(5,0,4)]
private def family35Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family35Prefix 2 9 1
def family35 : Sibling.Group := ⟨family35Prefix,1,2,9,family35Caps⟩
theorem family35Valid : family35.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family35Shape0 : Sibling.KeyShape := ⟨[],[(2,0,2),(3,0,3),(4,0,4),(5,0,4)],58625997587616000,1⟩
theorem family35Shape0Valid : family35Shape0.valid family35 9=true := by kernel_check_true
def family35Shape0Rows : List Nat := [16431362,16431876,16432133,16432390,16432904,16433441,16433699,16433956,16434213,16434470,16434727,16434984,16435241,16437569,16437826,16438341,16438598,16439112,16439369,16439633,16439890,16440404,16440662,16441176,16441433,16441697,16441954,16442211,16442468,16442725,16442983,16443240,16443497,16445825,16446082,16446596,16446853,16447110,16447625,16447889,16448146,16448660,16448917,16449174,16449688,16449946]
theorem family35Shape0Accepted : family35Shape0Rows.all (fun z=>family35Shape0.accept family35 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family36Prefix : List Projected.Edge := [(1,0,9),(3,0,1)]
private def family36Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family36Prefix 2 10 2
def family36 : Sibling.Group := ⟨family36Prefix,2,2,10,family36Caps⟩
theorem family36Valid : family36.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family36Shape0 : Sibling.KeyShape := ⟨[(1,0,9)],[(3,0,1)],11816403209,2048⟩
theorem family36Shape0Valid : family36Shape0.valid family36 9=true := by kernel_check_true
def family36Shape0Rows : List Nat := [955137,974082,995075,1089800,1108745,1125642,1132306,1136915,1139220,1148440,1151002,1155377,1159730,1165876,1175096,1177401,1177914,1180481,1183810,1190211,1192517,1194822,1197639,1199944,1202249,1203018,1279873,1283714,1288323,1290628,1299849,1300106,1302417,1304978,1311379,1313684,1322904,1325210,1325729,1326242,1327267,1327524,1328552,1328809,1329067]
theorem family36Shape0Accepted : family36Shape0Rows.all (fun z=>family36Shape0.accept family36 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family37Prefix : List Projected.Edge := [(1,0,1),(2,0,2),(3,0,3),(5,0,1)]
private def family37Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family37Prefix 2 9 4
def family37 : Sibling.Group := ⟨family37Prefix,4,2,9,family37Caps⟩
theorem family37Valid : family37.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family37Shape0 : Sibling.KeyShape := ⟨[(1,0,1),(2,0,2),(3,0,3)],[(5,0,1)],58573186669744385,8589934592⟩
theorem family37Shape0Valid : family37Shape0.valid family37 9=true := by kernel_check_true
def family37Shape0Rows : List Nat := [14058241,14110722,14510853,14544134,14612488,14657289,14719762,14720276,14725141,14725398,14725912,14726169,14726433,14726691,14726948,14731813,14732070,14732327,14732584,14732841,14739793,14740050,14741076,14747478,14747992,14748249,14748513,14748770,14749027,14749796,14756197,14756455,14756712,14756969,14765953,14766210,14766724,14771593,14771857,14772114,14773396,14780565,14780822,14781336,14781594]
theorem family37Shape0Accepted : family37Shape0Rows.all (fun z=>family37Shape0.accept family37 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family38Prefix : List Projected.Edge := [(1,0,1),(3,0,3),(4,0,4),(5,0,5)]
private def family38Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family38Prefix 2 9 2
def family38 : Sibling.Group := ⟨family38Prefix,2,2,9,family38Caps⟩
theorem family38Valid : family38.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family38Shape0 : Sibling.KeyShape := ⟨[(1,0,1)],[(3,0,3),(4,0,4),(5,0,5)],58643589773656321,2048⟩
theorem family38Shape0Valid : family38Shape0.valid family38 9=true := by kernel_check_true
def family38Shape0Rows : List Nat := [17244674,17276934,17285640,17289993,17295122,17298963,17299220,17299734,17300248,17300505,17300785,17301042,17304116,17304630,17305144,17305401,17305921,17306178,17308995,17309253,17309510,17309767,17310024,17310281,17314657,17314914,17317987,17318244,17318501,17319015,17319272,17319529,17324417,17324674,17326979,17327236,17327750,17328265,17328529,17328786,17332627,17332884,17333398,17333912,17334170]
theorem family38Shape0Accepted : family38Shape0Rows.all (fun z=>family38Shape0.accept family38 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family39Prefix : List Projected.Edge := [(2,0,2)]
private def family39Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family39Prefix 2 9 1
def family39 : Sibling.Group := ⟨family39Prefix,1,2,9,family39Caps⟩
theorem family39Valid : family39.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family39Shape0 : Sibling.KeyShape := ⟨[],[(2,0,2)],5247232,1⟩
theorem family39Shape0Valid : family39Shape0.valid family39 9=true := by kernel_check_true
def family39Shape0Rows : List Nat := [245249,245763,246020,247048,247305,247570,247827,248084,249112,249369,249632,249889,250147,250404,251432,251689,251952,252209,252466,252724,253752,254009,254272,254529,254786,255043,255301,255558,255815,256072,256329,263552,263809,264066,264323,264580,265609,265872,266129,266386,266643,266900,267928,268186]
theorem family39Shape0Accepted : family39Shape0Rows.all (fun z=>family39Shape0.accept family39 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family40Prefix : List Projected.Edge := [(2,4,2)]
private def family40Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family40Prefix 2 9 1
def family40 : Sibling.Group := ⟨family40Prefix,1,2,9,family40Caps⟩
theorem family40Valid : family40.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family40Shape0 : Sibling.KeyShape := ⟨[],[(2,4,2)],5378304,1⟩
theorem family40Shape0Valid : family40Shape0.valid family40 9=true := by kernel_check_true
def family40Shape0Rows : List Nat := [550209,550723,550981,551238,551495,551752,552009,552273,552787,553044,553302,553559,553816,554073,554851,555108,555365,555623,555880,556137,556401,556915,557172,557429,557686,557944,558201,558465,558722,558979,559236,559493,559750,560007,560265,560529,560786,561043,561300,561557,561814,562071,562328,562586]
theorem family40Shape0Accepted : family40Shape0Rows.all (fun z=>family40Shape0.accept family40 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true
private def family41Prefix : List Projected.Edge := [(1,0,1),(2,0,2),(3,0,3),(5,0,4)]
private def family41Caps := book_nat% SiblingCandidates.propose 9 1 ClassNumbers.base8131 family41Prefix 2 9 4
def family41 : Sibling.Group := ⟨family41Prefix,4,2,9,family41Caps⟩
theorem family41Valid : family41.valid 9 1 ClassNumbers.base8131=true := by kernel_check_true
def family41Shape0 : Sibling.KeyShape := ⟨[(1,0,1),(2,0,2),(3,0,3)],[(5,0,4)],58625963227877633,8589934592⟩
theorem family41Shape0Valid : family41Shape0.valid family41 9=true := by kernel_check_true
def family41Shape0Rows : List Nat := [16699653,16732934,16801288,16846089,16908562,16909076,16913941,16914198,16914712,16914969,16915233,16915491,16915748,16920613,16920870,16921127,16921384,16921641,16928593,16928850,16929876,16936278,16936792,16937049,16937313,16937570,16937827,16938596,16944997,16945255,16945512,16945769,16954753,16955010,16955524,16960393,16960657,16960914,16962196,16969365,16969622,16970136,16970394]
theorem family41Shape0Accepted : family41Shape0Rows.all (fun z=>family41Shape0.accept family41 PriceData.ledger8131 ((0+z/256)%PriceData.ledger8131.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true

end Levine.BookPair.Verified.Orbit8131
