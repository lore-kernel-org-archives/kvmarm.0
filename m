Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000305;
	b=jytQuGDru80O/0s2FhtwTrM5cWX9OYaZ2NCp1lXPoMHXfSLeN+b16xAu/MYh9JL4KfMl
	 OWHhcuqlg0yBLKN/3ZIzHmmbki646b3CkGCguLrYBpGeb2dvnnyaIhIIwjKZ979gtgZ7P
	 54ATE8MuDcq8c6QwZJQtgNs4w5gxX9P4qOSoan3wj7oFSfeKOryI7Rhh21Tni13bWqzAw
	 f0SvzTgy4aRf64myeDlWfdsurz1T0TU+jlKICKDZdBo5ZOG5ULdGNroqyHD7lpC7DJnf7
	 CiaEe9xqZ0LBnjZmU5IEcm0M20iBV3IsgFn6CreUeMmot6UUCsqKMNk6FbZk+WbMQfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kqTtHxSD8UXw1YiW22QdlXOI57ylPJY3qmqbbMeQL9A=;
	b=zb/2J8pt6GfIdLpJpWDpDw/e+7zhzKo0yL/gipPW/xn0PbaZk3Yo3IhB8VMgf5RUxDoq
	 qfr/EkXut4zQU+pMAw+KpqsWnSr2sG+vI8oxteCCW4nSrlPSbFC7tkIPJTa5Y6DJOP6Zm
	 hhl30K1AYIAWrchHgA340jrMB3rR/koRRx7E+ZCoi8kQ+BxDUgBr7tSvN7vSlUtUC6wRg
	 BLFOZpyMH5mMtrHD+QhnWR9RbeLWJY43v2qCclIK2E8sFGGnhMKeoonNXDKtzhS9ss62R
	 RXB3bRtm/XZHB+O9W5b8W+xan8QbvwsPUVIv9cd8Ak8QEqabsPoZxkzXNcJ+0hOWo1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YV7zF4CX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5288E606A31A;
	Wed, 23 Dec 2026 04:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YV7zF4CX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B968C1F000D9;
	Wed, 23 Dec 2026 04:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000304;
	bh=kqTtHxSD8UXw1YiW22QdlXOI57ylPJY3qmqbbMeQL9A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YV7zF4CXI7nxbYOdeKk5i+a5GlS+27AUvAuO1XOwAtR9SzrQ5SkegkaqM+zhI2KCq
	 KwyoZ5vX/ybcHi0HyYeH0LqsBhXu+ftg7wD2VWQaCWWDxTqaNX5vGNdJjeh7+eQQrz
	 xVeAV7QAY3dLC/PNcwEWWtt4C+99OOUDo5DbExhb2D1x9DRgPj7Ee03VxJu4b3LQdL
	 1/9M82odRCntnbuHtGX6HphqKlEQbLDUJqdlHQDFCA8ge4ett4pBHFCFBc8UdQLalZ
	 +ysL3FCRBFDncet31I1G0bzjqVIVCq24MQ3GZJPU1v7A91qfGgwNO/gogmryAysrQS
	 nXYk5ctZ3LeBQ==
Message-ID: <sashiko-outbox-285497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 48/86] KVM: arm64: pvm: Pin and reclaim user
 translation contexts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-49-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-49-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:31:44 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] KVM: arm64: pvm: tight -EAGAIN spin loop in
  kvm_arch_vcpu_ioctl_run()
- [Medium] KVM: arm64: pvm: duplicate user shadow MMU contexts across
  mmu_lock drop
- [Medium] KVM: arm64: pvm: per-VM-exit read_lock(mmu_lock) in
  kvm_arch_vcpu_ioctl_run()
- [Medium] KVM: arm64: pvm: 1-GiB chunked full-VA unmap in
  kvm_pvm_vcpu_select_mmu()
- [Medium] KVM: arm64: pvm: O(N) scan under write_lock in
  kvm_pvm_vcpu_select_mmu()
--

commit 9a95892c9d0cc01f828e2406bd75f6af3c3ce875
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Pin and reclaim user translation contexts

This commit selects, pins, and reclaims per-VM user shadow translation
contexts on PVM guest entry, matching on TTBR0 base, TCR, SCTLR, MAIR,
and effective ASID.  It also tracks active invalidations in
kvm_pvm_unmap_all() so unmaps can drop and reacquire kvm->mmu_lock
without racing against concurrent context selection.

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 0dcc367fb6fb9..b80c5e18ddb89 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c

