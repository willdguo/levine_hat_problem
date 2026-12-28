"""Pack page addresses into tables of natural numbers for the Lean kernel."""


def guide(values):
    blocks = [sum(x<<(32*j) for j,x in enumerate(values[i:i+256]))
              for i in range(0,len(values),256)]
    # Decode every slot through the very same block boundaries as readGuide.
    for i,v in enumerate(values):
        if (blocks[i//256] >> (32*(i%256))) % 2**32 != v:
            raise ValueError('Truncated guide entry')
    return '#['+',\n  '.join(map(hex,blocks))+']'


def dense_guide(pointers, page_count=256):
    """On dense charts fit the 256 low-byte buckets separately on each page.

    The table is padded after each page so a zero position never reaches
    another page. The eight-bit tags are checked even on absent buckets.
    Divide the packed table into small declarations before Lean elaborates it.
    """
    if not 0 < page_count <= 256 or any(not 0 <= p < page_count for p in pointers):
        raise ValueError('Page outside the declared range')
    offsets = []
    values = []
    width = 8+max(v.bit_length() for row in pointers.values() for v in row.values())
    for page in range(page_count):
        original = pointers.get(page,{})
        groups = [[] for _ in range(256)]
        for x,v in original.items():
            if not (0<=x<65536 and 0<v<2**32):
                raise ValueError('Unexpected page pointer')
            groups[x//256].append(x%256)
        shifts = [0]*256
        used = 0
        for tag in sorted(range(256),key=lambda i:-len(groups[i])):
            forbidden = row = 0
            for lo in groups[tag]:
                forbidden |= used>>lo
                row |= 1<<lo
            shifts[tag] = (forbidden^(forbidden+1)).bit_length()-1
            used |= row << shifts[tag]
        offsets.extend(len(values)+s for s in shifts)
        slots = [0]*(max(shifts)+256)
        for x,v in original.items():
            tag,lo = divmod(x,256)
            slots[shifts[tag]+lo] = (v<<8)+tag
        # Decode all positions. A nonzero lookup requires a matching tag.
        for x in range(65536):
            tag,lo = divmod(x,256)
            raw = slots[shifts[tag]+lo]
            if (raw>>8 if raw%256==tag else 0)!=original.get(x,0):
                raise ValueError(f'Inconsistent page guide at {page}/{x}')
        values.extend(slots)
    parts = [f'private noncomputable def addressOffsets : Guide := {guide(offsets)}\n']
    labels = []
    for pos in range(0,len(values),16384):
        label = 'addressGroup'+str(len(labels))
        labels.append(label)
        region = values[pos:pos+16384]
        words = []
        for i in range(0,len(region),256):
            group = region[i:i+256]
            num = sum(v<<(width*j) for j,v in enumerate(group))
            for j,v in enumerate(group):
                if (num>>(width*j))%(1<<width)!=v:
                    raise ValueError('Truncated dense pointer')
            words.append(hex(num))
        parts.append(f'private noncomputable def {label} : Guide := #['+',\n  '.join(words)+']\n')
    names = ', '.join(labels)
    print(f'Dense page guide uses {len(values)} slots of {width} bits',flush=True)
    parts.append(f'''private noncomputable def addressGroups : Array Guide := #[{names}]
private noncomputable def address (y x : ℕ) : ℕ :=
  if y < {page_count} ∧ x < 65536 then
    let tag := x / 256
    let slot := readGuide addressOffsets (256*y+tag) + x % 256
    let group := addressGroups[slot / 16384]?.getD #[]
    let packed := group[(slot / 256) % 64]?.getD 0
    let code := (packed >>> ({width}*(slot % 256))) % {1<<width}
    if code % 256 == tag then code / 256 else 0
  else 0

''')
    return ''.join(parts)
