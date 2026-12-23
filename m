Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000638;
	b=d72N11LCWMqgXF47cN+u4e67PawSPFcTs04Vm5YzxMbShHCg5gKBgmSiH70C4+75CT1c
	 X5GiSD3whVstdemgVby0aOwnsCH8uAHXd4hKO53i8cotx0yy200vwZj7wNC/v06lMMrGt
	 k+8UwfTA3dtExySt+bB8hz3wwBcSj6f2mj/dKkYRhD7RMn3CAj1W6aHXK65LQrgrcOUuZ
	 qUdBxUFT5eTWBZwVRQfIStwI+/w1tXnoJmFTTBZpzbxjfDq4iZQukY8bjTmXf8xyTaNLL
	 hr9bfLJ/AUVnxrtab6t13tOmtMDF3m3noMs+tIQLW3+Kn7zbtTr+NJ+4wzNYQnqp0Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000638;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ps0IzOeH5rnIbWqTX+ybyfN6kT4R4ftvFshVLRu8h6A=;
	b=zSc0nRIHMc9EDSG3OOc9viDtbKFH7Q+9VNQOGJR7AjBPupnBOwyNdbOhimFoneJn/5PI
	 rip3LOwgxmPsbCknWMrJzmlyhPXt3GDFISbu3sEip7PFsJhbuH8Q6fpHvGjkJV4mPnvJp
	 SDuR7cYMkmMOHki3UZQRyYrYB1xEVMZNH4Xsq+3oeWSY0esbjx3kbbt+06k7cSjaqYiDI
	 4TGBso6DWMKPCYoNOpFMy2ncnhPvCvQ/H7M1rf9UOfVMLgZ3Sx86n628UjMeUSKjll9Du
	 6XZvizBgidJDhwKJdBFV+oFzd+NOhBWaeSBRcDxkjU+fv/NJ6fFqP/Ymm84YqD/9KmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxdyTL6R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66831606A31A;
	Wed, 23 Dec 2026 04:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxdyTL6R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 124691F000D9;
	Wed, 23 Dec 2026 04:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000638;
	bh=ps0IzOeH5rnIbWqTX+ybyfN6kT4R4ftvFshVLRu8h6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PxdyTL6RWvOYuWPESlbpxDCt40+UcEcr5rRWH5c5AjOwSebgtq4cWssVdN0sTw/Go
	 eVlllIbNs89+0IojfI0PqjqwUOsSVpF6K6EUEGAkKNqCITVB+PifIQmdegVCb4FI1n
	 psqiFdTOXDGcppf+8cRZMsF81FpdJetLFXd/A2fU2LB6veOSH8QWHLVzhplSsTs7MQ
	 W9cC7JszKRx5DaohK4pLQXL7sj87n2btUPyyFaeGoS+Ne8+5xoM0NXvb61TC/2vIVb
	 sJMQ7EeRO4VGC7aYOI6gbxhlO3egHqmxpOLUyf5tD977X5pioXB/uqXTF9bD5EF+be
	 lhVx7KXMFLD8A==
Message-ID: <sashiko-outbox-285506@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 60/86] KVM: arm64: pvm: Emulate AT S1E1R with the
 guest walker
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-61-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-61-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:37:17 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] KVM: arm64: pvm: kvm_pvm_emulate_at() falsely faults on
  shadow MAIR filter
- [Medium] KVM: arm64: pvm: MMU-off kvm_pvm_emulate_at() uses wrong PA
  size limit
- [Low] KVM: arm64: pvm: AT S1E1R bypasses sys_insn_descs PVM dispatch
  table
- [Low] KVM: arm64: pvm: MMU-off kvm_pvm_emulate_at() skips TCR_EL1 TBI
  checks?
- [Low] KVM: arm64: pvm: PAR_EL1[11] set via SYS_PAR_EL1_RES1 on F=3D0 AT
  paths
--

commit 0e7330991168f7c36f5f79989192e6eb7827f16c
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Emulate AT S1E1R with the guest walker

