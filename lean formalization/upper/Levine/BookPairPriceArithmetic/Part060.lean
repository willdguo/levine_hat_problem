import Levine.BookPairInteger.Part060B00
import Levine.BookPairInteger.Part060B01
import Levine.BookPairMachineSound
import Levine.BookPairCatalogue

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core4878 : (catalogue 4878).count=10 ∧ (catalogue 4878).axis=0 ∧
    Numbers.base4878=Block.rawMatrix (catalogue 4878).count (catalogue 4878) := by decide +kernel

private theorem windows4878_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 4878) PriceData.ledger4878 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4878) PriceData.ledger4878 10 0 Numbers.base4878
    (core4878).1 (core4878).2.1 (core4878).2.2 96 0 10 IntegerChecks.batch4878_0000 k

theorem numeric4878 (i : Fin PriceData.ledger4878.ticketCount) :
    Supported (catalogue 4878) (PriceData.ledger4878.ticket i).terms
      (PriceData.ledger4878.ticket i).price (PriceData.ledger4878.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4878_0000 k

private theorem core4881 : (catalogue 4881).count=9 ∧ (catalogue 4881).axis=0 ∧
    Numbers.base4881=Block.rawMatrix (catalogue 4881).count (catalogue 4881) := by decide +kernel

private theorem windows4881_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 4881) PriceData.ledger4881 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4881) PriceData.ledger4881 9 0 Numbers.base4881
    (core4881).1 (core4881).2.1 (core4881).2.2 96 0 8 IntegerChecks.batch4881_0000 k

theorem numeric4881 (i : Fin PriceData.ledger4881.ticketCount) :
    Supported (catalogue 4881) (PriceData.ledger4881.ticket i).terms
      (PriceData.ledger4881.ticket i).price (PriceData.ledger4881.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4881_0000 k

private theorem core4888 : (catalogue 4888).count=9 ∧ (catalogue 4888).axis=0 ∧
    Numbers.base4888=Block.rawMatrix (catalogue 4888).count (catalogue 4888) := by decide +kernel

private theorem windows4888_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 4888) PriceData.ledger4888 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4888) PriceData.ledger4888 9 0 Numbers.base4888
    (core4888).1 (core4888).2.1 (core4888).2.2 96 0 8 IntegerChecks.batch4888_0000 k

theorem numeric4888 (i : Fin PriceData.ledger4888.ticketCount) :
    Supported (catalogue 4888) (PriceData.ledger4888.ticket i).terms
      (PriceData.ledger4888.ticket i).price (PriceData.ledger4888.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4888_0000 k

private theorem core4895 : (catalogue 4895).count=9 ∧ (catalogue 4895).axis=0 ∧
    Numbers.base4895=Block.rawMatrix (catalogue 4895).count (catalogue 4895) := by decide +kernel

private theorem windows4895_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 4895) PriceData.ledger4895 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 4895) PriceData.ledger4895 9 0 Numbers.base4895
    (core4895).1 (core4895).2.1 (core4895).2.2 96 0 9 IntegerChecks.batch4895_0000 k

theorem numeric4895 (i : Fin PriceData.ledger4895.ticketCount) :
    Supported (catalogue 4895) (PriceData.ledger4895.ticket i).terms
      (PriceData.ledger4895.ticket i).price (PriceData.ledger4895.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows4895_0000 k

private theorem core5039 : (catalogue 5039).count=9 ∧ (catalogue 5039).axis=0 ∧
    Numbers.base5039=Block.rawMatrix (catalogue 5039).count (catalogue 5039) := by decide +kernel

private theorem windows5039_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 5039) PriceData.ledger5039 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5039) PriceData.ledger5039 9 0 Numbers.base5039
    (core5039).1 (core5039).2.1 (core5039).2.2 96 0 8 IntegerChecks.batch5039_0000 k

