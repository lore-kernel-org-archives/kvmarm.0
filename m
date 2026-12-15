Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336977;
	b=y664f2PXUp2x/CXN3VgsZVE2TzCol2FKNX2Ft2nQR4OiA999HgLj47747MEeY/CN/+lr
	 f80mYcv0FwlRDi2gmosyNQHYmD52lg0yAtdTCXo3w4xkNIKkWmIHjYJbNfb5uknkeVGMH
	 QOzcdGNaHncMJCSQeav9e6HKwXLxvZCi13ucrxlz+0WEzWY0taJFG+FgI4zQxMk+y6+DC
	 XAYY8rmMpWrJnE7Nfune0j7kNCVMweIj5YrLnVAS7mPy2eT9JsnF/+MHbXrp0NIRisPRV
	 gExlBoUjqeVVltuBReC7vBqLaOcxe7qyd7hJaDa0MRm0SlgVW9rJvh1hxRKRJTLCPtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336977;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HjO+E3zVGmwC64Ytu6oVoECSIQOynGTqNfUWamY+pXw=;
	b=hm3XPQBZjE4reQH6ElGM+fXjDHPO0JAQx8yPpDTZHds7F5r8moIbqIANJript6OPcAZA
	 QoxFTAnKzeUohHwlR+SQzxlt9VD3uJHTOibuHAwwlyKYxLTPLcJTDOWkjq4YMlDSp5Rdb
	 fpfAJb2W3QXSs+P02i5CiTtSpr2C74wouwcBPQn/YlrCCGMStCWVFJA648BSpTJJusMSh
	 fdZ+new1Kbn0bdHYvR9/vYHzB74X+LpjdZ4x7jMK7ldX0Q8cNdFVeIrkiZfaSqJAc7usM
	 ocQEeZrQTPPObj148Bf3nm36/R8fMuTITfBMWg/UtA4VL3tvzT1APmEOxiVEX+kVDJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxYx6KEW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09863606A31D;
	Tue, 15 Dec 2026 12:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxYx6KEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617541F00936;
	Tue, 15 Dec 2026 12:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336976;
	bh=HjO+E3zVGmwC64Ytu6oVoECSIQOynGTqNfUWamY+pXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CxYx6KEW7hKRZDdttxhbjuW8NRHJfeGzjIddzZxDEdtxB+qK8GjPBYVPUeL78+zM5
	 QZgtd+yz6hcw5QJn1rZEKcmGyKseD5GuRI1baI3D8jk+2BzgsXt9h/lvq01TLAkn9v
	 f42/LoHJlZvF7DvOknztFQrF2UaKzgYLDNiiX78GeYqflmoxcNIjxDpZt8zV07Rvvt
	 TjH1cAJ1YhMwCom/v7TvOz4MLaRHThfhj6WbwKM6QP8DcM6WarZtk2PR/yb+I8mHaA
	 yZuOtvr91yoGjHxuyTX7neBarOlP1PvFNnD6HLTJSRey7Mj33KKAch5OIxh4Xh18eV
	 4lcV5s7YpPQHQ==
Message-ID: <sashiko-outbox-270569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] KVM: arm64: nv: Make a shadow stage-2 fault retry
 after a stage-2 TLBI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dan Carpenter" <dan@pereq.eu>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261215-s2-fill-race_send_v2-v1-1-0f8d4bef3e4d@pereq.eu>
References: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
 <20261215-s2-fill-race_send_v2-v1-1-0f8d4bef3e4d@pereq.eu>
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
Date: Tue, 15 Dec 2026 12:16:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: early mmu_invalidate_seq snapshot widens retry
  window
- [Medium] KVM: arm64: nv: VM-global mmu_invalidate_seq bump causes
  cross-MMU retries
- [Low] KVM: arm64: redundant mmu_seq field retained in
  kvm_s2_fault_vma_info
--

commit 56d4a53aa47fec65f014d9d5e3b3d94d7588cddb
Author: Dan Carpenter <dan@pereq.eu>

KVM: arm64: nv: Make a shadow stage-2 fault retry after a stage-2 TLBI

This commit increments kvm->mmu_invalidate_seq in kvm_stage2_unmap_range()
when unmapping a nested shadow stage-2 MMU, and moves the mmu_invalidate_seq
snapshot earlier to kvm_handle_guest_abort() and __pre_fault_s2() so shadow
stage-2 faults retry if the guest hypervisor's stage-2 changed during the
walk.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 099b9d04a2177..9b593788c26e2 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -406,6 +406,13 @@ void kvm_stage2_unmap_range(struct kvm_s2_mmu *mmu, =
phys_addr_t start,
>  	lockdep_assert_held_write(&kvm->mmu_lock);
>  	WARN_ON(size & ~PAGE_MASK);
> =20
> +	/*
> +	 * A parallel shadow stage-2 fault may have walked the guest
> +	 * hypervisor's stage-2 before it was changed: make it retry.
> +	 */
> +	if (kvm_is_nested_s2_mmu(kvm, mmu))
> +		kvm->mmu_invalidate_seq++;
> +
>  	kvm->arch.vm_s2_ops->vm_stage2_unmap_range(mmu, start, size, may_block);
>  }

[Severity: Medium]
Can bumping the VM-global kvm->mmu_invalidate_seq here cause spurious
retries across unrelated MMUs?

