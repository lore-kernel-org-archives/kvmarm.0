Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002001;
	b=DYv/ak/dvtIQv8+iRgGoKNTdbaSUp14TfIEwulORuoE3f11/25WMpTiKGmROX/F5pVLs
	 RJS4/gmRKnnmZrLy8iTTEDJ15PWQo5292MDKXTrjIjLd+orIH70IpI4/R6I2E0cvo052D
	 nKmMAE76WusRCGr88Dc5MSFonKxVrCvRbhDQKNx6UmtJWbNskEaETi22sEu57/Dmh8HOm
	 9bKHv21+Rq7rzpyGcZG1gjX7h0Ra9tzUzWA0yZ853GJKec16HLvPRjR42uACgau0StRRc
	 UVpMW9xw87zEuJ7TLWuW1ndNZhwdMI+ZR2IB01b8hHB/P/Va+k9vdFhzshyPlIjHgNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002001;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dgHiqA0okR0PyTLjKJUBZnk9tCrtygtd3hhkUOg+0m4=;
	b=2S2XdjnGTryzqgiWovH1o1wzJRIlmNgD5noV3DM8SHGYOBqiBfrTOBOLYD/+67QCF26J
	 NAtROGwpa/QNCvCFwJdqcACSO4rFZBCXuKSK3Dy/L0ymxvnvJh/kfaKNKF+7Ruh9hv36k
	 kNw5zM0rkPe66uTrknM9J3g4dM6rRtXZR1YPWG8NIonXDAdju0kJoYXFlcMBooQT1+kuI
	 orLR9i5bmt6tjwJ12VSD0O11maWpSYFzwH7+Dp+TbuytejAwQ7ij2Ai+O2w1Fge+0415C
	 GPDATXX5SI0G34y6VR+vsehGOuE7V3Yt13hOqeCh4794qW54/VpAz5wwJGV5qk+4MCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yov69LLA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11620606A31A;
	Wed, 23 Dec 2026 05:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yov69LLA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25B81F000D9;
	Wed, 23 Dec 2026 04:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798002000;
	bh=dgHiqA0okR0PyTLjKJUBZnk9tCrtygtd3hhkUOg+0m4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yov69LLA0nLBYaBGJbA1JF0O1V/7B/LNX7Hdmuw9fph65hzHTxWoQkmwmeORG7nnG
	 F+u8AvDFpZJyn8UCFH2u33+gvG6mx+CoUCG6GLxkCBjlc7rCUxJwL+Vb+tYwc4EaPR
	 dsA5z5n9nIX0Vwo2ALUQ++MLag+V0xpofx57KR3onbMm6ljIXPFYivMKI28Jn+1LAu
	 pcpqxl2UXVHBKiiKRp/xDDR9fsRqE6Vso2s+CLF1D40wc1IcECsoY+JHQtD/nQi766
	 IuIHCgco7Zni2qmvQFtBTm+Xl4zvmb+0LDHxP09sw04UMzXzJ0Zaq9sbYJJK34VHlH
	 vztqGkhpj6kIA==
Message-ID: <sashiko-outbox-285551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 77/86] KVM: arm64: pvm: Index shadow leaves and
 page-table dependencies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-78-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-78-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:59:59 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] KVM: arm64: pvm: relax_perms() runs on stale PFN before GFN
  check
- [Medium] KVM: arm64: pvm: kvm_pvm_rmap_check() runs on -EAGAIN perm
  faults
- [Medium] KVM: arm64: pvm: non-yielding rmap purge under lock and
  per-leaf unmap lock
- [Medium] KVM: arm64: pvm: false sharing between rmap locks and
  guest-entry fields
- [Medium] KVM: arm64: re-entrant kvm_pvm_rmap_recover() from
  pvm_vm_mem_abort()
- [Medium] KVM: arm64: map_lock and rmap->lock contention in
  pvm_vm_mem_abort()
- [Low] KVM: arm64: data races on rmap.state and invalidate_seq in PVM
  rmap
--

commit 4680a7ad33cccf5ecea36c6baf5ff86f67d57836
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Index shadow leaves and page-table dependencies

This commit adds reverse-mapping indices for 4 KiB PVM shadow leaves keyed
by VA, output GFN, and guest page-table walk GFNs, along with pre-allocated
per-vCPU caches, per-root publication serialization, and full-VM recovery
when an index becomes inconsistent.

> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/k=
vm_host.h
> index e528651d1516a..e164ef2f98754 100644
> --- a/arch/arm64/include/asm/kvm_host.h
> +++ b/arch/arm64/include/asm/kvm_host.h

