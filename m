Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453277;
	b=GSm9SyPHdNpj/9bLUxgM1efd1KlVkFI6HLt5w/BlQ2sMLG6p9e/yNxCrGPFBq2wzyoq3
	 fmS7pXKkYRmkCA/qcYl3AA7rmUouvESRhaDq3+HK81DVNMJeX43DBbHWnRIxhdP0LYWeN
	 RPKMxN9qcTUxhhWwe+1uvAtjh+pfiBJGF4XAr5eZm0YfhQZEleqmNwkaFbLXQkQD7KIO/
	 JioHTR50UfvlwgW3oEn8COPN6u1wN5sX0e4HJmgbgT/UENU68fIkcSvwEhCpgkyKWLPbX
	 xHIAHvGoFd2BvaBcBSKCTGwrB2qzmXeiZBwbelpQXSh3i+g+B5iP04qjo4T03IE81Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453277;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hSCsrK0ILaPRGrMwtMEKA4lAy0tDzJ/G10q7LpUu4vM=;
	b=gJHgOGnMqQ0u234ym1XA1p5xRm99O7M1uSxp9oVPPBRuHXM/0bm1I9qtdEi5rZh8xU1r
	 /qxfr8Qz/reSv1Gq3zrtXbPfS4U6p1EUIqizfg2yAZGWXrrRh5/tf/udBYATHCVZMlcX4
	 tzpQ8Nlw1wDXG5YyEAfzfVQmowpZViVKwbMmisub0xu+9DsGDJT4qfeIsxPOtSsZyYFkq
	 J4D9LTax7up4K7ol5c3LOrNcV4T/jbxGqPsY2KmLetL8lqhHcRE3f4ARIzELm7UdXaS5b
	 GfbRM6zYR0M+6PxJVItDzPgutD5XToSEkLpm/vfSGqJT5/cZx2nxRs3Xae6PTnUvezA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lRGMBk9U;
	arc=none smtp.remote-ip=95.215.58.112
