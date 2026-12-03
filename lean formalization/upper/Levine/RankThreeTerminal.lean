import Levine.RawPhysical.Tables

/-! Each change of coordinates matches the fifteen ordered edges of a
residual rank-three diagram against an entry in the published catalogue. -/
namespace Levine.RankThreeTerminal
open SpaceCensus.CensusTable

private structure Link where
  source : Terminal.Signature
  target : Fin 477
  move : RawPhysical.Move

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private def stars1 : List ℕ := [4,4,16,16,32,32,13515,19275,32640]
private def stars4 : List ℕ := [4,4,16,16,32,13515,19275,32672]
private def stars9 : List ℕ := [4,4,16,32,48,13515,19275,32640]
private def stars14 : List ℕ := [4,4,16,32,13515,19275,32688]
private def stars15 : List ℕ := [4,4,16,32,13515,19291,32672]
private def stars19 : List ℕ := [4,4,16,48,13515,19275,32672]
private def stars30 : List ℕ := [4,4,48,13515,19291,32672]
private def stars32 : List ℕ := [4,4,2008,13075,19619,30824]
private def stars37 : List ℕ := [4,16,20,32,13515,19275,32672]
private def stars41 : List ℕ := [4,16,32,52,13515,19275,32640]
private def stars46 : List ℕ := [4,16,32,13515,19275,32692]
private def stars47 : List ℕ := [4,16,32,13515,19279,32688]
private def stars48 : List ℕ := [4,16,32,13519,19291,32672]
private def stars51 : List ℕ := [4,16,36,48,13515,19275,32640]
private def stars58 : List ℕ := [4,16,36,13515,19275,32688]
private def stars59 : List ℕ := [4,16,36,13515,19291,32672]
private def stars62 : List ℕ := [4,16,52,13515,19275,32672]
private def stars77 : List ℕ := [4,20,48,13515,19275,32672]
private def stars93 : List ℕ := [4,48,13515,19291,32676]
private def stars94 : List ℕ := [4,48,13519,19291,32672]
private def stars98 : List ℕ := [4,52,13515,19291,32672]
private def stars112 : List ℕ := [20,36,13515,19291,32672]
private def stars9389 : List ℕ := [4,80,648,13107,19683,32012]
private def stars9390 : List ℕ := [4,80,648,13107,19687,32008]
private def stars10510 : List ℕ := [4,392,1568,13587,19143,30840]
private def stars18613 : List ℕ := [4448,7706,10881,17509,24990]
private def stars30885 : List ℕ := [4,336,641,7323,10496,20520,26214]
private def stars30893 : List ℕ := [4,336,641,10496,13515,20022,20520]
private def stars34811 : List ℕ := [392,1568,6186,10965,21845,24578]
private def stars34815 : List ℕ := [392,1568,6206,10945,21845,24578]
private def stars39444 : List ℕ := [96,392,7690,10933,21845,24578]
private def stars39448 : List ℕ := [96,392,7710,10913,21845,24578]
private def stars44048 : List ℕ := [100,392,1536,13107,19671,30728]
private def stars44130 : List ℕ := [392,1536,6254,10929,21845,24578]
private def stars51734 : List ℕ := [20,320,2560,5130,8577,18087,30840]
private def stars51736 : List ℕ := [20,320,2560,5130,8577,19635,29292]
private def stars51798 : List ℕ := [20,2880,5130,8577,18087,30840]
private def stars78389 : List ℕ := [20,266,2560,5376,8385,18087,30840]

