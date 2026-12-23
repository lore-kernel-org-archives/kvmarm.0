Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001579;
	b=P3fRnYplq2QQWVqBE496XiuhHl7HbTXv9EKLfASVj1OVUMna2XLvNVsVvTbpLhAL/khY
	 ZyGCl2hngX3luSKrf8K192yC+K6z94ylDhNV5gRNceu5ega+sXHnDiUrJn00R9iO7wk/3
	 cGMcc7C1ilS9ORAncHlvubaVqR/fMo5ra4toiwVrH2LMQxsAUKLDuY3W97oCB19nrBara
	 CHY1pZ2qnBn7jGi6oltyCteLwPSAju3sFfDmvEd+7FTBZz3sebuiopGnxiTZcPowaEaER
	 Fg/pmUkMAJpUODv6QVg7WPJQ0aZ8kBI/igzJXKeP50LfrEFLhhanQT5Jbgt0s5A6gjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001579;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gu2wcoUIrl+YYBR4s0FBv8dxkw+hxd+TyCDgxsB1iN8=;
	b=KuqDtyPnhvmKUjbGPaHZZqxSK3MYeDkU4Q3ArgRJT8OxRpVfMHwk5kDsB2XK4t4L2eCm
	 VJIlSMCDmZL9Hw0mCvHeXx0exSrD7LpsJLHQN2qJyOWYYuU2Ik0+14tTcZp8qXCFVm/au
	 ChvXBpk1jAdvVpL8fWg4aecmx9LJHybF0ZMDriav2QTlEN0OeNKF2bQhlDAJJkt34w35J
	 eIOb+eVrIObveMEwsX0sfxE3aEXItFH4pb+oinNz5p+x4+WvhZLUtrySF6OQruqiIuVWO
	 5mejRtlBysa9RoJTjSkY1TXFzvKtrnXWMxZX+F9trlaGKLh4Jkq7LRkvckAjisyhuow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS8JXhLe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30789606A31A;
	Wed, 23 Dec 2026 04:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS8JXhLe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2EA1F000D9;
	Wed, 23 Dec 2026 04:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001579;
	bh=Gu2wcoUIrl+YYBR4s0FBv8dxkw+hxd+TyCDgxsB1iN8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CS8JXhLerGxUDWD4vrHYQWdzGK3UhNN6a9CW0S7k6b8uPxM9tH9WJMRUWGlHRDMzk
	 vJbUq3VIES8NXd/n8rAia4pwYOL8zE0VP67p61SGtcoKoeHaX9eSJW/S/Y5Ib/wurp
	 2fAPOlxg/bRQyneWMhhB/eMu7yVQ+gQZiDL4/jz8wfxfGyShBhxuoB641hLnJQlCYI
	 6/o5cVv7jubNF8/t/d0fx++drIXx47FI8c8keDrazNT4b7aDVcdRtHlpFlV2x9M6OZ
	 Ia/8EsEMZtEeJBIbkhwyT4WObO0T5KsHVgHfEufPailUkuQEgNzXzXMXsVkXxRlLCV
	 EAQ8I5yXZtdbQ==
Message-ID: <sashiko-outbox-285536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 79/86] KVM: arm64: pvm: Batch TLB maintenance for
 reverse-map invalidation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-80-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-80-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:52:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: pvm: unconditional 6KB allocs under mmu_lock in
  invalidate
- [Low] KVM: arm64: redundant second page-table walk in
  kvm_pvm_unmap_shadow_pages()
- [Low] KVM: arm64: pvm: unmarked stores to rmap->state race with
  READ_ONCE()
--

commit 16f90bedfaa3f47d7d41a5a85028a93d872252cd
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Batch TLB maintenance for reverse-map invalidation

This commit batches up to 64 shadow leaf unmaps during PVM reverse-map
invalidation, grouping and merging adjacent targets by ASID (or across all
ASIDs for shared kernel mappings) so TLB maintenance waits once per batch.

> diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
> index 64c90c51d060f..29609fc5589ac 100644
> --- a/arch/arm64/kvm/hyp/pgtable.c
> +++ b/arch/arm64/kvm/hyp/pgtable.c

[ ... ]

> +int kvm_pvm_unmap_shadow_pages(struct kvm_pvm_unmap_page *pages,
> +			       unsigned int nr,
> +			       struct kvm_pgtable_visit_ctx *scratch)
> +{

[ ... ]

> +	if (data.nr) {
> +		kvm_pvm_flush_shadow_tlb_batch(pages, nr);
> +		for (i =3D 0; i < data.nr; i++)
> +			stage2_unmap_one(&scratch[i], KVM_PGTABLE_WALK_LEAF, true);
> +	}
> +	/* Reclaim empty tables only after all queued leaf references are dropp=
ed. */
> +	for (i =3D 0; i < nr; i++) {
> +		int err =3D kvm_pgtable_stage2_unmap(pages[i].pgt, pages[i].addr,
> +						 PAGE_SIZE);
> +
> +		if (!ret)
> +			ret =3D err;
> +	}
> +	return ret;
> +}

