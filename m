Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000661;
	b=xLF9q2en3ZPCuzfkqYi8nRP1vyE03h1s3ZqEkMWoW6tWp2a25qu/lwJkfkd3EOz3cPEQ
	 tY6n0l3GYTcyv9uvhtsjzk9ppRE1Kw8/0tLbgctQ4//bepFWwzgijAq75gUTavrCOKVzq
	 Dzb4vuvj17YBl4j4vfKrI1IK9snc/AjXr7NOK5YNxbNcAkflMR1eG/ksMp4WO5fYYuwxZ
	 61fxfc0FflooOMPlZLxX+1oErcWWmU76bSCgfSW3NrXXiNmHptNmC65/nmBzBeFSKTKJz
	 LThQa5ZJTyo9wvs1mdSgHwywGExLvr/dZNqETgtkcO3dsENIJmIbXbckg5lytEuGu7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5P2GosCBeF+LG0bOQ9VcRk+LUDRAYSPfzL846PF5/x4=;
	b=K+wCcoA91O08Cd7j6gC/6j5ZX+EDSCdzlADyAHdWs/Ry6to0wh36VuP7viy4gt63mwKd
	 vLc3sqo2MVUZOvUaowoTs6bdqKJ2exrFryDIQjoRD+AtCdp+aVBGRgjZddBHydY0y4Jcb
	 uTVw4Cp8nJYDXaWGzXeE0xLLDck1FZDSEoB5xJynmTuftY8KHw74wMXZNQakttJCsCc3K
	 DqALf07z/YSpv4eOxv6CkpfuqawZir9qZwQ2fvrHcaFpX0//S7Cs0TcVZZUmilZaZx4e4
	 XYd2JjJXVq7Sjtvz0bQb1BjZ9lD78eM6r7dzHstwLX0+N0pUs+YMAiClJFOYc5qSGDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e39gtrfm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5244E606A33B;
	Wed, 23 Dec 2026 04:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e39gtrfm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4C321F000D9;
	Wed, 23 Dec 2026 04:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000660;
	bh=5P2GosCBeF+LG0bOQ9VcRk+LUDRAYSPfzL846PF5/x4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e39gtrfmF6vnnlojiyfzl0mBQwzqlPwESqhNy6K6sVLGXPmHxpfYviSHpV5QVVMl4
	 kJs/d/sEcB355DXtu5s+Zbm7mQT1p4KBDiBBsfbsnEnB7q7FMB9g2x1hRRCSTE0tP7
	 uAXzTVXgqUW/Abt3LoQCX/W+9HaYvj5zwB7D11ANqBj9MIY/tfFdUNYONG7IScAzEX
	 3aOxDXI6YOtuY6VkKcVPCOsVZI4aJlZ5ZYH4hYlDuuaX/u4lC3plU07ElzjhN8Xa2j
	 JHt+m+kvx/TdlA/Kg2yUNPzKKDtR/Fa2PC9uqiKgNKCieVKv0U0qRmNLGVWNLotYZt
	 gO5EJShjF9O8A==
Message-ID: <sashiko-outbox-285508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 52/86] KVM: arm64: pvm: Install shadow mappings on
 guest faults
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-53-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-53-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:37:40 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Critical] KVM: arm64: pvm: pvm_vm_mem_abort() relaxes stale shadow
  PTEs in-place
- [High] KVM: arm64: pvm_vm_mem_abort() skips invalidating check with
  MMU off
- [High] KVM: arm64: pvm: pvm_vm_s2_ops causes O(N) broadcast TLBI
  storms on unmap and range flush
- [Medium] KVM: arm64: pvm_vm_mem_abort() omits AF bit when guest MMU is
  disabled
- [Medium] KVM: arm64: pvm_handle_guest_abort() leaks -ENOEXEC to
  userspace
- [Medium] KVM: arm64: pvm_handle_guest_abort() bypasses
  kvm_handle_guest_sea()