private def links : List Link := [
  ⟨⟨0, stars1⟩, 33, ⟨[], 8, true, 35519686401⟩⟩,
  ⟨⟨16, stars1⟩, 33, ⟨[], 8, true, 35771344641⟩⟩,
  ⟨⟨32, stars1⟩, 33, ⟨[], 8, true, 35520669441⟩⟩,
  ⟨⟨48, stars1⟩, 33, ⟨[], 8, true, 35772327681⟩⟩,
  ⟨⟨128, stars1⟩, 33, ⟨[], 8, true, 35519686416⟩⟩,
  ⟨⟨144, stars1⟩, 33, ⟨[], 8, true, 35771344656⟩⟩,
  ⟨⟨160, stars1⟩, 33, ⟨[], 8, true, 35520669456⟩⟩,
  ⟨⟨176, stars1⟩, 33, ⟨[], 8, true, 35772327696⟩⟩,
  ⟨⟨0, stars4⟩, 34, ⟨[2,1,3,1,2], 0, false, 1949459728⟩⟩,
  ⟨⟨16, stars4⟩, 34, ⟨[], 8, true, 1948472833⟩⟩,
  ⟨⟨32, stars4⟩, 34, ⟨[2,1,3,1,2], 0, false, 1948476688⟩⟩,
  ⟨⟨48, stars4⟩, 34, ⟨[], 8, true, 1949455873⟩⟩,
  ⟨⟨128, stars4⟩, 34, ⟨[2,1,3,1,2], 0, false, 1949459713⟩⟩,
  ⟨⟨144, stars4⟩, 34, ⟨[], 8, true, 1948472848⟩⟩,
  ⟨⟨160, stars4⟩, 34, ⟨[2,1,3,1,2], 0, false, 1948476673⟩⟩,
  ⟨⟨176, stars4⟩, 34, ⟨[], 8, true, 1949455888⟩⟩,
  ⟨⟨0, stars9⟩, 36, ⟨[2,1,3,1,2], 0, false, 1933731088⟩⟩,
  ⟨⟨16, stars9⟩, 35, ⟨[2,1,3,1,2], 0, false, 1933731088⟩⟩,
  ⟨⟨32, stars9⟩, 35, ⟨[], 8, true, 1933727233⟩⟩,
  ⟨⟨48, stars9⟩, 36, ⟨[], 8, true, 1933727233⟩⟩,
  ⟨⟨128, stars9⟩, 36, ⟨[2,1,3,1,2], 0, false, 1933731073⟩⟩,
  ⟨⟨144, stars9⟩, 35, ⟨[2,1,3,1,2], 0, false, 1933731073⟩⟩,
  ⟨⟨160, stars9⟩, 35, ⟨[], 8, true, 1933727248⟩⟩,
  ⟨⟨176, stars9⟩, 36, ⟨[], 8, true, 1933727248⟩⟩,
  ⟨⟨0, stars14⟩, 40, ⟨[2,1,3,1,2], 0, false, 56775696⟩⟩,
  ⟨⟨16, stars14⟩, 39, ⟨[2,1,3,1,2], 0, false, 56775696⟩⟩,
  ⟨⟨32, stars14⟩, 39, ⟨[], 8, true, 56771841⟩⟩,
  ⟨⟨48, stars14⟩, 40, ⟨[], 8, true, 56771841⟩⟩,
  ⟨⟨128, stars14⟩, 40, ⟨[2,1,3,1,2], 0, false, 56775681⟩⟩,
  ⟨⟨144, stars14⟩, 39, ⟨[2,1,3,1,2], 0, false, 56775681⟩⟩,
  ⟨⟨160, stars14⟩, 39, ⟨[], 8, true, 56771856⟩⟩,
  ⟨⟨176, stars14⟩, 40, ⟨[], 8, true, 56771856⟩⟩,
  ⟨⟨0, stars15⟩, 42, ⟨[3,1,3,2,1,0,3,2,1,3,2,0,1,3,1,0], 7, true, 86205441⟩⟩,
  ⟨⟨16, stars15⟩, 43, ⟨[2,1,3,1,2], 0, false, 103961616⟩⟩,
  ⟨⟨32, stars15⟩, 41, ⟨[2,1,3,1,2], 0, false, 103961616⟩⟩,
  ⟨⟨48, stars15⟩, 42, ⟨[2,1,3,1,2], 0, false, 103961616⟩⟩,
  ⟨⟨128, stars15⟩, 42, ⟨[3,1,3,2,1,0,3,2,1,3,2,0,1,3,1,0], 7, true, 86205456⟩⟩,
  ⟨⟨144, stars15⟩, 43, ⟨[2,1,3,1,2], 0, false, 103961601⟩⟩,
  ⟨⟨160, stars15⟩, 41, ⟨[2,1,3,1,2], 0, false, 103961601⟩⟩,
  ⟨⟨176, stars15⟩, 42, ⟨[2,1,3,1,2], 0, false, 103961601⟩⟩,
  ⟨⟨0, stars19⟩, 37, ⟨[2,1,3,1,2], 0, false, 103961616⟩⟩,
  ⟨⟨16, stars19⟩, 38, ⟨[2,1,3,1,2], 0, false, 103961616⟩⟩,
  ⟨⟨32, stars19⟩, 38, ⟨[], 8, true, 103957761⟩⟩,
  ⟨⟨48, stars19⟩, 37, ⟨[], 8, true, 103957761⟩⟩,
  ⟨⟨128, stars19⟩, 37, ⟨[2,1,3,1,2], 0, false, 103961601⟩⟩,
  ⟨⟨144, stars19⟩, 38, ⟨[2,1,3,1,2], 0, false, 103961601⟩⟩,
  ⟨⟨160, stars19⟩, 38, ⟨[], 8, true, 103957776⟩⟩,
  ⟨⟨176, stars19⟩, 37, ⟨[], 8, true, 103957776⟩⟩,
  ⟨⟨0, stars30⟩, 45, ⟨[3,1,3,2,1,0,3,2,1,3,2,0,1,3,1,0], 7, true, 4346625⟩⟩,
  ⟨⟨16, stars30⟩, 46, ⟨[2,1,3,1,2], 0, false, 5391120⟩⟩,
  ⟨⟨32, stars30⟩, 44, ⟨[2,1,3,1,2], 0, false, 5391120⟩⟩,
  ⟨⟨48, stars30⟩, 45, ⟨[2,1,3,1,2], 0, false, 5391120⟩⟩,
  ⟨⟨128, stars30⟩, 45, ⟨[3,1,3,2,1,0,3,2,1,3,2,0,1,3,1,0], 7, true, 4346640⟩⟩,
  ⟨⟨144, stars30⟩, 46, ⟨[2,1,3,1,2], 0, false, 5391105⟩⟩,
  ⟨⟨160, stars30⟩, 44, ⟨[2,1,3,1,2], 0, false, 5391105⟩⟩,
  ⟨⟨176, stars30⟩, 45, ⟨[2,1,3,1,2], 0, false, 5391105⟩⟩,
  ⟨⟨0, stars32⟩, 48, ⟨[3,1,0,3,2,0,1,0,3,2,1,3], 11, true, 3482625⟩⟩,
  ⟨⟨38, stars32⟩, 48, ⟨[1,3,2,0,1,3,1,0,3,2,1], 11, true, 2438145⟩⟩,
  ⟨⟨128, stars32⟩, 48, ⟨[3,1,0,3,2,0,1,0,3,2,1,3], 11, true, 3482640⟩⟩,
  ⟨⟨166, stars32⟩, 48, ⟨[1,3,2,0,1,3,1,0,3,2,1], 11, true, 2438160⟩⟩,
  ⟨⟨0, stars37⟩, 50, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3], 7, false, 85066851⟩⟩,
  ⟨⟨16, stars37⟩, 51, ⟨[0,1,3,1,0,3,2,1,3,0,1,3,2,1,3], 0, true, 68289891⟩⟩,
  ⟨⟨32, stars37⟩, 49, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3], 7, false, 85066851⟩⟩,
  ⟨⟨48, stars37⟩, 49, ⟨[3,1,3,2,1,3,0,1,3,2,0,1,3,0,1,0], 0, true, 67245411⟩⟩,
  ⟨⟨128, stars37⟩, 49, ⟨[3,1,3,0,1,3,2,1,0,3,1,3], 7, false, 84022371⟩⟩,
  ⟨⟨144, stars37⟩, 49, ⟨[0,1,3,1,0,3,2,1,3,0,1,3,2,1,3], 0, true, 68289891⟩⟩,
  ⟨⟨160, stars37⟩, 51, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3], 7, false, 85066851⟩⟩,
  ⟨⟨176, stars37⟩, 50, ⟨[0,1,3,1,0,3,2,1,3,0,1,3,2,1,3], 0, true, 68289891⟩⟩,
  ⟨⟨0, stars41⟩, 92, ⟨[2,1,3,1,2], 0, false, 102847536⟩⟩,
  ⟨⟨16, stars41⟩, 91, ⟨[0,1,3,0,1,0,3], 8, true, 101729586⟩⟩,
  ⟨⟨32, stars41⟩, 91, ⟨[1], 8, true, 102778161⟩⟩,
  ⟨⟨48, stars41⟩, 91, ⟨[2,1,3,1,2], 0, false, 102847536⟩⟩,
  ⟨⟨128, stars41⟩, 91, ⟨[], 8, true, 102843696⟩⟩,
  ⟨⟨144, stars41⟩, 91, ⟨[2,1,3,1,2,1], 0, false, 102782001⟩⟩,
  ⟨⟨160, stars41⟩, 91, ⟨[0,1,3,0,1,0,3,2,1,3,1,2], 0, false, 101733426⟩⟩,
  ⟨⟨176, stars41⟩, 92, ⟨[], 8, true, 102843696⟩⟩,
  ⟨⟨0, stars46⟩, 101, ⟨[3,1,3,2,0,1,0,3,2,1,3], 7, false, 4330320⟩⟩,
  ⟨⟨16, stars46⟩, 100, ⟨[0,1,3,1,0,3,2,1,3,0,1,3,2,1,3], 0, true, 3212370⟩⟩,
  ⟨⟨32, stars46⟩, 100, ⟨[3,1,3,2,1,3,0,1,3,2,1,3,1], 0, true, 3277905⟩⟩,
  ⟨⟨48, stars46⟩, 100, ⟨[3,1,3,2,0,1,0,3,2,1,3], 7, false, 4330320⟩⟩,
  ⟨⟨128, stars46⟩, 100, ⟨[3,1,3,2,1,3,0,1,3,2,1,3], 0, true, 3282000⟩⟩,
  ⟨⟨144, stars46⟩, 100, ⟨[3,1,3,2,0,1,0,3,2,1,3,1], 7, false, 4326225⟩⟩,
  ⟨⟨160, stars46⟩, 100, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3], 7, false, 4260690⟩⟩,
  ⟨⟨176, stars46⟩, 101, ⟨[3,1,3,2,1,3,0,1,3,2,1,3], 0, true, 3282000⟩⟩,
  ⟨⟨0, stars47⟩, 65, ⟨[], 8, true, 2429760⟩⟩,
  ⟨⟨16, stars47⟩, 63, ⟨[3,0,1,3,1,0,3], 8, true, 1385280⟩⟩,
  ⟨⟨32, stars47⟩, 63, ⟨[], 8, true, 2429760⟩⟩,
  ⟨⟨48, stars47⟩, 64, ⟨[], 8, true, 2429760⟩⟩,
  ⟨⟨128, stars47⟩, 62, ⟨[], 8, true, 2429760⟩⟩,
  ⟨⟨144, stars47⟩, 60, ⟨[3,0,1,3,1,0,3], 8, true, 1385280⟩⟩,
  ⟨⟨160, stars47⟩, 60, ⟨[], 8, true, 2429760⟩⟩,
  ⟨⟨176, stars47⟩, 61, ⟨[], 8, true, 2429760⟩⟩,
  ⟨⟨0, stars48⟩, 67, ⟨[2,1,3,1,2], 0, false, 5379120⟩⟩,
  ⟨⟨16, stars48⟩, 66, ⟨[3,2,1,0,3,2,1,3,2,0,1,3,2,1,0], 8, false, 3155265⟩⟩,
  ⟨⟨32, stars48⟩, 66, ⟨[2,1,3,1,2], 0, false, 5379120⟩⟩,
  ⟨⟨48, stars48⟩, 66, ⟨[1], 8, true, 5374785⟩⟩,
  ⟨⟨128, stars48⟩, 66, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3], 7, false, 4260690⟩⟩,
  ⟨⟨144, stars48⟩, 66, ⟨[3,1,3,2,1,3,0,1,3,2,0,1,3,0,1,0], 0, true, 3150930⟩⟩,
  ⟨⟨160, stars48⟩, 66, ⟨[3,1,3,2,1,0,3,2,1,3,2,0,1,3,1,0], 7, true, 4269360⟩⟩,
  ⟨⟨176, stars48⟩, 67, ⟨[1], 8, true, 5374785⟩⟩,
  ⟨⟨0, stars51⟩, 73, ⟨[3,0,1,3,1,0,3,2,1,3,1,2], 0, false, 101930016⟩⟩,
  ⟨⟨16, stars51⟩, 73, ⟨[3,2,1,3,1,2,0,1,0,3,1,0], 0, false, 100815921⟩⟩,
  ⟨⟨32, stars51⟩, 72, ⟨[3,0,1,3,1,0,3,2,1,3,1,2], 0, false, 101930016⟩⟩,
  ⟨⟨48, stars51⟩, 74, ⟨[3,0,1,3,1,0,3,2,1,3,1,2], 0, false, 101930016⟩⟩,
  ⟨⟨128, stars51⟩, 74, ⟨[3,0,1,3,1,0,3], 8, true, 101926176⟩⟩,
  ⟨⟨144, stars51⟩, 72, ⟨[3,0,1,3,1,0,3], 8, true, 101926176⟩⟩,
  ⟨⟨160, stars51⟩, 73, ⟨[3,0,1,0,3,1,0], 8, true, 100812081⟩⟩,
  ⟨⟨176, stars51⟩, 73, ⟨[3,0,1,3,1,0,3], 8, true, 101926176⟩⟩,
  ⟨⟨0, stars58⟩, 80, ⟨[3,0,1,3,1,0,3,2,1,3,1,2], 0, false, 1393440⟩⟩,
  ⟨⟨16, stars58⟩, 82, ⟨[3,0,1,3,1,0,3,2,1,3,1,2], 0, false, 1393440⟩⟩,
  ⟨⟨32, stars58⟩, 79, ⟨[3,0,1,3,1,0,3,2,1,3,1,2], 0, false, 1393440⟩⟩,
  ⟨⟨48, stars58⟩, 81, ⟨[3,0,1,3,1,0,3,2,1,3,1,2], 0, false, 1393440⟩⟩,
  ⟨⟨128, stars58⟩, 81, ⟨[3,0,1,3,1,0,3], 8, true, 1389600⟩⟩,
  ⟨⟨144, stars58⟩, 79, ⟨[3,0,1,3,1,0,3], 8, true, 1389600⟩⟩,
  ⟨⟨160, stars58⟩, 82, ⟨[3,0,1,3,1,0,3], 8, true, 1389600⟩⟩,
  ⟨⟨176, stars58⟩, 80, ⟨[3,0,1,3,1,0,3], 8, true, 1389600⟩⟩,
  ⟨⟨0, stars59⟩, 59, ⟨[1], 8, true, 5374785⟩⟩,
  ⟨⟨16, stars59⟩, 58, ⟨[1], 8, true, 5374785⟩⟩,
  ⟨⟨32, stars59⟩, 55, ⟨[1], 8, true, 5374785⟩⟩,
  ⟨⟨48, stars59⟩, 54, ⟨[1], 8, true, 5374785⟩⟩,
  ⟨⟨128, stars59⟩, 57, ⟨[1], 8, true, 5374785⟩⟩,
  ⟨⟨144, stars59⟩, 56, ⟨[1], 8, true, 5374785⟩⟩,
  ⟨⟨160, stars59⟩, 53, ⟨[1], 8, true, 5374785⟩⟩,
  ⟨⟨176, stars59⟩, 52, ⟨[1], 8, true, 5374785⟩⟩,
  ⟨⟨0, stars62⟩, 94, ⟨[2,1,3,1,2], 0, false, 5325600⟩⟩,
  ⟨⟨16, stars62⟩, 95, ⟨[2,1,3,1,2], 0, false, 5325600⟩⟩,
  ⟨⟨32, stars62⟩, 93, ⟨[2,1,3,1,2], 0, false, 5325600⟩⟩,
  ⟨⟨48, stars62⟩, 93, ⟨[1], 8, true, 5256225⟩⟩,
  ⟨⟨128, stars62⟩, 93, ⟨[2,1,3,1,2,1], 0, false, 5260065⟩⟩,
  ⟨⟨144, stars62⟩, 93, ⟨[], 8, true, 5321760⟩⟩,
  ⟨⟨160, stars62⟩, 95, ⟨[], 8, true, 5321760⟩⟩,
  ⟨⟨176, stars62⟩, 94, ⟨[], 8, true, 5321760⟩⟩,
  ⟨⟨0, stars77⟩, 75, ⟨[2,1,3,1,2], 0, false, 5391120⟩⟩,
  ⟨⟨16, stars77⟩, 76, ⟨[2,1,3,1,2], 0, false, 5391120⟩⟩,
  ⟨⟨32, stars77⟩, 77, ⟨[2,1,3,1,2], 0, false, 5391120⟩⟩,
  ⟨⟨48, stars77⟩, 78, ⟨[2,1,3,1,2], 0, false, 5391120⟩⟩,
  ⟨⟨128, stars77⟩, 78, ⟨[], 8, true, 5387280⟩⟩,
  ⟨⟨144, stars77⟩, 77, ⟨[], 8, true, 5387280⟩⟩,
  ⟨⟨160, stars77⟩, 76, ⟨[], 8, true, 5387280⟩⟩,
  ⟨⟨176, stars77⟩, 75, ⟨[], 8, true, 5387280⟩⟩,
  ⟨⟨0, stars93⟩, 85, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3,1], 7, false, 201280⟩⟩,
  ⟨⟨16, stars93⟩, 83, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3,1], 7, false, 201280⟩⟩,
  ⟨⟨32, stars93⟩, 86, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3,1], 7, false, 201280⟩⟩,
  ⟨⟨48, stars93⟩, 84, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3,1], 7, false, 201280⟩⟩,
  ⟨⟨128, stars93⟩, 89, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3,1], 7, false, 201280⟩⟩,
  ⟨⟨144, stars93⟩, 87, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3,1], 7, false, 201280⟩⟩,
  ⟨⟨160, stars93⟩, 90, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3,1], 7, false, 201280⟩⟩,
  ⟨⟨176, stars93⟩, 88, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3,1], 7, false, 201280⟩⟩,
  ⟨⟨0, stars94⟩, 70, ⟨[2,1,3,1,2], 0, false, 267040⟩⟩,
  ⟨⟨16, stars94⟩, 71, ⟨[2,1,3,1,2], 0, false, 267040⟩⟩,
  ⟨⟨32, stars94⟩, 68, ⟨[2,1,3,1,2], 0, false, 267040⟩⟩,
  ⟨⟨48, stars94⟩, 69, ⟨[2,1,3,1,2], 0, false, 267040⟩⟩,
  ⟨⟨128, stars94⟩, 69, ⟨[3,1,3,2,1,0,3,2,1,3,2,0,1,3,1,0], 7, true, 201760⟩⟩,
  ⟨⟨144, stars94⟩, 71, ⟨[3,1,3,2,1,0,3,2,1,3,2,0,1,3,1,0], 7, true, 201760⟩⟩,
  ⟨⟨160, stars94⟩, 68, ⟨[3,1,3,2,1,0,3,2,1,3,2,0,1,3,1,0], 7, true, 201760⟩⟩,
  ⟨⟨176, stars94⟩, 70, ⟨[3,1,3,2,1,0,3,2,1,3,2,0,1,3,1,0], 7, true, 201760⟩⟩,
  ⟨⟨0, stars98⟩, 96, ⟨[2,1,3,1,2], 0, false, 274960⟩⟩,
  ⟨⟨16, stars98⟩, 97, ⟨[2,1,3,1,2], 0, false, 274960⟩⟩,
  ⟨⟨32, stars98⟩, 98, ⟨[2,1,3,1,2], 0, false, 274960⟩⟩,
  ⟨⟨48, stars98⟩, 99, ⟨[2,1,3,1,2], 0, false, 274960⟩⟩,
  ⟨⟨128, stars98⟩, 99, ⟨[3,1,3,2,1,0,3,2,1,3,2,0,1,3,1,0], 7, true, 213520⟩⟩,
  ⟨⟨144, stars98⟩, 97, ⟨[3,1,3,2,1,0,3,2,1,3,2,0,1,3,1,0], 7, true, 213520⟩⟩,
  ⟨⟨160, stars98⟩, 98, ⟨[3,1,3,2,1,0,3,2,1,3,2,0,1,3,1,0], 7, true, 213520⟩⟩,
  ⟨⟨176, stars98⟩, 96, ⟨[3,1,3,2,1,0,3,2,1,3,2,0,1,3,1,0], 7, true, 213520⟩⟩,
  ⟨⟨0, stars112⟩, 105, ⟨[1], 8, true, 266755⟩⟩,
  ⟨⟨16, stars112⟩, 104, ⟨[1], 8, true, 266755⟩⟩,
  ⟨⟨32, stars112⟩, 107, ⟨[1], 8, true, 266755⟩⟩,
  ⟨⟨48, stars112⟩, 105, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3], 7, false, 197140⟩⟩,
  ⟨⟨128, stars112⟩, 103, ⟨[1], 8, true, 266755⟩⟩,
  ⟨⟨144, stars112⟩, 102, ⟨[1], 8, true, 266755⟩⟩,
  ⟨⟨160, stars112⟩, 106, ⟨[1], 8, true, 266755⟩⟩,
  ⟨⟨176, stars112⟩, 103, ⟨[3,1,3,0,1,0,3,2,1,0,3,1,3], 7, false, 197140⟩⟩,
  ⟨⟨986, stars9389⟩, 113, ⟨[], 8, true, 1200195⟩⟩,
  ⟨⟨858, stars9390⟩, 114, ⟨[], 8, true, 1200195⟩⟩,
  ⟨⟨906, stars10510⟩, 118, ⟨[], 4, true, 2183235⟩⟩,
  ⟨⟨621, stars18613⟩, 127, ⟨[1,2,0,1,3,1,2,0,1], 6, true, 5170⟩⟩,
  ⟨⟨552, stars30885⟩, 135, ⟨[1,3,2,0,1,0,3,2,0,1,0,3,2,1,0], 2, true, 21300771⟩⟩,
  ⟨⟨556, stars30885⟩, 135, ⟨[0,1,3,1,0], 2, true, 68486691⟩⟩,
  ⟨⟨0, stars30893⟩, 132, ⟨[0,1,3,1,0], 9, false, 51774756⟩⟩,
  ⟨⟨4, stars30893⟩, 132, ⟨[1,3,2,0,1,0,3,2,0,1,0,3,2,1,0], 9, false, 20317476⟩⟩,
  ⟨⟨236, stars34811⟩, 144, ⟨[], 14, true, 1069620⟩⟩,
  ⟨⟨444, stars34811⟩, 144, ⟨[2,1,3,1,2], 6, false, 1069635⟩⟩,
  ⟨⟨444, stars34815⟩, 145, ⟨[], 14, true, 1069620⟩⟩,
  ⟨⟨428, stars39444⟩, 146, ⟨[], 14, true, 86580⟩⟩,
  ⟨⟨428, stars39448⟩, 147, ⟨[], 14, true, 86580⟩⟩,
  ⟨⟨160, stars44048⟩, 149, ⟨[], 12, false, 2183235⟩⟩,
  ⟨⟨224, stars44048⟩, 150, ⟨[], 12, false, 2183235⟩⟩,
  ⟨⟨428, stars44130⟩, 148, ⟨[], 14, true, 1058100⟩⟩,
  ⟨⟨4, stars51734⟩, 156, ⟨[], 12, false, 34997061⟩⟩,
  ⟨⟨167, stars51736⟩, 155, ⟨[], 12, false, 34997061⟩⟩,
  ⟨⟨4, stars51798⟩, 157, ⟨[], 12, false, 1376820⟩⟩,
  ⟨⟨0, stars78389⟩, 165, ⟨[2,1,3,0,1,3,2,1,3,2,1,0,3,1,2], 0, true, 1193046⟩⟩,
  ⟨⟨4, stars78389⟩, 165, ⟨[1], 0, true, 36705366⟩⟩]

