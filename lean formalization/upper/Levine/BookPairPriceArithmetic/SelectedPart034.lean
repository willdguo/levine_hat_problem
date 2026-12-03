import Levine.BookPairCatalogue
import Levine.BookPairClassModels.Part2
import Levine.BookPairInteger.Part030B00
import Levine.BookPairInteger.Part030B01
import Levine.BookPairInteger.Part031B00
import Levine.BookPairInteger.Part031B01
import Levine.BookPairInteger.Part032B00
import Levine.BookPairInteger.Part032B01
import Levine.BookPairInteger.Part032B02
import Levine.BookPairInteger.Part033B00
import Levine.BookPairInteger.Part033B01
import Levine.BookPairInteger.Part033B02
import Levine.BookPairInteger.Part034B00
import Levine.BookPairInteger.Part034B01
import Levine.BookPairInteger.Part034B02
import Levine.BookPairInteger.Part034B03
import Levine.BookPairMachineSound
import Levine.BookPairProjectedSound

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0221 : (catalogue 221).count=9 ∧ (catalogue 221).axis=0 ∧
    Numbers.base0221=Block.rawMatrix (catalogue 221).count (catalogue 221) := by decide +kernel

private theorem windows0221_0000 (k : Fin 19) :
    Arithmetic.window (catalogue 221) PriceData.ledger0221 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 221) PriceData.ledger0221 9 0 Numbers.base0221
    (core0221).1 (core0221).2.1 (core0221).2.2 96 0 19 IntegerChecks.batch0221_0000 k

theorem numeric0221 (i : Fin PriceData.ledger0221.ticketCount) :
    Supported (catalogue 221) (PriceData.ledger0221.ticket i).terms
      (PriceData.ledger0221.ticket i).price (PriceData.ledger0221.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 19 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0221_0000 k

private theorem core0222 : (catalogue 222).count=10 ∧ (catalogue 222).axis=0 ∧
    Numbers.base0222=Block.rawMatrix (catalogue 222).count (catalogue 222) := by decide +kernel

private theorem windows0222_0000 (k : Fin 43) :
    Arithmetic.window (catalogue 222) PriceData.ledger0222 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 222) PriceData.ledger0222 10 0 Numbers.base0222
    (core0222).1 (core0222).2.1 (core0222).2.2 96 0 43 IntegerChecks.batch0222_0000 k

theorem numeric0222 (i : Fin PriceData.ledger0222.ticketCount) :
    Supported (catalogue 222) (PriceData.ledger0222.ticket i).terms
      (PriceData.ledger0222.ticket i).price (PriceData.ledger0222.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 43 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0222_0000 k

private theorem core0224 : (catalogue 224).count=9 ∧ (catalogue 224).axis=0 ∧
    Numbers.base0224=Block.rawMatrix (catalogue 224).count (catalogue 224) := by decide +kernel

private theorem windows0224_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 224) PriceData.ledger0224 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 224) PriceData.ledger0224 9 0 Numbers.base0224
    (core0224).1 (core0224).2.1 (core0224).2.2 96 0 13 IntegerChecks.batch0224_0000 k

theorem numeric0224 (i : Fin PriceData.ledger0224.ticketCount) :
    Supported (catalogue 224) (PriceData.ledger0224.ticket i).terms
      (PriceData.ledger0224.ticket i).price (PriceData.ledger0224.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0224_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0228 : (catalogue 228).count=9 ∧ (catalogue 228).axis=0 ∧
    Numbers.base0228=Block.rawMatrix (catalogue 228).count (catalogue 228) := by decide +kernel

private theorem windows0228_0000 (k : Fin 19) :
    Arithmetic.window (catalogue 228) PriceData.ledger0228 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 228) PriceData.ledger0228 9 0 Numbers.base0228
    (core0228).1 (core0228).2.1 (core0228).2.2 96 0 19 IntegerChecks.batch0228_0000 k

theorem numeric0228 (i : Fin PriceData.ledger0228.ticketCount) :
    Supported (catalogue 228) (PriceData.ledger0228.ticket i).terms
      (PriceData.ledger0228.ticket i).price (PriceData.ledger0228.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 19 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0228_0000 k

private theorem core0231 : (catalogue 231).count=9 ∧ (catalogue 231).axis=0 ∧
    Numbers.base0231=Block.rawMatrix (catalogue 231).count (catalogue 231) := by decide +kernel

private theorem windows0231_0000 (k : Fin 19) :
    Arithmetic.window (catalogue 231) PriceData.ledger0231 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 231) PriceData.ledger0231 9 0 Numbers.base0231
    (core0231).1 (core0231).2.1 (core0231).2.2 96 0 19 IntegerChecks.batch0231_0000 k