- [Medium] KVM: arm64: pvm: pvm_vm_mem_abort() dirties kern_pgd and
  over-flushes TLB on faults
- [Medium] KVM: arm64: pvm: redundant read_lock(&kvm->mmu_lock) on every
  4 KiB RAM fault
- [Medium] KVM: arm64: pvm: kvm_pvm_s1_access_denied() ignores faulting
  privilege level
- [Low] KVM: arm64: pvm_handle_guest_abort() rejects valid high MMIO
  IPAs with SEA
- [Low] KVM: arm64: pvm: data race on kvm->arch.invalidate_seq in
  pvm_handle_guest_abort()
--

commit a1b6d464f86466fbad1b162089373ab601340317
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Install shadow mappings on guest faults

This patch adds guest abort handling and shadow stage-1 leaf installation
for PVM mode, walking guest stage-1 tables when the guest MMU is enabled
and resolving guest RAM through KVM's PFN fault path.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 3048b2d0516e1..ba20fc9754658 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c

[ ... ]

> @@ -2283,6 +2304,130 @@ static int kvm_s2_fault_map(const struct kvm_s2_f=
ault_desc *s2fd,

[ ... ]

> +	read_lock(&kvm->mmu_lock);
> +	ret =3D -EAGAIN;
> +	if (mmu_invalidate_retry(kvm, s2vi.mmu_seq))
> +		goto out_unlock;
> +	if (s2fd->s1 && (mmu_invalidate_retry(kvm, s2fd->walk_seq) ||
> +			kvm->arch.invalidating ||
> +			kvm->arch.invalidate_seq !=3D s2fd->shadow_seq))
> +		goto out_unlock;

[Severity: High]
Can an MMU-off fault install a leaf into kvm->arch.mmu while
kvm_pvm_unmap_all() is in progress?

When kvm_pvm_unmap_all(kvm, true) sweeps kvm->arch.mmu outside a host MMU
notifier (for example from stage2_flush_vm() or stage2_unmap_vm()),
stage2_apply_range() can drop kvm->mmu_lock between 1 GiB chunks via
cond_resched_rwlock_write() while kvm->arch.invalidating remains non-zero:

CPU0                              CPU1 (guest MMU off, s2fd->s1 =3D=3D NULL)
kvm_pvm_unmap_all(kvm, true)
  write_lock(&kvm->mmu_lock)
  arch->invalidating++
  kvm_stage2_unmap_range(...)
    ...
    cond_resched_rwlock_write()
                                  pvm_vm_mem_abort()
                                    read_lock(&kvm->mmu_lock)
                                    /* s2fd->s1 is NULL, skips check */
                                    kvm_pgtable_stage2_map(...) <-- stale P=
TE
                                    read_unlock(&kvm->mmu_lock)
  arch->invalidating--
  write_unlock(&kvm->mmu_lock)

Because the kvm->arch.invalidating check is gated on s2fd->s1, CPU1 can
populate an already-swept chunk of kvm->arch.mmu, leaving stale mappings
behind.  The ESR_ELx_FSC_ACCESS branch in pvm_handle_guest_abort() has the
same issue when !enabled short-circuits both kvm->arch.invalidating and
mmu_invalidate_retry() before calling kvm_pgtable_stage2_mkyoung().

> +
> +	if (s2fd->s1) {
> +		ret =3D adjust_shadow_s1_prots(vcpu, s2fd->s1, &prot);
> +		if (ret)
> +			goto out_unlock;
> +	}

[Severity: Medium]
Does skipping adjust_shadow_s1_prots() when s2fd->s1 is NULL leave
KVM_PGTABLE_PROT_AF unset on MMU-off shadow leaves?

kvm_s2_fault_compute_prot() never sets KVM_PGTABLE_PROT_AF, and
pvm_s1_set_prot_attr() only sets the hardware Access Flag bit when that
flag is present.  Every page mapped while the guest MMU is disabled will
therefore be installed with AF=3D0 and immediately take a follow-up Access
Flag fault on re-entry on hosts without hardware AF management.

> +
> +	if (perm_fault) {
> +		ret =3D kvm_pgtable_stage2_relax_perms(pgt, addr, prot,
> +						   KVM_PGTABLE_WALK_SHARED);
> +		tlb_flushed =3D !ret;
> +	} else {
> +		ret =3D kvm_pgtable_stage2_map(pgt, addr, PAGE_SIZE,
> +					   __pfn_to_phys(s2vi.pfn), prot,
> +					   memcache, KVM_PGTABLE_WALK_SHARED);
> +	}

[Severity: Critical]
Can a guest gain write access to a read-only host page by rewriting its
stage-1 PTE without a TLBI before taking a permission fault?

Guest stage-1 tables live in writable guest RAM and are not
write-protected, so a guest can map VA to a read-only host page (such as
empty_zero_page, a COW page, or a KVM_MEM_READONLY slot), read it to
install an EL0_RO shadow leaf, then rewrite its stage-1 PTE to point VA at
a writable RAM page without issuing a TLBI and write to VA.  On the
resulting ESR_ELx_FSC_PERM fault, pvm_vm_mem_abort() pins the new writable
page into s2vi.pfn and calls kvm_pgtable_stage2_relax_perms(), which clears
AP2 in-place on the existing shadow leaf without checking that the leaf's
PA or memory attributes still match.  The guest then gets hardware write
access to the old read-only host page while kvm_release_faultin_page() and
mark_page_dirty_in_slot() mark the new page dirty instead.

Two other variants follow the same path: if the stale leaf maps a non-RAM
VM_PFNMAP page and the guest remaps VA to executable RAM without a TLBI,
stage2_attr_walker() invokes icache_inval_pou() on the stale non-RAM
address; and if the guest changes a Device leaf to Normal WB executable for
the same GPA without a TLBI, clearing UXN/PXN leaves an executable Device
mapping.

> +
> +	if (s2fd->s1 && kvm_pvm_is_kernel_va(addr) && !ret)
> +		kvm_pvm_set_kern_pgd(vcpu->arch.skern_mmu,
> +				     READ_ONCE(pgt->pgd[PTRS_PER_PGD - 1]));
> +	if ((!ret || ret =3D=3D -EAGAIN) &&
> +	    (!tlb_flushed || (s2fd->s1 && kvm_pvm_is_kernel_va(addr))))
> +		kvm_call_hyp(__kvm_tlb_flush_vmid, s2fd->mmu);

[Severity: Medium]
Does calling kvm_pvm_set_kern_pgd() unconditionally here dirty the shared
skern_mmu->kern_pgd cacheline and emit dsb(ishst)/isb() barriers on every
4 KiB guest kernel fault even when the PGD entry has not changed?

Also, issuing __kvm_tlb_flush_vmid() on every invalid-to-valid translation
fault is unnecessary when kvm_pgtable_stage2_map() already emits dsb(ishst)
and stage2_try_break_pte() handles break-before-make on replacements.

[ ... ]

> @@ -2445,6 +2590,131 @@ int kvm_handle_guest_sea(struct kvm_vcpu *vcpu)

[ ... ]

> +	idx =3D srcu_read_lock(&kvm->srcu);
> +	if (enabled) {
> +		s2fd.shadow_seq =3D READ_ONCE(kvm->arch.invalidate_seq);
> +		ret =3D kvm_pvm_vcpu_select_mmu(vcpu, true);

[Severity: Low]
Is this an unmarked data race with kvm_pvm_unmap_all()?

pvm_handle_guest_abort() reads kvm->arch.invalidate_seq with READ_ONCE()
outside kvm->mmu_lock, while kvm_pvm_unmap_all() updates it with plain
arch->invalidate_seq++.  Updating the writers to use WRITE_ONCE() (or
sampling shadow_seq under kvm->mmu_lock) would avoid a KCSAN splat.

> +		if (ret) {
> +			if (ret =3D=3D -EAGAIN)
> +				ret =3D 1;
> +			goto out;
> +		}
> +		s2fd.walk_seq =3D READ_ONCE(kvm->mmu_invalidate_seq);
> +		/* Sample the sequence before reading any guest table entries. */
> +		smp_rmb();
> +		ret =3D kvm_pvm_walk_shadow_s1(vcpu, va, &trans);
> +		read_lock(&kvm->mmu_lock);
> +		if (ret =3D=3D -EAGAIN || mmu_invalidate_retry(kvm, s2fd.walk_seq) ||
> +		    kvm->arch.invalidating ||
> +		    kvm->arch.invalidate_seq !=3D s2fd.shadow_seq) {
> +			ret =3D 1;
> +		} else if (ret || kvm_pvm_s1_access_denied(vcpu, &trans)) {
> +			ret =3D kvm_pvm_inject_s1_fault(vcpu, trans.esr & ESR_ELx_FSC);
> +		} else if (!kvm_pvm_shadow_s1_supported(va)) {
> +			/* A legal guest translation outside the supported shadow VA. */
> +			ret =3D -EOPNOTSUPP;
> +		}
> +		read_unlock(&kvm->mmu_lock);

[Severity: Medium]
Does every valid 4 KiB RAM fault need to take read_lock(&kvm->mmu_lock)
here?

On the common RAM fault path, nothing in kvm_pvm_s1_access_denied() or
kvm_pvm_shadow_s1_supported() depends on kvm->mmu_lock, and
pvm_vm_mem_abort() immediately re-acquires read_lock(&kvm->mmu_lock) and
re-checks the same walk_seq, invalidating, and shadow_seq values.  Only the
slow paths that inject a fault, return -EOPNOTSUPP, or handle MMIO/SEA need
to validate the sequences under the lock before leaving this function.

[ ... ]

> +	if (ipa >=3D min_t(u64, kvm_phys_size(&kvm->arch.mmu), PVM_SHADOW_S1_KE=
RNEL_BASE)) {
> +		ret =3D kvm_inject_sea(vcpu, esr_trap_is_iabt(s2fd.esr), va);
> +		goto out;
> +	}

[Severity: Low]
Should MMIO and VGIC accesses above PVM_SHADOW_S1_KERNEL_BASE be rejected
with SEA when the guest MMU is enabled?

On a 48-bit IPA VM, vgic_check_iorange() still accepts GIC regions up to
kvm_phys_size(&kvm->arch.mmu), and MMIO accesses with the guest MMU enabled
do not install an identity shadow mapping at ipa.  Either
vgic_check_iorange() should enforce the same PVM_SHADOW_S1_KERNEL_BASE
limit, or MMIO accesses with the guest MMU enabled should not be capped
here.

[ ... ]

> +	ret =3D kvm->arch.vm_s2_ops->vm_mem_abort(&s2fd);
> +	if (!ret)
> +		ret =3D 1;
> +out:
> +	srcu_read_unlock(&kvm->srcu, idx);
> +	return ret;
> +}

[Severity: Medium]
Does pvm_handle_guest_abort() leak -ENOEXEC to userspace when a guest
fetches instructions from a non-cacheable VM_PFNMAP or VM_MIXEDMAP memslot?

kvm_s2_fault_compute_prot() returns -ENOEXEC in that case.  Unlike
kvm_handle_guest_abort(), which converts -ENOEXEC into
kvm_inject_sea_iabt(), pvm_handle_guest_abort() returns -ENOEXEC straight
out of KVM_RUN.

> @@ -2459,6 +2729,9 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>  	gfn_t gfn;
>  	int ret, idx;
> =20
> +	if (is_pvm_mode())
> +		return pvm_handle_guest_abort(vcpu);
> +
>  	if (esr_abt_is_sea(esr))
>  		return kvm_handle_guest_sea(vcpu);

[Severity: Medium]
Should the esr_abt_is_sea(esr) check run before dispatching to
pvm_handle_guest_abort()?

As written, a hardware Synchronous External Abort during PVM guest
execution hits the fsc_type check in pvm_handle_guest_abort() and returns
-EFAULT, bypassing apei_claim_sea() host RAS recovery and
KVM_CAP_ARM_SEA_TO_USER handling in kvm_handle_guest_sea().

> @@ -3190,11 +3463,21 @@ static const struct kvm_vm_s2_ops kvm_default_vm_=
s2_ops =3D {
>  	.vm_mem_abort			=3D kvm_vm_mem_abort,
>  };
> =20
> +static const struct kvm_vm_s2_ops pvm_vm_s2_ops =3D {
> +	.vm_flush_remote_tlbs		=3D kvm_vm_flush_remote_tlbs,
> +	.vm_flush_remote_tlbs_range	=3D kvm_vm_flush_remote_tlbs_range,
> +	.vm_age_gfn			=3D kvm_vm_age_gfn,
> +	.vm_test_age_gfn		=3D kvm_vm_test_age_gfn,
> +	.vm_stage2_unmap_range		=3D kvm_vm_stage2_unmap_range,
> +	.vm_mem_abort			=3D pvm_vm_mem_abort,
> +};

[Severity: High]
Does wiring VM_PVM to kvm_vm_flush_remote_tlbs_range and
kvm_vm_stage2_unmap_range cause O(N) broadcast TLBI storms on range flushes
and shadow context unmaps?

On FEAT_TLBIRANGE CPUs, kvm_tlb_flush_vmid_range() loops in 8 GiB chunks
calling __kvm_tlb_flush_vmid_range(&kvm->arch.mmu, ...), which ignores the
range and repeats a full TLBI VMALLE1IS on every iteration instead of once.
On shadow teardown, pvm_unmap_mmu() passes up to 128 TiB user ranges and
512 GiB kernel ranges through kvm_stage2_unmap_range(), slicing them into
1 GiB chunks and issuing per-chunk or per-4 KiB broadcast TLBIs even after
kern_pgd has already been unlinked and flushed.

> diff --git a/arch/arm64/kvm/pvm/walk.c b/arch/arm64/kvm/pvm/walk.c
> index c9779394b3ebb..2700cd8225d48 100644
> --- a/arch/arm64/kvm/pvm/walk.c
> +++ b/arch/arm64/kvm/pvm/walk.c
> @@ -415,3 +415,31 @@ int kvm_pvm_walk_shadow_s1(struct kvm_vcpu *vcpu, u6=
4 va,
> =20
>  	return ret;
>  }
> +
> +bool kvm_pvm_s1_access_denied(struct kvm_vcpu *vcpu,
> +			      struct kvm_s1_trans *result)
> +{
> +	bool denied;
> +
> +	if (kvm_vcpu_trap_is_iabt(vcpu))
> +		denied =3D !(result->px || result->ux);
> +	else if (kvm_is_write_fault(vcpu))
> +		denied =3D !(result->pw || result->uw);
> +	else
> +		denied =3D !(result->pr || result->ur);

[Severity: Medium]
Should kvm_pvm_s1_access_denied() check vcpu_mode_priv(vcpu) instead of
ORing EL1 and EL0 permissions?

Because pvm_s1_compute_permissions() sets pr on every valid leaf and sets
pw whenever uw is set, ORing both privilege levels means trapping virtual
EL0 accesses to EL1-only TTBR0 pages (or UXN=3D1/PXN=3D0 pages) and trapping
virtual EL1 fetches from PXN=3D1/UXN=3D0 user pages are allowed and install=
ed
into the shadow tables instead of injecting a stage-1 permission fault.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D52