[ ... ]

> @@ -516,6 +544,8 @@ struct kvm_arch {
> =20
>  	/* PVM state */
>  	u64 pvm_timer_offset;
> +	struct kvm_pvm_rmap rmap;
> +	struct kvm_pvm_mmu_rmap identity_rmap;
>  	u16 identity_shadow_asid;
>  	struct kvm_pvm_mmu **suser_mmus;
>  	size_t suser_mmus_size;

[Severity: Medium]
Can placing rmap and identity_rmap adjacent to pvm_timer_offset and
identity_shadow_asid cause cacheline false sharing?

pvm_timer_offset is read on guest timer accesses and identity_shadow_asid
is read on MMU-off guest entries in __pvm_load_stage1(), while rmap.lock
and the rmap trees are dirtied on every 4 KiB shadow fault across all
vCPUs.  The same layout issue appears in struct kvm_pvm_mmu in
arch/arm64/kvm/pvm/mmu.h, where rmap sits immediately after kern_pgd_phys
and shadow_asid, both read on every guest entry in __pvm_load_stage1().
Separating the hot-dirtied rmap structures onto their own cachelines would
avoid cross-CPU coherence traffic.

[ ... ]

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 64c89f51e3879..5453d3691ebc7 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c

[ ... ]

> @@ -2464,6 +2474,13 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fa=
ult_desc *s2fd)
>  			goto out_unlock;
>  	}
> =20
> +	ret =3D kvm_pvm_rmap_begin(s2fd->mmu, &ctx, s2fd->s1);
> +	if (ret) {
> +		if (ret =3D=3D -E2BIG)
> +			reclaim =3D s2fd->mmu;
> +		goto out_unlock;
> +	}
> +
>  	if (perm_fault) {
>  		ret =3D kvm_pgtable_stage2_relax_perms(pgt, addr, prot,
>  						   KVM_PGTABLE_WALK_SHARED);
> @@ -2473,6 +2490,9 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fau=
lt_desc *s2fd)
>  					   __pfn_to_phys(s2vi.pfn), prot,
>  					   memcache, KVM_PGTABLE_WALK_SHARED);
>  	}
> +	if (!ret || ret =3D=3D -EAGAIN)
> +		kvm_pvm_rmap_check(s2fd->mmu, addr, gfn);
> +	kvm_pvm_rmap_end(s2fd->mmu);

[Severity: Critical]
Can a guest use a permission fault to make a read-only host physical page
writable in a shared shadow page table?

Suppose vCPU0 maps VA to a read-only GFN1 backed by host page P1 (such as
the host ZERO_PAGE or a read-only memslot), then updates its guest stage-1
PTE for VA to point to a writable GFN2 without issuing a TLBI and writes
to VA.  Hardware raises a permission fault on the stale shadow PTE.
pvm_vm_mem_abort() resolves gfn to GFN2, but kvm_pvm_rmap_begin() does not
verify entry->gfn =3D=3D ctx->gfn before kvm_pgtable_stage2_relax_perms()
clears AP2 in place on the existing shadow PTE still pointing to P1:

CPU0 (vCPU0)                      CPU1 (vCPU1, shared shadow root)
pvm_vm_mem_abort(perm_fault, GFN2)
  kvm_pvm_rmap_begin()
  kvm_pgtable_stage2_relax_perms()
    clears AP2 on stale VA -> P1
  kvm_pvm_rmap_check()
    entry->gfn !=3D GFN2 -> UNTRUSTED
  __kvm_tlb_flush_vmid()
  read_unlock(&kvm->mmu_lock)
                                  writes to VA -> overwrites host P1
                                    <-- host read-only page corrupted
  write_lock(&kvm->mmu_lock)
  kvm_pvm_rmap_recover()

Verifying entry->gfn =3D=3D ctx->gfn before relaxing permissions (or replac=
ing
the mapping via kvm_pgtable_stage2_map() on mismatch) would prevent
exposing a writable mapping to P1.

[Severity: Medium]
Should kvm_pvm_rmap_check() be skipped when
kvm_pgtable_stage2_relax_perms() returns -EAGAIN?

If another CPU unmaps the leaf before shadow_seq is sampled (or at any
time for MMU-off identity mappings where s2fd->s1 is NULL),
stage2_attr_walker() sees !kvm_pte_valid(ctx->old) and returns -EAGAIN
without creating a mapping.  Calling kvm_pvm_rmap_check() then finds no
rmap entry, sets rmap->state to PVM_RMAP_UNTRUSTED, and triggers a full-VM
kvm_pvm_rmap_recover() under write_lock(&kvm->mmu_lock), which can cascade
across sibling vCPUs with in-flight permission faults.