theorem numeric5039 (i : Fin PriceData.ledger5039.ticketCount) :
    Supported (catalogue 5039) (PriceData.ledger5039.ticket i).terms
      (PriceData.ledger5039.ticket i).price (PriceData.ledger5039.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5039_0000 k

private theorem core5185 : (catalogue 5185).count=9 ∧ (catalogue 5185).axis=0 ∧
    Numbers.base5185=Block.rawMatrix (catalogue 5185).count (catalogue 5185) := by decide +kernel

private theorem windows5185_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 5185) PriceData.ledger5185 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5185) PriceData.ledger5185 9 0 Numbers.base5185
    (core5185).1 (core5185).2.1 (core5185).2.2 96 0 9 IntegerChecks.batch5185_0000 k

theorem numeric5185 (i : Fin PriceData.ledger5185.ticketCount) :
    Supported (catalogue 5185) (PriceData.ledger5185.ticket i).terms
      (PriceData.ledger5185.ticket i).price (PriceData.ledger5185.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5185_0000 k

private theorem core5205 : (catalogue 5205).count=9 ∧ (catalogue 5205).axis=0 ∧
    Numbers.base5205=Block.rawMatrix (catalogue 5205).count (catalogue 5205) := by decide +kernel

private theorem windows5205_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 5205) PriceData.ledger5205 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5205) PriceData.ledger5205 9 0 Numbers.base5205
    (core5205).1 (core5205).2.1 (core5205).2.2 96 0 9 IntegerChecks.batch5205_0000 k

theorem numeric5205 (i : Fin PriceData.ledger5205.ticketCount) :
    Supported (catalogue 5205) (PriceData.ledger5205.ticket i).terms
      (PriceData.ledger5205.ticket i).price (PriceData.ledger5205.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5205_0000 k

private theorem core5251 : (catalogue 5251).count=9 ∧ (catalogue 5251).axis=0 ∧
    Numbers.base5251=Block.rawMatrix (catalogue 5251).count (catalogue 5251) := by decide +kernel

private theorem windows5251_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 5251) PriceData.ledger5251 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5251) PriceData.ledger5251 9 0 Numbers.base5251
    (core5251).1 (core5251).2.1 (core5251).2.2 96 0 13 IntegerChecks.batch5251_0000 k

theorem numeric5251 (i : Fin PriceData.ledger5251.ticketCount) :
    Supported (catalogue 5251) (PriceData.ledger5251.ticket i).terms
      (PriceData.ledger5251.ticket i).price (PriceData.ledger5251.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5251_0000 k

private theorem core5256 : (catalogue 5256).count=9 ∧ (catalogue 5256).axis=0 ∧
    Numbers.base5256=Block.rawMatrix (catalogue 5256).count (catalogue 5256) := by decide +kernel

private theorem windows5256_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 5256) PriceData.ledger5256 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5256) PriceData.ledger5256 9 0 Numbers.base5256
    (core5256).1 (core5256).2.1 (core5256).2.2 96 0 8 IntegerChecks.batch5256_0000 k

theorem numeric5256 (i : Fin PriceData.ledger5256.ticketCount) :
    Supported (catalogue 5256) (PriceData.ledger5256.ticket i).terms
      (PriceData.ledger5256.ticket i).price (PriceData.ledger5256.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5256_0000 k

private theorem core5258 : (catalogue 5258).count=9 ∧ (catalogue 5258).axis=0 ∧
    Numbers.base5258=Block.rawMatrix (catalogue 5258).count (catalogue 5258) := by decide +kernel

private theorem windows5258_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 5258) PriceData.ledger5258 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5258) PriceData.ledger5258 9 0 Numbers.base5258
    (core5258).1 (core5258).2.1 (core5258).2.2 96 0 8 IntegerChecks.batch5258_0000 k

theorem numeric5258 (i : Fin PriceData.ledger5258.ticketCount) :
    Supported (catalogue 5258) (PriceData.ledger5258.ticket i).terms
      (PriceData.ledger5258.ticket i).price (PriceData.ledger5258.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5258_0000 k

private theorem core5260 : (catalogue 5260).count=9 ∧ (catalogue 5260).axis=0 ∧
    Numbers.base5260=Block.rawMatrix (catalogue 5260).count (catalogue 5260) := by decide +kernel

private theorem windows5260_0000 (k : Fin 8) :
    Arithmetic.window (catalogue 5260) PriceData.ledger5260 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5260) PriceData.ledger5260 9 0 Numbers.base5260
    (core5260).1 (core5260).2.1 (core5260).2.2 96 0 8 IntegerChecks.batch5260_0000 k

