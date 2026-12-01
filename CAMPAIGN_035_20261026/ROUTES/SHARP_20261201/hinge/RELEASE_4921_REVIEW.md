# Independent book-product approval at \(4921/1524\)

**Result.** The frozen book-product verifier and its proof in \(\texttt{RELEASE_4921_BUILD/product.tex}\) establish \(\mathbb E B\le\ell=4921/1524\) if all \(B>\ell\) are physical books on the fixed oriented anchor. The underlying conditioning and product-density arguments are justified in \(\texttt{BOOK_PRODUCT_REVIEW.md}\).

The threshold decreases from \(155/48\) by \(1/6096\). The new combined physical loss budget is
\[
 (7/2)(727/224-\ell)=1411/24384.
\]
The strict premise \(B(y),B(y')>\ell\) gives actual expected loss strictly below this budget and permits the same combined price argument. Fixing the two exterior masks and all eight witness pairs before averaging their scores makes each selected price independent of the input signs. Each group of positions uses the same unconditional expected loss, with total price at least \(1/2\). The inequality in the manuscript follows since \(1/2\ge2/7\). Its density comparison applies to the entire set \(\{B>\ell\}\), including exteriors between \(\ell\) and \(155/48\).

The overlap geometries and their unconditional minimum losses are independent of the cutoff. I compared every one of the 189 individually listed layouts with the separately audited \(155/48\) transcript. Their labels and incompatibility decisions agree. Among the incompatible layouts retaining \(k=0,1,2,3,4\) slots, the respective minimal recorded losses are \(99/1024,45/512,11/128,1/16,1/8\), each strictly larger than \(1411/24384\). Twenty additional layouts align by translation. Exactly 165 are incompatible and 24 individually priced, accounting for all 209 layouts.

I independently reran the following commands with \(\texttt{RELEASE_4921_BUILD/physical_helpers}\) as the source directory. Both exited zero and reproduced the standard and overlap transcripts byte for byte, including every rational ceiling and prefix count.

    python3 -B physical_book_check.py --cutoff 4921/1524
    python3 -B physical_book_check.py --cutoff 4921/1524 --extra

| Artifact | SHA-256 |
|---|---|
| physical_book_check.py | 9f3b71dda099def600fb8a173420b6c6b1d8b1de48ff66d992003f95ff68b1a7 |
| release_4921_standard.jsonl | 96b62509cdefd71d2ba737ad9bfb334e7dc75dd667fff52289bcc45b6f72deb5 |
| release_4921_overlaps.jsonl | 6fd29dd04eac6c1ca7ce0474c448aaff27fa7d9e9eab9d4325173834317911f9 |
| product.tex | 0e500c23ae61d4fc72239336a2894854864c0c05b2aa17337681840554aa5aed |

The additional \(155/48\) triangle classes do not mix with a physical book anchor under the stated census and triangle gap. With \(e=3(13/4-\ell)/4=2/127\), a triangle interior containing the exceptional plane would give an exterior sum strictly larger than \(8(1/2-2e)=476/127>13/4\). The other possible triangle interiors have multiplicities \((2,2,2,1)\), whereas all seven book interior edges are distinct. This review covers the book branch and that family distinction. The census and the other branch bounds have separate proofs.
