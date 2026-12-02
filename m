Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227207;
	b=2ioM2W42AhgKkv5Jj3Ae7a5FFVti+0MjMDFbYI4mgY6aS4VMV9hcXBk7afEb7Q/ycsvS
	 PPNiP6xFDPVL3eP7oUj5qL4TAXCpodQAy2VDWtU7dxdLjLHAI9sTb531C7mBrpw6dMurs
	 89W+oDi1/x0nAGU6IJwPsA49yLQzFvsb+PBMRpplWMPc30fcpbdv95PUV/tiDwz3uE7ky
	 F8LK5Si6ma+UCEGEirDjLfWpgSvE1RttprKz2h8OGH8QgRTLBoaZeMple5xwGCzRQoGhs
	 pZbyZhkXukAuO+VuPUkCS4owYAtnBToorNYx7h6wKPvi0BTGxRLFcAUlYQc8YVm34Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227207;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=138C1gj7yAMm1l5rDrQPRpGMUbL8tXBuVpXdtEFIbeI=;
	b=vCVLWFDwlvDEBRjMuoxnCYLZRfg/04Zpoi9mPGaa4gc9KSvc7D90SLDHNC+A+oShPyVf
	 PMnknOP/6YA3u2rCVS/Wvs9LXr9XJEKMFlKudOycBHFzIJQdN2i3uaqH9LXz+iJXuBsAU
	 AkUvMpxCkIFEOYJn3ZURxlQJj4bzsrtyhy/kKvu9i1Byuy8CGvwAKBr+9GOYhbl4DzQcp
	 +MtGuUK4FDmRd8XQ4Q7G7J9t0CVL8Wtd6cAdDESgu7IYSx+b/KuwGtGOGJxLluyO1Wii/
	 BTk/6SO00G8Kyj/sbMHmsJYphgrZrs6O3iNRPx7vj9v868XxC0W6kjjE4lpCuWIxysA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbMfO5Zd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568A4606A323
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 16:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbMfO5Zd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE0FB1F0089A;
	Wed,  2 Dec 2026 16:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227206;
	bh=138C1gj7yAMm1l5rDrQPRpGMUbL8tXBuVpXdtEFIbeI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CbMfO5ZdGOQkE2JkmSruL+Lrfa8aWxQ0GWVYvRMBDAIQHBS5KDpBRmIJ2QjKCCoiC
	 D1ZHM4jyaRM/5fDUZn3nHPxSv/lV5+lr/GQ9X//nncpEafHHYsqdAdrxWlHl3NeywL
	 9Dvt89ynTES35G5gEy5ayV00QXoYRO5d9ccLvVoi/v2ZBgXKT0u6M4f2odM7tgRLzv
	 zurcWd+Dmdse1t3EpHt88BISuJ4WYAT3sT8cze7KNB6TJV4fZDgRk1QaqJJ9dohgHx
	 3mqO6jqR5K7B4FLxZdo29e3CjsApH0X4SK6Ulqplb7k2gSDdFgM21EVL1rQxIykka6
	 QhiYHlc03Cw1Q==
Message-ID: <sashiko-outbox-246174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] KVM: arm64: Size the stage-2 memcache from
 kvm_mmu_cache_min_pages()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Usama Arif" <usama.arif@linux.dev>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261202155250.2039954-1-usama.arif@linux.dev>
References: <20261202155250.2039954-1-usama.arif@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:00:06 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: arm64: missing Signed-off-by trailer in commit message
- [Medium] KVM: arm64: raw email thread in changelog and mismatch with
  code
--

commit 0dff0c4a1daf3eb6dfab9d765a11f06387e84824
Author: Usama Arif <usama.arif@linux.dev>

