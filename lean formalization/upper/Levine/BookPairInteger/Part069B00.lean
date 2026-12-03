import Levine.BookPairNumbers.Part069
import Levine.BookPairPriceData.Part069

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w8139_0000 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 0=true := by decide +kernel

private theorem w8139_0001 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 1=true := by decide +kernel

private theorem w8139_0002 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 2=true := by decide +kernel

private theorem w8139_0003 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 3=true := by decide +kernel

private theorem w8139_0004 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 4=true := by decide +kernel

private theorem w8139_0005 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 5=true := by decide +kernel

private theorem w8139_0006 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 6=true := by decide +kernel

private theorem w8139_0007 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 7=true := by decide +kernel

theorem batch8139_0000 : Machine.batch 9 1 Numbers.base8139 PriceData.ledger8139 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8139_0000) w8139_0001) w8139_0002) w8139_0003) w8139_0004) w8139_0005) w8139_0006) w8139_0007)

private theorem w8141_0000 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 0=true := by decide +kernel

private theorem w8141_0001 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 1=true := by decide +kernel

private theorem w8141_0002 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 2=true := by decide +kernel

private theorem w8141_0003 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 3=true := by decide +kernel

private theorem w8141_0004 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 4=true := by decide +kernel

private theorem w8141_0005 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 5=true := by decide +kernel

private theorem w8141_0006 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 6=true := by decide +kernel

private theorem w8141_0007 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 7=true := by decide +kernel

theorem batch8141_0000 : Machine.batch 9 1 Numbers.base8141 PriceData.ledger8141 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8141_0000) w8141_0001) w8141_0002) w8141_0003) w8141_0004) w8141_0005) w8141_0006) w8141_0007)

private theorem w8144_0000 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 0=true := by decide +kernel

private theorem w8144_0001 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 1=true := by decide +kernel

private theorem w8144_0002 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 2=true := by decide +kernel

private theorem w8144_0003 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 3=true := by decide +kernel

private theorem w8144_0004 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 4=true := by decide +kernel

private theorem w8144_0005 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 5=true := by decide +kernel

private theorem w8144_0006 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 6=true := by decide +kernel

private theorem w8144_0007 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 7=true := by decide +kernel

theorem batch8144_0000 : Machine.batch 9 1 Numbers.base8144 PriceData.ledger8144 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8144_0000) w8144_0001) w8144_0002) w8144_0003) w8144_0004) w8144_0005) w8144_0006) w8144_0007)

private theorem w8137_0000 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 0=true := by decide +kernel

private theorem w8137_0001 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 1=true := by decide +kernel

private theorem w8137_0002 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 2=true := by decide +kernel

private theorem w8137_0003 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 3=true := by decide +kernel

private theorem w8137_0004 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 4=true := by decide +kernel

private theorem w8137_0005 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 5=true := by decide +kernel

private theorem w8137_0006 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 6=true := by decide +kernel

private theorem w8137_0007 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 7=true := by decide +kernel

private theorem w8137_0008 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 8=true := by decide +kernel

private theorem w8137_0009 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 9=true := by decide +kernel

theorem batch8137_0000 : Machine.batch 10 1 Numbers.base8137 PriceData.ledger8137 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8137_0000) w8137_0001) w8137_0002) w8137_0003) w8137_0004) w8137_0005) w8137_0006) w8137_0007) w8137_0008) w8137_0009)

private theorem w8142_0000 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 0=true := by decide +kernel

private theorem w8142_0001 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 1=true := by decide +kernel

private theorem w8142_0002 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 2=true := by decide +kernel

private theorem w8142_0003 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 3=true := by decide +kernel

private theorem w8142_0004 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 4=true := by decide +kernel

private theorem w8142_0005 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 5=true := by decide +kernel

private theorem w8142_0006 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 6=true := by decide +kernel

private theorem w8142_0007 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 7=true := by decide +kernel

private theorem w8142_0008 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 8=true := by decide +kernel

private theorem w8142_0009 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 9=true := by decide +kernel

theorem batch8142_0000 : Machine.batch 10 1 Numbers.base8142 PriceData.ledger8142 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8142_0000) w8142_0001) w8142_0002) w8142_0003) w8142_0004) w8142_0005) w8142_0006) w8142_0007) w8142_0008) w8142_0009)

private theorem w8147_0000 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 0=true := by decide +kernel

private theorem w8147_0001 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 1=true := by decide +kernel

private theorem w8147_0002 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 2=true := by decide +kernel

private theorem w8147_0003 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 3=true := by decide +kernel

private theorem w8147_0004 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 4=true := by decide +kernel

private theorem w8147_0005 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 5=true := by decide +kernel

private theorem w8147_0006 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 6=true := by decide +kernel

private theorem w8147_0007 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 7=true := by decide +kernel

private theorem w8147_0008 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 8=true := by decide +kernel

private theorem w8147_0009 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 9=true := by decide +kernel

private theorem w8147_0010 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 10=true := by decide +kernel

theorem batch8147_0000 : Machine.batch 10 1 Numbers.base8147 PriceData.ledger8147 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8147_0000) w8147_0001) w8147_0002) w8147_0003) w8147_0004) w8147_0005) w8147_0006) w8147_0007) w8147_0008) w8147_0009) w8147_0010)

private theorem w8143_0000 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 0=true := by decide +kernel

private theorem w8143_0001 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 1=true := by decide +kernel

private theorem w8143_0002 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 2=true := by decide +kernel

private theorem w8143_0003 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 3=true := by decide +kernel

private theorem w8143_0004 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 4=true := by decide +kernel

private theorem w8143_0005 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 5=true := by decide +kernel

private theorem w8143_0006 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 6=true := by decide +kernel

private theorem w8143_0007 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 7=true := by decide +kernel

private theorem w8143_0008 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 8=true := by decide +kernel

private theorem w8143_0009 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 9=true := by decide +kernel

private theorem w8143_0010 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 10=true := by decide +kernel

private theorem w8143_0011 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 11=true := by decide +kernel

private theorem w8143_0012 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 12=true := by decide +kernel

theorem batch8143_0000 : Machine.batch 8 1 Numbers.base8143 PriceData.ledger8143 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8143_0000) w8143_0001) w8143_0002) w8143_0003) w8143_0004) w8143_0005) w8143_0006) w8143_0007) w8143_0008) w8143_0009) w8143_0010) w8143_0011) w8143_0012)

end Levine.BookPair.IntegerChecks