[Severity: Low]
Does this second loop perform unnecessary full page-table walks while
holding write_lock(&kvm->mmu_lock)?

After stage2_unmap_one() drops leaf references for scratch[0..data.nr - 1],
every target is walked again via kvm_pgtable_stage2_unmap() even when the
shadow L3 table is still non-empty or was already reclaimed by an earlier
entry in the same batch.  Invalidating a 512-entry guest L3 table in 8
batches of 64 makes all 448 second-pass walks across the first 7 batches
no-ops, plus 63 redundant walks in the last batch.

When the first pass succeeds with data.nr =3D=3D nr, checking
scratch[i].mm_ops->page_count(scratch[i].ptep) =3D=3D 1 across distinct L3
table pages would allow skipping non-empty tables and reclaiming each
newly empty table once.

> diff --git a/arch/arm64/kvm/pvm/rmap.c b/arch/arm64/kvm/pvm/rmap.c
> index ec433065690b0..3e2bb4dba1291 100644
> --- a/arch/arm64/kvm/pvm/rmap.c
> +++ b/arch/arm64/kvm/pvm/rmap.c

[ ... ]

>  bool kvm_pvm_rmap_invalidate(struct kvm *kvm, gfn_t start, gfn_t end,
>  			     bool may_block)
>  {
>  	struct kvm_pvm_rmap *rmap =3D &kvm->arch.rmap;
> +	struct pvm_rmap_unmap_batch *batch =3D NULL;
> +	bool success =3D false;
> =20
>  	lockdep_assert_held_write(&kvm->mmu_lock);
>  	if (start >=3D end)
>  		return true;
>  	kvm->arch.invalidate_seq++;
>  	if (rmap->state !=3D PVM_RMAP_COMPLETE)
> -		return false;
> +		goto out;
> +	batch =3D kmalloc_obj(*batch, GFP_NOWAIT);
> +	if (batch) {
> +		batch->scratch =3D kmalloc_array(KVM_PVM_UNMAP_BATCH_SIZE,
> +					       sizeof(*batch->scratch), GFP_NOWAIT);
> +		if (!batch->scratch) {
> +			kfree(batch);
> +			batch =3D NULL;
> +		}
> +	}

[Severity: Medium]
Can these unconditional allocations under write_lock(&kvm->mmu_lock) regress
zero- and single-leaf invalidations?

kvm_pvm_rmap_invalidate() now allocates struct pvm_rmap_unmap_batch (1032
bytes, kmalloc-2k) and batch->scratch (4096 bytes, kmalloc-4k) before
checking whether [start, end) matches any shadow leaves.  Single-page MMU
notifier invalidations from kvm_handle_hva_range() commonly hit zero or one
leaf, where batch->scratch is never used because kvm_pvm_unmap_shadow_pages=
()
takes the nr =3D=3D 1 fast path.

That adds 6 KB of wasted slab traffic and lengthens write_lock(&kvm->mmu_lo=
ck)
hold times, stalling concurrent vCPU shadow faults.  Deferring allocation
until at least two targets exist, or reusing a per-VM scratch buffer
serialized by write_lock(&kvm->mmu_lock), would avoid the per-invalidation
overhead.

[ ... ]

> +			if (ret || rmap->state !=3D PVM_RMAP_COMPLETE) {
> +				rmap->state =3D PVM_RMAP_UNTRUSTED;
> +				goto out;
> +			}

[Severity: Low]
Should this store to rmap->state use WRITE_ONCE()?

pvm_vm_mem_abort() reads kvm->arch.rmap.state locklessly after releasing
kvm->mmu_lock:

arch/arm64/kvm/mmu.c:pvm_vm_mem_abort() {
	...
	read_unlock(&kvm->mmu_lock);
	if (!ret && (prot & KVM_PGTABLE_PROT_W))
		mark_page_dirty_in_slot(kvm, s2fd->memslot, gfn);

	if (reclaim || READ_ONCE(kvm->arch.rmap.state) !=3D PVM_RMAP_COMPLETE) {
	...
}

Because no common lock is held between that reader and this store under
write_lock(&kvm->mmu_lock), a plain assignment here (as well as in other
rmap->state writers) is a KCSAN data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D79