Received: from mta1.migadu.com (out-112.mta1.migadu.com [95.215.58.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800CB606A693
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 20:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800CB606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lRGMBk9U
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ie/yS4v95k9W10VdiZRe3QpekJmcbAfZybfNJQukEtY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797453273; v=1; x=1798058073;
 b=lRGMBk9UpubuQL3Y3HPdRmziMi/ezF2O6lbN+Rkw30F/0Cih48h5DxKzVAIvmw8u5jd7HP4i
 Xcg/zvA7XM141PLAwTj4qT9h8irJvnNsMlaOG2YZq36WWj8SLUMJp8O4sh1RVFlLCN1OAEdPztO
 We3Fizgg0OC4uYhlO1+fFi+o=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id f9c4e35256a9da9a;
	Wed, 16 Dec 2026 20:34:32 +0000
X-Mizu-Trace-ID: f9c4e35256a9da9a
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>,
	leo.bras@arm.com,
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
Subject: Re: [PATCH v3] KVM: arm64: Size the stage-2 memcache from kvm_mmu_cache_min_pages()
Date: Wed, 16 Dec 2026 12:34:25 -0800
Message-ID: <20261216203426.545815-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <ax_8QQhXKr8fLYzQ@gremlin>
References: 
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 15:05:34 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> The subject is kinda not correct as you don't actually call
> kvm_mmu_cache_min_pages() :P

Yes, thanks for pointing that out, next version will be:
"KVM: arm64: Size the stage-2 memcaches from the IPA limit".

>
> On Mon, Dec 07, 2026 at 06:45:04AM -0800, Usama Arif wrote:
> > When fewer than kvm_mmu_cache_min_pages() pages are left, a stage-2
> > fault that may need new tables refills the vCPU's memcache to
> > KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE, 40 on arm64, although one map
> > allocates at most kvm_mmu_cache_min_pages(), 3 or fewer. Only vCPU
> > destruction frees the memcache, so the rest stays allocated: up to
> > 2.5 MiB per vCPU with 64 KiB pages. On a 64 KiB host running 101 VMs
> > with 4 vCPUs and 1 GiB each, the memcaches held 986 MiB, against 25 MiB
> > of stage-2 tables in use.
> >
> > Size the memcaches at kvm_mmu_cache_min_pages() of the deepest stage-2
> > the host supports, the one for kvm_ipa_limit, so that a refill covers
> > one map on any of a VM's stage-2s. A memcache's capacity can't change
> > once it has been used, and with NV the vCPU's memcache also feeds the
> > shadow stage-2s, which are sized from kvm_ipa_limit.
> > kvm_phys_addr_ioremap()'s temporary memcache uses the same capacity.
> > The pKVM hypervisor memcache and the eager split cache are unchanged.
> >
> > With a 48-bit IPA limit, that is 3 pages with 4 KiB pages and 2 with
> > 16 KiB and 64 KiB pages, so the memcaches on the host above hold at
> > most 51 MiB instead of 986 MiB, saving at least 935 MiB. Stage-2 faults
> > took as long as with 40 on 4 KiB, 16 KiB and 64 KiB kernels, and so did
> > block splits under dirty logging with 4 KiB pages. With 16 KiB and
> > 64 KiB pages, splits were up to about 0.1 ms per VM faster with 40,
> > which allocates their tables in advance and in bigger batches.
> >
> > Suggested-by: Marc Zyngier <maz@kernel.org>
> > Suggested-by: Leonardo Bras <leo.bras@arm.com>
> > Signed-off-by: Usama Arif <usama.arif@linux.dev>
> 
> I commented over on the patch itself, but this is reliant on [0] as
> otherwise reducing the amount topped up can trigger the bug fixed there a
> lot more easily.
> 
> I think the dependency should probably be stated here also.
> 

Agreed, I will state it in v4.

> [0]:https://lore.kernel.org/kvmarm/20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org/
> 
> > ---
> > v2 -> v3: ttps://lore.kernel.org/all/20261130143039.867874-1-usama.arif@linux.dev/
> > - One capacity per host from kvm_ipa_limit, computed at top-up, instead
> >   of one per VM in struct kvm_arch (Leo).
> > - Cover one map instead of two. 2x and 4x were no faster than 1x [2].
> >
> > [2] https://lore.kernel.org/all/25bc8bdf-53b4-40ad-ad56-db71aedd0d23@linux.dev/
> > ---
> >  arch/arm64/kvm/mmu.c | 19 ++++++++++++++++---
> >  1 file changed, 16 insertions(+), 3 deletions(-)
> >
> > diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> > index 042dc53267cb36..4491a4ce67b1ba 100644
> > --- a/arch/arm64/kvm/mmu.c
> > +++ b/arch/arm64/kvm/mmu.c
> > @@ -994,6 +994,18 @@ static int kvm_init_ipa_range(struct kvm_s2_mmu *mmu, unsigned long type)
> >  	return 0;
> >  }
> >
> > +/*
> > + * Cover the deepest stage-2 the host supports, which is the size of the shadow
> > + * stage-2s that share a vCPU's memcache with the VM's stage-2. Like
> > + * kvm_get_vtcr(), use at least 2 levels.
> 
> You're not really saying why you're using 2 levels? I guess maybe clearer
> as 'see comment in kvm_get_vtcr()'?
> 
> But actually that kind of points to a duplication here really I think.
> 
> > + */
> > +static int kvm_mmu_cache_capacity(void)
> > +{
> > +	int levels = max_t(int, stage2_pgtable_levels(get_kvm_ipa_limit()), 2);
> 
> I don't think this has to be a max_t(), could just be:
> 
> 	const int levels = max(stage2_pgtable_levels...);
> 
> > +
> > +	return levels - 1;
> > +}
> 
> Actually I think you can just fold this into stage2_pgtable_levels() in
> stage2_pgtable.h like:
> 
> #define stage2_pgtable_levels(ipa)      max(ARM64_HW_PGTABLE_LEVELS((ipa) - 4), 2)
> 
> Since the only actual user of this function is kvm_get_vtcr(), which
> already immediately applies the max(..., 2) anyway.
> 
> Then kvm_mmu_cache_capacity() becomes:
> 
> static int kvm_mmu_cache_capacity(void)
> {
>         return kvm_stage2_levels_for_ipa(get_kvm_ipa_limit()) - 1;
> }
> 
> Which is lovely and neat :)
> 
> And obviously you can then de-duplicate the max(..., 2) bit from
> kvm_get_vtcr() too.
>

That's much nicer, thanks. kvm_get_vtcr() is indeed the only user, so in
v4 stage2_pgtable_levels() (I kept that name) applies the max(), and
kvm_get_vtcr() loses its clamp. Its comment about the 2 levels moves
next to the max(), which also answers why 2. kvm_mmu_cache_capacity()
becomes:

static int kvm_mmu_cache_capacity(void)
{
        return stage2_pgtable_levels(get_kvm_ipa_limit()) - 1;
}

and the max_t() goes away. kvm_get_vtcr() returns the same VTCR as
before for every IPA size.

Thanks,
Usama

> > +
> >  /*
> >   * Assume that @pgt is valid and unlinked from the KVM MMU to free the
> >   * page-table without taking the kvm_mmu_lock and without performing any
> > @@ -1317,8 +1329,8 @@ int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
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
> > @@ -1672,7 +1684,8 @@ static int topup_mmu_memcache(struct kvm_s2_mmu *mmu, void *memcache)
> >  	int min_pages = kvm_mmu_cache_min_pages(mmu);
> >
> >  	if (!is_protected_kvm_enabled())
> > -		return kvm_mmu_topup_memory_cache(memcache, min_pages);
> > +		return __kvm_mmu_topup_memory_cache(memcache, kvm_mmu_cache_capacity(),
> > +						    min_pages);
> >
> >  	return topup_hyp_memcache(memcache, min_pages);
> >  }
> > --
> > 2.53.1-Meta
> >
> 
> --
> Cheers, Lorenzo
> 
