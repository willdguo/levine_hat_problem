import Levine.BookPairInteger.Part046B00
import Levine.BookPairInteger.Part046B01
import Levine.BookPairInteger.Part046B02
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core1133 : (catalogue 1133).count=9 ∧ (catalogue 1133).axis=0 ∧
    Numbers.base1133=Block.rawMatrix (catalogue 1133).count (catalogue 1133) := by decide +kernel

private theorem windows1133_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 1133) PriceData.ledger1133 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1133) PriceData.ledger1133 9 0 Numbers.base1133
    (core1133).1 (core1133).2.1 (core1133).2.2 96 0 9 IntegerChecks.batch1133_0000 k

theorem numeric1133 (i : Fin PriceData.ledger1133.ticketCount) :
    Supported (catalogue 1133) (PriceData.ledger1133.ticket i).terms
      (PriceData.ledger1133.ticket i).price (PriceData.ledger1133.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1133_0000 k

private theorem core1134 : (catalogue 1134).count=9 ∧ (catalogue 1134).axis=0 ∧
    Numbers.base1134=Block.rawMatrix (catalogue 1134).count (catalogue 1134) := by decide +kernel

private theorem windows1134_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 1134) PriceData.ledger1134 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1134) PriceData.ledger1134 9 0 Numbers.base1134
    (core1134).1 (core1134).2.1 (core1134).2.2 96 0 8 IntegerChecks.batch1134_0000 k

theorem numeric1134 (i : Fin PriceData.ledger1134.ticketCount) :
    Supported (catalogue 1134) (PriceData.ledger1134.ticket i).terms
      (PriceData.ledger1134.ticket i).price (PriceData.ledger1134.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1134_0000 k

private theorem core1137 : (catalogue 1137).count=9 ∧ (catalogue 1137).axis=0 ∧
    Numbers.base1137=Block.rawMatrix (catalogue 1137).count (catalogue 1137) := by decide +kernel

private theorem windows1137_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1137) PriceData.ledger1137 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1137) PriceData.ledger1137 9 0 Numbers.base1137
    (core1137).1 (core1137).2.1 (core1137).2.2 96 0 10 IntegerChecks.batch1137_0000 k

theorem numeric1137 (i : Fin PriceData.ledger1137.ticketCount) :
    Supported (catalogue 1137) (PriceData.ledger1137.ticket i).terms
      (PriceData.ledger1137.ticket i).price (PriceData.ledger1137.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1137_0000 k

private theorem core1141 : (catalogue 1141).count=9 ∧ (catalogue 1141).axis=0 ∧
    Numbers.base1141=Block.rawMatrix (catalogue 1141).count (catalogue 1141) := by decide +kernel

private theorem windows1141_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1141) PriceData.ledger1141 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1141) PriceData.ledger1141 9 0 Numbers.base1141
    (core1141).1 (core1141).2.1 (core1141).2.2 96 0 10 IntegerChecks.batch1141_0000 k

theorem numeric1141 (i : Fin PriceData.ledger1141.ticketCount) :
    Supported (catalogue 1141) (PriceData.ledger1141.ticket i).terms
      (PriceData.ledger1141.ticket i).price (PriceData.ledger1141.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1141_0000 k

private theorem core1145 : (catalogue 1145).count=9 ∧ (catalogue 1145).axis=0 ∧
    Numbers.base1145=Block.rawMatrix (catalogue 1145).count (catalogue 1145) := by decide +kernel

private theorem windows1145_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 1145) PriceData.ledger1145 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1145) PriceData.ledger1145 9 0 Numbers.base1145
    (core1145).1 (core1145).2.1 (core1145).2.2 96 0 13 IntegerChecks.batch1145_0000 k

theorem numeric1145 (i : Fin PriceData.ledger1145.ticketCount) :
    Supported (catalogue 1145) (PriceData.ledger1145.ticket i).terms
      (PriceData.ledger1145.ticket i).price (PriceData.ledger1145.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1145_0000 k

private theorem core1146 : (catalogue 1146).count=10 ∧ (catalogue 1146).axis=0 ∧
    Numbers.base1146=Block.rawMatrix (catalogue 1146).count (catalogue 1146) := by decide +kernel

private theorem windows1146_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1146) PriceData.ledger1146 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1146) PriceData.ledger1146 10 0 Numbers.base1146
    (core1146).1 (core1146).2.1 (core1146).2.2 96 0 11 IntegerChecks.batch1146_0000 k