theorem numeric0231 (i : Fin PriceData.ledger0231.ticketCount) :
    Supported (catalogue 231) (PriceData.ledger0231.ticket i).terms
      (PriceData.ledger0231.ticket i).price (PriceData.ledger0231.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 19 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0231_0000 k

private theorem core0234 : (catalogue 234).count=10 ∧ (catalogue 234).axis=0 ∧
    Numbers.base0234=Block.rawMatrix (catalogue 234).count (catalogue 234) := by decide +kernel

private theorem windows0234_0000 (k : Fin 37) :
    Arithmetic.window (catalogue 234) PriceData.ledger0234 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 234) PriceData.ledger0234 10 0 Numbers.base0234
    (core0234).1 (core0234).2.1 (core0234).2.2 96 0 37 IntegerChecks.batch0234_0000 k

theorem numeric0234 (i : Fin PriceData.ledger0234.ticketCount) :
    Supported (catalogue 234) (PriceData.ledger0234.ticket i).terms
      (PriceData.ledger0234.ticket i).price (PriceData.ledger0234.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 37 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0234_0000 k

private theorem core0235 : (catalogue 235).count=9 ∧ (catalogue 235).axis=0 ∧
    Numbers.base0235=Block.rawMatrix (catalogue 235).count (catalogue 235) := by decide +kernel

private theorem windows0235_0000 (k : Fin 18) :
    Arithmetic.window (catalogue 235) PriceData.ledger0235 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 235) PriceData.ledger0235 9 0 Numbers.base0235
    (core0235).1 (core0235).2.1 (core0235).2.2 96 0 18 IntegerChecks.batch0235_0000 k

theorem numeric0235 (i : Fin PriceData.ledger0235.ticketCount) :
    Supported (catalogue 235) (PriceData.ledger0235.ticket i).terms
      (PriceData.ledger0235.ticket i).price (PriceData.ledger0235.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 18 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0235_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0239 : (catalogue 239).count=9 ∧ (catalogue 239).axis=0 ∧
    Numbers.base0239=Block.rawMatrix (catalogue 239).count (catalogue 239) := by decide +kernel

private theorem windows0239_0000 (k : Fin 36) :
    Arithmetic.window (catalogue 239) PriceData.ledger0239 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 239) PriceData.ledger0239 9 0 Numbers.base0239
    (core0239).1 (core0239).2.1 (core0239).2.2 96 0 36 IntegerChecks.batch0239_0000 k

theorem numeric0239 (i : Fin PriceData.ledger0239.ticketCount) :
    Supported (catalogue 239) (PriceData.ledger0239.ticket i).terms
      (PriceData.ledger0239.ticket i).price (PriceData.ledger0239.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 36 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0239_0000 k

private theorem core0240 : (catalogue 240).count=8 ∧ (catalogue 240).axis=0 ∧
    Numbers.base0240=Block.rawMatrix (catalogue 240).count (catalogue 240) := by decide +kernel

private theorem windows0240_0000 (k : Fin 22) :
    Arithmetic.window (catalogue 240) PriceData.ledger0240 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 240) PriceData.ledger0240 8 0 Numbers.base0240
    (core0240).1 (core0240).2.1 (core0240).2.2 96 0 22 IntegerChecks.batch0240_0000 k

theorem numeric0240 (i : Fin PriceData.ledger0240.ticketCount) :
    Supported (catalogue 240) (PriceData.ledger0240.ticket i).terms
      (PriceData.ledger0240.ticket i).price (PriceData.ledger0240.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 22 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0240_0000 k

private theorem core0241 : (catalogue 241).count=9 ∧ (catalogue 241).axis=0 ∧
    Numbers.base0241=Block.rawMatrix (catalogue 241).count (catalogue 241) := by decide +kernel

private theorem windows0241_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 241) PriceData.ledger0241 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 241) PriceData.ledger0241 9 0 Numbers.base0241
    (core0241).1 (core0241).2.1 (core0241).2.2 96 0 9 IntegerChecks.batch0241_0000 k

