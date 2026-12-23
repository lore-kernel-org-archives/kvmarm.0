Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001043;
	b=WvUIbQDlvywM+aGGdwaGd4Yo7529akFZKSWt8j4DZUGyvIQgDfBXIHvPrMdtTOzdQFPn
	 1LMqQc/NHK7f0sU4r+tNxopiVEhrdyrpfJypstnJFs2ryL4Fg8P5YsUxiCzcybK6CHXUY
	 hI5JFYarsABZ5wxnresF+1v/nniPE+kAp7ioXFs777/44WYxyTHCzHz64eVFq85YTniFv
	 VDEEFf9sgM/ZHndvXZ7z8ZNwH2FZ4APwTlPhEF60QGflM+LrPll90quq4+Q5EGWlH+ZF2
	 h+ji1J7f4PRzlobyS8/ORobnQNQ/fTipyrvhSmpPqC47BCaBeEC8CkGF8iqcTEGYprg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4SP4w0E7l5l2/ewSHREdxAGuNfdeqNnfKLc/yzEOBmQ=;
	b=K2qsbCAM7kvEDF+ySY0AQh3IjKX6/Y/nNoPZ/dLobnudIi2q6obTNLd2G3MRD0q7vVGm
	 9n1LlLCsVGMVvpxWJtxXR3nTCvGePUidb4wI1VVgguLLEgYzBlBdWfCU2VJyvaZzpGmfI
	 QzEucsQIN2WhdY4gFKTPHTn7AInXZGcGaNFxeG3edomV8kSHLTbp1S3kkdx8lmKDWfgWb
	 TMqAqL8LVyXANyMM7lxBwNa7nhlDoNKOGv6D2Dxiedikba6N/lvgZNRrExmr/0Tn3NdvB
	 RK6IizrQW2JM/aU0NU1Im0TjirHwJbL6tKXYjxjqeCZNto/T+N2vO03FmhtzdbDUvDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nf3p0OEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDE5606A31A;
	Wed, 23 Dec 2026 04:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nf3p0OEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88D751F000D9;
	Wed, 23 Dec 2026 04:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001043;
	bh=4SP4w0E7l5l2/ewSHREdxAGuNfdeqNnfKLc/yzEOBmQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nf3p0OEYg/9X0MH3Yl5z12K4+EXKry9EQpC+UsnLYtPfaaYgWHSDMqkw4C/92HcB5
	 OA2g0nIgWveJa2ZaG5EJXRMxtXnhs0uJCGn5x8o3x+YPH2LoDMSJ412Wk9TV0c5fFt
	 fcCoIg4DRvcg2gHZST+JSqhdhEsGSb378yODX18rks9RuNxTlbOxcvzBBMY7Bwmo5g
	 Nx2/AcGPSklT6QXX1u8vEvw1ZieIFmFPHyT4AtSn/0JcdHeicCoXAk0RAIKrkgmD93
	 AnEl8B/Og/1badIkEY3zaPRuxtJ3xhoEGdzo8ueddLjYQagKjdCDUI+QvOzk3zdlC8
	 B/kV+O8nc3vWA==
Message-ID: <sashiko-outbox-285523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 61/86] KVM: arm64: pvm: Emulate DC IVAC and reflect
 EL0 cache traps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-62-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-62-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:44:03 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] KVM: arm64: pvm: wrong fault FSC in
  kvm_pvm_emulate_dc_by_va() with MMU off
- [Medium] KVM: arm64: pvm: kvm_pvm_emulate_dc_by_va() fails on
  VM_IO/VM_PFNMAP slots
- [Medium] KVM: arm64: pvm: DC IVAC turns hwpoison and signal errors
  into -EFAULT
- [Medium] KVM: arm64: pvm: DC IVAC takes slow-GUP mmap_lock on every
  cache line
- [Medium] KVM: arm64: pvm: missing FEAT_DPB/DPB2 checks in EL0 UCI trap
  reflection
- [Low] KVM: arm64: pvm: DC IVAC does wasted memremap/vunmap on non-RAM
  PFNs
--

commit bdf5eaed4728326b602dfeb584a42dc9bbbc317b
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Emulate DC IVAC and reflect EL0 cache traps

This commit adds guest EL1 DC IVAC emulation for PVM by walking the
guest stage-1 tables, pinning the backing host page read-only, and
cleaning and invalidating the cache line. It also reflects guest EL0
cache maintenance traps caused by SCTLR_EL1.UCI or DZE before the
system instruction lookup.

> diff --git a/arch/arm64/kvm/pvm/cache.c b/arch/arm64/kvm/pvm/cache.c
> new file mode 100644
> index 0000000000000..929ef9f89be9f
> --- /dev/null
> +++ b/arch/arm64/kvm/pvm/cache.c
> @@ -0,0 +1,109 @@
[ ... ]
> +	} else {
> +		trans.output =3D va;
> +	}
> +
> +	if (trans.output >=3D min_t(u64, kvm_phys_size(&vcpu->kvm->arch.mmu),
> +				  PVM_SHADOW_S1_KERNEL_BASE)) {
> +		fsc =3D ESR_ELx_FSC_EXTABT;
> +		goto out_fault;
> +	}

[Severity: Medium]
Should the MMU-off branch check for an address-size fault before falling
through to ESR_ELx_FSC_EXTABT?

When guest EL1 runs DC IVAC with SCTLR_EL1.M clear on a VA beyond the
PARange / PVM IPA limit, this injects a synchronous external abort
(ESR_ELx_FSC_EXTABT) instead of a level-0 address-size fault (DFSC 0).
Both pvm_handle_guest_abort() and kvm_pvm_emulate_at() check the IPA
limit first and report a level-0 address-size fault.