This commit adds PVM emulation for the AT S1E1R instruction using the guest
stage-1 walker and exposes PAR_EL1 read/write access to PVM guests.

> diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
> index 4ad8cb0c16ba3..0fbdb4a606f35 100644
> --- a/arch/arm64/kvm/handle_exit.c
> +++ b/arch/arm64/kvm/handle_exit.c
> @@ -297,6 +297,9 @@ static int kvm_handle_unknown(struct kvm_vcpu *vcpu)
>  		return 1;
>  	}
> =20
> +	if (aarch64_insn_is_at_s1e1r(insn))
> +		return kvm_pvm_emulate_at(vcpu, insn);
> +
>  	if (aarch64_insn_is_tlbi(insn)) {
>  		ret =3D kvm_pvm_emulate_tlbi(vcpu, insn);
>  		if (ret)

[Severity: Low]
Could AT S1E1R be dispatched through sys_insn_descs[] instead of adding a
dedicated hook here?

AT S1E1R already matches aarch64_insn_is_sys() and has an entry in
sys_insn_descs[] (SYS_INSN(AT_S1E1R, handle_at_s1e01)), alongside the IC/DC
instructions that wire .pvm_access.

Because kvm_pvm_emulate_at() never returns a negative error and
perform_access() already handles retries when r->pvm_access() returns false,
routing it through kvm_pvm_emulate_sysreg() would avoid the single-use
aarch64_insn_is_at_s1e1r() helper and keep the KVM sysreg tracepoints intac=
t.

> diff --git a/arch/arm64/kvm/pvm/at.c b/arch/arm64/kvm/pvm/at.c
> new file mode 100644
> index 0000000000000..17a944bbc6eea
> --- /dev/null
> +++ b/arch/arm64/kvm/pvm/at.c

[ ... ]

> +static u64 kvm_pvm_par_success(struct kvm_vcpu *vcpu,
> +			       const struct kvm_s1_trans *trans)
> +{
> +	u64 attr_index =3D FIELD_GET(PTE_ATTRINDX_MASK, trans->desc);
> +	u64 mair =3D ctxt_sys_reg(&vcpu->arch.ctxt, MAIR_EL1);
> +	u64 attr =3D (mair >> (attr_index * 8)) & GENMASK_ULL(7, 0);
> +	u64 sh =3D FIELD_GET(GENMASK_ULL(9, 8), trans->desc);
> +
> +	if ((attr & 0xf0) && !(ctxt_sys_reg(&vcpu->arch.ctxt, SCTLR_EL1) & SCTL=
R_ELx_C))
> +		attr =3D 0x44;
> +
> +	/* Device and fully non-cacheable Normal memory are Outer Shareable. */
> +	if (!(attr & 0xf0) || attr =3D=3D 0x44)
> +		sh =3D 2;
> +
> +	return (trans->output & SYS_PAR_EL1_PA) |
> +	       FIELD_PREP(SYS_PAR_EL1_ATTR, attr) |
> +	       FIELD_PREP(SYS_PAR_EL1_SH, sh) |
> +	       SYS_PAR_EL1_RES1 | SYS_PAR_EL1_NS;
> +}

[Severity: Low]
Should PAR_EL1 bit 11 be set on successful (PAR_EL1.F =3D=3D 0) translation=
s?

This rests on an architecture detail this review could not confirm: for a
successful Non-secure EL1&0 translation without FEAT_RME, is PAR_EL1[11]
RES0 or required to be 0?  In asm/sysreg.h, SYS_PAR_EL1_RES1 is defined for
PAR_EL1.F =3D=3D 1, while bit 11 for F =3D=3D 0 is SYS_PAR_EL1_NSE.

If bit 11 must be 0 on F =3D=3D 0, both kvm_pvm_par_success() and the MMU-o=
ff
success branch in kvm_pvm_emulate_at() set a non-architectural bit in the
guest's PAR_EL1.  Even if setting bit 11 is intended, using SYS_PAR_EL1_NSE
instead of SYS_PAR_EL1_RES1 would match the F =3D=3D 0 definitions.

[ ... ]

> +	if (!kvm_pvm_vcpu_mmu_enabled(vcpu)) {
> +		if (va >=3D kvm_phys_size(&vcpu->kvm->arch.mmu))
> +			par =3D kvm_pvm_par_fault(0);
> +		else
> +			par =3D (va & SYS_PAR_EL1_PA) | SYS_PAR_EL1_RES1 |
> +			      SYS_PAR_EL1_NS |
> +			      FIELD_PREP(SYS_PAR_EL1_SH, 2);
> +		goto out;
> +	}

[Severity: Medium]
Does the MMU-off bounds check use the wrong physical address limit?

Elsewhere in PVM, the guest stage-1 PA limit is min(get_kvm_ipa_limit(), 48=
):
pvm_filter_id_reg() clamps ID_AA64MMFR0_EL1.PARange to 48 bits,
pvm_s1_setup_walk() caps wi->max_oa_bits at min(oa_bits[ips], 48,
get_kvm_ipa_limit()), and pvm_handle_guest_abort() uses that same bound.

Comparing va against kvm_phys_size(&vcpu->kvm->arch.mmu) breaks both ways:
on a 48-bit host with a default 40-bit IPA VM, addresses in [1ULL << 40,
1ULL << 48) spuriously fault; on a 4K LPA2 host with a 52-bit IPA VM,
[1ULL << 48, 1ULL << 52) succeeds and writes bits [51:48] into PAR_EL1.PA.

[Severity: Low]
Does the MMU-off path miss TCR_EL1.TBI0/TBI1 top-byte handling?

This rests on an architecture detail this review could not confirm: when
stage-1 translation is disabled (SCTLR_EL1.M =3D=3D 0), does the architectu=
re
apply TCR_EL1.TBI0/TBI1 to AT S1E1R input addresses before checking the
output address range?

Here va is compared directly against the PA bound, whereas setup_s1_walk()
in arch/arm64/kvm/at.c evaluates TBI and sign-extends bit 55 before the
MMU-disabled path.  If TBI applies when SCTLR_EL1.M =3D=3D 0, a tagged addr=
ess
within the PA limit will falsely report an address-size fault in PAR_EL1.

[ ... ]

> +	ret =3D kvm_pvm_walk_shadow_s1(vcpu, va, &trans);
> +	srcu_read_unlock(&vcpu->kvm->srcu, idx);
> +	if (ret =3D=3D -EAGAIN)
> +		return 1;
> +	if (ret) {
> +		fsc =3D trans.esr & ESR_ELx_FSC;
> +		par =3D kvm_pvm_par_fault(fsc);
> +	} else if (!trans.pr) {
> +		par =3D kvm_pvm_par_fault(ESR_ELx_FSC_PERM |
> +					     (trans.level & ESR_ELx_FSC_LEVEL));
> +	} else {
> +		par =3D kvm_pvm_par_success(vcpu, &trans);
> +	}

[Severity: Medium]
Can kvm_pvm_walk_shadow_s1() clear trans.pr on valid, EL1-readable guest
mappings?

In pvm_s1_compute_permissions(), result->pr is only cleared when
pvm_s1_attr_type() returns PVM_S1_ATTR_UNSUPPORTED, which rejects Normal
MAIR encodings outside 0x44 and 0xff (such as Write-Through 0xbb) and
non-ISH 0x44/0xff descriptors that the host shadow MAIR cannot project.

AT S1E1R never installs a shadow PTE and kvm_pvm_par_success() already
derives PAR_EL1.ATTR and PAR_EL1.SH from guest MAIR_EL1 and trans->desc, so
reusing that filter causes valid EL1-readable mappings to fail AT S1E1R with
a synthetic permission fault.

If non-ISH Normal descriptors are allowed through for AT,
kvm_pvm_par_success() would also need to normalize reserved SH=3D0b01 inste=
ad
of copying raw descriptor SH bits into PAR_EL1.SH.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D60
