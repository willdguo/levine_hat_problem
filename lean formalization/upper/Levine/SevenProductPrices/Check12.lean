import Levine.SevenProductPriceKernel
import Levine.SevenProductPrices.Data12

/-! Kernel verification of the group prices for normalized placement 12. -/

namespace Levine.SevenProduct.Prices.Case12

set_option maxRecDepth 65536
set_option maxHeartbeats 240000000

private theorem v00 : b00.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v01 : b01.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v02 : b02.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v03 : b03.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v04 : b04.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v05 : b05.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v06 : b06.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v07 : b07.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v08 : b08.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v09 : b09.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v10 : b10.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v11 : b11.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v12 : b12.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v13 : b13.all (Ticket.fastValid 12)=true := by decide +kernel
private theorem v14 : b14.all (Ticket.fastValid 12)=true := by decide +kernel

theorem validated : table.rows.all (Ticket.fastValid 12)=true := by
  simp only [split,Array.all_append,v00,v01,v02,v03,v04,v05,v06,v07,v08,v09,v10,v11,v12,v13,v14,Bool.and_self]

end Levine.SevenProduct.Prices.Case12