Similarly, on a translation fault where two GFNs share the same host PFN
with unchanged attributes, stage2_pte_needs_update() returns -EAGAIN
without updating entry->gfn, causing kvm_pvm_rmap_check() to escalate to
full-VM recovery.

> @@ -2486,6 +2506,15 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fa=
ult_desc *s2fd)
>  	if (!ret && (prot & KVM_PGTABLE_PROT_W))
>  		mark_page_dirty_in_slot(kvm, s2fd->memslot, gfn);
> =20
> +	if (reclaim || READ_ONCE(kvm->arch.rmap.state) !=3D PVM_RMAP_COMPLETE) {
> +		write_lock(&kvm->mmu_lock);
> +		if (kvm->arch.rmap.state !=3D PVM_RMAP_COMPLETE)
> +			kvm_pvm_rmap_recover(kvm, true);
> +		else if (ret =3D=3D -E2BIG)
> +			kvm_pvm_rmap_reclaim_leaf(reclaim, addr);
> +		write_unlock(&kvm->mmu_lock);
> +		return 0;
> +	}
>  	return ret =3D=3D -EAGAIN ? 0 : ret;
>  }

[Severity: Medium]
Can concurrent faulting vCPUs re-enter kvm_pvm_rmap_recover() while an
earlier recovery is still in progress?

pvm_vm_mem_abort() tests kvm->arch.rmap.state !=3D PVM_RMAP_COMPLETE, which
is true for both PVM_RMAP_UNTRUSTED and PVM_RMAP_RECOVERING.  Inside
kvm_pvm_rmap_recover(), kvm_pvm_unmap_all(kvm, true) -> ... ->
stage2_apply_range() calls cond_resched_rwlock_write(&kvm->mmu_lock) when
other vCPUs queue on write_lock(&kvm->mmu_lock):

CPU0                              CPU1
write_lock(&kvm->mmu_lock)
kvm_pvm_rmap_recover()
  rmap.blocked++ (0 -> 1)
  rmap.state =3D PVM_RMAP_RECOVERING
  kvm_pvm_unmap_all(kvm, true)
    cond_resched_rwlock_write()
                                  write_lock(&kvm->mmu_lock)
                                  state !=3D PVM_RMAP_COMPLETE -> true
                                  kvm_pvm_rmap_recover()
                                    rmap.blocked++ (1 -> 2)
                                    ...
                                    rmap.state =3D PVM_RMAP_COMPLETE
                                    rmap.blocked-- (2 -> 1)
                                      <-- COMPLETE while blocked > 0
                                  write_unlock(&kvm->mmu_lock)

Concurrent vCPUs stack redundant full-VM unmap and emptiness walks, and
the first finisher transitions rmap.state to PVM_RMAP_COMPLETE while
rmap.blocked is still non-zero, causing faulting vCPUs to busy-retry
-EAGAIN in kvm_pvm_rmap_begin() until all stacked recoveries finish.
Checking state =3D=3D PVM_RMAP_UNTRUSTED before entering
kvm_pvm_rmap_recover() would avoid re-entry.

[Severity: Low]
Are the unmarked stores to rmap.state and invalidate_seq data races
against their lockless READ_ONCE() readers?

pvm_vm_mem_abort() reads kvm->arch.rmap.state locklessly with READ_ONCE()
after read_unlock(&kvm->mmu_lock), while kvm_pvm_rmap_check(),
kvm_pvm_rmap_map(), kvm_pvm_rmap_unmap(), kvm_pvm_rmap_reclaim_leaf(),
and kvm_pvm_rmap_recover() update rmap->state with plain stores.
Likewise, kvm_pvm_rmap_reclaim_leaf() increments arch->invalidate_seq with
a plain arch->invalidate_seq++ while pvm_handle_guest_abort() reads it
locklessly with READ_ONCE().  Using WRITE_ONCE() for those writes would
avoid KCSAN data-race reports.

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/rmap.c b/arch/arm64/kvm/pvm/rmap.c
> new file mode 100644
> index 0000000000000..3c4288dd96a97
> --- /dev/null
> +++ b/arch/arm64/kvm/pvm/rmap.c

[ ... ]