> KVM: arm64: Size the stage-2 memcache from kvm_mmu_cache_min_pages()
>
> On Tue,  1 Dec 2026 12:46:22 +0000 Leonardo Bras <leo.bras@arm.com> wrote:
>
> > On Mon, Nov 30, 2026 at 08:05:32PM +0000, Usama Arif wrote:
> > >
> > >
> > > On 30/11/2026 10:29, Leonardo Bras wrote:
> > > > On Mon, Nov 30, 2026 at 05:31:19PM +0000, Usama Arif wrote:
> > > >>
> > > >>
> > > >> On 30/11/2026 07:26, Leonardo Bras wrote:
> > > >>> On Mon, Nov 30, 2026 at 06:30:39AM -0800, Usama Arif wrote:
> > > >>>> When fewer than kvm_mmu_cache_min_pages() pages are left, a stag=
e-2
> > > >>>> fault that may need new tables refills the vCPU's memcache to
> > > >>>> KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE, 40 on arm64. A map allocates =
at most
> > > >>>> one table per level below the preallocated root, which is
> > > >>>> kvm_mmu_cache_min_pages() and at most 3 pages. Only vCPU destruc=
tion
> > > >>>> frees the memcache, so whatever a refill leaves unused stays all=
ocated:
> > > >>>> up to 2.5 MiB per vCPU with 64 KiB pages. On a 64 KiB host runni=
ng 101
> > > >>>> VMs with 4 vCPUs and 1 GiB each, the memcaches held 986 MiB, aga=
inst
> > > >>>> 25 MiB of stage-2 tables in use.
> > > >>>>
> > > >>>> Size the memcache at twice the largest kvm_mmu_cache_min_pages()=
 of the
> > > >>>> VM's stage-2s instead,
> > > >>>
> > > >>> Why 2? New heuristic to replace the current one? :P
> > > >>>
> > > >>> But really, do you have any performance numbers for 1, 2 and 4+ w=
orst-case
> > > >>> block split maps? That would be good to have as a reason for pick=
ing a
> > > >>> multiplier.
> > > >>>
> > > >>
> > > >> 2 is the smallest multiple that does what Marc asked for on v1, a
> > > >> capacity that covers more than one mapping per top-up [1].
> > > >>
> > > >> I put numbers in the commit message below and in [2] for using
> > > >> a fixed value of 40 vs 2 x kvm_mmu_cache_min_pages() and didnt see=
 a
> > > >> regression so didnt see a reason to test other multipliers, as tha=
t would
> > > >> just be wasting memory without any performance benefits?
> > > >
> > > > You tested for 2x, I asked if you also tested 1x, 2x, 4x, and so on.
> > >
> > > Ah sorry, maybe I am confused.
> > >
> > > So the reason I am saying I only did 2x is because Marc asked for a c=
apacity
> > > that covers more than one map per top-up (so that ruled out 1x),
> > > and using 2x didnt show any regression for block splitting and faults,
> > > so I didnt see a reason to test for 4x as thats just allocating more =
memory
> > > without any benefits.
> > >
> >
> > Okay, but if he was worried about performance regression, I think it wo=
uld
> > be nice to have the results for 1x as well, just to evaluate how much o=
f a
> > regression that is.
> >
> > > >
> > > > I am not 100% sure Marc asked for a multiple like that, but even if=
 it was,
> > >
> > > Ah no not at all, Marc just said he wants more than one map per top-u=
p.
> > >
> > > 2x was something I did. I asked if 2x made sense in [1].
> > >
> > >
> > > > he seems to be worried about performance on block splitting and re-=
faulting
> > > > (as you tested). Having 1x, 2x and 4x at least would help us better
> > > > understand the kind of impact that would have.
> > > >
> > >
> > > Sure! I have attached it below.
> > >
> > > >>
> > > >>>> so that each refill covers at least two
> > > >>>> worst-case maps. With NV, the vCPU's memcache also feeds the sha=
dow
> > > >>>> stage-2s, and a memcache's capacity can't change once used, so r=
ecord
> > > >>>> the largest value as each stage-2 is initialised. The VM's stage=
-2 is
> > > >>>> set up at VM creation and the first shadow stage-2s by the first
> > > >>>> KVM_ARM_VCPU_INIT, before any vCPU can fault, and later shadow s=
tage-2s
> > > >>>> have the same size. kvm_phys_addr_ioremap()'s temporary memcache=
 uses
