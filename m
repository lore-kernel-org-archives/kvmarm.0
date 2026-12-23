Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999972;
	b=1VlOtNPmAqoxSWHjqv+Tqtgt6vCKdAfvt7s3TxbPwzCp8NQ3IWXtRb6jYc6mYx+hSqGx
	 mAPqQ2OiGt0OxidLxygE6bMm/10qQ94H2R5MTnB2rQ4bvoL7WxyRxXA8rY+ogW2VHmHDq
	 M3uHj30v+zHozHo5eSKCUij+nShfmgvv4Z4nD0vFdywASPIlr3CHaaTf0qLSbcUGT2mM0
	 +0XWZ85B6dqExdx0ESkHh6CfFZTf54lWyzoKrNZf0EE3Th6Xw+4/tWVWK9uejsOdghfDO
	 EJ/qXzSuhiHtjU/4iDZAlId0/Z/TrNbL5+F0amU081OUuH99Z3m0oD7LOTUtjhAwe5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fcJwTLr+k7GzvWiidXaXa0CnWIUwIv/wLmcT17dDDk0=;
	b=qLccQGrZL3adnS2BbY0d+oaavlgLBwjFBele4VY6rQiOLx3tgj7I72R7ZyMlzm6dlCLS
	 ggUEVktWbnzQm3XMmkimA6J8jqZ880oNbNZoisaCIts933Wi+22OtfkpHvcjrnhvcJJwP
	 ydKpEYSwO7uekXjOZ5hdOPGdmgoKJECoAr1aDef32d6o0Cy1L7YiQqcH1VZBE15I8EYmf
	 L+1Jb88qzCo9b98DDmxN9pRkKWAJfZgzIwWAy2fPsGulF3x3v9pJ9ugsO/eYGEE2AeJD5
	 9B/Xpi7rXtjPiWOAyfiakabRtMl1aySdYkSW7qYHTf1eDLnsVP2LvIxKDvE7ymUpQ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDyv0WXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9CC606A31A;
	Wed, 23 Dec 2026 04:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDyv0WXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0241F000D9;
	Wed, 23 Dec 2026 04:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999972;
	bh=fcJwTLr+k7GzvWiidXaXa0CnWIUwIv/wLmcT17dDDk0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oDyv0WXZSRja0aiuZGJqOlq9i1+HYjPe9pMjQd532hAwAv4JnTP1fjSlx0qB6cxcV
	 soV00XfR96Ncm6tmMq7aWwnn0hwV9HbHvh65SY8Z3tcRzmk/4p0Wa0BIQKknJvq6oH
	 PYk6aYIy0h7irfYJ0RmzmYrdeqRHX51SQRRzODOEpsKmuR3fJTVEtXrGzW2xiZeV7V
	 azU60lp/99x+1vP7aeu0vAcUxCKvgzqK7166fWbavcMt0istLxSblEtRJP2esDHiBU
	 C9Uh3GDaAY3UBsQtShunUy0JTJ/RQb9rNsZ3TO73f+tijs5yQ7nYQQHX5206H3Qc5E
	 j07+8yBRNNEbQ==
Message-ID: <sashiko-outbox-285484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 47/86] KVM: arm64: pvm: Manage the lifetime of the
 user shadow MMU pool
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-48-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-48-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:26:12 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] KVM: arm64: kvm_arch_flush_shadow_all() omits PVM suser_mmus
  teardown
- [Medium] KVM: arm64: missing kvm->arch.mmu.pgt recheck after lock drop
  in kvm_pvm_unmap_all()
- [Medium] KVM: arm64: chunked empty-PGD unmap amplification in
  kvm_pvm_unmap_all()
- [Medium] KVM: arm64: O(N) 48-bit chunked destroy-walk stall in
  kvm_pvm_destroy_mmu()
- [Low] KVM: arm64: stale kernel-doc comment left above
  __kvm_init_stage2_mmu()
- [Low] KVM: arm64: unused per-CPU last_vcpu_ran allocations for every
  PVM shadow MMU
--

commit a99332ed64691f18fca300fb2b2a666a2701d046
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Manage the lifetime of the user shadow MMU pool

This commit adds a per-VM pool of user shadow MMUs for PVM mode, grows
the pool during vCPU initialization, and adds helpers to unmap and
destroy the pool.

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 858b39e9a9987..0dcc367fb6fb9 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c

