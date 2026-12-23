Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001070;
	b=GmUhpzwmkNf/yBUUA9E69Zr5Y8a4BQegrmoRhOGQqydvgqjAhgd1XZham8b8clnKMRjB
	 S4dVBsZMYauxjv69Yfx38DMMupu5bxarzmqBpBehqctotG4/U7gIStwVXc9RxmFHn5yAM
	 QN/edV7vjSzrZ8ynx2DUqtZ88/5lSwM7FCxwts3la++NzUkpDjMzK79mbpX7hBa9nSiVI
	 kMrZlI8+ruiJudMCH+r7jGskHT6sn8X1WxOfRIkgM+4cLOWPHR8BViAg7DOilmUsmpjBL
	 haB5Ik2pcqBruPrDvz8jogBExFLW1Q3k6SvgmjssZ0ETN56mYNzdeexxMNJHnVZwdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=crQbZsCmiY8D0DtdF76bjrEdGk99rcfbaq/IpDcXSLc=;
	b=QSBfN2pR5N3awmlp6R1k6yIzHjhUbP7vScOC515iq9F+VolsuAI+q6UyWI1njl8ryf1A
	 /APHVHDdsowWFmaTg3JiH/d8CizBEehhnt+PjVwAyT96PEbDbhVGki5YE258sLYEqOkNX
	 rT3m+xF6um/7wZHAZ1rK9pz7x2Nmi+PZ8H5IySvFCBaJscrgBKaWvvw8KxHffhHYLzogb
	 tfajNImmn39oh+6Wc38dcmdc8fA4KRzYUWWYiX2xY10PM7tSzjH4IR74VADpz/QnD088D
	 qqO3cOYlDZMbtCOVIltDh8zHO6k3y3M1S7KujppT+asIpeR1u8ZXvLD6Ig7LD3WeT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3EcD4Yk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A66606A31A;
	Wed, 23 Dec 2026 04:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3EcD4Yk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 498D21F000D9;
	Wed, 23 Dec 2026 04:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001069;
	bh=crQbZsCmiY8D0DtdF76bjrEdGk99rcfbaq/IpDcXSLc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n3EcD4YkVW4OB7BcvAiJouFKuD7I+JCxp31nZMxzoniOil7y4Nbg/9TnO7/8CrdAH
	 EdYZjZCyL3aScHSChX5uBLrtEHDEVcen+2ciUNe07V7pdhCB5nLB9BgarwOkKqxGRE
	 3VhJ1TiT1QuagLnIIuD0oTMGX0LyJktvTwaRBVkBWlhLkkeokCWEuHMOYRWnQ/VgwR
	 dH/qA3646VDBlT/j75KDwTI391miOQS9tR75GGVjQODUf3I3uo8QF7IWXHhfuXhWHj
	 tvmBUDyjfisfe+qXloiNDr8R2W0zoqbRY5SD5GXT61MGlGMGpsT01zsdE2RkvKjwNo
	 PxVCXJetioF8g==
Message-ID: <sashiko-outbox-285524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 65/86] KVM: arm64: pvm: Limit guest features to the
 EL1 execution model
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-66-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-66-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:44:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: pvm: cacheable VM_PFNMAP remains enabled without
  Stage-2 FWB
- [Low] KVM: arm64: pvm: set_core_reg() leaves SPSR_EL1 control/RES0
  bits unsanitized
--

commit 36cc71788f7a411ac792b1754acead208a78dad4
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Limit guest features to the EL1 execution model

This commit hides unsupported guest capabilities and vCPU features in
PVM mode, rejects MTE and guest debug configuration, and restricts
PSTATE restores to AArch64 EL0t and EL1h while clearing BTYPE.

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 89e6d0eed343d..e9e0cbc5c026a 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c

[ ... ]

> @@ -535,11 +535,11 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, l=
ong ext)
>  		r =3D get_kvm_ipa_limit();
>  		break;
>  	case KVM_CAP_ARM_SVE:
> -		r =3D system_supports_sve();
> +		r =3D system_supports_sve() && !is_pvm_mode();
>  		break;
>  	case KVM_CAP_ARM_PTRAUTH_ADDRESS:
>  	case KVM_CAP_ARM_PTRAUTH_GENERIC:
> -		r =3D kvm_has_full_ptr_auth();
> +		r =3D kvm_has_full_ptr_auth() && !is_pvm_mode();
>  		break;
>  	case KVM_CAP_ARM_EAGER_SPLIT_CHUNK_SIZE:
>  		if (kvm)

[Severity: Medium]
Should KVM_CAP_ARM_CACHEABLE_PFNMAP_SUPPORTED also be disabled in PVM
mode?

kvm_supports_cacheable_pfnmap() checks ARM64_HAS_STAGE2_FWB and
ARM64_HAS_CACHE_DIC, which remain true at EL1 on FWB+DIC CPUs.  PVM has
no hardware Stage-2 FWB, adjust_shadow_s1_prots() honors guest Device or
Normal-NC attributes, and pvm_clean_dcache() skips non-map-memory PFNs.

If userspace maps a cacheable VM_PFNMAP memslot in PVM mode, this can
leave mismatched cacheability attributes without dcache maintenance and
corrupt data.  Gating kvm_supports_cacheable_pfnmap() on !is_pvm_mode()
would cover both the capability check and enforcement in
kvm_arch_prepare_memory_region() and kvm_s2_fault_pin_pfn().

[ ... ]

> diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
> index 878ea4500c5c5..df3af91c492a1 100644
> --- a/arch/arm64/kvm/guest.c
> +++ b/arch/arm64/kvm/guest.c

[ ... ]

> @@ -273,6 +277,10 @@ static int set_core_reg(struct kvm_vcpu *vcpu, const=
 struct kvm_one_reg *reg)
>  		}
>  	}
> =20
> +	if (is_pvm_mode() && (off =3D=3D KVM_REG_ARM_CORE_REG(regs.pstate) ||
> +			      off =3D=3D KVM_REG_ARM_CORE_REG(spsr[KVM_SPSR_EL1])))
> +		*(u64 *)valp =3D pvm_sanitize_pstate(*(u64 *)valp);
> +
>  	memcpy(addr, valp, KVM_REG_SIZE(reg->id));
> =20
>  	if (*vcpu_cpsr(vcpu) & PSR_MODE32_BIT) {

[Severity: Low]
Does pvm_sanitize_pstate() need to clear additional SPSR_EL1 control and
RES0 bits before they reach physical SPSR_EL1?

This rests on an ARM64 architecture detail this review could not confirm:
on CPUs with FEAT_NMI, FEAT_EBEP/SEBEP, FEAT_GCS, FEAT_PAuth_LR, or
FEAT_UINJ, can SPSR_EL1 bits such as ALLINT, PM, EXLOCK, PACM, UINJ, or
RES0 bits take effect on ERET from host EL1 to physical EL0t?

pvm_sanitize_pstate() clears only PSR_BTYPE_MASK and pvm_to_phys_pstate()
masks only PVM_PSTATE_VIRT_MASK before writing physical SPSR_EL1.  By
contrast, valid_native_regs() in arch/arm64/kernel/ptrace.c strips
SPSR_EL1_AARCH64_RES0_BITS before returning to EL0.

If those bits take effect on ERET to EL0t, unprivileged /dev/kvm
userspace via KVM_SET_ONE_REG (or a guest writing SPSR_EL1) can set them
on guest entry instead of having them cleared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D65