> > > >>>> the same capacity, so arm64 no longer uses the value of
> > > >>>> KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE.
> > > >>>>
> > > >>>> With a 48-bit IPA, the capacity is 4 pages with 16 KiB and 64 Ki=
B pages
> > > >>>> and 6 with 4 KiB pages; with the default 40-bit IPA, 2 and 4. On=
 the
> > > >>>> host above and on a production host also running 101 VMs with 4 =
vCPUs
> > > >>>> each, both with 64 KiB pages and 48-bit IPA VMs:
> > > >>>>
> > > >>>>                      memcaches                saved
> > > >>>>                      before      after
> > > >>>>   host above         986 MiB     81 MiB       905 MiB
> > > >>>>   production host    869 MiB     <=3D 101 MiB   >=3D 768 MiB
> > > >>>>
> > > >>>> A memcache now refills at most once every two tables, as a capac=
ity of
> > > >>>> 4 does with 4 KiB pages and a 48-bit IPA. Measured that way, per=
 fault
> > > >>>> for the median vCPU, one VM at a time:
> > > >>>>
> > > >>>>                                         40           4
> > > >>>>   2M blocks split under dirty logging   4.9-5.1 us   4.9-5.0 us
> > > >>>>   1G block split, then refaulted        2.7-2.8 us   2.8 us
> > > >>>>   every fault allocating a table        4.0-4.1 us   3.7-4.1 us
> > > >>>>
> > > >>>
> > > >>> Would be nice to have numbers for 16k and 64k as well, as longer =
tables
> > > >>> may just in case longer tables have different impact. If you run =
them,
> > > >>> please share the numbers for the whole operation, instead of a pe=
r-fault
> > > >>> version, as well as which code you used to test this, so people c=
an
> > > >>> reproduce if they want.
> > > >>>
> > > >>
> > > >> I tested above with 4K, 16K and 64K base pages and the numbers are
> > > >> similar, i.e. no regression found.
> > > >>
> > > >> Full disclosure, the benchmark was generated by LLM and I didn't
> > > >> want to put LLM crap in reply, but I can share the raw results and
> > > >> benchmark if you would like.
> > > >
> > > > I think it's now even more important that we see the tests, as the
> > > > LLM-generated one could be measuring stuff wrong.
> > > >
> > > > Also, the results are important, mainly if they are composed with t=
he
> > > > multiplier in the previous comment.
> > > >
> > >
> > > Sure, the tests are at [2] and [3]. You need [4] if you want to itera=
te
> > > quickly.
> > >
> > > I ran them on one Grace host (72 CPU). The minimum is the 3 pages with
> > > 4K and 2 with 16K and 64K, so the capacities are:
> > >
> > >                40    4x    2x    1x
> > >   4K           40    12     6     3
> > >   16K, 64K     40     8     4     2
> > >
> > > Each run creates 16 VMs with 4 vCPUs, one VM at a time. Each vCPU tim=
es
> > > its KVM_RUN with CLOCK_MONOTONIC until the guest exits through MMIO at
> > > the end of the phase, and the programs check that every store landed.
> > > Each cell is the median of the 16 VMs, given as the range over 3 roun=
ds.
> > >
> > >   split   kvmsplit. Each vCPU writes one page of every huge page in i=
ts
> > >           1 GiB share, so stage-2 maps them as blocks. Then dirty
> > >           logging is enabled (no eager splitting) and each vCPU writes
> > >           another page of every block, so each write splits a block a=
nd
> > >           allocates a table: 512 2M blocks per vCPU with 4K, 32 32M
> > >           blocks with 16K, 2 512M blocks with 64K. Time per VM: the
> > >           slowest vCPU's split.
> > >   sparse  kvmsparse. 8000 one-page memslots per vCPU, one last-level
> > >           table span apart, so every fault takes a table and the
> > >           memcache refills as often as it can. Time per VM: from the
> > >           first KVM_RUN to the last vCPU's exit.
> > >
> > >   ms per VM          40           4x           2x           1x
> > >   4K   split         2.59-2.82    2.60-2.68    2.60-2.66    2.65-2.68
> > >        sparse        31.4-32.5    30.4-31.5    30.2-31.9    30.3-32.1
> > >   16K  split         0.157-0.184  0.197-0.205  0.198-0.206  0.197-0.2=
05
> > >        sparse        36.1-37.4    36.0-36.6    35.6-37.9    35.6-36.5
> > >   64K  split         0.025-0.026  0.026        0.026-0.027  0.028-0.0=
29
> > >        sparse        51.9-52.3    50.2-51.6    49.8-50.8    50.4-52.4
> > >
> > > The capacity makes no difference beyond the noise, down to 1x.
> > >
> >
> > Cool!
> > Just in case, I would also retest 16k split for 40, as it's the only one
> > that differs significantly from the others.
>
> I tried again and it reproduces on a separate boot with 128 blocks per vC=
PU
> (0.71-0.76 ms per VM with 40, 0.75-0.79 with 1x, 2x and 4x), so very slig=
htly
> higher. but nothing is lost by going below 40. With 40, the split's table=
s had
> already been allocated while the blocks were mapped, so the split only us=
ed
> them: the allocations moved earlier, they didn't go away. So we should st=
ill
> lower it below 40.
>
> >
> > I also recommend repeating the tests for a guest memory backed by 4k
> > level-1 blocks (1G), as it would stress a bit more the cache.
> >
>
> Thanks! I tested this now, with one 1G block per vCPU, then dirty logging
> and a write every 2M. No difference there either:
>
>   ms per VM          40           4x           2x           1x
>   4K   1G split      1.47-1.51    1.50         1.51-1.53    1.49-1.51
>
> Only the first write takes two tables, though. But with 1x the
> memcache already refills after every table it hands out, in all the
> tests.
>
> > >
> > > >>
> > > >>>> Suggested-by: Marc Zyngier <maz@kernel.org>
> > > >>>> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> > > >>>> ---
> > > >>>>  arch/arm64/include/asm/kvm_host.h |  2 ++
> > > >>>>  arch/arm64/kvm/mmu.c              | 19 +++++++++++++++----
> > > >>>>  2 files changed, 17 insertions(+), 4 deletions(-)
> > > >>>>
> > > >>>> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/incl=
ude/asm/kvm_host.h
> > > >>>> index 97332ffcb1300e..e96c6208686240 100644
> > > >>>> --- a/arch/arm64/include/asm/kvm_host.h
> > > >>>> +++ b/arch/arm64/include/asm/kvm_host.h
> > > >>>> @@ -413,6 +413,8 @@ enum kvm_arm_vm_flavor {
> > > >>>>
> > > >>>>  struct kvm_arch {
> > > >>>>        struct kvm_s2_mmu mmu;
> > > >>>> +      /* Capacity of the vCPU stage-2 memcaches */
> > > >>>> +      int mmu_page_cache_capacity;
> > > >>>
> > > >>> Why add a new struct member here, if you could instead use your
> > > >>> (MULTIPLIER * kvm_mmu_cache_min_pages(mmu) when you need it?
> > > >>>
> > > >>> You are already calculating kvm_mmu_cache_min_pages() anyway, so =
it's just
> > > >>> one extra operation, see below...
> > > >>
> > > >> Because a memcache has to be topped up with the same capacity every
> > > >> time, and with NV the vCPU's memcache is topped up for more than o=
ne
> > > >> stage-2.
> > > >
> > > > Ah, I see, the cache is the same based on a vcpu, and the S2_mmu de=
pend on
> > > > it being either the canonical mmu or a nested one. I had previously=
 misread
> > > > and thought that you were saving the capacity at the s2_mmu instead=
 of
> > > > kvm_arch.
> > > >
> > > > I still think there is a better way of doing this, maybe calculatin=
g the
> > > > maximum levels a current pagesize could have.
> > > >
> > > > Somethink like:
> > > >   capacity =3D VTCR_EL2_SL0_TO_LVLS(0b10);
> > > >
> > > > Since a guest never have a smaller pagesize, this could be safe, an=
d ends
> > > > up being compile-time as well.
> > > >
> > >
> > > Agree that a host-wide value would be nicer: it drops the struct memb=
er
> > > and the reasoning about when the shadow stage-2s are initialised, and
> > > it can be compile-time. SL0 =3D 0b10 isn't the deepest stage-2 with 1=
6K
> > > pages, though: with LPA2 and a 52-bit IPA it has 4 levels (SL0 =3D
> > > 0b11).
> > >
> > > How about we size the cache for the deepest stage-2 KVM can
> > > create, the one for a 52-bit IPA? No stage-2 can be deeper: neither a
> > > VM's IPA nor the shadow stage-2s' can exceed kvm_ipa_limit, and
> > > kvm_ipa_limit is at most 52 bits.
> >
> > I think it makes sense, but using plain 52 here would not be great if t=
his
> > get to increase in the future. What if we use get_kvm_ipa_limit() inste=
ad?
> > It's not built-time, but it's __ro_after_init.
> >
>
> Sure, that also gives hosts with a lower limit a smaller capacity. It
> needs kvm_get_vtcr()'s minimum of 2 levels, though: with 64K pages and
> a 32-bit limit, stage2_pgtable_levels() gives 1, so the capacity would
> be 0 and every top-up would fail. Computed once, after
> kvm_set_ipa_limit():
>
>         int levels =3D max_t(int, stage2_pgtable_levels(get_kvm_ipa_limit=
()), 2);
>
>         kvm_mmu_cache_capacity =3D 2 * (levels - 1);
>
> >
> > >
> > > Something like below maybe?
> > >
> > > diff -urN a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> > > --- a/arch/arm64/kvm/mmu.c  2026-11-17 16:28:54.000000000 -0800
> > > +++ b/arch/arm64/kvm/mmu.c  2026-11-30 11:39:13.490652336 -0800
> > > @@ -1289,6 +1289,9 @@
> > >                                 kvm_host_pa, mc);
> > >  }
> > >
> > > +/* Two maps on the deepest stage-2, which has a 52-bit IPA */
> > > +#define KVM_MMU_CACHE_CAPACITY     (2 * (stage2_pgtable_levels(52) -=
 1))