[ ... ]

> @@ -355,12 +356,18 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
>  	if (is_protected_kvm_enabled())
>  		pkvm_destroy_hyp_vm(kvm);
> =20
> -	kvm_uninit_stage2_mmu(kvm);
> +	if (!is_pvm_mode())
> +		kvm_uninit_stage2_mmu(kvm);
>  	kvm_destroy_mpidr_data(kvm);
> =20
>  	kfree(kvm->arch.sysreg_masks);
>  	kvm_destroy_vcpus(kvm);
> =20
> +	if (is_pvm_mode()) {
> +		kvm_pvm_destroy_mmu(kvm);
> +		kvm_uninit_stage2_mmu(kvm);
> +	}
> +
>  	kvm_unshare_hyp(kvm, kvm + 1);
> =20
>  	kvm_destroy_nested(kvm);

[Severity: High]
Does kvm_arch_flush_shadow_all() also need to tear down suser_mmus?

When the host mm exits via exit_mmap() -> mmu_notifier_release() ->
kvm_mmu_notifier_release(), kvm_arch_flush_shadow_all() only iterates
nested_mmus and calls kvm_uninit_stage2_mmu(kvm).  The user shadow page
tables in suser_mmus still hold mappings to host pages that unmap_vmas()
is about to free, violating the MMU notifier release contract.

In kvm_destroy_vm(), mmu_notifier_unregister() also runs before
kvm_arch_destroy_vm(), so kvm_arch_flush_shadow_all() already tears down
kvm->arch.mmu before kvm_destroy_vcpus().  That clears kvm->arch.mmu.pgt
to NULL, causing any later kvm_pvm_unmap_all() call to return early
without unmapping suser_mmus.

[ ... ]

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index bd9f1a8968cc4..3048b2d0516e1 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c

[ ... ]

