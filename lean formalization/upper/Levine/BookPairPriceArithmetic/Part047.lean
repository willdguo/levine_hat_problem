import Levine.BookPairCatalogue
import Levine.BookPairInteger.Part047B00
import Levine.BookPairInteger.Part047B01
import Levine.BookPairInteger.Part047B02
import Levine.BookPairInteger.Part047B03
import Levine.BookPairMachineSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core1229 : (catalogue 1229).count=9 ∧ (catalogue 1229).axis=0 ∧
    Numbers.base1229=Block.rawMatrix (catalogue 1229).count (catalogue 1229) := by decide +kernel

private theorem windows1229_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1229) PriceData.ledger1229 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1229) PriceData.ledger1229 9 0 Numbers.base1229
    (core1229).1 (core1229).2.1 (core1229).2.2 96 0 10 IntegerChecks.batch1229_0000 k

theorem numeric1229 (i : Fin PriceData.ledger1229.ticketCount) :
    Supported (catalogue 1229) (PriceData.ledger1229.ticket i).terms
      (PriceData.ledger1229.ticket i).price (PriceData.ledger1229.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1229_0000 k

private theorem core1233 : (catalogue 1233).count=9 ∧ (catalogue 1233).axis=0 ∧
    Numbers.base1233=Block.rawMatrix (catalogue 1233).count (catalogue 1233) := by decide +kernel

private theorem windows1233_0000 (k : Fin 46) :
    Arithmetic.window (catalogue 1233) PriceData.ledger1233 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1233) PriceData.ledger1233 9 0 Numbers.base1233
    (core1233).1 (core1233).2.1 (core1233).2.2 96 0 46 IntegerChecks.batch1233_0000 k

theorem numeric1233 (i : Fin PriceData.ledger1233.ticketCount) :
    Supported (catalogue 1233) (PriceData.ledger1233.ticket i).terms
      (PriceData.ledger1233.ticket i).price (PriceData.ledger1233.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 46 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1233_0000 k

private theorem core1234 : (catalogue 1234).count=10 ∧ (catalogue 1234).axis=0 ∧
    Numbers.base1234=Block.rawMatrix (catalogue 1234).count (catalogue 1234) := by decide +kernel

private theorem windows1234_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 1234) PriceData.ledger1234 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1234) PriceData.ledger1234 10 0 Numbers.base1234
    (core1234).1 (core1234).2.1 (core1234).2.2 96 0 13 IntegerChecks.batch1234_0000 k

theorem numeric1234 (i : Fin PriceData.ledger1234.ticketCount) :
    Supported (catalogue 1234) (PriceData.ledger1234.ticket i).terms
      (PriceData.ledger1234.ticket i).price (PriceData.ledger1234.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1234_0000 k

private theorem core1236 : (catalogue 1236).count=9 ∧ (catalogue 1236).axis=0 ∧
    Numbers.base1236=Block.rawMatrix (catalogue 1236).count (catalogue 1236) := by decide +kernel

private theorem windows1236_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1236) PriceData.ledger1236 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1236) PriceData.ledger1236 9 0 Numbers.base1236
    (core1236).1 (core1236).2.1 (core1236).2.2 96 0 10 IntegerChecks.batch1236_0000 k

theorem numeric1236 (i : Fin PriceData.ledger1236.ticketCount) :
    Supported (catalogue 1236) (PriceData.ledger1236.ticket i).terms
      (PriceData.ledger1236.ticket i).price (PriceData.ledger1236.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1236_0000 k

private theorem core1238 : (catalogue 1238).count=9 ∧ (catalogue 1238).axis=0 ∧
    Numbers.base1238=Block.rawMatrix (catalogue 1238).count (catalogue 1238) := by decide +kernel

private theorem windows1238_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1238) PriceData.ledger1238 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1238) PriceData.ledger1238 9 0 Numbers.base1238
    (core1238).1 (core1238).2.1 (core1238).2.2 96 0 11 IntegerChecks.batch1238_0000 k