theorem numeric5260 (i : Fin PriceData.ledger5260.ticketCount) :
    Supported (catalogue 5260) (PriceData.ledger5260.ticket i).terms
      (PriceData.ledger5260.ticket i).price (PriceData.ledger5260.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 8 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5260_0000 k

private theorem core5264 : (catalogue 5264).count=9 ∧ (catalogue 5264).axis=0 ∧
    Numbers.base5264=Block.rawMatrix (catalogue 5264).count (catalogue 5264) := by decide +kernel

private theorem windows5264_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 5264) PriceData.ledger5264 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5264) PriceData.ledger5264 9 0 Numbers.base5264
    (core5264).1 (core5264).2.1 (core5264).2.2 96 0 9 IntegerChecks.batch5264_0000 k

theorem numeric5264 (i : Fin PriceData.ledger5264.ticketCount) :
    Supported (catalogue 5264) (PriceData.ledger5264.ticket i).terms
      (PriceData.ledger5264.ticket i).price (PriceData.ledger5264.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5264_0000 k

private theorem core5266 : (catalogue 5266).count=9 ∧ (catalogue 5266).axis=0 ∧
    Numbers.base5266=Block.rawMatrix (catalogue 5266).count (catalogue 5266) := by decide +kernel

private theorem windows5266_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 5266) PriceData.ledger5266 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5266) PriceData.ledger5266 9 0 Numbers.base5266
    (core5266).1 (core5266).2.1 (core5266).2.2 96 0 9 IntegerChecks.batch5266_0000 k

theorem numeric5266 (i : Fin PriceData.ledger5266.ticketCount) :
    Supported (catalogue 5266) (PriceData.ledger5266.ticket i).terms
      (PriceData.ledger5266.ticket i).price (PriceData.ledger5266.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5266_0000 k

private theorem core5551 : (catalogue 5551).count=9 ∧ (catalogue 5551).axis=0 ∧
    Numbers.base5551=Block.rawMatrix (catalogue 5551).count (catalogue 5551) := by decide +kernel

private theorem windows5551_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 5551) PriceData.ledger5551 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5551) PriceData.ledger5551 9 0 Numbers.base5551
    (core5551).1 (core5551).2.1 (core5551).2.2 96 0 9 IntegerChecks.batch5551_0000 k

theorem numeric5551 (i : Fin PriceData.ledger5551.ticketCount) :
    Supported (catalogue 5551) (PriceData.ledger5551.ticket i).terms
      (PriceData.ledger5551.ticket i).price (PriceData.ledger5551.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5551_0000 k

private theorem core5553 : (catalogue 5553).count=9 ∧ (catalogue 5553).axis=0 ∧
    Numbers.base5553=Block.rawMatrix (catalogue 5553).count (catalogue 5553) := by decide +kernel

private theorem windows5553_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 5553) PriceData.ledger5553 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5553) PriceData.ledger5553 9 0 Numbers.base5553
    (core5553).1 (core5553).2.1 (core5553).2.2 96 0 9 IntegerChecks.batch5553_0000 k

theorem numeric5553 (i : Fin PriceData.ledger5553.ticketCount) :
    Supported (catalogue 5553) (PriceData.ledger5553.ticket i).terms
      (PriceData.ledger5553.ticket i).price (PriceData.ledger5553.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5553_0000 k

private theorem core5563 : (catalogue 5563).count=9 ∧ (catalogue 5563).axis=0 ∧
    Numbers.base5563=Block.rawMatrix (catalogue 5563).count (catalogue 5563) := by decide +kernel

private theorem windows5563_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 5563) PriceData.ledger5563 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 5563) PriceData.ledger5563 9 0 Numbers.base5563
    (core5563).1 (core5563).2.1 (core5563).2.2 96 0 9 IntegerChecks.batch5563_0000 k

theorem numeric5563 (i : Fin PriceData.ledger5563.ticketCount) :
    Supported (catalogue 5563) (PriceData.ledger5563.ticket i).terms
      (PriceData.ledger5563.ticket i).price (PriceData.ledger5563.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows5563_0000 k

end Levine.BookPair.PriceArithmetic
