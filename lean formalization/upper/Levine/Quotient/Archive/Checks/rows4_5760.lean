import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows4_5760 : Holds (rowTest 4) 5760 5768 := @tile (rowTest 4) 5760 8 (by kernel_check_true)

private theorem tile_rows4_5768 : Holds (rowTest 4) 5768 5776 := @tile (rowTest 4) 5768 8 (by kernel_check_true)

private theorem tile_rows4_5776 : Holds (rowTest 4) 5776 5784 := @tile (rowTest 4) 5776 8 (by kernel_check_true)

private theorem tile_rows4_5784 : Holds (rowTest 4) 5784 5792 := @tile (rowTest 4) 5784 8 (by kernel_check_true)

private theorem tile_rows4_5792 : Holds (rowTest 4) 5792 5800 := @tile (rowTest 4) 5792 8 (by kernel_check_true)

private theorem tile_rows4_5800 : Holds (rowTest 4) 5800 5808 := @tile (rowTest 4) 5800 8 (by kernel_check_true)

private theorem tile_rows4_5808 : Holds (rowTest 4) 5808 5816 := @tile (rowTest 4) 5808 8 (by kernel_check_true)

private theorem tile_rows4_5816 : Holds (rowTest 4) 5816 5824 := @tile (rowTest 4) 5816 8 (by kernel_check_true)

private theorem tile_rows4_5824 : Holds (rowTest 4) 5824 5832 := @tile (rowTest 4) 5824 8 (by kernel_check_true)

private theorem tile_rows4_5832 : Holds (rowTest 4) 5832 5840 := @tile (rowTest 4) 5832 8 (by kernel_check_true)

private theorem tile_rows4_5840 : Holds (rowTest 4) 5840 5848 := @tile (rowTest 4) 5840 8 (by kernel_check_true)

private theorem tile_rows4_5848 : Holds (rowTest 4) 5848 5856 := @tile (rowTest 4) 5848 8 (by kernel_check_true)

private theorem tile_rows4_5856 : Holds (rowTest 4) 5856 5864 := @tile (rowTest 4) 5856 8 (by kernel_check_true)

private theorem tile_rows4_5864 : Holds (rowTest 4) 5864 5872 := @tile (rowTest 4) 5864 8 (by kernel_check_true)

private theorem tile_rows4_5872 : Holds (rowTest 4) 5872 5880 := @tile (rowTest 4) 5872 8 (by kernel_check_true)

private theorem tile_rows4_5880 : Holds (rowTest 4) 5880 5888 := @tile (rowTest 4) 5880 8 (by kernel_check_true)

private theorem tile_rows4_5888 : Holds (rowTest 4) 5888 5896 := @tile (rowTest 4) 5888 8 (by kernel_check_true)

private theorem tile_rows4_5896 : Holds (rowTest 4) 5896 5904 := @tile (rowTest 4) 5896 8 (by kernel_check_true)

private theorem tile_rows4_5904 : Holds (rowTest 4) 5904 5912 := @tile (rowTest 4) 5904 8 (by kernel_check_true)

private theorem tile_rows4_5912 : Holds (rowTest 4) 5912 5920 := @tile (rowTest 4) 5912 8 (by kernel_check_true)

private theorem tile_rows4_5920 : Holds (rowTest 4) 5920 5928 := @tile (rowTest 4) 5920 8 (by kernel_check_true)

private theorem tile_rows4_5928 : Holds (rowTest 4) 5928 5936 := @tile (rowTest 4) 5928 8 (by kernel_check_true)

private theorem tile_rows4_5936 : Holds (rowTest 4) 5936 5944 := @tile (rowTest 4) 5936 8 (by kernel_check_true)

private theorem tile_rows4_5944 : Holds (rowTest 4) 5944 5952 := @tile (rowTest 4) 5944 8 (by kernel_check_true)

theorem rows4_5760 : Holds (rowTest 4) 5760 5952 :=
  (join (join (join (join tile_rows4_5760 (join tile_rows4_5768 tile_rows4_5776)) (join tile_rows4_5784 (join tile_rows4_5792 tile_rows4_5800))) (join (join tile_rows4_5808 (join tile_rows4_5816 tile_rows4_5824)) (join tile_rows4_5832 (join tile_rows4_5840 tile_rows4_5848)))) (join (join (join tile_rows4_5856 (join tile_rows4_5864 tile_rows4_5872)) (join tile_rows4_5880 (join tile_rows4_5888 tile_rows4_5896))) (join (join tile_rows4_5904 (join tile_rows4_5912 tile_rows4_5920)) (join tile_rows4_5928 (join tile_rows4_5936 tile_rows4_5944)))))

end Levine.SpaceCensus.Archive