theorem numeric1238 (i : Fin PriceData.ledger1238.ticketCount) :
    Supported (catalogue 1238) (PriceData.ledger1238.ticket i).terms
      (PriceData.ledger1238.ticket i).price (PriceData.ledger1238.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1238_0000 k

private theorem core1240 : (catalogue 1240).count=9 ∧ (catalogue 1240).axis=0 ∧
    Numbers.base1240=Block.rawMatrix (catalogue 1240).count (catalogue 1240) := by decide +kernel

private theorem windows1240_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1240) PriceData.ledger1240 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1240) PriceData.ledger1240 9 0 Numbers.base1240
    (core1240).1 (core1240).2.1 (core1240).2.2 96 0 11 IntegerChecks.batch1240_0000 k

theorem numeric1240 (i : Fin PriceData.ledger1240.ticketCount) :
    Supported (catalogue 1240) (PriceData.ledger1240.ticket i).terms
      (PriceData.ledger1240.ticket i).price (PriceData.ledger1240.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1240_0000 k

private theorem core1242 : (catalogue 1242).count=9 ∧ (catalogue 1242).axis=0 ∧
    Numbers.base1242=Block.rawMatrix (catalogue 1242).count (catalogue 1242) := by decide +kernel

private theorem windows1242_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1242) PriceData.ledger1242 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1242) PriceData.ledger1242 9 0 Numbers.base1242
    (core1242).1 (core1242).2.1 (core1242).2.2 96 0 11 IntegerChecks.batch1242_0000 k

theorem numeric1242 (i : Fin PriceData.ledger1242.ticketCount) :
    Supported (catalogue 1242) (PriceData.ledger1242.ticket i).terms
      (PriceData.ledger1242.ticket i).price (PriceData.ledger1242.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1242_0000 k

private theorem core1244 : (catalogue 1244).count=9 ∧ (catalogue 1244).axis=0 ∧
    Numbers.base1244=Block.rawMatrix (catalogue 1244).count (catalogue 1244) := by decide +kernel

private theorem windows1244_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1244) PriceData.ledger1244 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1244) PriceData.ledger1244 9 0 Numbers.base1244
    (core1244).1 (core1244).2.1 (core1244).2.2 96 0 10 IntegerChecks.batch1244_0000 k

theorem numeric1244 (i : Fin PriceData.ledger1244.ticketCount) :
    Supported (catalogue 1244) (PriceData.ledger1244.ticket i).terms
      (PriceData.ledger1244.ticket i).price (PriceData.ledger1244.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1244_0000 k

private theorem core1246 : (catalogue 1246).count=9 ∧ (catalogue 1246).axis=0 ∧
    Numbers.base1246=Block.rawMatrix (catalogue 1246).count (catalogue 1246) := by decide +kernel

private theorem windows1246_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 1246) PriceData.ledger1246 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1246) PriceData.ledger1246 9 0 Numbers.base1246
    (core1246).1 (core1246).2.1 (core1246).2.2 96 0 13 IntegerChecks.batch1246_0000 k

theorem numeric1246 (i : Fin PriceData.ledger1246.ticketCount) :
    Supported (catalogue 1246) (PriceData.ledger1246.ticket i).terms
      (PriceData.ledger1246.ticket i).price (PriceData.ledger1246.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1246_0000 k

private theorem core1247 : (catalogue 1247).count=9 ∧ (catalogue 1247).axis=0 ∧
    Numbers.base1247=Block.rawMatrix (catalogue 1247).count (catalogue 1247) := by decide +kernel

private theorem windows1247_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1247) PriceData.ledger1247 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1247) PriceData.ledger1247 9 0 Numbers.base1247
    (core1247).1 (core1247).2.1 (core1247).2.2 96 0 12 IntegerChecks.batch1247_0000 k

theorem numeric1247 (i : Fin PriceData.ledger1247.ticketCount) :
    Supported (catalogue 1247) (PriceData.ledger1247.ticket i).terms
      (PriceData.ledger1247.ticket i).price (PriceData.ledger1247.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1247_0000 k

private theorem core1252 : (catalogue 1252).count=10 ∧ (catalogue 1252).axis=0 ∧
    Numbers.base1252=Block.rawMatrix (catalogue 1252).count (catalogue 1252) := by decide +kernel

private theorem windows1252_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1252) PriceData.ledger1252 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1252) PriceData.ledger1252 10 0 Numbers.base1252
    (core1252).1 (core1252).2.1 (core1252).2.2 96 0 11 IntegerChecks.batch1252_0000 k