[ ... ]

> @@ -1472,6 +1475,15 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
>  		if (ret > 0)
>  			ret =3D check_vcpu_requests(vcpu);
> =20
> +		if (ret > 0 && is_pvm_mode()) {
> +			int err =3D kvm_pvm_vcpu_select_mmu(vcpu, true);
> +
> +			if (err) {
> +				ret =3D err =3D=3D -EAGAIN ? 1 : err;
> +				continue;
> +			}
> +		}

[Severity: High]
Can this retry loop livelock or starve kvm_pvm_unmap_all() when
kvm_pvm_vcpu_select_mmu() returns -EAGAIN?

kvm_pvm_unmap_all() leaves arch->invalidating non-zero while
stage2_apply_range() yields via cond_resched_rwlock_write(&kvm->mmu_lock).
Meanwhile, each continue iteration returns to the top of the loop where
kvm_xfer_to_guest_mode_handle_work() returns 0 without scheduling unless
_TIF_NEED_RESCHED or another work flag is set, so the vCPU spins taking
both read_lock() and write_lock() on kvm->mmu_lock.

If a SCHED_FIFO or SCHED_RR vCPU preempts the invalidating task on the
same CPU while kvm->mmu_lock is dropped, the vCPU spins forever; even
under CFS, runnable vCPUs flood kvm->mmu_lock and starve the invalidator.
Waiting on a waitqueue or rcuwait until arch->invalidating reaches zero
would avoid the busy spin.

> diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
> index 800b3cfe75b0e..85fd9614e0e66 100644
> --- a/arch/arm64/kvm/pvm/mmu.c
> +++ b/arch/arm64/kvm/pvm/mmu.c

[ ... ]