theorem numeric1146 (i : Fin PriceData.ledger1146.ticketCount) :
    Supported (catalogue 1146) (PriceData.ledger1146.ticket i).terms
      (PriceData.ledger1146.ticket i).price (PriceData.ledger1146.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1146_0000 k

private theorem core1147 : (catalogue 1147).count=9 ∧ (catalogue 1147).axis=0 ∧
    Numbers.base1147=Block.rawMatrix (catalogue 1147).count (catalogue 1147) := by decide +kernel

private theorem windows1147_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1147) PriceData.ledger1147 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1147) PriceData.ledger1147 9 0 Numbers.base1147
    (core1147).1 (core1147).2.1 (core1147).2.2 96 0 12 IntegerChecks.batch1147_0000 k

theorem numeric1147 (i : Fin PriceData.ledger1147.ticketCount) :
    Supported (catalogue 1147) (PriceData.ledger1147.ticket i).terms
      (PriceData.ledger1147.ticket i).price (PriceData.ledger1147.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1147_0000 k

private theorem core1158 : (catalogue 1158).count=9 ∧ (catalogue 1158).axis=0 ∧
    Numbers.base1158=Block.rawMatrix (catalogue 1158).count (catalogue 1158) := by decide +kernel

private theorem windows1158_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1158) PriceData.ledger1158 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1158) PriceData.ledger1158 9 0 Numbers.base1158
    (core1158).1 (core1158).2.1 (core1158).2.2 96 0 10 IntegerChecks.batch1158_0000 k

theorem numeric1158 (i : Fin PriceData.ledger1158.ticketCount) :
    Supported (catalogue 1158) (PriceData.ledger1158.ticket i).terms
      (PriceData.ledger1158.ticket i).price (PriceData.ledger1158.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1158_0000 k

private theorem core1164 : (catalogue 1164).count=9 ∧ (catalogue 1164).axis=0 ∧
    Numbers.base1164=Block.rawMatrix (catalogue 1164).count (catalogue 1164) := by decide +kernel

private theorem windows1164_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 1164) PriceData.ledger1164 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1164) PriceData.ledger1164 9 0 Numbers.base1164
    (core1164).1 (core1164).2.1 (core1164).2.2 96 0 9 IntegerChecks.batch1164_0000 k

theorem numeric1164 (i : Fin PriceData.ledger1164.ticketCount) :
    Supported (catalogue 1164) (PriceData.ledger1164.ticket i).terms
      (PriceData.ledger1164.ticket i).price (PriceData.ledger1164.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1164_0000 k

private theorem core1188 : (catalogue 1188).count=9 ∧ (catalogue 1188).axis=0 ∧
    Numbers.base1188=Block.rawMatrix (catalogue 1188).count (catalogue 1188) := by decide +kernel

private theorem windows1188_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 1188) PriceData.ledger1188 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1188) PriceData.ledger1188 9 0 Numbers.base1188
    (core1188).1 (core1188).2.1 (core1188).2.2 96 0 13 IntegerChecks.batch1188_0000 k

theorem numeric1188 (i : Fin PriceData.ledger1188.ticketCount) :
    Supported (catalogue 1188) (PriceData.ledger1188.ticket i).terms
      (PriceData.ledger1188.ticket i).price (PriceData.ledger1188.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1188_0000 k

private theorem core1194 : (catalogue 1194).count=9 ∧ (catalogue 1194).axis=0 ∧
    Numbers.base1194=Block.rawMatrix (catalogue 1194).count (catalogue 1194) := by decide +kernel

private theorem windows1194_0000 (k : Fin 12) :
    Arithmetic.window (catalogue 1194) PriceData.ledger1194 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1194) PriceData.ledger1194 9 0 Numbers.base1194
    (core1194).1 (core1194).2.1 (core1194).2.2 96 0 12 IntegerChecks.batch1194_0000 k

