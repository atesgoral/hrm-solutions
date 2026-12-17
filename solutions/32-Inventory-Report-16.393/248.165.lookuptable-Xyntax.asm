-- HUMAN RESOURCE MACHINE PROGRAM --

-- Inventory Report. AI-assisted optimization by cdxy_.
-- Inspired by @viamodulo's 50.191 and @mrflip's 52.197 lookup tables.
-- This variant counts every query on any 14-letter floor, including
-- repeated reference letters, missing queries, and over four distinct keys.
-- Tiles 14-16 count the first three reference letters. In a tie,
-- only the first matching bucket is incremented and queried.
    BUMPUP   14
    COPYTO   15
    COPYTO   16
    COPYFROM 1
    SUB      0
    COPYTO   18
    JUMPZ    ma
mb:
    COPYFROM 2
    SUB      1
    COPYTO   19
    ADD      18
    JUMPZ    mc
    SUB      18
    JUMPZ    md
me:
    COPYFROM 3
    SUB      0
    JUMPZ    aa
    SUB      18
    JUMPZ    ba
    SUB      19
    JUMPZ    ca
    JUMP     na
aa:
    BUMPUP   14
na:
    COPYFROM 4
    SUB      0
    JUMPZ    ab
    SUB      18
    JUMPZ    bb
    SUB      19
    JUMPZ    cb
    JUMP     nb
ab:
    BUMPUP   14
nb:
    COPYFROM 5
    SUB      0
    JUMPZ    ac
    SUB      18
    JUMPZ    bc
    SUB      19
    JUMPZ    cc
    JUMP     nc
ac:
    BUMPUP   14
nc:
    COPYFROM 6
    SUB      0
    JUMPZ    ad
    SUB      18
    JUMPZ    bd
    SUB      19
    JUMPZ    cd
    JUMP     nd
ad:
    BUMPUP   14
nd:
    COPYFROM 7
    SUB      0
    JUMPZ    ae
    SUB      18
    JUMPZ    be
    SUB      19
    JUMPZ    ce
    JUMP     ne
ae:
    BUMPUP   14
ne:
    COPYFROM 8
    SUB      0
    JUMPZ    af
    SUB      18
    JUMPZ    bf
    SUB      19
    JUMPZ    cf
    JUMP     nf
af:
    BUMPUP   14
nf:
    COPYFROM 9
    SUB      0
    JUMPZ    ag
    SUB      18
    JUMPZ    bg
    SUB      19
    JUMPZ    cg
    JUMP     ng
ag:
    BUMPUP   14
ng:
    COPYFROM 10
    SUB      0
    JUMPZ    ah
    SUB      18
    JUMPZ    bh
    SUB      19
    JUMPZ    ch
    JUMP     nh
ah:
    BUMPUP   14
nh:
    COPYFROM 11
    SUB      0
    JUMPZ    ai
    SUB      18
    JUMPZ    bi
    SUB      19
    JUMPZ    ci
    JUMP     ni
ai:
    BUMPUP   14
ni:
    COPYFROM 12
    SUB      0
    JUMPZ    aj
    SUB      18
    JUMPZ    bj
    SUB      19
    JUMPZ    cj
    JUMP     nj
aj:
    BUMPUP   14
nj:
    COPYFROM 13
    SUB      0
    JUMPZ    ak
    SUB      18
    JUMPZ    bk
    SUB      19
    JUMPZ    ck
    JUMP     nk
ak:
    BUMPUP   14
nk:

-- Query the first matching counter, if present.
    INBOX
q:
    COPYTO   17
    SUB      0
    JUMPZ    qa
    SUB      18
    JUMPZ    qb
    SUB      19
    JUMPZ    qc

-- No reference matched. Reuse tile 18 as a temporary accumulator,
-- scan the remaining tiles directly, then restore the letter gap.
    COPYFROM 17
    SUB      17
    COPYTO   18
    COPYFROM 3
    SUB      17
    JUMPZ    ra
sa:
    COPYFROM 4
    SUB      17
    JUMPZ    rb
sb:
    COPYFROM 5
    SUB      17
    JUMPZ    rc
sc:
    COPYFROM 6
    SUB      17
    JUMPZ    rd
sd:
    COPYFROM 7
    SUB      17
    JUMPZ    re
se:
    COPYFROM 8
    SUB      17
    JUMPZ    rf
sf:
    COPYFROM 9
    SUB      17
    JUMPZ    rg
sg:
    COPYFROM 10
    SUB      17
    JUMPZ    rh
sh:
    COPYFROM 11
    SUB      17
    JUMPZ    ri
si:
    COPYFROM 12
    SUB      17
    JUMPZ    rj
sj:
    COPYFROM 13
    SUB      17
    JUMPZ    rk
sk:

    COPYFROM 18
    OUTBOX
    COPYFROM 1
    SUB      0
    COPYTO   18
    INBOX
    JUMP     q
qa:
    COPYFROM 14
    OUTBOX
    INBOX
    JUMP     q
qb:
    COPYFROM 15
    OUTBOX
    INBOX
    JUMP     q
qc:
    COPYFROM 16
    OUTBOX
    INBOX
    JUMP     q

ma:
    BUMPUP   14
    JUMP     mb
mc:
    BUMPUP   14
    JUMP     me
md:
    BUMPUP   15
    JUMP     me
ba:
    BUMPUP   15
    JUMP     na
ca:
    BUMPUP   16
    JUMP     na
bb:
    BUMPUP   15
    JUMP     nb
cb:
    BUMPUP   16
    JUMP     nb
bc:
    BUMPUP   15
    JUMP     nc
cc:
    BUMPUP   16
    JUMP     nc
bd:
    BUMPUP   15
    JUMP     nd
cd:
    BUMPUP   16
    JUMP     nd
be:
    BUMPUP   15
    JUMP     ne
ce:
    BUMPUP   16
    JUMP     ne
bf:
    BUMPUP   15
    JUMP     nf
cf:
    BUMPUP   16
    JUMP     nf
bg:
    BUMPUP   15
    JUMP     ng
cg:
    BUMPUP   16
    JUMP     ng
bh:
    BUMPUP   15
    JUMP     nh
ch:
    BUMPUP   16
    JUMP     nh
bi:
    BUMPUP   15
    JUMP     ni
ci:
    BUMPUP   16
    JUMP     ni
bj:
    BUMPUP   15
    JUMP     nj
cj:
    BUMPUP   16
    JUMP     nj
bk:
    BUMPUP   15
    JUMP     nk
ck:
    BUMPUP   16
    JUMP     nk
ra:
    BUMPUP   18
    JUMP     sa
rb:
    BUMPUP   18
    JUMP     sb
rc:
    BUMPUP   18
    JUMP     sc
rd:
    BUMPUP   18
    JUMP     sd
re:
    BUMPUP   18
    JUMP     se
rf:
    BUMPUP   18
    JUMP     sf
rg:
    BUMPUP   18
    JUMP     sg
rh:
    BUMPUP   18
    JUMP     sh
ri:
    BUMPUP   18
    JUMP     si
rj:
    BUMPUP   18
    JUMP     sj
rk:
    BUMPUP   18
    JUMP     sk
