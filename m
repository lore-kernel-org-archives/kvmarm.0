Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000628;
	b=WhQ2MSmOcQI5fFWOSGnlmxpugeP4KkW7Bv8GDsjvEDrO99VmyDP5Tkv7cVJ9UUiz0lw6
	 Zfcs6MUFZ1k0U95OteKE2n3c5IOhjs2XLxgKtSvZRp4DmAHDMBXqcJ+QS7XMrQJ9Wh23c
	 kfrCE3GW4EhCsY2iP7kG0e8UH1NzGJ4OWDtJZNUjgWgx9CGwAjJI5pjOgpGVQf12pgA4D
	 VIJQ+5wB5mwKDIfbov9J2JQ6RGzu+AYAElNOvCEFyDcYuSTh+Xk0JVTHoMQYwAjGAmEwa
	 PAqPCjqQpXpbOkh3sF2dx5yv8Rdaf5sTsnBSUQO/Rov5uCMVp/QQiBtSzpOpyGYAUnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lXJ41XWAQaLWKdiSX+jnro1Jh5kysQapxmU/5hkm5FQ=;
	b=rDXnl8KRFI1KFGm29KfNO1LnV86K045NQd4e261FuG+mHP/yU9gF5NP/FOndrD0Nw+BX
	 +b8v5/bdSZkjH9gTDoUqTYm/GpillVB6CkipyZQBBxmKWtzWAlJPtVUlZUv1ZB9CnSWjO
	 aMqEaWvlUg47DFEBFNew/JGsBZBe07UA6zJj12E02c+4MgTjJ2lfDC43p01E2oQYss7RF
	 BAl0vjNZUgUPQLJfKWRBbJ8vaRv6MPEsaW1kUM4zYi9SPNPk2oyTivIEZud8cogvpCEPo
	 ncWuWmnE/DcJho3QP7dx3h4aLie4R9pnD4A7FhY9Fmb3mFNfvmRRqHxyaCffvA57Cag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXFxaEB5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD7F606A31A;
	Wed, 23 Dec 2026 04:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXFxaEB5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 608AD1F000D9;
	Wed, 23 Dec 2026 04:37:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000627;
	bh=lXJ41XWAQaLWKdiSX+jnro1Jh5kysQapxmU/5hkm5FQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VXFxaEB52l0SQB027p7ITCNtNSDZKloF3MavdMNs8lDzmE+wHxV8SBlZagKTyJlKL
	 GKykC62Q+Dy9GHioADOgHOufkS6jy/8AgiDsIMR4ToAx//GqzeKZ+UaJWOhx4S/CR4
	 RtfjIzITK9GFjGPsuHYXahT6bc7u1R6g5bVtTpbzsMImnY7mlqMco7VFvEdstjPvbH
	 UzUlZxu8ESuBBDI5stJyVtpQnYDtfKHC8nmOdnTjaqEW24MHcp+A50d5cGJ/X9vc4R
	 V6pX1xBhtgU0NaosH6x35LKVc6AdGzmCrJcvKWtkgCXPx41XDGcZZPtaxl0rLtJ4uZ
	 dtdTgj4n8iamQ==
Message-ID: <sashiko-outbox-285505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 55/86] KVM: arm64: pvm: Write-protect shadow
 mappings after a dirty-log batch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-56-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-56-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:37:07 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] KVM: arm64: pvm: pvm_wp_all() performs unbounded 1 GiB walks
  over all roots
- [Medium] KVM: arm64: pvm: repeated vmalle1is broadcasts per 8 GiB in
  range TLBI
- [Low] KVM: arm64: pvm: unmarked invalidate_seq writes in pvm_wp_all()
  race with reader
- [Low] KVM: arm64: pvm: pvm_wp_all() duplicates broadcast TLB flush
  under mmu_lock
--

commit 6bc92fa459c663054645f00e521fdc04f5c0ad85
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Write-protect shadow mappings after a dirty-log batch