> @@ -1043,7 +1044,7 @@ static void kvm_stage2_destroy(struct kvm_pgtable *=
pgt)
>   *   guests, and the caller must hold kvm->lock as this is called on a
>   *   per-vcpu basis.
>   */
> -int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigne=
d long type)
> +static int __kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu)
>  {
>  	int cpu, err;
>  	struct kvm_pgtable *pgt;

[Severity: Low]
The existing /** kernel-doc block right above __kvm_init_stage2_mmu()
still names kvm_init_stage2_mmu and documents the removed @type
parameter, while a second kernel-doc block is added for
kvm_init_stage2_mmu() below.  This triggers W=3D1 / scripts/kernel-doc
warnings; consider converting the helper comment to a plain /* comment or
updating it to match __kvm_init_stage2_mmu().

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
> new file mode 100644
> index 0000000000000..800b3cfe75b0e
> --- /dev/null
> +++ b/arch/arm64/kvm/pvm/mmu.c

[ ... ]

> +	new =3D kvcalloc(new_size, sizeof(*new), GFP_KERNEL_ACCOUNT);
> +	if (!new)
> +		return -ENOMEM;
> +
> +	if (old_size)
> +		memcpy(new, old, size_mul(old_size, sizeof(*old)));
> +	for (i =3D old_size; i < new_size; i++) {
> +		new[i] =3D kzalloc_obj(*new[i], GFP_KERNEL_ACCOUNT);
> +		if (!new[i]) {
> +			ret =3D -ENOMEM;
> +			goto err_free_new_mmus;
> +		}
> +
> +		ret =3D kvm_init_shadow_mmu(kvm, &new[i]->mmu);
> +		if (ret) {
> +			kfree(new[i]);
> +			goto err_free_new_mmus;
> +		}
> +	}

[Severity: Low]
Can __kvm_init_stage2_mmu() skip allocating mmu->last_vcpu_ran in PVM
mode?

pvm_vcpu_load() does not call vcpu_prepare_mmu(), so PVM never reads
mmu->last_vcpu_ran.  Calling kvm_init_shadow_mmu() for every pool entry
performs 8 * online_vcpus memcg-unaccounted alloc_percpu() allocations,
initializes each across all possible CPUs, and later calls free_percpu()
under write_lock(&kvm->mmu_lock).

Separately, when userspace initializes vCPUs one at a time, growing
suser_mmus linearly by 8 entries per vCPU reallocates and copies the
entire pointer array on every KVM_ARM_VCPU_INIT.

[ ... ]

> +void kvm_pvm_destroy_mmu(struct kvm *kvm)
> +{
> +	struct kvm_arch *arch =3D &kvm->arch;
> +	size_t i;
> +
> +	for (i =3D 0; i < arch->suser_mmus_size; i++) {
> +		kvm_free_stage2_pgd(&arch->suser_mmus[i]->mmu);
> +		kfree(arch->suser_mmus[i]);
> +	}
> +
> +	kvfree(arch->suser_mmus);
> +	arch->suser_mmus =3D NULL;
> +	arch->suser_mmus_size =3D 0;
> +}

[Severity: Medium]
Can kvm_pvm_destroy_mmu() avoid walking empty 48-bit shadow PGDs in 1 GiB
chunks on every VM teardown?

kvm_free_stage2_pgd() calls kvm_stage2_destroy() -> stage2_destroy_range(),
which steps through [0, BIT(pgt->ia_bits)) in 1 GiB chunks.  On 4 KiB
pages each empty 512 GiB level-0 PGD entry is re-read 512 times, giving
262,144 destroy-range calls per 48-bit shadow MMU.

With 8 shadow MMUs per vCPU, a 64-vCPU VM executes over 134 million empty
walks during teardown (and over 1 billion at 512 vCPUs), stalling VM
destruction for seconds even if the guest never ran.  The err_free_new_mmus
unwind path in kvm_pvm_init_vcpu_mmu() hits the same walks on
guaranteed-empty PGDs.

> +
> +void kvm_pvm_unmap_all(struct kvm *kvm, bool may_block)
> +{
> +	size_t i;
> +
> +	lockdep_assert_held_write(&kvm->mmu_lock);
> +	if (!kvm->arch.mmu.pgt)
> +		return;
> +	for (i =3D 0; i < kvm->arch.suser_mmus_size; i++)
> +		kvm_stage2_unmap_range(&kvm->arch.suser_mmus[i]->mmu, 0,
> +				   BIT_ULL(kvm->arch.suser_mmus[i]->mmu.pgt->ia_bits),
> +				   may_block);

[Severity: Medium]
Can this loop stall under write_lock(&kvm->mmu_lock) and trigger soft
lockups when may_block is false?

kvm_stage2_unmap_range() enters stage2_apply_range(), which chunks
[0, BIT_ULL(ia_bits)) by 1 GiB (262,144 calls per 48-bit shadow MMU on
4 KiB pages) without skipping empty 512 GiB level-0 PGD entries.  When
may_block is false, stage2_apply_range() never drops kvm->mmu_lock or
reschedules, so a 64-vCPU VM with 512 shadow MMUs runs over 134 million
non-preemptible unmap calls under the write lock.

> +	kvm_stage2_unmap_range(&kvm->arch.mmu, 0, kvm_phys_size(&kvm->arch.mmu)=
, may_block);
> +}

[Severity: Medium]
Should kvm->arch.mmu.pgt be re-checked before unmapping &kvm->arch.mmu?

When may_block is true, stage2_apply_range() can drop kvm->mmu_lock via
cond_resched_rwlock_write() while unmapping suser_mmus, allowing a
concurrent mm teardown to clear kvm->arch.mmu.pgt:

CPU0                                    CPU1
kvm_pvm_unmap_all(kvm, true)
  /* kvm->arch.mmu.pgt !=3D NULL */
  kvm_stage2_unmap_range(suser_mmus[i])
    stage2_apply_range()
      cond_resched_rwlock_write()
                                        exit_mmap()
                                          kvm_mmu_notifier_release()
                                            kvm_arch_flush_shadow_all()
                                              kvm_free_stage2_pgd(&arch.mmu)
                                                arch.mmu.pgt =3D NULL
  kvm_stage2_unmap_range(&arch.mmu)
    stage2_apply_range()
      if (!pgt) return -EINVAL;  <-- WARN_ON in kvm_vm_stage2_unmap_range()

Because the final call enters stage2_apply_range() with lock_dropped set
to false, !pgt returns -EINVAL and triggers WARN_ON() in
kvm_vm_stage2_unmap_range().  Checking if (kvm->arch.mmu.pgt) right
before unmapping &kvm->arch.mmu avoids this warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D47
