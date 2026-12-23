Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001822;
	b=Hq2CzrlqUnJ6JuzEojUsZKuTtLtLs3PRacI6XU9IvL94GtbSDnkQxbhV9Mp+IMbbjrU2
	 oZ9kxRkvt79ULMFMCoVXJi3zx1JX9w1kzoy/Uk9XsG+knUcwEk8H0aKgFGgFeHrx8T++Q
	 VJ9cSRfjDuB9hJ7sJEwB0gdi02pnKEP4237D2mW0vYIHsJb0EXc75sCvciMVerPGNV1gf
	 hFh6h7rEz1E7xG7bqUcv1h7kgBl4r6FJ41XYJpqaLpN6TE8tr5EAz/4oPvzvqzVlX/uGK
	 /yd8Fy6RLgMk+mIJnUncrOtherGwGxGewVckIZHMmIwYlOWEOUlW5hVhFSHBy1qhAMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1DSfS72FdeMC8vKC6lKds0QKE/eoig/BqERFFx0TqX0=;
	b=j2LDdKuKkX9V2onn2a8gA/dPbzQvn0wkERGzHDYFv7VjSpOFpuS/JHQMf2UBw33N8vUc
	 7/G8hOVS2x9uNl12YOLstBBs125wkKk+3odrjH8JTeHKtCgw6kw6zO70WEopNQG8IGcFQ
	 te4oEVmKoeZYJq1zGPwY4hc9vtlm3GV5SkwPbBSR/nl3nzotCvlTXJlIocxpQ2XJ5eEJ7
	 4QgyW5uxleRbacrS/xlMPUpyYKdfWwwEtyfeNnTH+dddx1vO/d5uql6VmTrY4Z9MHe2RC
	 M8nQ0Fq+9ucYGbGPcMElpomAbqKYF+NGtbayzyDrocybauboc2gU4qm7lO6kzLxcy5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ew+PAgVx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4179C606A31A;
	Wed, 23 Dec 2026 04:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ew+PAgVx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A67441F000D9;
	Wed, 23 Dec 2026 04:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001821;
	bh=1DSfS72FdeMC8vKC6lKds0QKE/eoig/BqERFFx0TqX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ew+PAgVxHgLSKR1IdloY8khvEZTqg/uGrU++vyNV7nODbHrpXEaQUbtH6KY0rj8jc
	 LhLd5NAwBviVH7Khjv02HbU+yXnq27W1YHYXaneneFNJ87ZoPehMbXJBD6VwRJAOQT
	 sn3gOL8mIJP0Fmf4YLNpun9wWb5BzZzgpHZAfKeSwtLZqRAQzhS0qTugxZIOz0CFAX
	 vn+LIe4YAyRZoLm3pVow+Mf62m8X5/o5bWvkGQt89i9VKqHkELft243lnhZqCq3LYP
	 zl+jXV3iey4wVjJHNaFxWJJRa4cStija83W53VbnArdamAVKVAmkTBZlLml79YiDs/
	 aMqy3KTZlhctg==
Message-ID: <sashiko-outbox-285546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 78/86] KVM: arm64: pvm: Invalidate shadow mappings
 through reverse indices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-79-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-79-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:57:01 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] KVM: arm64: pvm: pvm_vm_mem_abort() relaxes perms on stale
  PFN
- [High] KVM: arm64: pvm: VM exit skips shadow unmap and kernel TLB
  flush
- [Medium] KVM: arm64: pvm: pvm_unmap() early return breaks
  kvm_pvm_rmap_recover()
- [Medium] KVM: arm64: pvm: kvm_pvm_rmap_invalidate() regresses large
  range unmaps
- [Low] KVM: arm64: pvm: unmarked writes to invalidate_seq and
  rmap->state
--

commit 27e475ccafab659599e3aac6b4744a7e2b1563a8
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Invalidate shadow mappings through reverse indices

This commit replaces full shadow unmaps in kvm_unmap_gfn_range() and
kvm_arch_flush_shadow_memslot() with reverse-index invalidation via
kvm_pvm_rmap_invalidate(), falling back to kvm_pvm_rmap_recover() when the
reverse index is incomplete or untrusted.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 5453d3691ebc7..7d3e8d9da6dd2 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -3000,7 +3000,8 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kv=
m_gfn_range *range)
>  		return false;
> =20
>  	if (is_pvm_mode()) {
> -		kvm_pvm_unmap_all(kvm, may_block);
> +		if (!kvm_pvm_rmap_invalidate(kvm, range->start, range->end, may_block))
> +			kvm_pvm_rmap_recover(kvm, may_block);
>  		return false;
>  	}