theorem numeric1252 (i : Fin PriceData.ledger1252.ticketCount) :
    Supported (catalogue 1252) (PriceData.ledger1252.ticket i).terms
      (PriceData.ledger1252.ticket i).price (PriceData.ledger1252.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1252_0000 k

private theorem core1267 : (catalogue 1267).count=9 ∧ (catalogue 1267).axis=0 ∧
    Numbers.base1267=Block.rawMatrix (catalogue 1267).count (catalogue 1267) := by decide +kernel

private theorem windows1267_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1267) PriceData.ledger1267 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1267) PriceData.ledger1267 9 0 Numbers.base1267
    (core1267).1 (core1267).2.1 (core1267).2.2 96 0 10 IntegerChecks.batch1267_0000 k

theorem numeric1267 (i : Fin PriceData.ledger1267.ticketCount) :
    Supported (catalogue 1267) (PriceData.ledger1267.ticket i).terms
      (PriceData.ledger1267.ticket i).price (PriceData.ledger1267.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1267_0000 k

private theorem core1271 : (catalogue 1271).count=9 ∧ (catalogue 1271).axis=0 ∧
    Numbers.base1271=Block.rawMatrix (catalogue 1271).count (catalogue 1271) := by decide +kernel

private theorem windows1271_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 1271) PriceData.ledger1271 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1271) PriceData.ledger1271 9 0 Numbers.base1271
    (core1271).1 (core1271).2.1 (core1271).2.2 96 0 9 IntegerChecks.batch1271_0000 k

theorem numeric1271 (i : Fin PriceData.ledger1271.ticketCount) :
    Supported (catalogue 1271) (PriceData.ledger1271.ticket i).terms
      (PriceData.ledger1271.ticket i).price (PriceData.ledger1271.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1271_0000 k

private theorem core1314 : (catalogue 1314).count=8 ∧ (catalogue 1314).axis=0 ∧
    Numbers.base1314=Block.rawMatrix (catalogue 1314).count (catalogue 1314) := by decide +kernel

private theorem windows1314_0000 (k : Fin 30) :
    Arithmetic.window (catalogue 1314) PriceData.ledger1314 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1314) PriceData.ledger1314 8 0 Numbers.base1314
    (core1314).1 (core1314).2.1 (core1314).2.2 96 0 30 IntegerChecks.batch1314_0000 k

theorem numeric1314 (i : Fin PriceData.ledger1314.ticketCount) :
    Supported (catalogue 1314) (PriceData.ledger1314.ticket i).terms
      (PriceData.ledger1314.ticket i).price (PriceData.ledger1314.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 30 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1314_0000 k

private theorem core1315 : (catalogue 1315).count=9 ∧ (catalogue 1315).axis=0 ∧
    Numbers.base1315=Block.rawMatrix (catalogue 1315).count (catalogue 1315) := by decide +kernel

private theorem windows1315_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 1315) PriceData.ledger1315 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1315) PriceData.ledger1315 9 0 Numbers.base1315
    (core1315).1 (core1315).2.1 (core1315).2.2 96 0 13 IntegerChecks.batch1315_0000 k

theorem numeric1315 (i : Fin PriceData.ledger1315.ticketCount) :
    Supported (catalogue 1315) (PriceData.ledger1315.ticket i).terms
      (PriceData.ledger1315.ticket i).price (PriceData.ledger1315.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1315_0000 k

private theorem core1317 : (catalogue 1317).count=8 ∧ (catalogue 1317).axis=0 ∧
    Numbers.base1317=Block.rawMatrix (catalogue 1317).count (catalogue 1317) := by decide +kernel

private theorem windows1317_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 1317) PriceData.ledger1317 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1317) PriceData.ledger1317 8 0 Numbers.base1317
    (core1317).1 (core1317).2.1 (core1317).2.2 96 0 8 IntegerChecks.batch1317_0000 k

theorem numeric1317 (i : Fin PriceData.ledger1317.ticketCount) :
    Supported (catalogue 1317) (PriceData.ledger1317.ticket i).terms
      (PriceData.ledger1317.ticket i).price (PriceData.ledger1317.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1317_0000 k

end Levine.BookPair.PriceArithmetic
