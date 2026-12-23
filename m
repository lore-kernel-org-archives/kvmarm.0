Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000678;
	b=5EzoPTrbxcR2DHZ64LJ/nadKQTkThVnUG+Gdfa8IGjolBXDN1ZAQfR3XZ+ZSYm4grxQB
	 6LXgr01DhISRuOmYNCbBi2ZNlHeSIRMNDfcyKawPPoTyZNHqMZmf5NukZbq6kIBH39PcZ
	 VxqQAS+cwLjVoH5+WrvHM+BpTtP1V8MrH27Htdr5iPhs/cQhjIuHRh1sqPJFHoAUMQ443
	 SO2Dys3od0IG+pEXEeEfRGRcMwLfZpqCCS38WSkVWXQXia3dxr1vP0Szw8lFejNHqHCB0
	 YphieThB782QOM7ytd7dh+wvOgomRKTePf55/kYpjVRsXv/PlZ9oEnLjGUf4A4BETYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cljPZIBRZv9tB4wTLLmltLXOecZOrLRiWDneUGWmKnY=;
	b=KUDVk8Wfht6oKaJ/k2NfPja2EnVHJnGzbpImdpLovjxxjPjnf4Ib7uNeEmFkFbGUy+G+
	 jWv6mB/R/CNFuRSj4lXEXZ7CJnm2OkBHy1Zm7Dj1MCXHnBNr2606RSaJRoVJ009M/x39M
	 cVGp29nA2cNqhNShB9m1PDcoKLiqH0KbufzlJuHL8LoGgm/I9Ro2SMX7FUzk5E7Bb5V2T
	 h21nxQ4Yw1FdFIni42rKW6aGtEw9FuOivM1zLtoCYuzfhJH2IOc61Rqo0hjjswwIa5Vyd
	 4T9h6SdchVqh4YEQNfQWq2pFJyzIO2eRMV/LTkun52I//rcEIAaPwM68qgue8FwJwUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oq8DxCXV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E394A606A31A;
	Wed, 23 Dec 2026 04:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oq8DxCXV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FF851F000D9;
	Wed, 23 Dec 2026 04:37:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000677;
	bh=cljPZIBRZv9tB4wTLLmltLXOecZOrLRiWDneUGWmKnY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oq8DxCXVqgFZVVK3Oyhy+/tBSibBQxVDM8fC6juVYTpjWJV1e5gIeDY8oSzoKaVpl
	 Qi6jauTqtZM2+I3f3nSEcZl6ShVbes8CJSMOLP9pqnqqnIwxfGp7pOlqo6joZ4YX+w
	 Fs2mj5Sp9vP5zGSX5CE377UHwONgYDxat7C1hClrOUXd09a2k6v16GjNkkYWsCKs4Q
	 kWUxW2occOnUllxA3PbGSEBav6/vAaoUqDjaTtJA5NY9G4cbz66Q/zZlxtBb/z+oJx
	 f1uI9+Jk38oKZEc6RL+RjfzCh9eOAIbmtShYaI1JXN1OG8er7KgJN1240dS+0Rj71V
	 Um3c1xWUvkDjg==
Message-ID: <sashiko-outbox-285509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 53/86] KVM: arm64: pvm: Switch shadow translation
 state at guest entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-54-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-54-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:37:57 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: arm64: pvm: pvm_check_tbi1() rejects TBI1=3D0 guests on
  MTE hosts
- [Medium] KVM: arm64: pvm: EL0 TTBR1 denial in
  kvm_pvm_s1_access_denied() is too late
- [Low] KVM: arm64: pvm: in-place TTBR1_EL1 switch without idmap BBM in
  switch.c
- [Low] KVM: arm64: pvm: __pvm_load_stage1() ignores guest FEAT_E0PD
  gating
--

commit 75f2937db221c1b533660be986528e745f496052
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Switch shadow translation state at guest entry

This patch switches TCR_EL1, TTBR0_EL1, and TTBR1_EL1 to the PVM shadow
translation roots on guest entry and restores the host state on normal and
panic exits. It also rejects guests that enable the MMU with TBI1 clear on
hosts with TBI1 set, and denies virtual EL0 access to the TTBR1 kernel
window in both hardware and the software fault path.

> diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/swi=
tch.c
> index ec8d08b35b142..b706d93c2c271 100644
> --- a/arch/arm64/kvm/hyp/vhe/switch.c
> +++ b/arch/arm64/kvm/hyp/vhe/switch.c

[ ... ]

> @@ -712,6 +743,47 @@ static bool fixup_guest_exit(struct kvm_vcpu *vcpu, =
u64 *exit_code)
>  	return __fixup_guest_exit(vcpu, exit_code, hyp_exit_handlers);
>  }
> =20
> +/* Keep both TCR switches within the caller's PAC frame. */
> +static __always_inline void __pvm_load_stage1(struct kvm_vcpu *vcpu,
> +					      struct kvm_cpu_context *host_ctxt)
> +{

[ ... ]

> +	if (!vcpu_mode_priv(vcpu)) {
> +		tcr |=3D guest_tcr & TCR_E0PD0;
> +		tcr |=3D TCR_E0PD1;
> +	}

[Severity: Low]
Should TCR_E0PD0 be gated on kvm_has_feat(vcpu->kvm, ID_AA64MMFR2_EL1, E0PD,
IMP)?

pvm_filter_id_reg() leaves ID_AA64MMFR2_EL1.E0PD writable, so userspace can
hide FEAT_E0PD from the VM via KVM_SET_ONE_REG.  If such a guest sets bit 55
in TCR_EL1, hardware (and pvm_s1_setup_walk()) still enforces E0PD0 and
faults virtual EL0 TTBR0 accesses instead of treating the bit as disabled,
unlike __pvm_load_sctlr() gating SCTLR_EL1_nAA on AT or __s1_translate()
gating TCR_E0PD0 on E0PD.

> +	/* Unsupported T0SZ must fault on access, not reuse MMU-off mappings. */
> +	if (mmu_enabled && !shadow)
> +		ttbr0 =3D empty_ttbr0;
> +
> +	/* Keep TTBR0 empty until the table layout is synchronized. */
> +	cpu_set_reserved_ttbr0();
> +	local_flush_tlb_all();
> +	write_sysreg_el2(ttbr1, SYS_TTBR1);
> +	isb();
> +	write_sysreg_el2(tcr, SYS_TCR);
> +	isb();
> +	/* Remove host global entries before the restricted root is used. */
> +	local_flush_tlb_all();
> +	write_sysreg_el2(ttbr0, SYS_TTBR0);
> +	isb();
> +}

[Severity: Low]
This question rests on an ARM architecture detail that this review could not
confirm: does the architecture require break-before-make through an idmap
and reserved_pg_dir (as done in __cpu_replace_ttbr1() and
cpu_enable_swapper_cnp()) when replacing live TTBR1_EL1 in place while
executing from global TTBR1_EL1 mappings, where the two PGDs differ in
PGD-level hierarchical permissions (APTable[0] and UXNTable added by
pvm_copy_host_pgd()) and in TTBR1_EL1.CnP (1 on CnP-capable hosts vs 0 on
kern_pgd_phys)?

If the architecture does require break-before-make for that transition,
both __pvm_load_stage1() and __pvm_restore_stage1() overwrite live TTBR1_EL1
directly from TTBR1_EL1 kernel text, which could allow conflicting TLB
entries or unpredictable CnP TLB behavior on PVM vCPU entry and exit.  A
later patch in this series, commit "KVM: arm64: pvm: Reduce full TLB flushes
around TTBR switches", reorders the TCR_EL1 and TTBR1_EL1 writes in
__pvm_restore_stage1() and removes the full TLB flushes, but keeps the
in-place TTBR1_EL1 switch.

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/mmu.c b/arch/arm64/kvm/pvm/mmu.c
> index 4ca296f384c20..5e749ee109744 100644
> --- a/arch/arm64/kvm/pvm/mmu.c
> +++ b/arch/arm64/kvm/pvm/mmu.c
> @@ -444,6 +444,24 @@ static struct kvm_pvm_mmu *pvm_get_mmu(struct kvm_vc=
pu *vcpu,
>  	return mmu;
>  }
> =20
> +/*
> + * The run TCR keeps the host's TBI1 because host code executes under it
> + * between the guest entry and exit boundaries.  Hardware would then also
> + * ignore the top byte of guest kernel addresses, so a non-canonical
> + * address could hit an existing shadow mapping instead of taking the
> + * address-size fault the guest expects.  Refuse a guest that requires
> + * TBI1=3D0 on such a host rather than translate it with different
> + * semantics.
> + */
> +static int pvm_check_tbi1(u64 guest_tcr)
> +{
> +	if ((guest_tcr & TCR_TBI1) ||
> +	    !(read_sysreg(tcr_el1) & TCR_TBI1))
> +		return 0;
> +
> +	return -EOPNOTSUPP;
> +}

