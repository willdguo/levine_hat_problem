# Book replay at \(4921/1524\)

Set \(L=4921/1524\), \(C=727/224\). Fix the maximizing physical anchor and assume that every \(y\) with \(B(y)>L\) is a book on this common interior. This hypothesis includes all \(L<B(y)\le155/48\), an interval of width \(1/6096\). The two-book proof in [BOOK_PRODUCT.md](BOOK_PRODUCT.md) applies directly at \(L\) with the unconditional combined loss budget \(t_0=(7/2)(C-L)=1411/24384\). The priced endpoint comparisons imply \(B(y)+B(z)+2B(yz)\le4L\) for every pair of high books. Their product law pays the upper-tail excess and gives \(\mathbb E B\le L\).

Run the pinned release copy from this directory:

    python3 -B ../RELEASE_155_BUILD/physical_helpers/physical_book_check.py --cutoff 4921/1524
    python3 -B ../RELEASE_155_BUILD/physical_helpers/physical_book_check.py --cutoff 4921/1524 --extra

The five standard certificates are:

| Anchor normal | Physical relation | Ceiling | Prefixes | Final checks |
|---|---|---:|---:|---:|
| 1 | Four leaves match | \(629819/195072\) | 2336 | 7 |
| 1 | Three leaves match | \(1259735/390144\) | 2928 | 49 |
| 2 | Same exterior hub | \(52479/16256\) | 773 | 0 |
| 2 | Different exterior hubs | \(287199/130048\) | 1 | 0 |
| 3 | All hats shared | \(52479/16256\) | 845 | 0 |

For normal 1 every physical overlap is encoded by a partial injection between four slots, giving \(\sum_{k=0}^4\binom4k^2 k!=209\) layouts. Twenty match at least three slots after translation and reduce to one of the first two rows. The other 189 appear individually in the [overlap transcript](release_4921_overlaps.jsonl). Their minimum loss rules out 165 and their priced comparison passes in 24, with 2,982 prefixes and six final checks. Every one of the 189 has the same classification as at \(155/48\). The [standard transcript](release_4921_standard.jsonl) and the overlap transcript are exact JSON lines.

| Artifact | SHA-256 |
|---|---|
| Frozen checker | `9f3b71dda099def600fb8a173420b6c6b1d8b1de48ff66d992003f95ff68b1a7` |
| Standard transcript | `96b62509cdefd71d2ba737ad9bfb334e7dc75dd667fff52289bcc45b6f72deb5` |
| Overlap transcript | `6fd29dd04eac6c1ca7ce0474c448aaff27fa7d9e9eab9d4325173834317911f9` |
