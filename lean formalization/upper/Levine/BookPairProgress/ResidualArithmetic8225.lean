import Levine.ResidualTransfers.ExactAppend
import Levine.BookPriceWindows.Row8225Part000
import Levine.BookPriceWindows.Row8225Part001
import Levine.BookPriceWindows.Row8225Part002
import Levine.BookPriceWindows.Row8225Part003
import Levine.BookPriceWindows.Row8225Part004
import Levine.BookPriceWindows.Row8225Part005
import Levine.BookPriceWindows.Row8225Part006
import Levine.BookPriceWindows.Row8225Part007
import Levine.BookPriceWindows.Row8225Part008
import Levine.BookPriceWindows.Row8225Part009
import Levine.BookPriceWindows.Row8225Part010
import Levine.BookPriceWindows.Row8225Part011
import Levine.BookPriceWindows.Row8225Part012
import Levine.BookPriceWindows.Row8225Part013
import Levine.BookPriceWindows.Row8225Part014
import Levine.BookPriceWindows.Row8225Part015
import Levine.BookPriceWindows.Row8225Part016
import Levine.BookPriceWindows.Row8225Part017
import Levine.BookPriceWindows.Row8225Part018
import Levine.BookPriceWindows.Row8225Part019
import Levine.BookPriceWindows.Row8225Part020
import Levine.BookPriceWindows.Row8225Part021
import Levine.BookPriceWindows.Row8225Part022
import Levine.BookPriceWindows.Row8225Part023
import Levine.BookPriceWindows.Row8225Part024
import Levine.BookPairClassNumbers.Part072
import Levine.BookPairPriceData.Part072
import Levine.BookPairProjectedBatch

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem residualBatch8225From42To126 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 42 84 = true :=
  Projected.append_exact (start := 42) (middle := 84) (a := 42) (b := 42) (total := 84)
    batch8225Part001 batch8225Part002 rfl rfl

private theorem residualBatch8225From0To126 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 0 126 = true :=
  Projected.append_exact (start := 0) (middle := 42) (a := 42) (b := 84) (total := 126)
    batch8225Part000 residualBatch8225From42To126 rfl rfl

private theorem residualBatch8225From168To252 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 168 84 = true :=
  Projected.append_exact (start := 168) (middle := 210) (a := 42) (b := 42) (total := 84)
    batch8225Part004 batch8225Part005 rfl rfl

private theorem residualBatch8225From126To252 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 126 126 = true :=
  Projected.append_exact (start := 126) (middle := 168) (a := 42) (b := 84) (total := 126)
    batch8225Part003 residualBatch8225From168To252 rfl rfl

private theorem residualBatch8225From0To252 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 0 252 = true :=
  Projected.append_exact (start := 0) (middle := 126) (a := 126) (b := 126) (total := 252)
    residualBatch8225From0To126 residualBatch8225From126To252 rfl rfl

private theorem residualBatch8225From294To378 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 294 84 = true :=
  Projected.append_exact (start := 294) (middle := 336) (a := 42) (b := 42) (total := 84)
    batch8225Part007 batch8225Part008 rfl rfl

private theorem residualBatch8225From252To378 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 252 126 = true :=
  Projected.append_exact (start := 252) (middle := 294) (a := 42) (b := 84) (total := 126)
    batch8225Part006 residualBatch8225From294To378 rfl rfl

private theorem residualBatch8225From420To504 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 420 84 = true :=
  Projected.append_exact (start := 420) (middle := 462) (a := 42) (b := 42) (total := 84)
    batch8225Part010 batch8225Part011 rfl rfl

private theorem residualBatch8225From378To504 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 378 126 = true :=
  Projected.append_exact (start := 378) (middle := 420) (a := 42) (b := 84) (total := 126)
    batch8225Part009 residualBatch8225From420To504 rfl rfl

private theorem residualBatch8225From252To504 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 252 252 = true :=
  Projected.append_exact (start := 252) (middle := 378) (a := 126) (b := 126) (total := 252)
    residualBatch8225From252To378 residualBatch8225From378To504 rfl rfl

private theorem residualBatch8225From0To504 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 0 504 = true :=
  Projected.append_exact (start := 0) (middle := 252) (a := 252) (b := 252) (total := 504)
    residualBatch8225From0To252 residualBatch8225From252To504 rfl rfl

private theorem residualBatch8225From546To630 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 546 84 = true :=
  Projected.append_exact (start := 546) (middle := 588) (a := 42) (b := 42) (total := 84)
    batch8225Part013 batch8225Part014 rfl rfl

private theorem residualBatch8225From504To630 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 504 126 = true :=
  Projected.append_exact (start := 504) (middle := 546) (a := 42) (b := 84) (total := 126)
    batch8225Part012 residualBatch8225From546To630 rfl rfl

private theorem residualBatch8225From672To756 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 672 84 = true :=
  Projected.append_exact (start := 672) (middle := 714) (a := 42) (b := 42) (total := 84)
    batch8225Part016 batch8225Part017 rfl rfl

private theorem residualBatch8225From630To756 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 630 126 = true :=
  Projected.append_exact (start := 630) (middle := 672) (a := 42) (b := 84) (total := 126)
    batch8225Part015 residualBatch8225From672To756 rfl rfl

private theorem residualBatch8225From504To756 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 504 252 = true :=
  Projected.append_exact (start := 504) (middle := 630) (a := 126) (b := 126) (total := 252)
    residualBatch8225From504To630 residualBatch8225From630To756 rfl rfl

private theorem residualBatch8225From798To882 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 798 84 = true :=
  Projected.append_exact (start := 798) (middle := 840) (a := 42) (b := 42) (total := 84)
    batch8225Part019 batch8225Part020 rfl rfl

private theorem residualBatch8225From756To882 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 756 126 = true :=
  Projected.append_exact (start := 756) (middle := 798) (a := 42) (b := 84) (total := 126)
    batch8225Part018 residualBatch8225From798To882 rfl rfl

private theorem residualBatch8225From882To966 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 882 84 = true :=
  Projected.append_exact (start := 882) (middle := 924) (a := 42) (b := 42) (total := 84)
    batch8225Part021 batch8225Part022 rfl rfl

private theorem residualBatch8225From966To1020 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 966 54 = true :=
  Projected.append_exact (start := 966) (middle := 1008) (a := 42) (b := 12) (total := 54)
    batch8225Part023 batch8225Part024 rfl rfl

private theorem residualBatch8225From882To1020 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 882 138 = true :=
  Projected.append_exact (start := 882) (middle := 966) (a := 84) (b := 54) (total := 138)
    residualBatch8225From882To966 residualBatch8225From966To1020 rfl rfl

private theorem residualBatch8225From756To1020 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 756 264 = true :=
  Projected.append_exact (start := 756) (middle := 882) (a := 126) (b := 138) (total := 264)
    residualBatch8225From756To882 residualBatch8225From882To1020 rfl rfl

private theorem residualBatch8225From504To1020 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 504 516 = true :=
  Projected.append_exact (start := 504) (middle := 756) (a := 252) (b := 264) (total := 516)
    residualBatch8225From504To756 residualBatch8225From756To1020 rfl rfl

theorem residualBatch8225 :
    Projected.batch 9 2 ClassNumbers.base8225 PriceData.ledger8225 96 0 1020 = true :=
  Projected.append_exact (start := 0) (middle := 504) (a := 504) (b := 516) (total := 1020)
    residualBatch8225From0To504 residualBatch8225From504To1020 rfl rfl

end Levine.BookPair.IntegerChecks
