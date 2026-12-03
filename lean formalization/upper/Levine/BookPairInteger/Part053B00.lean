import Levine.BookPairNumbers.Part053
import Levine.BookPairPriceData.Part053

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536

private theorem w2010_0000 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 0=true := by decide +kernel

private theorem w2010_0001 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 1=true := by decide +kernel

private theorem w2010_0002 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 2=true := by decide +kernel

private theorem w2010_0003 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 3=true := by decide +kernel

private theorem w2010_0004 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 4=true := by decide +kernel

private theorem w2010_0005 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 5=true := by decide +kernel

private theorem w2010_0006 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 6=true := by decide +kernel

private theorem w2010_0007 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 7=true := by decide +kernel

private theorem w2010_0008 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 8=true := by decide +kernel

private theorem w2010_0009 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 9=true := by decide +kernel

theorem batch2010_0000 : Machine.batch 10 0 Numbers.base2010 PriceData.ledger2010 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2010_0000) w2010_0001) w2010_0002) w2010_0003) w2010_0004) w2010_0005) w2010_0006) w2010_0007) w2010_0008) w2010_0009)

private theorem w2103_0000 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 0=true := by decide +kernel

private theorem w2103_0001 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 1=true := by decide +kernel

private theorem w2103_0002 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 2=true := by decide +kernel

private theorem w2103_0003 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 3=true := by decide +kernel

private theorem w2103_0004 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 4=true := by decide +kernel

private theorem w2103_0005 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 5=true := by decide +kernel

private theorem w2103_0006 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 6=true := by decide +kernel

private theorem w2103_0007 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 7=true := by decide +kernel

private theorem w2103_0008 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 8=true := by decide +kernel

private theorem w2103_0009 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 9=true := by decide +kernel

theorem batch2103_0000 : Machine.batch 10 0 Numbers.base2103 PriceData.ledger2103 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2103_0000) w2103_0001) w2103_0002) w2103_0003) w2103_0004) w2103_0005) w2103_0006) w2103_0007) w2103_0008) w2103_0009)

private theorem w2038_0000 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 0=true := by decide +kernel

private theorem w2038_0001 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 1=true := by decide +kernel

private theorem w2038_0002 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 2=true := by decide +kernel

private theorem w2038_0003 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 3=true := by decide +kernel

private theorem w2038_0004 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 4=true := by decide +kernel

private theorem w2038_0005 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 5=true := by decide +kernel

private theorem w2038_0006 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 6=true := by decide +kernel

private theorem w2038_0007 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 7=true := by decide +kernel

private theorem w2038_0008 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 8=true := by decide +kernel

private theorem w2038_0009 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 9=true := by decide +kernel

private theorem w2038_0010 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 10=true := by decide +kernel

theorem batch2038_0000 : Machine.batch 10 0 Numbers.base2038 PriceData.ledger2038 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2038_0000) w2038_0001) w2038_0002) w2038_0003) w2038_0004) w2038_0005) w2038_0006) w2038_0007) w2038_0008) w2038_0009) w2038_0010)

private theorem w2037_0000 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 0=true := by decide +kernel

private theorem w2037_0001 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 1=true := by decide +kernel

private theorem w2037_0002 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 2=true := by decide +kernel

private theorem w2037_0003 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 3=true := by decide +kernel

private theorem w2037_0004 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 4=true := by decide +kernel

private theorem w2037_0005 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 5=true := by decide +kernel

private theorem w2037_0006 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 6=true := by decide +kernel

private theorem w2037_0007 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 7=true := by decide +kernel

private theorem w2037_0008 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 8=true := by decide +kernel

private theorem w2037_0009 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 9=true := by decide +kernel

private theorem w2037_0010 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 10=true := by decide +kernel

theorem batch2037_0000 : Machine.batch 10 0 Numbers.base2037 PriceData.ledger2037 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2037_0000) w2037_0001) w2037_0002) w2037_0003) w2037_0004) w2037_0005) w2037_0006) w2037_0007) w2037_0008) w2037_0009) w2037_0010)

private theorem w1824_0000 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 0=true := by decide +kernel

private theorem w1824_0001 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 1=true := by decide +kernel

private theorem w1824_0002 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 2=true := by decide +kernel

private theorem w1824_0003 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 3=true := by decide +kernel

private theorem w1824_0004 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 4=true := by decide +kernel

private theorem w1824_0005 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 5=true := by decide +kernel

private theorem w1824_0006 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 6=true := by decide +kernel

private theorem w1824_0007 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 7=true := by decide +kernel

private theorem w1824_0008 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 8=true := by decide +kernel

private theorem w1824_0009 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 9=true := by decide +kernel

private theorem w1824_0010 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 10=true := by decide +kernel

theorem batch1824_0000 : Machine.batch 10 0 Numbers.base1824 PriceData.ledger1824 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1824_0000) w1824_0001) w1824_0002) w1824_0003) w1824_0004) w1824_0005) w1824_0006) w1824_0007) w1824_0008) w1824_0009) w1824_0010)

private theorem w1865_0000 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 0=true := by decide +kernel

private theorem w1865_0001 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 1=true := by decide +kernel

private theorem w1865_0002 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 2=true := by decide +kernel

private theorem w1865_0003 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 3=true := by decide +kernel

private theorem w1865_0004 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 4=true := by decide +kernel

private theorem w1865_0005 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 5=true := by decide +kernel

private theorem w1865_0006 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 6=true := by decide +kernel

private theorem w1865_0007 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 7=true := by decide +kernel

private theorem w1865_0008 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 8=true := by decide +kernel

private theorem w1865_0009 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 9=true := by decide +kernel

private theorem w1865_0010 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 10=true := by decide +kernel

theorem batch1865_0000 : Machine.batch 10 0 Numbers.base1865 PriceData.ledger1865 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1865_0000) w1865_0001) w1865_0002) w1865_0003) w1865_0004) w1865_0005) w1865_0006) w1865_0007) w1865_0008) w1865_0009) w1865_0010)

private theorem w1788_0000 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 0=true := by decide +kernel

private theorem w1788_0001 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 1=true := by decide +kernel

private theorem w1788_0002 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 2=true := by decide +kernel

private theorem w1788_0003 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 3=true := by decide +kernel

private theorem w1788_0004 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 4=true := by decide +kernel

private theorem w1788_0005 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 5=true := by decide +kernel

private theorem w1788_0006 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 6=true := by decide +kernel

private theorem w1788_0007 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 7=true := by decide +kernel

private theorem w1788_0008 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 8=true := by decide +kernel

private theorem w1788_0009 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 9=true := by decide +kernel

private theorem w1788_0010 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 10=true := by decide +kernel

theorem batch1788_0000 : Machine.batch 10 0 Numbers.base1788 PriceData.ledger1788 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1788_0000) w1788_0001) w1788_0002) w1788_0003) w1788_0004) w1788_0005) w1788_0006) w1788_0007) w1788_0008) w1788_0009) w1788_0010)

end Levine.BookPair.IntegerChecks
