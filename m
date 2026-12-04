Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397356;
	b=FOdJ6+T/rpMLL17fmxOVWefGBMSKNVzwFgzwUWfEyit+AHaiVDDijfbyFFzUjl+GZnC4
	 SiM05XmQivV0hPsfdNqqjRtLFkBPNxqBJHpoiNQnEQ35DZbIGkZDh8Vh12KCOgEahdXOn
	 8JhpLVqoocL4gF0R8N0ttJO/liHb1Wod3v29xFIYANKs+NmyfXTnhPhBb3Pxn8nW732hH
	 4Mz6Pu3deQhe14krg1iWvY3xZKjwG3Um04ef6790V78/ivxxzrGB5ZGlMfxtdJZodPwZO
	 FFUl8ElUO9XWiRRbd5mE6h4TpF4iNO/NsKbLpbPDY6QsdukyIhGFEPgDOZWI/vfV6yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397356;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=PdB781uYa3hHjaaFPTsTSM1Dp1UkVC9hRMICX2rnDuk=;
	b=kjXff2i723aFQKq8vMdJSfHbaNKuxR+q/amZ6/yImXLqC5zSdt9m8UUT/EDVLQ0VAYVW
	 5BJnyxdtrvSvqQycXIHwkC7b+Lg2NRmtG9NGx+hi7E8LQMPmiCDU3eizT27cYan6o3Tt0
	 YEjI04GH4vnXz+r3YZLhN33TF1LQh/vL92X0H4tpWLRgI/LyfpC3Rzlo7UjXbfuXYJRU5
	 jZcn/C3jC8NumqmZNHFMCKBo+vR5XLNCs0K78s31b1Vmj7Wyn299uHMdKbL9IX7hCwW9S
	 DOb5dFHbh/aPE7W3MJ1DSX5v2m5ALBfwn3aK4Xjrgj0KI9SsAW0VAGOSOqur+Gn94Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kc6352PW;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DD0E606A32C
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 15:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD0E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kc6352PW
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D470014BF;
	Fri,  4 Dec 2026 07:15:51 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DAC6A3F632;
	Fri,  4 Dec 2026 07:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796397354; bh=S2Gp8ckTtACqZqydObgb6zkg+1mKJJxQfo2DhR0PGHs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kc6352PWRiEHGgTQdDPX5jerWBKnjq98Aj/iAKjV3rN99uVAjjQiP7NJO/UE9X4eq
	 kvFa31xIxH1stvtZx13IYwGp2cf14NClUEOZLh7pvXkkujmylHkG5Xk8JSCXZGMALg
	 VrFtoBD/T6m4+QxOdWREmtSZf/ntrtpm1/TWCtIQ=
From: Leonardo Bras <leo.bras@arm.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Leonardo Bras <leo.bras@arm.com>,
	ljs@kernel.org,
	maz@kernel.org,
	oupton@kernel.org,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH v2] KVM: arm64: Size the stage-2 memcache from kvm_mmu_cache_min_pages()