[Severity: Critical]
Can pvm_vm_mem_abort() grant write permission on a stale read-only host PFN
before kvm_pvm_rmap_recover() unmaps it?

If a guest maps VA X to a host read-only page (GFN A), reads it to install a
read-only shadow PTE, then updates its guest stage-1 PTE for VA X to point =
to
a writable guest RAM page (GFN B) without issuing a TLBI, a write fault on
vCPU1 resolves GFN B as writable.  kvm_pvm_rmap_begin() finds the existing
entry for VA X without checking that entry->gfn matches ctx->gfn, so
kvm_pgtable_stage2_relax_perms() clears AP2 on the live shadow PTE while it
still points to PFN(A):

vCPU1                             vCPU2
write to VA X (perm fault)
pvm_handle_guest_abort()
  walks guest S1 -> GFN B (RW)
pvm_vm_mem_abort()
  read_lock(&kvm->mmu_lock)
  kvm_pvm_rmap_begin()
  kvm_pgtable_stage2_relax_perms()
    makes shadow PTE writable     <-- still points to read-only PFN(A)
  kvm_pvm_rmap_check()
    marks rmap PVM_RMAP_UNTRUSTED
  read_unlock(&kvm->mmu_lock)
                                  write to VA X  <-- corrupts host PFN(A)
  write_lock(&kvm->mmu_lock)
  kvm_pvm_rmap_recover()

Until kvm_pvm_rmap_recover() acquires the write lock and tears down the
shadow mappings, another vCPU sharing the same suser_mmu or skern_mmu can
write through VA X and corrupt host read-only pages such as the global zero
page or read-only page-cache pages.  Checking entry->gfn =3D=3D ctx->gfn in
kvm_pvm_rmap_begin() before calling kvm_pgtable_stage2_relax_perms() would
avoid mutating a stale PTE.

[Severity: High]
Does normal VM process exit skip unmapping and TLB-flushing suser_mmus and
skern_mmus?

During do_exit(), exit_mm() runs exit_mmap() -> kvm_mmu_notifier_release() =
->
kvm_arch_flush_shadow_all(), which calls kvm_uninit_stage2_mmu() and clears
kvm->arch.mmu.pgt to NULL without unmapping suser_mmus or skern_mmus.  When
exit_files() later calls kvm_pvm_destroy_mmu() -> kvm_pvm_unmap_all() ->
pvm_unmap(), pvm_unmap() returns early on !kvm->arch.mmu.pgt.

pvm_free_mmu() then frees kern_pgd_page and the shadow page tables for
skern_mmus.  Because skern_mmus have shadow_asid =3D=3D 0 (making
pvm_asid_free(0) a no-op) and __pvm_restore_stage1() does not flush global
TLB entries on guest exit, stale global EL1 TLB entries can remain pointing
to freed page tables and host pages.

> diff --git a/arch/arm64/kvm/pvm/rmap.c b/arch/arm64/kvm/pvm/rmap.c
> index 3c4288dd96a97..ec433065690b0 100644
> --- a/arch/arm64/kvm/pvm/rmap.c
> +++ b/arch/arm64/kvm/pvm/rmap.c

[ ... ]

