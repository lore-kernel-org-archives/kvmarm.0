Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001849;
	b=m2U/AgCNCDWMEGuVJVcZBSxPrPLk6aSwMZxvwqTZ+zu3HFPKcCrthDmRqsIYndoYh1NS
	 DwuIbVI0BFYLn5x7nh5+pCzhN7FOxpAwfAfFm0RlHMHH1y21sZm//8IGFuDxJ1Vddet1F
	 RzLlDIQsjDp3FEUv8h4PTcvdrRVKtu5QFv0IsGlM9/Xu8WVxFlr4jlAXZ7cP2jFC5B6R8
	 qAzD/UShcge/YGcNQmvLmunP/gBVaf1dMoy0pzglwOl3ss7cmM8telqnvQ/vJXQdzRUlA
	 qiznVpN9fa4DbsyZaBf9n187C+Igp8YebxrF1oq8vaqiSziZgQr1IlfkkZOec3esdgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001849;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dNxUufKHeXPfXgWE57ywHJgcdgQtZAwIqJcBRDi6/as=;
	b=GK535aPDweI0EVBMPfy+5KIZStSSYhEPMZxaGW2L9x1Wy7mIt7BxAiCLP4daasEfw4zh
	 F9ikCnY7dGpqdxxt+Qe1FY6ZiKlj3buUmAvLA9w3EpqWuIh6xC00r4moSPcHsiK7dFGv7
	 fpDVQCVSJwdFPA6qvGoe/4cN79zRv799OD+BFnLd9ceg9Rf2B7fKkfxRTeWgbDdjC8qH/
	 WiheN3+sUSQZ3BQbeEbTCYmPK++2cdD6nfjk1EvqKm1vXuF5I/IE2Npvi6cYot2sIM2sa
	 qfS8sPKJV6eycnSSI5IdZ80LatpUE6n3FK1bT4/T+H0b3ZKOShW9sVoQtzWlqCw8kAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4aLJAza;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEDF606A31A;
	Wed, 23 Dec 2026 04:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4aLJAza
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBB281F000D9;
	Wed, 23 Dec 2026 04:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001849;
	bh=dNxUufKHeXPfXgWE57ywHJgcdgQtZAwIqJcBRDi6/as=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H4aLJAzaYBbS+S6e3I4g7uaF/fj0f7w7PJZmACCttNDtWSqjVtEFlfzFqUx22+AL3
	 fe5zbkBa9ehF9Ove9sCoKBg4dZjpjZnZAtz7pynsmWWjLhKVHMOB+nb/VwZUssj0Cd
	 awkgMfAN2WulGerM0i2BYwDZUT9hIPn/hE7Ih10b/9nXNoQriJvEge1wSmD8namWgB
	 SKIOMCW3fLGmm5UTWqesP6AQj98YBIsbSRkaZw8YHiJ8j2hXah99UaR4JdJL1ZKNDT
	 euAiK3WnyEjpBq0t5p864JJeCVLBKOJr7AM6OgBYpKW9M3repDfJCtdtS6QrkQdCOX
	 zFofNuOFKbJHw==
Message-ID: <sashiko-outbox-285547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 85/86] KVM: arm64: pvm: Batch targeted invalidation
 of kernel shadow ranges
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-86-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-86-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:57:28 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: arm64: stage2_unmap_selected_walker() drains TLB batch
  on empty PTEs
- [Medium] KVM: arm64: kvm_pvm_flush_shadow_tlb_entries() 1 KiB stack
  copy and sort
- [Low] KVM: arm64: unconditional batch alloc in
  kvm_pvm_unmap_shadow_range()
- [Low] KVM: arm64: unbatched kernel walk in kvm_pvm_unmap_shadow_asid()
--

commit f5e8a3f996186bb7b99aa6b0f658d2b6d89ee617
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Batch targeted invalidation of kernel shadow ranges

This patch batches targeted TLB invalidation for multi-page kernel shadow
range unmaps by collecting leaf entries with the selective walker and
flushing them through kvm_pvm_flush_shadow_tlb_entries().

> diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
> index ad9aa951cdf14..581fd2fd91171 100644
> --- a/arch/arm64/kvm/hyp/pgtable.c
> +++ b/arch/arm64/kvm/hyp/pgtable.c
> @@ -1448,7 +1448,7 @@ static void stage2_unmap_drain(struct stage2_unmap_=
selected_data *data)
>  		return;
> =20
>  	/* Complete invalidation before cleaning memory or dropping references.=
 */
> -	kvm_call_hyp(__kvm_tlb_flush_vmid, data->pgt->mmu);
> +	kvm_pvm_flush_shadow_tlb_entries(data->pgt->mmu, data->batch, data->nr);
>  	for (i =3D 0; i < data->nr; i++)
>  		stage2_unmap_one(&data->batch[i], KVM_PGTABLE_WALK_LEAF, true);
>  	data->nr =3D 0;

[Severity: Low]
Now that stage2_unmap_drain() uses kvm_pvm_flush_shadow_tlb_entries()
instead of a full VMID flush, can kvm_pvm_unmap_shadow_asid() pass its
already-allocated batch instead of NULL for kernel roots?

In arch/arm64/kvm/pvm/mmu.c:kvm_pvm_unmap_shadow_asid(), the kernel root
loop still calls pvm_unmap_selected(..., NULL) when may_have_non_global is
set, leaving those scans on per-leaf TLB invalidations under
write_lock(&kvm->mmu_lock) even though batch is already allocated in the
same function.

> diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
> index 92d72cb9ccf23..dc2a82d7890f4 100644
> --- a/arch/arm64/kvm/pvm/mmu.c
> +++ b/arch/arm64/kvm/pvm/mmu.c