theorem numeric0241 (i : Fin PriceData.ledger0241.ticketCount) :
    Supported (catalogue 241) (PriceData.ledger0241.ticket i).terms
      (PriceData.ledger0241.ticket i).price (PriceData.ledger0241.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0241_0000 k

private theorem core0243 : (catalogue 243).count=9 ∧ (catalogue 243).axis=0 ∧
    Numbers.base0243=Block.rawMatrix (catalogue 243).count (catalogue 243) := by decide +kernel

private theorem windows0243_0000 (k : Fin 24) :
    Arithmetic.window (catalogue 243) PriceData.ledger0243 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 243) PriceData.ledger0243 9 0 Numbers.base0243
    (core0243).1 (core0243).2.1 (core0243).2.2 96 0 24 IntegerChecks.batch0243_0000 k

theorem numeric0243 (i : Fin PriceData.ledger0243.ticketCount) :
    Supported (catalogue 243) (PriceData.ledger0243.ticket i).terms
      (PriceData.ledger0243.ticket i).price (PriceData.ledger0243.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 24 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0243_0000 k

private theorem core0254 : (catalogue 254).count=8 ∧ (catalogue 254).axis=0 ∧
    Numbers.base0254=Block.rawMatrix (catalogue 254).count (catalogue 254) := by decide +kernel

private theorem windows0254_0000 (k : Fin 23) :
    Arithmetic.window (catalogue 254) PriceData.ledger0254 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 254) PriceData.ledger0254 8 0 Numbers.base0254
    (core0254).1 (core0254).2.1 (core0254).2.2 96 0 23 IntegerChecks.batch0254_0000 k

theorem numeric0254 (i : Fin PriceData.ledger0254.ticketCount) :
    Supported (catalogue 254) (PriceData.ledger0254.ticket i).terms
      (PriceData.ledger0254.ticket i).price (PriceData.ledger0254.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 23 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0254_0000 k

private theorem core0256 : (catalogue 256).count=9 ∧ (catalogue 256).axis=0 ∧
    Numbers.base0256=Block.rawMatrix (catalogue 256).count (catalogue 256) := by decide +kernel

private theorem windows0256_0000 (k : Fin 24) :
    Arithmetic.window (catalogue 256) PriceData.ledger0256 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 256) PriceData.ledger0256 9 0 Numbers.base0256
    (core0256).1 (core0256).2.1 (core0256).2.2 96 0 24 IntegerChecks.batch0256_0000 k

theorem numeric0256 (i : Fin PriceData.ledger0256.ticketCount) :
    Supported (catalogue 256) (PriceData.ledger0256.ticket i).terms
      (PriceData.ledger0256.ticket i).price (PriceData.ledger0256.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 24 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0256_0000 k

private theorem core0262 : (catalogue 262).count=9 ∧ (catalogue 262).axis=0 ∧
    Numbers.base0262=Block.rawMatrix (catalogue 262).count (catalogue 262) := by decide +kernel

private theorem windows0262_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 262) PriceData.ledger0262 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 262) PriceData.ledger0262 9 0 Numbers.base0262
    (core0262).1 (core0262).2.1 (core0262).2.2 96 0 9 IntegerChecks.batch0262_0000 k

theorem numeric0262 (i : Fin PriceData.ledger0262.ticketCount) :
    Supported (catalogue 262) (PriceData.ledger0262.ticket i).terms
      (PriceData.ledger0262.ticket i).price (PriceData.ledger0262.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0262_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0263 : (catalogue 263).count=9 ∧ (catalogue 263).axis=0 ∧
    Numbers.base0263=Block.rawMatrix (catalogue 263).count (catalogue 263) := by decide +kernel

private theorem windows0263_0000 (k : Fin 24) :
    Arithmetic.window (catalogue 263) PriceData.ledger0263 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 263) PriceData.ledger0263 9 0 Numbers.base0263
    (core0263).1 (core0263).2.1 (core0263).2.2 96 0 24 IntegerChecks.batch0263_0000 k

theorem numeric0263 (i : Fin PriceData.ledger0263.ticketCount) :
    Supported (catalogue 263) (PriceData.ledger0263.ticket i).terms
      (PriceData.ledger0263.ticket i).price (PriceData.ledger0263.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 24 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0263_0000 k

private theorem core0265 : (catalogue 265).count=9 ∧ (catalogue 265).axis=0 ∧
    Numbers.base0265=Block.rawMatrix (catalogue 265).count (catalogue 265) := by decide +kernel

private theorem windows0265_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 265) PriceData.ledger0265 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 265) PriceData.ledger0265 9 0 Numbers.base0265
    (core0265).1 (core0265).2.1 (core0265).2.2 96 0 10 IntegerChecks.batch0265_0000 k

