Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000923;
	b=xI8ZN3AV51z1JNHd/Fy0Iv2i9JL7a+26FHBxjj1yeIRPHFAM7kCckpLuAO9B8Cn+HPAA
	 82wSuOvpzGxLhYoHBVySl1ICeby1+u2xTE1nC+OAOz9Re7zlhFHGanIpm5V2xfLz9hexV
	 Kw+jfZ0oCTMr6MMhmA1YmmMunKzQqv+HKpFXK+oLU4Ta6L7Jm5ugUX6eaz765pgrsZXY0
	 nHvqz1YAbrjXoTIggYPoxtWOJM61/YVnP8A48bTg2Ow9vtgbjgCmzKw5sy8fHMtAqMgGx
	 R/rbRw4T9d7OHUaWtSNpSyhfg3mRnYrY80C59yA2aVUl6lKx40Ky3StT3EQyJtY5Ufg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mdj6HIoi/zVy8ACfxQxd3DAZCZaJauEu21XKjYZ6amU=;
	b=kWLkP8ykIDza6/Inb1e/eMyDpjqYY6YdLg4cOmV666COT46fUEsf7mGl1mte9bvs7p4U
	 mf9b4OHtZhL3hb5p4jReoXeRIwy9pPNZBzr2rnHCS0rDSthjcwex4cFBJevGQfPrrKAk3
	 5hRNVmcZPi74WCRscNqjxAQnesydT+lphOpW4652yT1Te1gwAv9uWB6NObBLW6X8b/bix
	 QNznNph8Ahm6Pa2RL5odG/ORzPKMLQhQhZfdjLuL8UnzG7FNv1m3QYlKfXnyRHaSB7lLw
	 7q6396htpALFQa2V5dXqPTU6IVziGP3xXBuydfYrsHKYApAGxPOkdv9FZwr746gM6Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rksk05Kl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33094606A31A;
	Wed, 23 Dec 2026 04:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rksk05Kl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4A231F000D9;
	Wed, 23 Dec 2026 04:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000923;
	bh=Mdj6HIoi/zVy8ACfxQxd3DAZCZaJauEu21XKjYZ6amU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rksk05KlrQEc200AECIF1pajUkj8wfNKKPNjRRwF5RnlU4h0MvpRdkmV48Hn6QZeu
	 Qb2j5y6i5442WNwZXGeutxcT9zOLVErePK3nN0MPIxs+rtm/VCIAuHQ/0vDOUL71ot
	 23hBrEMuRqZD0b0Zrw9pALp4L8X8ivK9BDA6KG8sv9O3jOCmdhDPANSf/NHizGjz6c
	 5g2KyditEoD3Kc4aXqetH4zIaIyNn+y4LRkmdARycTEVjjS9eiLzse/TLR8Ifl8toY
	 qXioiQiGIOLSNHiPvXmktZ2k73yOcnr0ePmrb4+ntKXq/v721RfnNP5rbr1HjNsLke
	 ERHKDIDy9/Jzg==
Message-ID: <sashiko-outbox-285517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 57/86] KVM: arm64: pvm: Synchronize guest caches
 across shadow contexts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-58-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-58-jiangkunkun@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:42:02 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] KVM: arm64: pvm allows cacheable PFNMAP, causing unmapped VA
  CMO fault
- [High] KVM: arm64: per-leaf broadcast TLBIs during PVM shadow unmap
  under mmu_lock
- [Medium] KVM: arm64: stage2_map_walker_try_leaf() skips dcache clean
  for evicted leaf
- [Medium] KVM: arm64: PVM teardown destroys shadow leaves without
  pvm_clean_dcache()
- [Medium] KVM: arm64: redundant dcache_clean_pou() on PVM executable
  leaf faults
- [Medium] KVM: arm64: pvm: invalidate_icache_guest_page() skips dsb
  ishst under IDC
- [Medium] KVM: arm64: pvm: unwired stage2_flush_vm() leaves shadow
  caches unsynced
--

commit a27755d1cda13f5d9162136de2a6ab11e0878606
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Synchronize guest caches across shadow contexts

This commit adds data and instruction cache maintenance for PVM shadow
mappings on leaf install, unmap, and VM-wide flush paths, and disables
S2FWB-dependent shortcuts in PVM mode.

> diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
> index 87671a34ebca2..45f4d8325cc36 100644
> --- a/arch/arm64/kvm/hyp/pgtable.c
> +++ b/arch/arm64/kvm/hyp/pgtable.c

[ ... ]