[ ... ]

> @@ -816,6 +817,9 @@ void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u64 =
addr, u64 size)
>  		kvm_pvm_unmap_shadows(kvm, true);
>  		return;
>  	}
> +	if (kernel && size > PAGE_SIZE)
> +		batch =3D kmalloc_array(KVM_PVM_UNMAP_BATCH_SIZE, sizeof(*batch),
> +				      GFP_NOWAIT);

[Severity: Low]
Should this 4 KiB batch allocation be deferred until the first kernel
shadow MMU that can actually use it (mmu->mmu.pgt && !mmu->tlbi_broad &&
addr < limit)?

pvm_vm_mem_abort() permanently sets mmu->tlbi_broad on the first block or
contiguous kernel mapping fault, after which every multi-page kernel range
TLBI falls back to pvm_unmap_mmu() and allocates and frees batch unused
under write_lock(&kvm->mmu_lock).

[ ... ]

> @@ -830,13 +834,22 @@ void kvm_pvm_unmap_shadow_range(struct kvm *kvm, u6=
4 addr, u64 size)
>  			pvm_unmap_mmu(mmu, false);
>  		} else {
>  			limit =3D BIT_ULL(mmu->mmu.pgt->ia_bits);
> -			if (addr < limit)
> +			if (addr < limit && batch) {
> +				u64 range_size =3D min(size, limit - addr);
> +				int ret;
> +
> +				ret =3D kvm_pvm_unmap_shadow_selected(mmu->mmu.pgt,
> +								    addr, range_size, 0, batch);
> +				if (ret)
> +					pvm_unmap_mmu(mmu, false);
> +			} else if (addr < limit)
>  				kvm_stage2_unmap_range(&mmu->mmu, addr,
>  						   min(size, limit - addr), false);
>  		}

[Severity: Medium]
Does stage2_unmap_selected_walker() prematurely drain the batch on every
empty PTE hole?

__kvm_pgtable_visit() invokes stage2_unmap_selected_walker() with
KVM_PGTABLE_WALK_LEAF for every zero PTE.  Because empty PTEs fail
kvm_pte_valid(ctx->old), they fall through to stage2_unmap_drain(data)
even though stage2_unmap_walker() is a no-op for uncounted invalid PTEs:

arch/arm64/kvm/hyp/pgtable.c:stage2_unmap_selected_walker() {
	...
	if (data->batch) {
		if (kvm_pte_valid(ctx->old) &&
		    ctx->level =3D=3D KVM_PGTABLE_LAST_LEVEL) {
			...
			return 0;
		}

		/* Drop leaf references before checking or freeing a child table. */
		stage2_unmap_drain(data);
	}
	return stage2_unmap_walker(&unmap_ctx, visit);
}

On sparse kernel shadow ranges (such as vmalloc regions with guard pages
or lazily populated 4 KiB shadow tables), each unmapped slot flushes the
batch with a broadcast TLBI and barrier under write_lock(&kvm->mmu_lock),
defeating the batching optimization.  Returning 0 early when
!kvm_pte_valid(ctx->old) && !stage2_pte_is_counted(ctx->old) would avoid
draining on empty PTEs.

> diff --git a/arch/arm64/kvm/pvm/tlbi.c b/arch/arm64/kvm/pvm/tlbi.c
> index 4518f4ca9627d..013dc816ae67f 100644
> --- a/arch/arm64/kvm/pvm/tlbi.c
> +++ b/arch/arm64/kvm/pvm/tlbi.c
> @@ -139,6 +139,25 @@ void kvm_pvm_flush_shadow_tlb(struct kvm_s2_mmu *mmu)
>  	}
>  }
> =20
> +/* Complete leaf invalidation before the saved walk records are cleaned =
up. */
> +void kvm_pvm_flush_shadow_tlb_entries(struct kvm_s2_mmu *mmu,
> +				      struct kvm_pgtable_visit_ctx *entries,
> +				      unsigned int nr)
> +{
> +	struct kvm_pvm_unmap_page pages[KVM_PVM_UNMAP_BATCH_SIZE];
> +	unsigned int i;
> +
> +	if (!pvm_mmu_is_kernel(mmu)) {
> +		kvm_pvm_flush_shadow_tlb(mmu);
> +		return;
> +	}
> +	for (i =3D 0; i < nr; i++) {
> +		pages[i].pgt =3D mmu->pgt;
> +		pages[i].addr =3D entries[i].addr;
> +	}
> +	kvm_pvm_flush_shadow_tlb_batch(pages, nr);
> +}

[Severity: Medium]
Can kvm_pvm_flush_shadow_tlb_entries() coalesce and flush entries[]
directly instead of placing a 1 KiB pages[] array on the stack and calling
kvm_pvm_flush_shadow_tlb_batch()?

pages[KVM_PVM_UNMAP_BATCH_SIZE] puts 1024 bytes on the kernel stack at the
bottom of a 4-level recursive kvm_pgtable_walk() (in contrast to
kvm_pvm_rmap_invalidate(), which heap-allocates the same buffer), risking
excessive stack usage or -Wframe-larger-than warnings under KASAN.

In addition, __kvm_pgtable_walk() already visits a single pgt in strictly
ascending address order, so copying into pages[] and running sort() in
kvm_pvm_flush_shadow_tlb_batch() adds redundant work on every batch drain
while holding write_lock(&kvm->mmu_lock).  Coalescing contiguous PAGE_SIZE
runs directly over entries[] and calling
__flush_tlb_range_op(pvm_vaae1is, pvm_rvaae1is, ...) avoids both the stack
frame and the sort.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D85