theorem numeric0265 (i : Fin PriceData.ledger0265.ticketCount) :
    Supported (catalogue 265) (PriceData.ledger0265.ticket i).terms
      (PriceData.ledger0265.ticket i).price (PriceData.ledger0265.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0265_0000 k

private theorem core0266 : (catalogue 266).count=9 ∧ (catalogue 266).axis=0 ∧
    Numbers.base0266=Block.rawMatrix (catalogue 266).count (catalogue 266) := by decide +kernel

private theorem windows0266_0000 (k : Fin 23) :
    Arithmetic.window (catalogue 266) PriceData.ledger0266 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 266) PriceData.ledger0266 9 0 Numbers.base0266
    (core0266).1 (core0266).2.1 (core0266).2.2 96 0 23 IntegerChecks.batch0266_0000 k

theorem numeric0266 (i : Fin PriceData.ledger0266.ticketCount) :
    Supported (catalogue 266) (PriceData.ledger0266.ticket i).terms
      (PriceData.ledger0266.ticket i).price (PriceData.ledger0266.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 23 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0266_0000 k

private theorem core0272 : (catalogue 272).count=8 ∧ (catalogue 272).axis=0 ∧
    Numbers.base0272=Block.rawMatrix (catalogue 272).count (catalogue 272) := by decide +kernel

private theorem windows0272_0000 (k : Fin 88) :
    Arithmetic.window (catalogue 272) PriceData.ledger0272 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 272) PriceData.ledger0272 8 0 Numbers.base0272
    (core0272).1 (core0272).2.1 (core0272).2.2 96 0 88 IntegerChecks.batch0272_0000 k

theorem numeric0272 (i : Fin PriceData.ledger0272.ticketCount) :
    Supported (catalogue 272) (PriceData.ledger0272.ticket i).terms
      (PriceData.ledger0272.ticket i).price (PriceData.ledger0272.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 88 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0272_0000 k

private theorem core0273 : (catalogue 273).count=9 ∧ (catalogue 273).axis=0 ∧
    Numbers.base0273=Block.rawMatrix (catalogue 273).count (catalogue 273) := by decide +kernel

private theorem windows0273_0000 (k : Fin 20) :
    Arithmetic.window (catalogue 273) PriceData.ledger0273 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 273) PriceData.ledger0273 9 0 Numbers.base0273
    (core0273).1 (core0273).2.1 (core0273).2.2 96 0 20 IntegerChecks.batch0273_0000 k

theorem numeric0273 (i : Fin PriceData.ledger0273.ticketCount) :
    Supported (catalogue 273) (PriceData.ledger0273.ticket i).terms
      (PriceData.ledger0273.ticket i).price (PriceData.ledger0273.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 20 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0273_0000 k

private theorem core0274 : (catalogue 274).count=10 ∧ (catalogue 274).axis=0 ∧
    Numbers.base0274=Block.rawMatrix (catalogue 274).count (catalogue 274) := by decide +kernel

private theorem windows0274_0000 (k : Fin 11) :
    Arithmetic.window (catalogue 274) PriceData.ledger0274 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 274) PriceData.ledger0274 10 0 Numbers.base0274
    (core0274).1 (core0274).2.1 (core0274).2.2 96 0 11 IntegerChecks.batch0274_0000 k

theorem numeric0274 (i : Fin PriceData.ledger0274.ticketCount) :
    Supported (catalogue 274) (PriceData.ledger0274.ticket i).terms
      (PriceData.ledger0274.ticket i).price (PriceData.ledger0274.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 11 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0274_0000 k

private theorem core0275 : (catalogue 275).count=8 ∧ (catalogue 275).axis=0 ∧
    Numbers.base0275=Block.rawMatrix (catalogue 275).count (catalogue 275) := by decide +kernel

private theorem windows0275_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 275) PriceData.ledger0275 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 275) PriceData.ledger0275 8 0 Numbers.base0275
    (core0275).1 (core0275).2.1 (core0275).2.2 96 0 13 IntegerChecks.batch0275_0000 k