> +void kvm_pvm_rmap_purge(struct kvm_s2_mmu *mmu)
> +{
> +	struct kvm_pvm_mmu_rmap *mrmap =3D kvm_pvm_mmu_rmap(mmu);
> +	struct kvm_pvm_rmap *rmap =3D pvm_rmap_from_mmu(mmu);
> +	struct rb_node *node;
> +
> +	lockdep_assert_held_write(&kvm_s2_mmu_to_kvm(mmu)->mmu_lock);
> +	spin_lock(&rmap->lock);
> +	while ((node =3D rb_first(&mrmap->vas)))
> +		pvm_rmap_remove(rb_entry(node, struct pvm_rmap_entry, va_node));
> +	spin_unlock(&rmap->lock);
> +}

[Severity: Medium]
Can kvm_pvm_rmap_purge() hold write_lock(&kvm->mmu_lock) and
spin_lock(&rmap->lock) without yielding across all 4 KiB entries of a
root on teardown?

On process exit, kvm_mmu_notifier_release() ->
kvm_free_stage2_pgd(&kvm->arch.mmu) clears kvm->arch.mmu.pgt, so the
subsequent kvm_pvm_destroy_mmu() -> kvm_pvm_unmap_all() returns early and
leaves all shadow leaves to be torn down in pvm_free_mmu() ->
kvm_free_stage2_pgd() -> kvm_pvm_rmap_purge() with preemption disabled
across the entire rb_first() / pvm_rmap_remove() loop.  Detaching the
entries under lock and freeing them outside the lock (as
guest_s2_tracking_destroy() does in kvm_free_stage2_pgd()) would avoid
scheduling stalls on large guests.

In addition, on full-root unmaps through stage2_unmap_walker(),
kvm_pvm_rmap_unmap() takes spin_lock(&rmap->lock) redundantly on every
4 KiB leaf despite write_lock(&kvm->mmu_lock) already being held, and
performs an O(log N) pvm_rmap_find_va() lookup per leaf.

> +int kvm_pvm_rmap_begin(struct kvm_s2_mmu *mmu, struct kvm_pvm_rmap_ctx *=
ctx,
> +		       const struct kvm_s1_trans *trans)
> +{
> +	struct kvm *kvm =3D kvm_s2_mmu_to_kvm(mmu);
> +	struct kvm_pvm_rmap *rmap =3D &kvm->arch.rmap;
> +	struct kvm_pvm_mmu_rmap *mrmap =3D kvm_pvm_mmu_rmap(mmu);
> +	struct kvm_pvm_rmap_cache *cache =3D ctx->cache;
> +	struct pvm_rmap_entry *entry;
> +	unsigned int j, entries =3D 0, deps =3D 0;
> +	int ret =3D -EAGAIN;
> +
> +	lockdep_assert_held(&kvm->mmu_lock);
> +	spin_lock(&mrmap->map_lock);
> +	spin_lock(&rmap->lock);

[ ... ]

> +void kvm_pvm_rmap_check(struct kvm_s2_mmu *mmu, u64 addr, gfn_t gfn)
> +{
> +	struct kvm_pvm_mmu_rmap *mrmap =3D kvm_pvm_mmu_rmap(mmu);
> +	struct kvm_pvm_rmap *rmap =3D pvm_rmap_from_mmu(mmu);
> +	struct pvm_rmap_entry *entry;
> +
> +	lockdep_assert_held(&mrmap->map_lock);
> +	spin_lock(&rmap->lock);
> +	entry =3D pvm_rmap_find_va(mmu, addr & PAGE_MASK);
> +	if (!entry || entry->gfn !=3D gfn)
> +		rmap->state =3D PVM_RMAP_UNTRUSTED;
> +	spin_unlock(&rmap->lock);
> +}

[Severity: Medium]
Does holding mrmap->map_lock across the full stage-2 walk and cache
maintenance, plus taking VM-global rmap->lock up to three times per 4 KiB
fault, serialize concurrent PVM faults?

Before this patch, pvm_vm_mem_abort() ran under read_lock(&kvm->mmu_lock)
with KVM_PGTABLE_WALK_SHARED.  Now mrmap->map_lock is held from
kvm_pvm_rmap_begin() to kvm_pvm_rmap_end() across table walks,
allocations, and 4 KiB D-cache and I-cache maintenance in
stage2_map_walker_try_leaf(), serializing all vCPUs sharing a skern_mmu
or suser_mmu.  Even across independent per-vCPU roots, every 4 KiB
translation fault bounces the single VM-wide rmap->lock three times: in
kvm_pvm_rmap_begin(), kvm_pvm_rmap_map(), and a redundant third lookup in
kvm_pvm_rmap_check() immediately after kvm_pvm_rmap_map() while
mrmap->map_lock is still held.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D77