This patch adds a kvm_arch_finish_dirty_log() hook to write-protect PVM
identity, user, and kernel shadow mappings in one pass after clearing a
dirty-log batch, and updates kvm_pgtable_stage2_wrprotect() and
kvm_mmu_wp_memory_region() for PVM mode.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index d133b656c7691..c7a9cd5fc553f 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1394,6 +1394,50 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, p=
hys_addr_t addr, phys_addr_t e
>  	stage2_apply_range_resched(mmu, addr, end, KVM_PGT_FN(kvm_pgtable_stage=
2_wrprotect));
>  }
> =20
> +static void pvm_wp_all(struct kvm *kvm)
> +{
> +	struct kvm_arch *arch =3D &kvm->arch;
> +	size_t i;
> +
> +	lockdep_assert_held_write(&kvm->mmu_lock);
> +	arch->invalidating++;
> +	arch->invalidate_seq++;

[Severity: Low]
Can the plain increments of arch->invalidate_seq here (and at the end of
pvm_wp_all()) race with pvm_handle_guest_abort()?

pvm_handle_guest_abort() reads kvm->arch.invalidate_seq locklessly with
READ_ONCE() outside kvm->mmu_lock, so unmarked updates here are a data race
that KCSAN will flag when dirty logging is enabled on a running VM.  Using
WRITE_ONCE(arch->invalidate_seq, arch->invalidate_seq + 1) would pair with
the reader.

> +	for (i =3D 0; i < arch->suser_mmus_size; i++) {
> +		struct kvm_s2_mmu *mmu =3D &arch->suser_mmus[i]->mmu;
> +
> +		kvm_stage2_wp_range(mmu, 0, BIT_ULL(mmu->pgt->ia_bits));
> +	}
> +	for (i =3D 0; i < arch->skern_mmus_size; i++) {
> +		struct kvm_s2_mmu *mmu =3D &arch->skern_mmus[i]->mmu;
> +
> +		kvm_stage2_wp_range(mmu, PVM_SHADOW_S1_KERNEL_BASE,
> +				PVM_SHADOW_S1_KERNEL_BASE + BIT_ULL(PVM_GKERNEL_VA_BITS));
> +	}
> +	kvm_stage2_wp_range(&kvm->arch.mmu, 0,
> +			min_t(u64, kvm_phys_size(&kvm->arch.mmu), PVM_SHADOW_S1_KERNEL_BASE));

[Severity: High]
Can these loops turn a dirty-log ioctl into an unbounded, unkillable walk
over empty shadow roots?

Unlike kvm_pvm_unmap_all(), pvm_wp_all() does not skip unused roots
(!mmu->used && !mmu->active), walks the full 48-bit VA space for every
allocated suser_mmus entry, and walks the entire identity root instead of
limiting it to the target memslot.  Because stage2_apply_range() steps
outside kvm_pgtable_walk() in 1 GiB chunks on 4 KiB pages, each unused
user root runs 262,144 iterations.

With 8 user roots per vCPU (PVM_SUSER_MMUS_PER_VCPU), an unprivileged
/dev/kvm user on a 512-vCPU VM can trigger over a billion iterations per
memslot via KVM_SET_USER_MEMORY_REGION or KVM_GET_DIRTY_LOG.  Neither
pvm_wp_all() nor stage2_apply_range() checks for fatal signals, leaving
the thread unkillable for tens of seconds while holding kvm->slots_lock
and keeping arch->invalidating non-zero (stalling vCPU fault handling),
and severely inflating paused-VM snapshot downtime.

Skipping unused roots, restricting &kvm->arch.mmu to the memslot range,
and avoiding 1 GiB outer-loop re-entry over empty PGD entries would avoid
this.

> +	/*
> +	 * PVM's __kvm_tlb_flush_vmid() performs vmalle1is regardless of the
> +	 * MMU passed in, so this also invalidates the user and kernel shadow
> +	 * roots protected above.
> +	 */
> +	kvm_call_hyp(__kvm_tlb_flush_vmid, &kvm->arch.mmu);

[Severity: Low]
Is this TLB flush under kvm->mmu_lock redundant with the callers' flush?

Every caller of pvm_wp_all() (kvm_mmu_wp_memory_region(),
kvm_get_dirty_log_protect(), and kvm_clear_dirty_log_protect())
immediately calls kvm_flush_remote_tlbs_memslot() after releasing
kvm->mmu_lock, which in PVM mode already broadcasts pvm_tlb_flush_all().
Dropping this flush avoids extending the mmu_lock write hold time and
issuing a duplicate system-wide vmalle1is per memslot.

[ ... ]

> @@ -1420,8 +1464,12 @@ static void kvm_mmu_wp_memory_region(struct kvm *k=
vm, int slot)
>  	end =3D (memslot->base_gfn + memslot->npages) << PAGE_SHIFT;
> =20
>  	write_lock(&kvm->mmu_lock);
> -	kvm_stage2_wp_range(&kvm->arch.mmu, start, end);
> -	kvm_nested_s2_wp(kvm);
> +	if (is_pvm_mode())
> +		pvm_wp_all(kvm);
> +	else {
> +		kvm_stage2_wp_range(&kvm->arch.mmu, start, end);
> +		kvm_nested_s2_wp(kvm);
> +	}
>  	write_unlock(&kvm->mmu_lock);
>  	kvm_flush_remote_tlbs_memslot(kvm, memslot);
>  }

[Severity: Medium]
On FEAT_TLBIRANGE hosts in PVM mode, does kvm_flush_remote_tlbs_memslot()
broadcast a full vmalle1is once for every 8 GiB of the memslot?

pvm_vm_s2_ops routes vm_flush_remote_tlbs_range through
kvm_vm_flush_remote_tlbs_range() -> kvm_tlb_flush_vmid_range(), which
loops in MAX_TLBI_RANGE_PAGES (8 GiB at 4 KiB pages) chunks calling
__kvm_tlb_flush_vmid_range().  In PVM mode, __kvm_tlb_flush_vmid_range()
ignores the range arguments and calls pvm_tlb_flush_all() on every
iteration, so flushing a 64 GiB memslot broadcasts 8 system-wide
vmalle1is invalidations across all host CPUs.

Routing pvm_vm_s2_ops.vm_flush_remote_tlbs_range to a single full flush
(as pkvm_vm_s2_ops does) would avoid this amplification.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D55