> @@ -944,6 +945,10 @@ static void stage2_make_pte(const struct kvm_pgtable=
_visit_ctx *ctx, kvm_pte_t n
> =20
>  static bool stage2_unmap_defer_tlb_flush(struct kvm_pgtable *pgt)
>  {
> +	/* PVM must complete TLBI before cleaning the backing memory. */
> +	if (is_pvm_mode())
> +		return false;
> +
>  	/*
>  	 * If FEAT_TLBIRANGE is implemented, defer the individual
>  	 * TLB invalidations until the entire walk is finished, and

[Severity: High]
Can returning false here cause host-wide TLB shootdown storms and soft
lockups under write_lock(&kvm->mmu_lock)?

Because PVM maps exclusively at 4 KiB granularity, disabling deferred
TLB invalidation makes stage2_unmap_put_pte() call
__kvm_tlb_flush_vmid_ipa() on every unmapped leaf, which emits a
synchronous broadcast tlbi vmalle1is flushing all host and guest EL1&0
TLBs on every CPU.

stage2_apply_range() yields only at 1 GiB boundaries (and never when
may_block is false), so a single chunk can execute up to 262,144
synchronous broadcast TLBIs atomically under mmu_lock, triggerable from
unprivileged userspace via KVM_ARM_VCPU_INIT -> stage2_unmap_vm().
In pvm_unmap_mmu() for kernel shadows, kern_pgd is already detached and
flushed via __kvm_tlb_flush_vmid() beforehand, yet every leaf still
emits a redundant broadcast TLBI.

Batching PTE clears before a single context TLBI and then running
pvm_clean_dcache() would keep the TLBI-before-CMO ordering without
per-leaf broadcast TLBIs.

[ ... ]

> @@ -1069,8 +1087,10 @@ static int stage2_map_walker_try_leaf(const struct=
 kvm_pgtable_visit_ctx *ctx,
>  		return -EAGAIN;
> =20
>  	/* Perform CMOs before installation of the guest stage-2 PTE */
> -	if (!kvm_pgtable_walk_skip_cmo(ctx) && mm_ops->dcache_clean_inval_poc &&
> -	    stage2_pte_cacheable(pgt, new))
> +	if (is_pvm_mode())
> +		pvm_clean_dcache(new, mm_ops, granule);
> +	else if (!kvm_pgtable_walk_skip_cmo(ctx) && mm_ops->dcache_clean_inval_=
poc &&
> +		 stage2_pte_cacheable(pgt, new))
>  		mm_ops->dcache_clean_inval_poc(kvm_pte_follow(new, mm_ops),
>  					       granule);

[Severity: Medium]
Does replacing an existing valid leaf here skip cleaning the evicted RAM
page in ctx->old?

If two vCPUs sharing a shadow context race in pvm_vm_mem_abort() across
a guest stage-1 remap from RAM page A to page B, stage2_try_break_pte()
evicts ctx->old and completes TLBI, but only new is passed to
pvm_clean_dcache().  Page A is then removed without PoC clean and
invalidate, leaving dirty or stale cache lines visible to conflicting
cacheability aliases in the guest.

Calling pvm_clean_dcache(ctx->old, mm_ops, granule) when
kvm_pte_valid(ctx->old) and kvm_pte_to_phys(ctx->old) !=3D phys would
preserve the unmap coherency invariant.

[ ... ]

> @@ -1259,9 +1279,14 @@ static int stage2_unmap_walker(const struct kvm_pg=
table_visit_ctx *ctx,
>  	 */
>  	stage2_unmap_put_pte(ctx, mmu, mm_ops);
> =20
> -	if (need_flush && mm_ops->dcache_clean_inval_poc)
> +	if (is_pvm_mode()) {
> +		if (!childp)
> +			pvm_clean_dcache(ctx->old, mm_ops,
> +					 kvm_granule_size(ctx->level));
> +	} else if (need_flush && mm_ops->dcache_clean_inval_poc) {
>  		mm_ops->dcache_clean_inval_poc(kvm_pte_follow(ctx->old, mm_ops),
>  					       kvm_granule_size(ctx->level));
> +	}
> =20
>  	if (childp)
>  		mm_ops->put_page(childp);

[Severity: Medium]
Are live PVM shadow leaves cleaned during VM teardown?

kvm_destroy_vm() calls mmu_notifier_unregister() ->
kvm_arch_flush_shadow_all() -> kvm_uninit_stage2_mmu(), which destroys
kvm->arch.mmu via stage2_free_leaf() and clears kvm->arch.mmu.pgt
without calling pvm_clean_dcache().  kvm_pvm_destroy_mmu() then frees
suser_mmus[] and skern_mmus[] directly through kvm_free_stage2_pgd() ->
stage2_free_leaf().

If the guest wrote to backing RAM through Normal Non-Cacheable or Device
shadow mappings, stale host D-cache lines can persist over guest writes
after VM closure, corrupting shared or file-backed memory.  Unmapping
all PVM shadow tables in kvm_arch_flush_shadow_all() before
kvm_uninit_stage2_mmu() clears kvm->arch.mmu.pgt would ensure live
leaves are cleaned.

[ ... ]

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index f27db40edf508..7b4eddd579e8b 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -318,6 +318,8 @@ static void clean_dcache_guest_page(void *va, size_t =
size)
> =20
>  static void invalidate_icache_guest_page(void *va, size_t size)
>  {
> +	if (is_pvm_mode() && !cpus_have_final_cap(ARM64_HAS_CACHE_IDC))
> +		dcache_clean_pou((unsigned long)va, (unsigned long)va + size);
>  	__invalidate_icache_guest_page(va, size);
>  }

[Severity: High]
Can dcache_clean_pou() fault on an unmapped kernel VA for a cacheable
VM_PFNMAP or VM_MIXEDMAP memslot in PVM mode?

kvm_supports_cacheable_pfnmap() still returns true in PVM mode on hosts
with ARM64_HAS_STAGE2_FWB and ARM64_HAS_CACHE_DIC, so KVM advertises
KVM_CAP_ARM_CACHEABLE_PFNMAP_SUPPORTED and lets non-linear-mapped
cacheable PFNs into PVM shadow tables.  On a host that also lacks
ARM64_HAS_CACHE_IDC, kvm_s2_fault_compute_prot() marks the leaf
executable and stage2_map_walker_try_leaf() passes __va(phys) to
invalidate_icache_guest_page(), where dcache_clean_pou() faults with a
host kernel data abort.

Even when ARM64_HAS_CACHE_IDC is present, pvm_clean_dcache() returns
early on !pfn_is_map_memory(), leaving those cacheable PFNMAP leaves
without D-cache maintenance despite S2FWB not applying.  Returning false
from kvm_supports_cacheable_pfnmap() when is_pvm_mode() is true would
fix both the crash and the UAPI contract.

[Severity: Medium]
Does checking !cpus_have_final_cap(ARM64_HAS_CACHE_IDC) omit the
dsb ishst barrier needed on IDC=3D1 hosts?

In arch/arm64/mm/cache.S, dcache_clean_pou() already handles
ARM64_HAS_CACHE_IDC by replacing the dc cvau loop with dsb ishst so
prior stores reach the Point of Unification before I-cache maintenance
or instruction fetch.  On an execute-permission relaxation fault in
stage2_attr_walker(), pvm_clean_dcache() does not run, so skipping
dcache_clean_pou() on IDC=3D1 hosts leaves out that barrier and can allow
a guest to execute stale instructions written through an alias.

Calling dcache_clean_pou() unconditionally when is_pvm_mode() is true
keeps the dsb ishst on IDC=3D1 hosts without running dc cvau.

[Severity: Medium]
Is dcache_clean_pou() redundant here when called from
stage2_map_walker_try_leaf()?

On hosts without ARM64_HAS_CACHE_IDC, every initial executable 4 KiB
shadow leaf fault in stage2_map_walker_try_leaf() runs
pvm_clean_dcache() (dcache_clean_inval_poc) and then immediately calls
invalidate_icache_guest_page(), sweeping the same page again with
dcache_clean_pou().  Since cleaning to PoC already covers PoU, the PoU
clean is only needed on the execute-permission relaxation path in
stage2_attr_walker() where pvm_clean_dcache() does not run.

[ ... ]

> @@ -441,9 +443,13 @@ static void stage2_flush_vm(struct kvm *kvm)
>  	idx =3D srcu_read_lock(&kvm->srcu);
>  	write_lock(&kvm->mmu_lock);
> =20
> -	slots =3D kvm_memslots(kvm);
> -	kvm_for_each_memslot(memslot, bkt, slots)
> -		stage2_flush_memslot(kvm, memslot);
> +	if (is_pvm_mode()) {
> +		kvm_pvm_unmap_all(kvm, true);
> +	} else {
> +		slots =3D kvm_memslots(kvm);
> +		kvm_for_each_memslot(memslot, bkt, slots)
> +			stage2_flush_memslot(kvm, memslot);
> +	}
> =20
>  	kvm_nested_s2_flush(kvm);

[Severity: Medium]
Is stage2_flush_vm() reachable at all in PVM mode?

Its only two callers are kvm_set_way_flush() (skipped in access_dcsw()
when is_pvm_mode()) and kvm_toggle_cache() (called only from
access_vm_reg(), which is bypassed because SYS_SCTLR_EL1 uses
pvm_access_sctlr()).  This also makes the new PVM branches in
stage2_flush_walker() and kvm_pgtable_stage2_flush() dead code.

Because pvm_access_sctlr() does not flush or unmap shadow contexts on
SCTLR_EL1.M/C transitions, a guest that disables the MMU, writes through
an existing MT_NORMAL identity leaf, and re-enables the MMU reuses its
pooled MT_NORMAL_NC shadow context in kvm_pvm_vcpu_select_mmu() without
running pvm_clean_dcache(), allowing non-cacheable loads to miss dirty
cache lines.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D57