> +static bool pvm_cached_contexts_match(struct kvm_vcpu *vcpu)
> +{
> +	u64 tcr =3D ctxt_sys_reg(&vcpu->arch.ctxt, TCR_EL1);
> +	bool matches;
> +
> +	read_lock(&vcpu->kvm->mmu_lock);
> +	if (vcpu->kvm->arch.invalidating)
> +		matches =3D false;

[Severity: Medium]
Does taking read_lock(&vcpu->kvm->mmu_lock) here on every
kvm_arch_vcpu_ioctl_run() iteration introduce avoidable VM-wide
contention?

Because kvm_pvm_vcpu_select_mmu() runs unconditionally on every PVM exit
to host EL1 (IRQs, GIC CPUIF traps, timer traps, WFI, MMIO), multi-vCPU
guests bounce the shared kvm->mmu_lock cacheline on every exit and stall
behind any writer even when translation controls and invalidation state
have not changed.  Only synchronizing when translation registers change or
a VM-wide invalidation request is posted would keep kvm->mmu_lock off the
common exit path.

[ ... ]

> +	for (i =3D 0; i < arch->suser_mmus_size; i++) {
> +		struct kvm_pvm_mmu *candidate =3D arch->suser_mmus[i];
> +
> +		if (candidate->used &&
> +		    pvm_user_key_matches(candidate, ttbr0, tcr, sctlr, mair, asid)) {
> +			mmu =3D candidate;
> +			break;
> +		}
> +	}

[Severity: Medium]
Can this linear scan of arch->suser_mmus under exclusive
write_lock(&kvm->mmu_lock) become a scaling bottleneck on multi-vCPU
guests?

kvm_pvm_init_vcpu_mmu() allocates online_vcpus * PVM_SUSER_MMUS_PER_VCPU
(8 per vCPU) separate heap objects.  Every guest userspace process switch
misses pvm_cached_contexts_match(), acquires write_lock(&kvm->mmu_lock),
and pointer-chases across the pool even on cache hits (and scans again on
misses), blocking other vCPUs taking kvm->mmu_lock on exits or faults.
Indexing published contexts in a hash table or xarray would avoid holding
the exclusive lock across an O(N) scan.

[ ... ]

> +		/* Reserve the context before unmapping can drop mmu_lock. */
> +		mmu->used =3D false;
> +		mmu->active++;
> +		kvm_stage2_unmap_range(&mmu->mmu, 0,
> +				   BIT_ULL(mmu->mmu.pgt->ia_bits), may_block);
> +		if (arch->invalidating || arch->invalidate_seq !=3D seq) {
> +			pvm_put_mmu(mmu);
> +			ret =3D -EAGAIN;
> +			goto out;
> +		}
> +		mmu->ttbr0 =3D ttbr0;
> +		mmu->tcr =3D tcr;
> +		mmu->sctlr =3D sctlr;
> +		mmu->mair =3D mair;
> +		mmu->asid =3D asid;
> +		mmu->mmu.pgt->ia_bits =3D va_bits;
> +		mmu->mmu.pgt->start_level =3D (KVM_PGTABLE_LAST_LEVEL + 1) -
> +					   PVM_PGTABLE_LEVELS(va_bits);
> +		mmu->used =3D true;

[Severity: Medium]
Can two vCPUs publish duplicate kvm_pvm_mmu contexts for the same guest
translation key when kvm_stage2_unmap_range() drops kvm->mmu_lock?

CPU0 (vCPU 0)                     CPU1 (vCPU 1)
kvm_pvm_vcpu_select_mmu()
  write_lock(&kvm->mmu_lock)
  misses cache, picks slot S0
  S0->used =3D false; S0->active++
  kvm_stage2_unmap_range(S0)
    cond_resched_rwlock_write()
                                  kvm_pvm_vcpu_select_mmu() (same key)
                                    write_lock(&kvm->mmu_lock)
                                    misses cache (S0->used is false)
                                    picks S1, unmaps, sets S1->used =3D true
                                    write_unlock(&kvm->mmu_lock)
  reacquires write_lock(&kvm->mmu_lock)
  invalidate_seq unchanged
  sets S0 key, S0->used =3D true    <-- duplicate published context

Because only arch->invalidating and arch->invalidate_seq are rechecked
after kvm_stage2_unmap_range(), both S0 and S1 end up published with the
same key, splitting vCPUs of one guest address space across divergent
shadow page tables and wasting pool slots.  Re-scanning arch->suser_mmus
for a published match after unmapping and releasing the newly unmapped
slot if one appeared would preserve a single published context per key.

[ ... ]

>  void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block)
>  {
> +	struct kvm_arch *arch =3D &kvm->arch;
>  	size_t i;
> =20
>  	lockdep_assert_held_write(&kvm->mmu_lock);
>  	if (!kvm->arch.mmu.pgt)
>  		return;
> -	for (i =3D 0; i < kvm->arch.suser_mmus_size; i++)
> -		kvm_stage2_unmap_range(&kvm->arch.suser_mmus[i]->mmu, 0,
> -				   BIT_ULL(kvm->arch.suser_mmus[i]->mmu.pgt->ia_bits),
> -				   may_block);
> +	arch->invalidating++;
> +	arch->invalidate_seq++;
> +	/*
> +	 * Unpublished, unpinned contexts have no guest mappings. A context
> +	 * being unmapped keeps an active pin even while mmu_lock is dropped,
> +	 * so another invalidation must not skip it until withdrawal completes.
> +	 */
> +	for (i =3D 0; i < arch->suser_mmus_size; i++) {
> +		struct kvm_pvm_mmu *mmu =3D arch->suser_mmus[i];
> +
> +		if (!mmu->used && !mmu->active)
> +			continue;
> +		mmu->used =3D false;
> +		mmu->active++;
> +		kvm_stage2_unmap_range(&mmu->mmu, 0,
> +				   BIT_ULL(mmu->mmu.pgt->ia_bits), may_block);
> +		pvm_put_mmu(mmu);
> +	}

[Severity: Medium]
Does passing the full [0, BIT_ULL(mmu->mmu.pgt->ia_bits)) range to
kvm_stage2_unmap_range() here and in kvm_pvm_vcpu_select_mmu() cause
excessive unmap work for 47-bit user shadow contexts?

stage2_apply_range() steps through the range in 1 GiB chunks on 4 KiB
host pages.  For a 47-bit user shadow context (128 TiB, used when
TCR_EL1.T0SZ is 16 or 17), unmapping a single context runs 131,072
iterations of kvm_pgtable_stage2_unmap() and
cond_resched_rwlock_write(&kvm->mmu_lock), revisiting each of the 256
level-0 PGD entries 512 times even when they are empty, and
kvm_pvm_unmap_all() repeats this for every used or active 47-bit context.
Skipping empty top-level PGD entries instead of stepping in fixed 1 GiB
chunks across the full VA space would avoid the redundant walks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D48