theorem numeric0275 (i : Fin PriceData.ledger0275.ticketCount) :
    Supported (catalogue 275) (PriceData.ledger0275.ticket i).terms
      (PriceData.ledger0275.ticket i).price (PriceData.ledger0275.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0275_0000 k

private theorem core0276 : (catalogue 276).count=9 ∧ (catalogue 276).axis=0 ∧
    Numbers.base0276=Block.rawMatrix (catalogue 276).count (catalogue 276) := by decide +kernel

private theorem windows0276_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 276) PriceData.ledger0276 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 276) PriceData.ledger0276 9 0 Numbers.base0276
    (core0276).1 (core0276).2.1 (core0276).2.2 96 0 16 IntegerChecks.batch0276_0000 k

theorem numeric0276 (i : Fin PriceData.ledger0276.ticketCount) :
    Supported (catalogue 276) (PriceData.ledger0276.ticket i).terms
      (PriceData.ledger0276.ticket i).price (PriceData.ledger0276.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0276_0000 k

private theorem core0277 : (catalogue 277).count=8 ∧ (catalogue 277).axis=0 ∧
    Numbers.base0277=Block.rawMatrix (catalogue 277).count (catalogue 277) := by decide +kernel

private theorem windows0277_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 277) PriceData.ledger0277 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 277) PriceData.ledger0277 8 0 Numbers.base0277
    (core0277).1 (core0277).2.1 (core0277).2.2 96 0 13 IntegerChecks.batch0277_0000 k

theorem numeric0277 (i : Fin PriceData.ledger0277.ticketCount) :
    Supported (catalogue 277) (PriceData.ledger0277.ticket i).terms
      (PriceData.ledger0277.ticket i).price (PriceData.ledger0277.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0277_0000 k

end Levine.BookPair.PriceArithmetic

namespace Levine.BookPair.PriceArithmetic
open PriceSearch
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

private theorem core0279 : (catalogue 279).count=8 ∧ (catalogue 279).axis=0 ∧
    Numbers.base0279=Block.rawMatrix (catalogue 279).count (catalogue 279) := by decide +kernel

private theorem windows0279_0000 (k : Fin 96) :
    Arithmetic.window (catalogue 279) PriceData.ledger0279 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 279) PriceData.ledger0279 8 0 Numbers.base0279
    (core0279).1 (core0279).2.1 (core0279).2.2 96 0 96 IntegerChecks.batch0279_0000 k

theorem numeric0279 (i : Fin PriceData.ledger0279.ticketCount) :
    Supported (catalogue 279) (PriceData.ledger0279.ticket i).terms
      (PriceData.ledger0279.ticket i).price (PriceData.ledger0279.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 96 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0279_0000 k

private theorem core0280 : (catalogue 280).count=8 ∧ (catalogue 280).axis=0 ∧
    Numbers.base0280=Block.rawMatrix (catalogue 280).count (catalogue 280) := by decide +kernel

private theorem windows0280_0000 (k : Fin 13) :
    Arithmetic.window (catalogue 280) PriceData.ledger0280 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 280) PriceData.ledger0280 8 0 Numbers.base0280
    (core0280).1 (core0280).2.1 (core0280).2.2 96 0 13 IntegerChecks.batch0280_0000 k

theorem numeric0280 (i : Fin PriceData.ledger0280.ticketCount) :
    Supported (catalogue 280) (PriceData.ledger0280.ticket i).terms
      (PriceData.ledger0280.ticket i).price (PriceData.ledger0280.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 13 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0280_0000 k

private theorem core0282 : (catalogue 282).count=9 ∧ (catalogue 282).axis=0 ∧
    Numbers.base0282=Block.rawMatrix (catalogue 282).count (catalogue 282) := by decide +kernel

private theorem windows0282_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 282) PriceData.ledger0282 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 282) PriceData.ledger0282 9 0 Numbers.base0282
    (core0282).1 (core0282).2.1 (core0282).2.2 96 0 15 IntegerChecks.batch0282_0000 k

theorem numeric0282 (i : Fin PriceData.ledger0282.ticketCount) :
    Supported (catalogue 282) (PriceData.ledger0282.ticket i).terms
      (PriceData.ledger0282.ticket i).price (PriceData.ledger0282.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0282_0000 k

private theorem core0283 : (catalogue 283).count=9 ∧ (catalogue 283).axis=0 ∧
    Numbers.base0283=Block.rawMatrix (catalogue 283).count (catalogue 283) := by decide +kernel

private theorem windows0283_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 283) PriceData.ledger0283 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 283) PriceData.ledger0283 9 0 Numbers.base0283
    (core0283).1 (core0283).2.1 (core0283).2.2 96 0 9 IntegerChecks.batch0283_0000 k