[Severity: Medium]
Does checking raw TCR_EL1.TBI1 reject TBI1=3D0 guests unnecessarily on defa=
ult
CONFIG_ARM64_MTE=3Dy hosts?

CONFIG_ARM64_MTE defaults to y and TCR_MTE_FLAGS in arch/arm64/mm/proc.S
unconditionally sets TCR_EL1_TBI1 at boot for DC GZVA in
mte_zero_clear_page_tags(), even without MTE hardware or KASAN.  Ordinary
host kernel pointers only carry top-byte tags under CONFIG_KASAN_SW_TAGS or
CONFIG_KASAN_HW_TAGS, so this returns -EOPNOTSUPP on KVM_RUN for guests such
as UEFI/EDK2, non-MTE Linux, or KVM selftests on standard arm64 builds.

Gating host TCR_TBI1 retention in __pvm_load_stage1() and the rejection here
on IS_ENABLED(CONFIG_KASAN_SW_TAGS) || kasan_hw_tags_enabled() would avoid
rejecting TBI1=3D0 guests on hosts that do not tag kernel pointers.

[ ... ]

> diff --git a/arch/arm64/kvm/pvm/walk.c b/arch/arm64/kvm/pvm/walk.c
> index 2700cd8225d48..e4115dd9ecef0 100644
> --- a/arch/arm64/kvm/pvm/walk.c
> +++ b/arch/arm64/kvm/pvm/walk.c
> @@ -419,8 +419,20 @@ int kvm_pvm_walk_shadow_s1(struct kvm_vcpu *vcpu, u6=
4 va,
>  bool kvm_pvm_s1_access_denied(struct kvm_vcpu *vcpu,
>  			      struct kvm_s1_trans *result)
>  {
> +	bool privileged =3D vcpu_mode_priv(vcpu);
>  	bool denied;
> =20
> +	/*
> +	 * Virtual EL0 must never reach the reserved kernel window, even
> +	 * when the guest leaves E0PD1 clear. Report this PVM restriction
> +	 * as a level-0 translation fault.
> +	 */
> +	if (!privileged && (kvm_vcpu_get_hfar(vcpu) & BIT_ULL(55))) {
> +		result->esr =3D pvm_s1_fault_esr(vcpu,
> +					       pvm_s1_fsc(0, ESR_ELx_FSC_FAULT));
> +		return true;
> +	}
> +
>  	if (kvm_vcpu_trap_is_iabt(vcpu))
>  		denied =3D !(result->px || result->ux);
>  	else if (kvm_is_write_fault(vcpu))

[Severity: Medium]
Is this bit-55 check reached when a guest leaves TCR_EL1.E0PD1 clear and the
guest TTBR1 walk fails?

pvm_handle_guest_abort() calls kvm_pvm_walk_shadow_s1() first and only calls
kvm_pvm_s1_access_denied() when the walk returns 0:

arch/arm64/kvm/mmu.c:pvm_handle_guest_abort() {
    ...
		ret =3D kvm_pvm_walk_shadow_s1(vcpu, va, &trans);
    ...
		} else if (ret || kvm_pvm_s1_access_denied(vcpu, &trans)) {
			ret =3D kvm_pvm_inject_s1_fault(vcpu, trans.esr & ESR_ELx_FSC);
    ...
}

Because pvm_s1_setup_walk() only sets wi->walk_disabled when the guest sets
TCR_E0PD1, a virtual EL0 access to bit 55 still walks the guest's TTBR1
tables and injects the resulting level 1-3 translation or access-flag fault
instead of a level-0 translation fault, exposing guest kernel page-table
layout via ESR_EL1.FSC.  Setting wi->walk_disabled =3D true unconditionally
for !vcpu_mode_priv(vcpu) && wi->ttbr1 in pvm_s1_setup_walk() would enforce
the level-0 translation fault consistently without walking TTBR1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D53