theorem numeric1194 (i : Fin PriceData.ledger1194.ticketCount) :
    Supported (catalogue 1194) (PriceData.ledger1194.ticket i).terms
      (PriceData.ledger1194.ticket i).price (PriceData.ledger1194.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 12 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1194_0000 k

private theorem core1203 : (catalogue 1203).count=9 ∧ (catalogue 1203).axis=0 ∧
    Numbers.base1203=Block.rawMatrix (catalogue 1203).count (catalogue 1203) := by decide +kernel

private theorem windows1203_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 1203) PriceData.ledger1203 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1203) PriceData.ledger1203 9 0 Numbers.base1203
    (core1203).1 (core1203).2.1 (core1203).2.2 96 0 10 IntegerChecks.batch1203_0000 k

theorem numeric1203 (i : Fin PriceData.ledger1203.ticketCount) :
    Supported (catalogue 1203) (PriceData.ledger1203.ticket i).terms
      (PriceData.ledger1203.ticket i).price (PriceData.ledger1203.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1203_0000 k

private theorem core1214 : (catalogue 1214).count=9 ∧ (catalogue 1214).axis=0 ∧
    Numbers.base1214=Block.rawMatrix (catalogue 1214).count (catalogue 1214) := by decide +kernel

private theorem windows1214_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1214) PriceData.ledger1214 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1214) PriceData.ledger1214 9 0 Numbers.base1214
    (core1214).1 (core1214).2.1 (core1214).2.2 96 0 11 IntegerChecks.batch1214_0000 k

theorem numeric1214 (i : Fin PriceData.ledger1214.ticketCount) :
    Supported (catalogue 1214) (PriceData.ledger1214.ticket i).terms
      (PriceData.ledger1214.ticket i).price (PriceData.ledger1214.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1214_0000 k

private theorem core1215 : (catalogue 1215).count=9 ∧ (catalogue 1215).axis=0 ∧
    Numbers.base1215=Block.rawMatrix (catalogue 1215).count (catalogue 1215) := by decide +kernel

private theorem windows1215_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 1215) PriceData.ledger1215 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1215) PriceData.ledger1215 9 0 Numbers.base1215
    (core1215).1 (core1215).2.1 (core1215).2.2 96 0 9 IntegerChecks.batch1215_0000 k

theorem numeric1215 (i : Fin PriceData.ledger1215.ticketCount) :
    Supported (catalogue 1215) (PriceData.ledger1215.ticket i).terms
      (PriceData.ledger1215.ticket i).price (PriceData.ledger1215.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1215_0000 k

private theorem core1216 : (catalogue 1216).count=9 ∧ (catalogue 1216).axis=0 ∧
    Numbers.base1216=Block.rawMatrix (catalogue 1216).count (catalogue 1216) := by decide +kernel

private theorem windows1216_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 1216) PriceData.ledger1216 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1216) PriceData.ledger1216 9 0 Numbers.base1216
    (core1216).1 (core1216).2.1 (core1216).2.2 96 0 8 IntegerChecks.batch1216_0000 k

theorem numeric1216 (i : Fin PriceData.ledger1216.ticketCount) :
    Supported (catalogue 1216) (PriceData.ledger1216.ticket i).terms
      (PriceData.ledger1216.ticket i).price (PriceData.ledger1216.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1216_0000 k

private theorem core1226 : (catalogue 1226).count=9 ∧ (catalogue 1226).axis=0 ∧
    Numbers.base1226=Block.rawMatrix (catalogue 1226).count (catalogue 1226) := by decide +kernel

private theorem windows1226_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 1226) PriceData.ledger1226 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 1226) PriceData.ledger1226 9 0 Numbers.base1226
    (core1226).1 (core1226).2.1 (core1226).2.2 96 0 11 IntegerChecks.batch1226_0000 k

theorem numeric1226 (i : Fin PriceData.ledger1226.ticketCount) :
    Supported (catalogue 1226) (PriceData.ledger1226.ticket i).terms
      (PriceData.ledger1226.ticket i).price (PriceData.ledger1226.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows1226_0000 k

end Levine.BookPair.PriceArithmetic
