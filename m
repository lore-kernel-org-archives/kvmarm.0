Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000541;
	b=VoreD3nPLH2ZT0zZF0buOHNwVueotvipmn0dBBCTa6M+kYqJ8uMtsxUI+LKh6zVdXDaH
	 Tl2iJD+Go3BnxvtMzmKvm8CcL6KJIXDMQYuvXxTzorsk8pgEvBzKDjI8cLDiu4ee56E6R
	 1VkkWQ57FQM/BrS3PIT5xojDyBte7ovB0JEwI85PiZR4YTdNIWH/hWlhIFE1xPIYeis6P
	 n4oOTyhIubks67O9TbRr6fMpsgFwWXn9GvW5WKDEwOQSo4RVEEtouQXaCdZQ4eAMXlk/l
	 4ChJUZYXUfe9T3Q1eXDQEQfm1T6IsO0TVQsKWK12Xsyz1k1Q0I66+yekuXdMxpRvI6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000541;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pGoCNPGjizw4vX1aE6HSBpBYE2jYq0qo8UINGxeygIU=;
	b=ta+6o0AjD+412XN36e0tGsqLTvo9MKAT8cM69jqP2AK1PbKbOma0Kv72x1EkL4PsMRGI
	 YYnLLXyZ9JTRlH8aWGs5XJoeWtQeoRutSVFuaD28HqXIRdsdTzopVRDYSiXOhH6WG4j9b
	 ULBpSw4srFBhUkWnGXCiZ92wvrGQOAcyMdmk0kNu86tyCpMlUn0KKKzKA0Cnw11j778SZ
	 I/5NkR/N4Fm8tG6Z8ol22nHE4Vy7hwQa1ggR+K0XRcdA832tu6Fv5qqzlrtZfSrbs2D1w
	 MsCxwYvK8bAAfLSe7SKciOTObYMwRTwHiFMUd4I4ipSHeAGYfoVHoAgp56+M904vlFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nadUnodc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A21606A333;
	Wed, 23 Dec 2026 04:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nadUnodc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0D5D1F000DB;
	Wed, 23 Dec 2026 04:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000540;
	bh=pGoCNPGjizw4vX1aE6HSBpBYE2jYq0qo8UINGxeygIU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nadUnodcSojFp6DFzOTa8V/0U8AU0XcMeoaHiawYY/+D+ba2LBdx0iUBO9Z9K6FLW
	 2s7wZ83+KrPQhuez6aRueR1iSmM/brga4YB88VPROvDBcsHiDncrX3RVYDgjSYtVzO
	 rVu3mJIs7Ls/Obq4ZqyIF/3rocdOwDO7ldQapYWFFClxWnR+vcjgkf6+rL6QmqgRnL
	 H+yzrvb6ToQ/+bl0aJMEdoPwDygif05D0QlS4lMUaI8FIWjkfc3n4zYfZiBqx+lKWW
	 OyfSTZk3dXdhdLpHdmFBcIuNBE7/8cVb5/TVi7nTcNvCW0rOLOdBYYN07y0laEv93b
	 POBY2Xlu/zSOw==
Message-ID: <sashiko-outbox-285502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 54/86] KVM: arm64: pvm: Invalidate shadow aliases on
 host mapping changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-55-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-55-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:35:40 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] KVM: arm64: pvm: vCPU busy-spin starves mmu_lock in
  kvm_pvm_unmap_all()
- [Medium] KVM: arm64: pvm: Missing kvm->arch.mmu.pgt recheck in
  kvm_pvm_unmap_all()
- [Medium] KVM: arm64: pvm: kvm_arch_flush_shadow_all() omits PVM shadow
  unmap
- [Low] KVM: arm64: pvm: Unmarked invalidate_seq writes in
  kvm_pvm_unmap_all()
--

commit 6a05b3157a857337bf58bdcad35bbefaa7e1fefb
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Invalidate shadow aliases on host mapping changes

This commit updates stage2_unmap_vm(), kvm_unmap_gfn_range(), and
kvm_arch_flush_shadow_memslot() to call kvm_pvm_unmap_all() when running in
PVM mode, discarding all PVM user, kernel, and identity shadow mappings on
host mapping or memslot changes.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index ba20fc9754658..d133b656c7691 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c

[ ... ]

> @@ -2903,6 +2907,11 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct k=
vm_gfn_range *range)
>  	if (!kvm->arch.mmu.pgt)
>  		return false;
> =20
> +	if (is_pvm_mode()) {
> +		kvm_pvm_unmap_all(kvm, may_block);
> +		return false;
> +	}
> +
>  	kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, may_block);
>  	kvm_nested_unmap_cipa_range(kvm, gpa, size, may_block);
> =20