[ ... ]

> +	/* Direct CMOs need a stable read pin, rather than a shadow-mapping PFN=
. */
> +	ret =3D kvm_vcpu_map_readonly(vcpu, gfn, &map);

[Severity: Medium]
Does calling kvm_vcpu_map_readonly() on every trapped DC IVAC force slow
GUP and mmap_lock contention on every cache line?

Because kvm_vcpu_map_readonly() passes kfp.flags =3D 0 and
kfp.map_writable =3D NULL to __kvm_vcpu_map(), hva_to_pfn_fast() always
returns false and falls through to hva_to_pfn_slow() ->
pin_user_pages_unlocked(). Every 64-byte cache line in a guest DMA
invalidation loop will therefore acquire and release
current->mm->mmap_lock, contending across vCPUs and VMM memory
operations.

> +	if (ret) {
> +		/* The pin does its own lookup and may see a new memslot. */
> +		ret =3D kvm_vcpu_gfn_to_memslot(vcpu, gfn) !=3D slot ? 1 : -EFAULT;
> +		goto out_error;
> +	}

[Severity: Medium]
Can kvm_vcpu_map_readonly() abort KVM_RUN with -EFAULT when DC IVAC
targets a VM_IO or VM_PFNMAP memslot such as a VFIO PCI BAR?

__kvm_vcpu_map() sets kfp.pin =3D true, so hva_to_pfn_remapped() rejects
VM_IO and VM_PFNMAP VMAs with -EINVAL under the default
allow_unsafe_mappings =3D=3D false. Since the memslot is unchanged, this
returns -EFAULT out of KVM_RUN instead of skipping cache maintenance and
retiring the instruction. With allow_unsafe_mappings=3D1, non-struct-page
PFNs are instead transiently mapped with memremap(..., MEMREMAP_WB)
before pfn_is_map_memory() skips the CMO.

[Severity: Medium]
Does collapsing all unchanged-slot map failures into -EFAULT mishandle
hwpoisoned pages and pending signals?

__kvm_vcpu_map() turns both KVM_PFN_ERR_HWPOISON and
KVM_PFN_ERR_SIGPENDING from hva_to_pfn() into -EINVAL. Returning -EFAULT
here prevents KVM from delivering SIGBUS via kvm_send_hwpoison_signal()
on a poisoned page, or returning 1 so the vCPU run loop can handle a
pending fatal signal that interrupted slow GUP.

> +	if (pfn_is_map_memory(map.pfn)) {
> +		kaddr =3D (unsigned long)map.hva;
> +		line =3D 4UL << FIELD_GET(CTR_EL0_DminLine_MASK,
> +				       read_sysreg(ctr_el0));
> +		kaddr +=3D offset_in_page(trans.output);
> +		kaddr =3D ALIGN_DOWN(kaddr, line);
> +		/* IVAC must not discard dirty cache lines belonging to the host. */
> +		dcache_clean_inval_poc(kaddr, kaddr + line);
> +	}
> +	kvm_vcpu_unmap(vcpu, &map);

[Severity: Low]
When allow_unsafe_mappings=3D1 is set and DC IVAC hits a non-struct-page
VM_IO or VM_PFNMAP memslot, checking pfn_is_map_memory() only after
kvm_vcpu_map_readonly() performs a wasted memremap() and vunmap() per
cache line.

__kvm_vcpu_map() allocates a vmalloc MEMREMAP_WB mapping via
ioremap_cache(), pfn_is_map_memory() skips the CMO leaving map.hva
unused, and kvm_vcpu_unmap() immediately tears it down through
memunmap() -> generic_iounmap() -> vunmap() with a global kernel TLB
flush on every line.

[ ... ]

> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index ceb10618567c0..9fc2894dc40dd 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c
> @@ -6043,10 +6043,39 @@ int kvm_handle_sys_reg(struct kvm_vcpu *vcpu)
[ ... ]
> +	if (pvm_vcpu_in_user_ctxt(vcpu) && params.is_write) {
> +		u64 sctlr =3D vcpu_read_sys_reg(vcpu, SCTLR_EL1);
> +
> +		switch (sys_reg(params.Op0, params.Op1, params.CRn,
> +				params.CRm, params.Op2)) {
> +		case SYS_DC_CVAC:
> +		case SYS_DC_CVAU:
> +		case SYS_DC_CIVAC:
> +		case SYS_DC_CVAP:
> +		case SYS_DC_CVADP:
> +		case SYS_IC_IVAU:
> +			if (!(sctlr & SCTLR_EL1_UCI)) {
> +				kvm_inject_sync(vcpu, esr);
> +				return 1;
> +			}
> +			break;

[Severity: Medium]
Should SYS_DC_CVAP and SYS_DC_CVADP be gated on FEAT_DPB and FEAT_DPB2
before reflecting the trap as EC_SYS64?

ID_AA64ISAR1_EL1.DPB is writable by userspace, so a VM on a capable host
can hide FEAT_DPB or FEAT_DPB2 from the guest. Reflecting these
instructions before triage_sysreg_trap() bypasses KVM's
HFGITR_EL2_DCCVADP FGU gate and delivers an EC_SYS64 trap to guest EL1
instead of an undefined-instruction exception when SCTLR_EL1.UCI is
clear. Checking kvm_has_feat() for ID_AA64ISAR1_EL1.DPB (IMP for
DC CVAP, DPB2 for DC CVADP) before reflecting would match the guest's
advertised features.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D61