> @@ -549,3 +569,49 @@ void kvm_pvm_rmap_reclaim_leaf(struct kvm_s2_mmu *mm=
u, u64 addr)
>  	}
>  	arch->rmap.blocked--;
>  }
> +
> +bool kvm_pvm_rmap_invalidate(struct kvm *kvm, gfn_t start, gfn_t end,
> +			     bool may_block)
> +{
> +	struct kvm_pvm_rmap *rmap =3D &kvm->arch.rmap;
> +
> +	lockdep_assert_held_write(&kvm->mmu_lock);
> +	if (start >=3D end)
> +		return true;
> +	kvm->arch.invalidate_seq++;

[Severity: Low]
Should this increment of kvm->arch.invalidate_seq and the assignment to
rmap->state below use WRITE_ONCE()?

pvm_handle_guest_abort() reads READ_ONCE(kvm->arch.invalidate_seq) and
pvm_vm_mem_abort() reads READ_ONCE(kvm->arch.rmap.state) outside
kvm->mmu_lock, so these plain writes form a data race under KCSAN.

> +	if (rmap->state !=3D PVM_RMAP_COMPLETE)
> +		return false;
> +	for (;;) {
> +		struct pvm_rmap_entry *entry;
> +		struct pvm_rmap_bucket *bucket;
> +		struct kvm_s2_mmu *mmu;
> +		u64 addr;
> +		int ret;
> +
> +		entry =3D pvm_rmap_find_gfn(rmap, start, end);
> +		if (!entry) {
> +			bucket =3D pvm_rmap_find_bucket(rmap, start, end);
> +			if (!bucket)
> +				break;
> +			entry =3D hlist_entry(bucket->deps.first, struct pvm_rmap_dep,
> +					    bucket_link)->entry;
> +		}
> +		mmu =3D entry->mmu;
> +		addr =3D entry->addr;
> +		/* The walker must revoke borrowed kernel roots before freeing tables.=
 */
> +		ret =3D mmu->pgt ? kvm_pgtable_stage2_unmap(mmu->pgt, addr, PAGE_SIZE)=
 :
> +				 -EINVAL;
> +		/* The helper can free entry and every associated dependency. */
> +		if (ret || pvm_rmap_find_va(mmu, addr) ||
> +		    rmap->state !=3D PVM_RMAP_COMPLETE)
> +			rmap->state =3D PVM_RMAP_UNTRUSTED;

[Severity: Medium]
Does routing large range invalidations through this per-4KB-page loop witho=
ut
a bulk fallback regress memslot removal and large MMU notifier unmaps?

Both kvm_arch_flush_shadow_memslot() and kvm_unmap_gfn_range() previously
called kvm_pvm_unmap_all(), which walked each MMU in contiguous VA order and
amortized upper-level descents across L3 tables.  Here every 4KB leaf repea=
ts
a root-to-leaf pvm_rmap_find_gfn() search (even while draining dependency
buckets), runs a fresh 4-level page-table walk across scattered MMUs, and
performs a second pvm_rmap_find_va() after kvm_pvm_rmap_unmap() already
looked up the entry.

For full memslot flushes or large ranges (especially when may_block is false
and mmu_lock cannot be dropped), this multiplies unmap cost and write-lock
hold time.  Note that commit "KVM: arm64: pvm: Batch TLB maintenance for
reverse-map invalidation" later batches the RB-tree lookups, but still leav=
es
no bulk fallback, per-leaf 4-level walks across scattered MMUs, and the
redundant pvm_rmap_find_va().

> +		if (rmap->state !=3D PVM_RMAP_COMPLETE)
> +			return false;
> +		if (may_block)
> +			cond_resched_rwlock_write(&kvm->mmu_lock);
> +		/* Re-query after every removal and after any MMU teardown. */
> +		if (rmap->state !=3D PVM_RMAP_COMPLETE)
> +			return false;

[Severity: Medium]
Can dropping kvm->mmu_lock in cond_resched_rwlock_write() race with
kvm_mmu_notifier_release() and break the fallback to kvm_pvm_rmap_recover()?

CPU0                               CPU1
kvm_unmap_gfn_range()
  kvm_pvm_rmap_invalidate()
    cond_resched_rwlock_write()
      write_unlock(&kvm->mmu_lock)
                                   exit_mmap()
                                     kvm_mmu_notifier_release()
                                       kvm_arch_flush_shadow_all()
                                         kvm->arch.mmu.pgt =3D NULL
      write_lock(&kvm->mmu_lock)
    return false
  kvm_pvm_rmap_recover()
    kvm_pvm_unmap_all()
      pvm_unmap() returns early    <-- skips suser_mmus and skern_mmus
    pvm_empty_mmu() =3D=3D false
    kvm_vm_bugged(kvm)             <-- WARN_ON(1), stale mappings remain

When kvm_arch_flush_shadow_all() clears kvm->arch.mmu.pgt while leaving
suser_mmus and skern_mmus populated, pvm_unmap() returns early and
kvm_pvm_rmap_recover() finds remaining valid leaves, triggering
kvm_vm_bugged(kvm) and leaving invalidated mappings in place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D78
