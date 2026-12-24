import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_4864 : Holds (test 4) 4864 4876 := @tile (test 4) 4864 12 (by kernel_check_true)
private theorem p4_4876 : Holds (test 4) 4876 4888 := @tile (test 4) 4876 12 (by kernel_check_true)
private theorem p4_4888 : Holds (test 4) 4888 4900 := @tile (test 4) 4888 12 (by kernel_check_true)
private theorem p4_4900 : Holds (test 4) 4900 4912 := @tile (test 4) 4900 12 (by kernel_check_true)
private theorem p4_4912 : Holds (test 4) 4912 4924 := @tile (test 4) 4912 12 (by kernel_check_true)
private theorem p4_4924 : Holds (test 4) 4924 4936 := @tile (test 4) 4924 12 (by kernel_check_true)
private theorem p4_4936 : Holds (test 4) 4936 4948 := @tile (test 4) 4936 12 (by kernel_check_true)
private theorem p4_4948 : Holds (test 4) 4948 4960 := @tile (test 4) 4948 12 (by kernel_check_true)
private theorem p4_4960 : Holds (test 4) 4960 4972 := @tile (test 4) 4960 12 (by kernel_check_true)
private theorem p4_4972 : Holds (test 4) 4972 4984 := @tile (test 4) 4972 12 (by kernel_check_true)
private theorem p4_4984 : Holds (test 4) 4984 4996 := @tile (test 4) 4984 12 (by kernel_check_true)
private theorem p4_4996 : Holds (test 4) 4996 5008 := @tile (test 4) 4996 12 (by kernel_check_true)
private theorem p4_5008 : Holds (test 4) 5008 5020 := @tile (test 4) 5008 12 (by kernel_check_true)
private theorem p4_5020 : Holds (test 4) 5020 5032 := @tile (test 4) 5020 12 (by kernel_check_true)
private theorem p4_5032 : Holds (test 4) 5032 5044 := @tile (test 4) 5032 12 (by kernel_check_true)
private theorem p4_5044 : Holds (test 4) 5044 5056 := @tile (test 4) 5044 12 (by kernel_check_true)
private theorem p4_5056 : Holds (test 4) 5056 5068 := @tile (test 4) 5056 12 (by kernel_check_true)
private theorem p4_5068 : Holds (test 4) 5068 5080 := @tile (test 4) 5068 12 (by kernel_check_true)
private theorem p4_5080 : Holds (test 4) 5080 5092 := @tile (test 4) 5080 12 (by kernel_check_true)
private theorem p4_5092 : Holds (test 4) 5092 5104 := @tile (test 4) 5092 12 (by kernel_check_true)
private theorem p4_5104 : Holds (test 4) 5104 5116 := @tile (test 4) 5104 12 (by kernel_check_true)
private theorem p4_5116 : Holds (test 4) 5116 5120 := @tile (test 4) 5116 4 (by kernel_check_true)

theorem segment4_4864 : Holds (test 4) 4864 5120 := (join (join (join (join p4_4864 p4_4876) (join p4_4888 (join p4_4900 p4_4912))) (join (join p4_4924 (join p4_4936 p4_4948)) (join p4_4960 (join p4_4972 p4_4984)))) (join (join (join p4_4996 p4_5008) (join p4_5020 (join p4_5032 p4_5044))) (join (join p4_5056 (join p4_5068 p4_5080)) (join p4_5092 (join p4_5104 p4_5116)))))

end Levine.SmallCutTests