def signatures := links.map Link.source

private def Link.valid (x : Link) : Bool := x.move.check x.source (RawPhysical.target x.target.val)

private theorem slice0 : (links.drop 0 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice7 : (links.drop 7 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice14 : (links.drop 14 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice21 : (links.drop 21 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice28 : (links.drop 28 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice35 : (links.drop 35 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice42 : (links.drop 42 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice49 : (links.drop 49 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice56 : (links.drop 56 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice63 : (links.drop 63 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice70 : (links.drop 70 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice77 : (links.drop 77 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice84 : (links.drop 84 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice91 : (links.drop 91 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice98 : (links.drop 98 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice105 : (links.drop 105 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice112 : (links.drop 112 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice119 : (links.drop 119 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice126 : (links.drop 126 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice133 : (links.drop 133 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice140 : (links.drop 140 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice147 : (links.drop 147 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice154 : (links.drop 154 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice161 : (links.drop 161 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice168 : (links.drop 168 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice175 : (links.drop 175 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice182 : (links.drop 182 |>.take 7).all Link.valid=true := by kernel_check_true
private theorem slice189 : (links.drop 189 |>.take 7).all Link.valid=true := by kernel_check_true

private theorem all_checked : links.all Link.valid=true := by
  have groups : links = (links.drop 0 |>.take 7) ++ (links.drop 7 |>.take 7) ++ (links.drop 14 |>.take 7) ++ (links.drop 21 |>.take 7) ++ (links.drop 28 |>.take 7) ++ (links.drop 35 |>.take 7) ++ (links.drop 42 |>.take 7) ++ (links.drop 49 |>.take 7) ++ (links.drop 56 |>.take 7) ++ (links.drop 63 |>.take 7) ++ (links.drop 70 |>.take 7) ++ (links.drop 77 |>.take 7) ++ (links.drop 84 |>.take 7) ++ (links.drop 91 |>.take 7) ++ (links.drop 98 |>.take 7) ++ (links.drop 105 |>.take 7) ++ (links.drop 112 |>.take 7) ++ (links.drop 119 |>.take 7) ++ (links.drop 126 |>.take 7) ++ (links.drop 133 |>.take 7) ++ (links.drop 140 |>.take 7) ++ (links.drop 147 |>.take 7) ++ (links.drop 154 |>.take 7) ++ (links.drop 161 |>.take 7) ++ (links.drop 168 |>.take 7) ++ (links.drop 175 |>.take 7) ++ (links.drop 182 |>.take 7) ++ (links.drop 189 |>.take 7) := rfl
  rw [groups]
  simp only [List.all_append, slice0, slice7, slice14, slice21, slice28, slice35, slice42, slice49, slice56, slice63, slice70, slice77, slice84, slice91, slice98, slice105, slice112, slice119, slice126, slice133, slice140, slice147, slice154, slice161, slice168, slice175, slice182, slice189, Bool.and_self]

theorem published_of_mem {s : Terminal.Signature} (h : s∈signatures) :
    ∃ t∈Terminal.Catalogue.published, Nonempty (CensusStars.Reindex s t) := by
  obtain ⟨x, member, rfl⟩ := List.mem_map.mp h
  exact ⟨_, RawPhysical.target_mem _ x.target.isLt,
    ⟨RawPhysical.Move.reindex (List.all_eq_true.mp all_checked x member)⟩⟩

end Levine.RankThreeTerminal