> > > +
> >
> > If your results show the same performance for 1x, why we care about usi=
ng
> > 2x here?
> >
> > Maybe something like
> > #define KVM_MMU_CACHE_CAPACITY() (stage2_pgtable_levels(get_kvm_ipa_lim=
it()) - 1)
> >
> > Adding a multiplier here would be ok if it has better performance.
>
> So mainly added a multiplier as I though Marc had something in mind as he
> said the new implementation "must cover more than a single mapping per to=
p-up"
> [1]. I dont see a performance difference between 1x, 2x, 4x...
>
> >
> > >  /**
> > >   * kvm_phys_addr_ioremap - map a device range to guest IPA
> > >   *
> > > @@ -1317,8 +1320,8 @@
> > >     guest_ipa &=3D PAGE_MASK;
> > >
> > >     for (addr =3D guest_ipa; addr < guest_ipa + size; addr +=3D PAGE_=
SIZE) {
> > > -           ret =3D kvm_mmu_topup_memory_cache(&cache,
> > > -                                            kvm_mmu_cache_min_pages(=
mmu));
> > > +           ret =3D __kvm_mmu_topup_memory_cache(&cache, KVM_MMU_CACH=
E_CAPACITY,
> > > +                                              kvm_mmu_cache_min_page=
s(mmu));
> > >             if (ret)
> > >                     break;
> > >
> > > @@ -1672,7 +1675,7 @@
> > >     int min_pages =3D kvm_mmu_cache_min_pages(mmu);
> > >
> > >     if (!is_protected_kvm_enabled())
> > > -           return kvm_mmu_topup_memory_cache(memcache, min_pages);
> > > +           return __kvm_mmu_topup_memory_cache(memcache, KVM_MMU_CAC=
HE_CAPACITY, min_pages);
> > >
> > >     return topup_hyp_memcache(memcache, min_pages);
> > >  }
> >
> > Yeah, that's the idea :)
> >
> > >
> > > That's 6 with 4K and 16K pages and 4 with 64K. VMs whose stage-2 has
> > > fewer levels keep a few more pages per vCPU than this current revision
> > > though.
> > >
> > >
> > > > [...]
> > > >>
> > > >> I tried your MULTIPLIER * min_pages version under QEMU with
> > > >> kvm-arm.mode=3Dnested: 4K pages, an IPA limit of 52 bits, and a 40=
-bit
> > > >> IPA VM whose L1 runs an L2. In all six runs, across two tests, L2's
> > > >> first fault that needs a refill hits that WARN_ON_ONCE() and KVM_R=
UN
> > > >> fails with EIO.
> > > >
> > > > Out of curiosity, is it fully KVM, or are you using QEMU to emulate=
 a
> > > > 4k-pagesize host?
> > >
> > >
> > > QEMU emulates the host. I don't have hardware with FEAT_NV2, so L0 is=
 a
> > > 4K kernel booted with kvm-arm.mode=3Dnested in qemu-system-aarch64 wi=
th
> > > TCG (-cpu max, virtualization=3Don). Only the NV tests ran that way,
> > > the numbers above are from the Grace host.
> > >
> >
> > Ah, I see your point.
> > The issue is that QEMU TCG is not really great for gathering performance
> > numbers :(
> >
> > I can try running the tests for you in a NV2-enabled machine, if that's=
 ok
> > :)
> >
> > > >
> > > > Is it hitting with which value for MULTIPLIER?
> > > > Ah, you mean based in the version that multiplies
> > > > kvm_mmu_cache_min_pages(), yeah, as I mentioned above, you were rig=
ht in
> > > > not using the min for that.
> > >
> > > Any multiplier hits it, because the VM's stage-2 and the
> > > shadow ones have different kvm_mmu_cache_min_pages(), 2 and 3 there.
> >
> > All right, let's instead use the stage2_pgtable_levels approach from ab=
ove,
> > with
> >
>
> This got cut off after "with"..
>
> Would you be ok with something like below as next revision?

[Severity: High]
The commit message is missing a top-level Signed-off-by: trailer (the only
one present is nested inside the quoted email thread from an earlier
revision).

[Severity: Medium]
The commit message body is a raw mailing-list reply thread containing nested
quotes and obsolete inline diffs rather than a standalone changelog, and bo=
th
the subject line and the reply text mismatch the implementation:

arch/arm64/kvm/mmu.c:kvm_mmu_init_cache_capacity() {
	int levels =3D max_t(int, stage2_pgtable_levels(get_kvm_ipa_limit()), 2);

	kvm_mmu_cache_capacity =3D levels - 1;
}

Rather than sizing the cache per-VM from kvm_mmu_cache_min_pages() or setti=
ng
kvm_mmu_cache_capacity =3D 2 * (levels - 1) as shown in the reply text, the
code computes a host-wide kvm_mmu_cache_capacity of levels - 1 once from
stage2_pgtable_levels(get_kvm_ipa_limit()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202155250.2039=
954-1-usama.arif@linux.dev?part=3D1