[Severity: High]
Can calling kvm_pvm_unmap_all() with may_block set cause contending vCPUs
to busy-spin and starve kvm->mmu_lock?

kvm_pvm_unmap_all() increments arch->invalidating and leaves it non-zero
while pvm_unmap_mmu() walks each shadow MMU in 1 GiB chunks via
stage2_apply_range(), calling cond_resched_rwlock_write(&kvm->mmu_lock)
between chunks.

Meanwhile, another vCPU in kvm_arch_vcpu_ioctl_run() calls
kvm_pvm_vcpu_select_mmu(), which takes read_lock() and write_lock() on
kvm->mmu_lock, sees arch->invalidating !=3D 0, and returns -EAGAIN.
kvm_arch_vcpu_ioctl_run() turns -EAGAIN into ret =3D 1 and retries
immediately with no sleep or backoff.

On arm64, those spinning vCPUs keep qrwlock's wait_lock contended so
rwlock_needbreak(&kvm->mmu_lock) stays true, forcing
__cond_resched_rwlock_write() to drop and re-acquire kvm->mmu_lock behind
the spinning vCPUs on every chunk.  This burns 100% CPU on the contending
vCPUs and inflates invalidation latency.

[Severity: Medium]
Can kvm_pvm_unmap_all() trigger WARN_ON(-EINVAL) in
kvm_vm_stage2_unmap_range() if kvm_mmu_notifier_release() runs concurrently?

kvm_pvm_unmap_all() checks kvm->arch.mmu.pgt once on entry, but
pvm_unmap_mmu() can drop kvm->mmu_lock when may_block is true:

CPU0                                CPU1
kvm_unmap_gfn_range()
  kvm_pvm_unmap_all(..., true)
    if (!kvm->arch.mmu.pgt)
    pvm_unmap_mmu(..., true)
      stage2_apply_range()
        cond_resched_rwlock_write()
          write_unlock(&mmu_lock)
                                    kvm_mmu_notifier_release()
                                      kvm_arch_flush_shadow_all()
                                        kvm_uninit_stage2_mmu()
                                          write_lock(&mmu_lock)
                                          kvm->arch.mmu.pgt =3D NULL
                                          write_unlock(&mmu_lock)
          write_lock(&mmu_lock)
    kvm_stage2_unmap_range(&arch.mmu, ...)
      stage2_apply_range()  <-- returns -EINVAL, fires WARN_ON()

Because stage2_apply_range() starts with its local lock_dropped flag set to
false, seeing mmu->pgt =3D=3D NULL on entry returns -EINVAL and triggers the
WARN_ON() in kvm_vm_stage2_unmap_range().  Re-checking kvm->arch.mmu.pgt
before calling kvm_stage2_unmap_range(&kvm->arch.mmu, ...) would avoid this.

[Severity: Low]
Is there a KCSAN data race on arch->invalidate_seq in kvm_pvm_unmap_all()?

pvm_handle_guest_abort() samples kvm->arch.invalidate_seq outside
kvm->mmu_lock using READ_ONCE(), while kvm_pvm_unmap_all() updates it with
plain arch->invalidate_seq++ increments.  Using WRITE_ONCE() for the
increments would pair properly with the lockless reader.

> @@ -3220,8 +3229,12 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
>  	phys_addr_t size =3D slot->npages << PAGE_SHIFT;
> =20
>  	write_lock(&kvm->mmu_lock);
> -	kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, true);
> -	kvm_nested_unmap_cipa_range(kvm, gpa, size, true);
> +	if (is_pvm_mode()) {
> +		kvm_pvm_unmap_all(kvm, true);
> +	} else {
> +		kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, true);
> +		kvm_nested_unmap_cipa_range(kvm, gpa, size, true);
> +	}
>  	write_unlock(&kvm->mmu_lock);
>  }

[Severity: Medium]
Should kvm_arch_flush_shadow_all() also unmap the PVM shadow contexts?

When the VM-owning process runs exit_mmap(), kvm_mmu_notifier_release()
calls kvm_arch_flush_shadow_all() in arch/arm64/kvm/nested.c, which frees
nested_mmus and calls kvm_uninit_stage2_mmu(kvm) without unmapping
suser_mmus or skern_mmus.

That leaves PVM shadow page tables allocated with stale PTEs until
kvm_destroy_vm() runs, which can be deferred indefinitely if another
process holds a VM, vCPU, or device fd, and skips shadow-leaf unmap and
PoC cache maintenance before exit_mmap() frees the host pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D54