theorem numeric0283 (i : Fin PriceData.ledger0283.ticketCount) :
    Supported (catalogue 283) (PriceData.ledger0283.ticket i).terms
      (PriceData.ledger0283.ticket i).price (PriceData.ledger0283.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0283_0000 k

private theorem core0285 : (catalogue 285).count=9 ∧ (catalogue 285).axis=0 ∧
    Numbers.base0285=Block.rawMatrix (catalogue 285).count (catalogue 285) := by decide +kernel

private theorem windows0285_0000 (k : Fin 19) :
    Arithmetic.window (catalogue 285) PriceData.ledger0285 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 285) PriceData.ledger0285 9 0 Numbers.base0285
    (core0285).1 (core0285).2.1 (core0285).2.2 96 0 19 IntegerChecks.batch0285_0000 k

theorem numeric0285 (i : Fin PriceData.ledger0285.ticketCount) :
    Supported (catalogue 285) (PriceData.ledger0285.ticket i).terms
      (PriceData.ledger0285.ticket i).price (PriceData.ledger0285.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 19 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0285_0000 k

private theorem core0286 : (catalogue 286).count=9 ∧ (catalogue 286).axis=0 ∧
    Numbers.base0286=Block.rawMatrix (catalogue 286).count (catalogue 286) := by decide +kernel

private theorem windows0286_0000 (k : Fin 9) :
    Arithmetic.window (catalogue 286) PriceData.ledger0286 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 286) PriceData.ledger0286 9 0 Numbers.base0286
    (core0286).1 (core0286).2.1 (core0286).2.2 96 0 9 IntegerChecks.batch0286_0000 k

theorem numeric0286 (i : Fin PriceData.ledger0286.ticketCount) :
    Supported (catalogue 286) (PriceData.ledger0286.ticket i).terms
      (PriceData.ledger0286.ticket i).price (PriceData.ledger0286.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 9 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0286_0000 k

private theorem core0287 : (catalogue 287).count=9 ∧ (catalogue 287).axis=0 ∧
    Numbers.base0287=Block.rawMatrix (catalogue 287).count (catalogue 287) := by decide +kernel

private theorem windows0287_0000 (k : Fin 28) :
    Arithmetic.window (catalogue 287) PriceData.ledger0287 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 287) PriceData.ledger0287 9 0 Numbers.base0287
    (core0287).1 (core0287).2.1 (core0287).2.2 96 0 28 IntegerChecks.batch0287_0000 k

theorem numeric0287 (i : Fin PriceData.ledger0287.ticketCount) :
    Supported (catalogue 287) (PriceData.ledger0287.ticket i).terms
      (PriceData.ledger0287.ticket i).price (PriceData.ledger0287.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 28 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0287_0000 k

private theorem core0292 : (catalogue 292).count=9 ∧ (catalogue 292).axis=0 ∧
    Numbers.base0292=Block.rawMatrix (catalogue 292).count (catalogue 292) := by decide +kernel

private theorem windows0292_0000 (k : Fin 15) :
    Arithmetic.window (catalogue 292) PriceData.ledger0292 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 292) PriceData.ledger0292 9 0 Numbers.base0292
    (core0292).1 (core0292).2.1 (core0292).2.2 96 0 15 IntegerChecks.batch0292_0000 k

theorem numeric0292 (i : Fin PriceData.ledger0292.ticketCount) :
    Supported (catalogue 292) (PriceData.ledger0292.ticket i).terms
      (PriceData.ledger0292.ticket i).price (PriceData.ledger0292.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 15 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0292_0000 k

private theorem core0293 : (catalogue 293).count=9 ∧ (catalogue 293).axis=0 ∧
    Numbers.base0293=Block.rawMatrix (catalogue 293).count (catalogue 293) := by decide +kernel

private theorem windows0293_0000 (k : Fin 16) :
    Arithmetic.window (catalogue 293) PriceData.ledger0293 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 293) PriceData.ledger0293 9 0 Numbers.base0293
    (core0293).1 (core0293).2.1 (core0293).2.2 96 0 16 IntegerChecks.batch0293_0000 k

