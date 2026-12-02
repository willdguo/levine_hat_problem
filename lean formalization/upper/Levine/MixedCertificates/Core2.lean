import Levine.MixedCertificates.K2G000
import Levine.MixedCertificates.K2G001
import Levine.MixedCertificates.K2G002
import Levine.MixedCertificates.K2G003

namespace Levine.Mixed.Data.Core2

def rows : List Entry := [K2G000.rows,K2G001.rows,K2G002.rows,K2G003.rows].flatten

theorem checked : rows.all (valid CorePrices.Tables.core0 CorePrices.Tables.core2)=true := by
  simp only [rows,List.flatten_cons,List.flatten_nil,List.all_append,K2G000.checked,K2G001.checked,K2G002.checked,K2G003.checked,Bool.true_and,List.all_nil]

theorem count : rows.length=40 := by decide +kernel

theorem fails {row : Entry} (h : row∈rows) : (row.1.on 2).failsJoint := fails_of_mem checked h

end Levine.Mixed.Data.Core2