Date: Fri,  4 Dec 2026 15:15:41 +0000
Message-ID: <axLZHfQiBNpbAHCH@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204150532.2036376-1-usama.arif@linux.dev>
References: <axBWA1Yel-IQzmnU@LeoBrasDK> <20261204150532.2036376-1-usama.arif@linux.dev>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Fri, Dec 04, 2026 at 07:05:31AM -0800, Usama Arif wrote:
> On Wed,  2 Dec 2026 17:31:48 +0000 Leonardo Bras <leo.bras@arm.com> wrote:
> 
> > On Wed, Dec 02, 2026 at 07:49:13AM -0800, Usama Arif wrote:
> > > On Tue,  1 Dec 2026 12:46:22 +0000 Leonardo Bras <leo.bras@arm.com> wrote:
> > > 
> > > > On Mon, Nov 30, 2026 at 08:05:32PM +0000, Usama Arif wrote:
> > > > > 
> > > > > 
> > > > > On 30/11/2026 10:29, Leonardo Bras wrote:
> > > > > > On Mon, Nov 30, 2026 at 05:31:19PM +0000, Usama Arif wrote:
> > > > > >>
> > > > > >>
> > > > > >> On 30/11/2026 07:26, Leonardo Bras wrote:
> > > > > >>> On Mon, Nov 30, 2026 at 06:30:39AM -0800, Usama Arif wrote:
> > > > > >>>> When fewer than kvm_mmu_cache_min_pages() pages are left, a stage-2
> > > > > >>>> fault that may need new tables refills the vCPU's memcache to
> > > > > >>>> KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE, 40 on arm64. A map allocates at most
> > > > > >>>> one table per level below the preallocated root, which is
> > > > > >>>> kvm_mmu_cache_min_pages() and at most 3 pages. Only vCPU destruction
> > > > > >>>> frees the memcache, so whatever a refill leaves unused stays allocated:
> > > > > >>>> up to 2.5 MiB per vCPU with 64 KiB pages. On a 64 KiB host running 101
> > > > > >>>> VMs with 4 vCPUs and 1 GiB each, the memcaches held 986 MiB, against
> > > > > >>>> 25 MiB of stage-2 tables in use.
> > > > > >>>>
> > > > > >>>> Size the memcache at twice the largest kvm_mmu_cache_min_pages() of the
> > > > > >>>> VM's stage-2s instead,
> > > > > >>>
> > > > > >>> Why 2? New heuristic to replace the current one? :P
> > > > > >>>
> > > > > >>> But really, do you have any performance numbers for 1, 2 and 4+ worst-case 
> > > > > >>> block split maps? That would be good to have as a reason for picking a 
> > > > > >>> multiplier.
> > > > > >>>
> > > > > >>
> > > > > >> 2 is the smallest multiple that does what Marc asked for on v1, a
> > > > > >> capacity that covers more than one mapping per top-up [1].
> > > > > >>
> > > > > >> I put numbers in the commit message below and in [2] for using 
> > > > > >> a fixed value of 40 vs 2 x kvm_mmu_cache_min_pages() and didnt see a
> > > > > >> regression so didnt see a reason to test other multipliers, as that would
> > > > > >> just be wasting memory without any performance benefits?
> > > > > > 
> > > > > > You tested for 2x, I asked if you also tested 1x, 2x, 4x, and so on.
> > > > > 
> > > > > Ah sorry, maybe I am confused.
> > > > > 
> > > > > So the reason I am saying I only did 2x is because Marc asked for a capacity
> > > > > that covers more than one map per top-up (so that ruled out 1x),
> > > > > and using 2x didnt show any regression for block splitting and faults,
> > > > > so I didnt see a reason to test for 4x as thats just allocating more memory
> > > > > without any benefits.
> > > > > 
> > > > 
> > > > Okay, but if he was worried about performance regression, I think it would 
> > > > be nice to have the results for 1x as well, just to evaluate how much of a 
> > > > regression that is.
> > > > 
> > > > > > 
> > > > > > I am not 100% sure Marc asked for a multiple like that, but even if it was, 
> > > > > 
> > > > > Ah no not at all, Marc just said he wants more than one map per top-up.
> > > > > 
> > > > > 2x was something I did. I asked if 2x made sense in [1].
> > > > > 
> > > > > 
> > > > > > he seems to be worried about performance on block splitting and re-faulting 
> > > > > > (as you tested). Having 1x, 2x and 4x at least would help us better 
> > > > > > understand the kind of impact that would have.
> > > > > > 
> > > > > 
> > > > > Sure! I have attached it below.
> > > > > 
> > > > > >>
> > > > > >>>> so that each refill covers at least two
> > > > > >>>> worst-case maps. With NV, the vCPU's memcache also feeds the shadow
> > > > > >>>> stage-2s, and a memcache's capacity can't change once used, so record
> > > > > >>>> the largest value as each stage-2 is initialised. The VM's stage-2 is
> > > > > >>>> set up at VM creation and the first shadow stage-2s by the first
> > > > > >>>> KVM_ARM_VCPU_INIT, before any vCPU can fault, and later shadow stage-2s
> > > > > >>>> have the same size. kvm_phys_addr_ioremap()'s temporary memcache uses
> > > > > >>>> the same capacity, so arm64 no longer uses the value of
> > > > > >>>> KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE.
> > > > > >>>>
> > > > > >>>> With a 48-bit IPA, the capacity is 4 pages with 16 KiB and 64 KiB pages
> > > > > >>>> and 6 with 4 KiB pages; with the default 40-bit IPA, 2 and 4. On the
> > > > > >>>> host above and on a production host also running 101 VMs with 4 vCPUs
> > > > > >>>> each, both with 64 KiB pages and 48-bit IPA VMs:
> > > > > >>>>
> > > > > >>>>                      memcaches                saved
> > > > > >>>>                      before      after
> > > > > >>>>   host above         986 MiB     81 MiB       905 MiB
> > > > > >>>>   production host    869 MiB     <= 101 MiB   >= 768 MiB
> > > > > >>>>
> > > > > >>>> A memcache now refills at most once every two tables, as a capacity of
> > > > > >>>> 4 does with 4 KiB pages and a 48-bit IPA. Measured that way, per fault
> > > > > >>>> for the median vCPU, one VM at a time:	
> > > > > >>>>
> > > > > >>>>                                         40           4
> > > > > >>>>   2M blocks split under dirty logging   4.9-5.1 us   4.9-5.0 us
> > > > > >>>>   1G block split, then refaulted        2.7-2.8 us   2.8 us
> > > > > >>>>   every fault allocating a table        4.0-4.1 us   3.7-4.1 us
> > > > > >>>>
> > > > > >>>
> > > > > >>> Would be nice to have numbers for 16k and 64k as well, as longer tables 
> > > > > >>> may just in case longer tables have different impact. If you run them, 
> > > > > >>> please share the numbers for the whole operation, instead of a per-fault 
> > > > > >>> version, as well as which code you used to test this, so people can 
> > > > > >>> reproduce if they want. 
> > > > > >>>
> > > > > >>
> > > > > >> I tested above with 4K, 16K and 64K base pages and the numbers are
> > > > > >> similar, i.e. no regression found.
> > > > > >>
> > > > > >> Full disclosure, the benchmark was generated by LLM and I didn't
> > > > > >> want to put LLM crap in reply, but I can share the raw results and
> > > > > >> benchmark if you would like.
> > > > > > 
> > > > > > I think it's now even more important that we see the tests, as the 
> > > > > > LLM-generated one could be measuring stuff wrong.
> > > > > > 
> > > > > > Also, the results are important, mainly if they are composed with the 
> > > > > > multiplier in the previous comment.  
> > > > > > 
> > > > > 
> > > > > Sure, the tests are at [2] and [3]. You need [4] if you want to iterate
> > > > > quickly.
> > > > > 
> > > > > I ran them on one Grace host (72 CPU). The minimum is the 3 pages with
> > > > > 4K and 2 with 16K and 64K, so the capacities are:
> > > > > 
> > > > >                40    4x    2x    1x
> > > > >   4K           40    12     6     3
> > > > >   16K, 64K     40     8     4     2
> > > > > 
> > > > > Each run creates 16 VMs with 4 vCPUs, one VM at a time. Each vCPU times
> > > > > its KVM_RUN with CLOCK_MONOTONIC until the guest exits through MMIO at
> > > > > the end of the phase, and the programs check that every store landed.
> > > > > Each cell is the median of the 16 VMs, given as the range over 3 rounds.
> > > > > 
> > > > >   split   kvmsplit. Each vCPU writes one page of every huge page in its
> > > > >           1 GiB share, so stage-2 maps them as blocks. Then dirty
> > > > >           logging is enabled (no eager splitting) and each vCPU writes
> > > > >           another page of every block, so each write splits a block and
> > > > >           allocates a table: 512 2M blocks per vCPU with 4K, 32 32M
> > > > >           blocks with 16K, 2 512M blocks with 64K. Time per VM: the
> > > > >           slowest vCPU's split.
> > > > >   sparse  kvmsparse. 8000 one-page memslots per vCPU, one last-level
> > > > >           table span apart, so every fault takes a table and the
> > > > >           memcache refills as often as it can. Time per VM: from the
> > > > >           first KVM_RUN to the last vCPU's exit.
> > > > > 
> > > > >   ms per VM          40           4x           2x           1x
> > > > >   4K   split         2.59-2.82    2.60-2.68    2.60-2.66    2.65-2.68
> > > > >        sparse        31.4-32.5    30.4-31.5    30.2-31.9    30.3-32.1
> > > > >   16K  split         0.157-0.184  0.197-0.205  0.198-0.206  0.197-0.205
> > > > >        sparse        36.1-37.4    36.0-36.6    35.6-37.9    35.6-36.5
> > > > >   64K  split         0.025-0.026  0.026        0.026-0.027  0.028-0.029
> > > > >        sparse        51.9-52.3    50.2-51.6    49.8-50.8    50.4-52.4
> > > > > 
> > > > > The capacity makes no difference beyond the noise, down to 1x.
> > > > > 
> > > > 
> > > > Cool!
> > > > Just in case, I would also retest 16k split for 40, as it's the only one 
> > > > that differs significantly from the others.
> > > 
> > > I tried again and it reproduces on a separate boot with 128 blocks per vCPU
> > > (0.71-0.76 ms per VM with 40, 0.75-0.79 with 1x, 2x and 4x), so very slightly
> > > higher. but nothing is lost by going below 40. With 40, the split's tables had
> > > already been allocated while the blocks were mapped, so the split only used
> > > them: the allocations moved earlier, they didn't go away. So we should still
> > > lower it below 40.
> > > 
> > > > 
> > > > I also recommend repeating the tests for a guest memory backed by 4k 
> > > > level-1 blocks (1G), as it would stress a bit more the cache.
> > > > 
> > > 
> > > Thanks! I tested this now, with one 1G block per vCPU, then dirty logging
> > > and a write every 2M. No difference there either:
> > > 
> > >   ms per VM          40           4x           2x           1x
> > >   4K   1G split      1.47-1.51    1.50         1.51-1.53    1.49-1.51
> > > 
> > > Only the first write takes two tables, though. But with 1x the
> > > memcache already refills after every table it hands out, in all the
> > > tests.
> > > 
> > > > > 
> > > > > >>
> > > > > >>>> Suggested-by: Marc Zyngier <maz@kernel.org>
> > > > > >>>> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> > > > > >>>> ---
> > > > > >>>>  arch/arm64/include/asm/kvm_host.h |  2 ++
> > > > > >>>>  arch/arm64/kvm/mmu.c              | 19 +++++++++++++++----
> > > > > >>>>  2 files changed, 17 insertions(+), 4 deletions(-)
> > > > > >>>>
> > > > > >>>> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
> > > > > >>>> index 97332ffcb1300e..e96c6208686240 100644
> > > > > >>>> --- a/arch/arm64/include/asm/kvm_host.h
> > > > > >>>> +++ b/arch/arm64/include/asm/kvm_host.h
> > > > > >>>> @@ -413,6 +413,8 @@ enum kvm_arm_vm_flavor {
> > > > > >>>>  
> > > > > >>>>  struct kvm_arch {
> > > > > >>>>  	struct kvm_s2_mmu mmu;
> > > > > >>>> +	/* Capacity of the vCPU stage-2 memcaches */
> > > > > >>>> +	int mmu_page_cache_capacity;
> > > > > >>>
> > > > > >>> Why add a new struct member here, if you could instead use your 
> > > > > >>> (MULTIPLIER * kvm_mmu_cache_min_pages(mmu) when you need it?
> > > > > >>>
> > > > > >>> You are already calculating kvm_mmu_cache_min_pages() anyway, so it's just 
> > > > > >>> one extra operation, see below...
> > > > > >>
> > > > > >> Because a memcache has to be topped up with the same capacity every
> > > > > >> time, and with NV the vCPU's memcache is topped up for more than one
> > > > > >> stage-2.
> > > > > > 
> > > > > > Ah, I see, the cache is the same based on a vcpu, and the S2_mmu depend on 
> > > > > > it being either the canonical mmu or a nested one. I had previously misread 
> > > > > > and thought that you were saving the capacity at the s2_mmu instead of 
> > > > > > kvm_arch.
> > > > > > 
> > > > > > I still think there is a better way of doing this, maybe calculating the 
> > > > > > maximum levels a current pagesize could have.
> > > > > > 
> > > > > > Somethink like:
> > > > > > 	capacity = VTCR_EL2_SL0_TO_LVLS(0b10);
> > > > > > 
> > > > > > Since a guest never have a smaller pagesize, this could be safe, and ends 
> > > > > > up being compile-time as well.
> > > > > > 
> > > > > 
> > > > > Agree that a host-wide value would be nicer: it drops the struct member
> > > > > and the reasoning about when the shadow stage-2s are initialised, and
> > > > > it can be compile-time. SL0 = 0b10 isn't the deepest stage-2 with 16K
> > > > > pages, though: with LPA2 and a 52-bit IPA it has 4 levels (SL0 =
> > > > > 0b11).
> > > > > 
> > > > > How about we size the cache for the deepest stage-2 KVM can
> > > > > create, the one for a 52-bit IPA? No stage-2 can be deeper: neither a
> > > > > VM's IPA nor the shadow stage-2s' can exceed kvm_ipa_limit, and
> > > > > kvm_ipa_limit is at most 52 bits.
> > > > 
> > > > I think it makes sense, but using plain 52 here would not be great if this 
> > > > get to increase in the future. What if we use get_kvm_ipa_limit() instead?
> > > > It's not built-time, but it's __ro_after_init.
> > > > 
> > > 
> > > Sure, that also gives hosts with a lower limit a smaller capacity. It
> > > needs kvm_get_vtcr()'s minimum of 2 levels, though: with 64K pages and
> > > a 32-bit limit, stage2_pgtable_levels() gives 1, so the capacity would
> > > be 0 and every top-up would fail. Computed once, after
> > > kvm_set_ipa_limit():
> > > 
> > > 	int levels = max_t(int, stage2_pgtable_levels(get_kvm_ipa_limit()), 2);
> > > 
> > > 	kvm_mmu_cache_capacity = 2 * (levels - 1);
> > > 
> > > > 
> > > > > 
> > > > > Something like below maybe?
> > > > > 
> > > > > diff -urN a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> > > > > --- a/arch/arm64/kvm/mmu.c	2026-11-17 16:28:54.000000000 -0800
> > > > > +++ b/arch/arm64/kvm/mmu.c	2026-11-30 11:39:13.490652336 -0800
> > > > > @@ -1289,6 +1289,9 @@
> > > > >  				    kvm_host_pa, mc);
> > > > >  }
> > > > >  
> > > > > +/* Two maps on the deepest stage-2, which has a 52-bit IPA */
> > > > > +#define KVM_MMU_CACHE_CAPACITY	(2 * (stage2_pgtable_levels(52) - 1))
> > > > > +
> > > > 
> > > > If your results show the same performance for 1x, why we care about using 
> > > > 2x here? 
> > > > 
> > > > Maybe something like
> > > > #define KVM_MMU_CACHE_CAPACITY() (stage2_pgtable_levels(get_kvm_ipa_limit()) - 1)
> > > > 
> > > > Adding a multiplier here would be ok if it has better performance.
> > > 
> > > So mainly added a multiplier as I though Marc had something in mind as he
> > > said the new implementation "must cover more than a single mapping per top-up"
> > > [1]. I dont see a performance difference between 1x, 2x, 4x...
> > > 
> > > > 
> > > > >  /**
> > > > >   * kvm_phys_addr_ioremap - map a device range to guest IPA
> > > > >   *
> > > > > @@ -1317,8 +1320,8 @@
> > > > >  	guest_ipa &= PAGE_MASK;
> > > > >  
> > > > >  	for (addr = guest_ipa; addr < guest_ipa + size; addr += PAGE_SIZE) {
> > > > > -		ret = kvm_mmu_topup_memory_cache(&cache,
> > > > > -						 kvm_mmu_cache_min_pages(mmu));
> > > > > +		ret = __kvm_mmu_topup_memory_cache(&cache, KVM_MMU_CACHE_CAPACITY,
> > > > > +						   kvm_mmu_cache_min_pages(mmu));
> > > > >  		if (ret)
> > > > >  			break;
> > > > >  
> > > > > @@ -1672,7 +1675,7 @@
> > > > >  	int min_pages = kvm_mmu_cache_min_pages(mmu);
> > > > >  
> > > > >  	if (!is_protected_kvm_enabled())
> > > > > -		return kvm_mmu_topup_memory_cache(memcache, min_pages);
> > > > > +		return __kvm_mmu_topup_memory_cache(memcache, KVM_MMU_CACHE_CAPACITY, min_pages);
> > > > >  
> > > > >  	return topup_hyp_memcache(memcache, min_pages);
> > > > >  }
> > > > 
> > > > Yeah, that's the idea :)
> > > > 
> > > > > 
> > > > > That's 6 with 4K and 16K pages and 4 with 64K. VMs whose stage-2 has
> > > > > fewer levels keep a few more pages per vCPU than this current revision
> > > > > though.
> > > > > 
> > > > > 
> > > > > > [...]
> > > > > >>
> > > > > >> I tried your MULTIPLIER * min_pages version under QEMU with
> > > > > >> kvm-arm.mode=nested: 4K pages, an IPA limit of 52 bits, and a 40-bit
> > > > > >> IPA VM whose L1 runs an L2. In all six runs, across two tests, L2's
> > > > > >> first fault that needs a refill hits that WARN_ON_ONCE() and KVM_RUN
> > > > > >> fails with EIO.
> > > > > > 
> > > > > > Out of curiosity, is it fully KVM, or are you using QEMU to emulate a 
> > > > > > 4k-pagesize host?
> > > > > 
> > > > > 
> > > > > QEMU emulates the host. I don't have hardware with FEAT_NV2, so L0 is a
> > > > > 4K kernel booted with kvm-arm.mode=nested in qemu-system-aarch64 with
> > > > > TCG (-cpu max, virtualization=on). Only the NV tests ran that way,
> > > > > the numbers above are from the Grace host.
> > > > > 
> > > > 
> > > > Ah, I see your point.
> > > > The issue is that QEMU TCG is not really great for gathering performance 
> > > > numbers :(
> > > > 
> > > > I can try running the tests for you in a NV2-enabled machine, if that's ok 
> > > > :)
> > > > 
> > > > > > 
> > > > > > Is it hitting with which value for MULTIPLIER?
> > > > > > Ah, you mean based in the version that multiplies  
> > > > > > kvm_mmu_cache_min_pages(), yeah, as I mentioned above, you were right in 
> > > > > > not using the min for that.
> > > > > 
> > > > > Any multiplier hits it, because the VM's stage-2 and the
> > > > > shadow ones have different kvm_mmu_cache_min_pages(), 2 and 3 there.
> > > > 
> > > > All right, let's instead use the stage2_pgtable_levels approach from above, 
> > > > with   
> > > > 
> > > 
> > > 
> > > This got cut off after "with"..
> > >
> > 
> > Ah, sorry. I think I was going to mention a possible multiplier, if 
> > performance numbers show any difference.
> >  
> > > Would you be ok with something like below as next revision?
> > > 
> > > 
> > > diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
> > > index 32392ab..ca2827a 100644
> > > --- a/arch/arm64/include/asm/kvm_mmu.h
> > > +++ b/arch/arm64/include/asm/kvm_mmu.h
> > > @@ -200,6 +200,7 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu);
> > >  phys_addr_t kvm_mmu_get_httbr(void);
> > >  phys_addr_t kvm_get_idmap_vector(void);
> > >  int __init kvm_mmu_init(u32 hyp_va_bits);
> > > +void __init kvm_mmu_init_cache_capacity(void);
> > >  
> > >  static inline void *__kvm_vector_slot2addr(void *base,
> > >  					   enum arm64_hyp_spectre_vector slot)
> > > diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> > > index 157bf4b..3f5424c 100644
> > > --- a/arch/arm64/kvm/arm.c
> > > +++ b/arch/arm64/kvm/arm.c
> > > @@ -3278,6 +3278,8 @@ static __init int kvm_arm_init(void)
> > >  	if (err)
> > >  		return err;
> > >  
> > > +	kvm_mmu_init_cache_capacity();
> > > +
> > >  	err = kvm_arm_init_sve();
> > >  	if (err)
> > >  		return err;
> > > diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> > > index 042dc53..0432129 100644
> > > --- a/arch/arm64/kvm/mmu.c
> > > +++ b/arch/arm64/kvm/mmu.c
> > > @@ -37,6 +37,9 @@ u32 __ro_after_init __hyp_va_bits;
> > >  
> > >  static unsigned long __ro_after_init io_map_base;
> > >  
> > > +/* Capacity of the stage-2 memcaches */
> > > +static int __ro_after_init kvm_mmu_cache_capacity;
> > > +
> > >  #define KVM_PGT_FN(fn)		(!is_protected_kvm_enabled() ? fn : p ## fn)
> > >  
> > >  static int kvm_vm_init_vm_s2_ops(struct kvm *kvm);
> > > @@ -994,6 +997,18 @@ static int kvm_init_ipa_range(struct kvm_s2_mmu *mmu, unsigned long type)
> > >  	return 0;
> > >  }
> > >  
> > > +/*
> > > + * Cover the deepest stage-2 the host supports, which is the size
> > > + * of the shadow stage-2s that share a vCPU's memcache with the VM's stage-2.
> > > + * Like kvm_get_vtcr(), use at least 2 levels.
> > > + */
> > 
> > Ah, nice catch :)
> > 
> > > +void __init kvm_mmu_init_cache_capacity(void)
> > > +{
> > > +	int levels = max_t(int, stage2_pgtable_levels(get_kvm_ipa_limit()), 2);
> > > +
> > > +	kvm_mmu_cache_capacity = levels - 1;
> > > +}
> > > +
> > >  /*
> > >   * Assume that @pgt is valid and unlinked from the KVM MMU to free the
> > >   * page-table without taking the kvm_mmu_lock and without performing any
> > > @@ -1317,8 +1332,8 @@ int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
> > >  	guest_ipa &= PAGE_MASK;
> > >  
> > >  	for (addr = guest_ipa; addr < guest_ipa + size; addr += PAGE_SIZE) {
> > > -		ret = kvm_mmu_topup_memory_cache(&cache,
> > > -						 kvm_mmu_cache_min_pages(mmu));
> > > +		ret = __kvm_mmu_topup_memory_cache(&cache, kvm_mmu_cache_capacity,
> > > +						   kvm_mmu_cache_min_pages(mmu));
> > >  		if (ret)
> > >  			break;
> > >  
> > > @@ -1672,7 +1687,8 @@ static int topup_mmu_memcache(struct kvm_s2_mmu *mmu, void *memcache)
> > >  	int min_pages = kvm_mmu_cache_min_pages(mmu);
> > >  
> > >  	if (!is_protected_kvm_enabled())
> > > -		return kvm_mmu_topup_memory_cache(memcache, min_pages);
> > > +		return __kvm_mmu_topup_memory_cache(memcache, kvm_mmu_cache_capacity,
> > > +						    min_pages);
> > >  
> > >  	return topup_hyp_memcache(memcache, min_pages);
> > >  }
> > 
> > 
> > Humm, seems correct.
> > I think that's the best approach for not having to compute as much stuff in 
> > runtime, as it will basically become a load from a _ro* variable.
> > 
> > It's just my personal taste, but I would go with something like below[1], 
> > which does some extra arithm instructions at top up, but does not require 
> > an extra static variable or init function.
> 
> Thanks! I also like your version below more.  it keeps the change in mmu.c,
> and there's no init call that has to stay after kvm_set_ipa_limit(). I will
> send it as v3 on Monday if there are no objections by then.
> 
> Thanks for the reviews!
> Usama

Cool, thanks!
Leo

> 
> > 
> > But in any case, if we have good test results with this approach, it
> > would be a good time to get maintainers opinion on that.
> > 
> > Thanks!
> > Leo 
> > 
> > 
> > 
> > [1]
> > > --- a/arch/arm64/kvm/mmu.c
> > > +++ b/arch/arm64/kvm/mmu.c
> > @@
> > +static int kvm_mmu_cache_capacity(void) 
> > +{
> > +	int levels = stage2_pgtable_levels(get_kvm_ipa_limit());
> > +
> > +	if (levels < 2)
> > +		levels = 2;
> > +
> > +	return levels - 1;
> > +
> > +}
> > 
> > @@ -1317,8 +1332,8 @@ int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
> >  	guest_ipa &= PAGE_MASK;
> >  
> >  	for (addr = guest_ipa; addr < guest_ipa + size; addr += PAGE_SIZE) {
> > -		ret = kvm_mmu_topup_memory_cache(&cache,
> > -						 kvm_mmu_cache_min_pages(mmu));
> > +		ret = __kvm_mmu_topup_memory_cache(&cache, kvm_mmu_cache_capacity(),
> > +						   kvm_mmu_cache_min_pages(mmu));
> >  		if (ret)
> >  			break;
> >  
> > @@ -1672,7 +1687,8 @@ static int topup_mmu_memcache(struct kvm_s2_mmu *mmu, void *memcache)
> >  	int min_pages = kvm_mmu_cache_min_pages(mmu);
> >  
> >  	if (!is_protected_kvm_enabled())
> > -		return kvm_mmu_topup_memory_cache(memcache, min_pages);
> > +		return __kvm_mmu_topup_memory_cache(memcache, kvm_mmu_cache_capacity(),
> > +						    min_pages);
> >  
> >  	return topup_hyp_memcache(memcache, min_pages);
> >  }
> > 
> > 