theorem numeric0293 (i : Fin PriceData.ledger0293.ticketCount) :
    Supported (catalogue 293) (PriceData.ledger0293.ticket i).terms
      (PriceData.ledger0293.ticket i).price (PriceData.ledger0293.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 16 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0293_0000 k

private theorem core0294 : (catalogue 294).count=9 ∧ (catalogue 294).axis=0 ∧
    Numbers.base0294=Block.rawMatrix (catalogue 294).count (catalogue 294) := by decide +kernel

private theorem windows0294_0000 (k : Fin 26) :
    Arithmetic.window (catalogue 294) PriceData.ledger0294 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 294) PriceData.ledger0294 9 0 Numbers.base0294
    (core0294).1 (core0294).2.1 (core0294).2.2 96 0 26 IntegerChecks.batch0294_0000 k

theorem numeric0294 (i : Fin PriceData.ledger0294.ticketCount) :
    Supported (catalogue 294) (PriceData.ledger0294.ticket i).terms
      (PriceData.ledger0294.ticket i).price (PriceData.ledger0294.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 26 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0294_0000 k

private theorem core0303 : (catalogue 303).count=10 ∧ (catalogue 303).axis=0 ∧
    Numbers.base0303=Block.rawMatrix (catalogue 303).count (catalogue 303) := by decide +kernel

private theorem windows0303_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 303) PriceData.ledger0303 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 303) PriceData.ledger0303 10 0 Numbers.base0303
    (core0303).1 (core0303).2.1 (core0303).2.2 96 0 10 IntegerChecks.batch0303_0000 k

theorem numeric0303 (i : Fin PriceData.ledger0303.ticketCount) :
    Supported (catalogue 303) (PriceData.ledger0303.ticket i).terms
      (PriceData.ledger0303.ticket i).price (PriceData.ledger0303.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0303_0000 k

private theorem core0304 : (catalogue 304).count=10 ∧ (catalogue 304).axis=0 ∧
    Numbers.base0304=Block.rawMatrix (catalogue 304).count (catalogue 304) := by decide +kernel

private theorem windows0304_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 304) PriceData.ledger0304 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 304) PriceData.ledger0304 10 0 Numbers.base0304
    (core0304).1 (core0304).2.1 (core0304).2.2 96 0 10 IntegerChecks.batch0304_0000 k

theorem numeric0304 (i : Fin PriceData.ledger0304.ticketCount) :
    Supported (catalogue 304) (PriceData.ledger0304.ticket i).terms
      (PriceData.ledger0304.ticket i).price (PriceData.ledger0304.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0304_0000 k

private theorem core0318 : (catalogue 318).count=10 ∧ (catalogue 318).axis=0 ∧
    Numbers.base0318=Block.rawMatrix (catalogue 318).count (catalogue 318) := by decide +kernel

private theorem windows0318_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 318) PriceData.ledger0318 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 318) PriceData.ledger0318 10 0 Numbers.base0318
    (core0318).1 (core0318).2.1 (core0318).2.2 96 0 10 IntegerChecks.batch0318_0000 k

theorem numeric0318 (i : Fin PriceData.ledger0318.ticketCount) :
    Supported (catalogue 318) (PriceData.ledger0318.ticket i).terms
      (PriceData.ledger0318.ticket i).price (PriceData.ledger0318.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0318_0000 k

private theorem core0319 : (catalogue 319).count=10 ∧ (catalogue 319).axis=0 ∧
    Numbers.base0319=Block.rawMatrix (catalogue 319).count (catalogue 319) := by decide +kernel

private theorem windows0319_0000 (k : Fin 10) :
    Arithmetic.window (catalogue 319) PriceData.ledger0319 96 (0+k.val)=true :=
  Machine.window_of_batch (catalogue 319) PriceData.ledger0319 10 0 Numbers.base0319
    (core0319).1 (core0319).2.1 (core0319).2.2 96 0 10 IntegerChecks.batch0319_0000 k

theorem numeric0319 (i : Fin PriceData.ledger0319.ticketCount) :
    Supported (catalogue 319) (PriceData.ledger0319.ticket i).terms
      (PriceData.ledger0319.ticket i).price (PriceData.ledger0319.ticket i).ceiling := by
  apply Arithmetic.supported_of_windows _ _ 96 10 (by decide) (by decide +kernel) _ i
  intro k
  simpa using windows0319_0000 k

end Levine.BookPair.PriceArithmetic