A single-page guest TLBI IPAS2E1IS calls kvm_stage2_unmap_range() via
s2_mmu_unmap_ipa().  Because mmu_invalidate_retry() checks the single
VM-wide counter, that TLBI aborts concurrent canonical L1 faults, other L2
shadow MMU faults, and VNCR faults in kvm_translate_vncr_el2().

Those faults discard completed VMA lookup and GUP work, and bounce the
struct kvm cacheline across vCPUs.  A per-kvm_s2_mmu sequence counter
checked by shadow stage-2 faults would isolate retries to the affected MMU.

[ ... ]

> @@ -1776,9 +1784,7 @@ static int gmem_abort(const struct kvm_s2_fault_des=
c *s2fd,
> =20
>  	VM_WARN_ON_ONCE(write_fault && exec_fault);
> =20
> -	s2vi.mmu_seq =3D kvm->mmu_invalidate_seq;
> -	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
> -	smp_rmb();
> +	s2vi.mmu_seq =3D s2fd->mmu_seq;
> =20
>  	ret =3D kvm_gmem_get_pfn(kvm, s2fd->memslot, canonical_gfn, &s2vi.pfn, =
NULL);
>  	if (ret) {

[ ... ]

> @@ -2018,15 +2023,7 @@ static int kvm_s2_fault_get_vma_info(const struct =
kvm_s2_fault_desc *s2fd,
> =20
>  	s2vi->is_vma_cacheable =3D kvm_vma_is_cacheable(vma);
> =20
> -	/*
> -	 * Read mmu_invalidate_seq so that KVM can detect if the results of
> -	 * vma_lookup() or __kvm_faultin_pfn() become stale prior to
> -	 * acquiring kvm->mmu_lock.
> -	 *
> -	 * Rely on mmap_read_unlock() for an implicit smp_rmb(), which pairs
> -	 * with the smp_wmb() in kvm_mmu_invalidate_end().
> -	 */
> -	s2vi->mmu_seq =3D kvm->mmu_invalidate_seq;
> +	s2vi->mmu_seq =3D s2fd->mmu_seq;
>  	mmap_read_unlock(current->mm);
> =20
>  	return 0;

[Severity: Low]
Can mmu_seq be removed from struct kvm_s2_fault_vma_info now that it is
carried in struct kvm_s2_fault_desc?

Both gmem_abort() and kvm_s2_fault_map() already receive s2fd directly and
can pass s2fd->mmu_seq to mmu_invalidate_retry().  Copying s2fd->mmu_seq
into s2vi->mmu_seq inside mmap_read_lock() in kvm_s2_fault_get_vma_info()
is also misleading since mmu_seq is no longer sampled under mmap_lock.

[ ... ]

> @@ -2474,6 +2472,15 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
> =20
>  	idx =3D srcu_read_lock(&kvm->srcu);
> =20
> +	/*
> +	 * Snapshot mmu_invalidate_seq so that KVM can detect if anything it
> +	 * looks up from here on becomes stale before it takes kvm->mmu_lock:
> +	 * the guest hypervisor's stage-2, vma_lookup() and the pfn.
> +	 */
> +	mmu_seq =3D kvm->mmu_invalidate_seq;
> +	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
> +	smp_rmb();
> +
>  	/*
>  	 * We may have faulted on a shadow stage 2 page table if we are
>  	 * running a nested guest.  In this case, we have to resolve the L2

[ ... ]

> @@ -3038,10 +3046,14 @@ static long __pre_fault_s2(struct kvm_s2_mmu *mmu=
, struct kvm_vcpu *vcpu,
>  		.hva		=3D hva,
>  		.esr		=3D PRE_FAULT_ESR(level),
>  		.mmu		=3D mmu,
> +		.mmu_seq	=3D vcpu->kvm->mmu_invalidate_seq,
>  	};
>  	struct kvm_s2_fault_result result =3D {};
>  	long ret;
> =20
> +	/* Pairs with the smp_wmb() in kvm_mmu_invalidate_end(). */
> +	smp_rmb();
> +
>  	if (kvm_is_error_hva(hva))
>  		return -EFAULT;

[Severity: Medium]
Does snapshotting mmu_invalidate_seq unconditionally here regress
non-nested faults and KVM_PRE_FAULT_MEMORY?

Commit 13ec9308a857 ("KVM: arm64: Retry fault if vma_lookup() results
become invalid") moved topup_mmu_memcache() before the snapshot to avoid
spurious retries.  Now direct reclaim while allocating up to 40 pages in
topup_mmu_memcache() can trigger MMU notifiers and self-invalidate it.

Blocking on mmap_read_lock() behind a writer also leaves a stale mmu_seq
and wastes GUP work.  In __pre_fault_s2(), which always targets canonical
stage-2, extra retries can hit MAX_PRE_FAULT_RETRIES (3) in
kvm_arch_vcpu_pre_fault_memory() and fail the ioctl with -EAGAIN.

kvm_handle_guest_abort() also executes the load and smp_rmb() on MMIO and
access-flag exits.  Snapshotting early only when
kvm_is_nested_s2_mmu(kvm, mmu) && mmu->nested_stage2_enabled would avoid
regressing non-nested faults and __pre_fault_s2().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-s2-fill-ra=
ce_send_v2-v1-0-0f8d4bef3e4d@pereq.eu?part=3D1
