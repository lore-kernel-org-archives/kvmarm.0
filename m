Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998954;
	b=NpxFuQ9Pq/C5jxNGKNP2WdNh00Me5wyJp2Bef1Z07GM37XEOCrjTbUpgur5fZqSNIi2p
	 /ET7vCXquHFql+Dstb3i4veF7ip4XyvcPD0WCpBupcTA6ERIlVaUIc9JU+49fxjQM8XOT
	 OQOiQFWoKZRkhbFsiNtMXkrqTwP/hujIzzMSuwLcqUpdL0lP8WhO5xoV0/zmWGJExkJ0a
	 VCwddp0CufNzY8uN9L9VL82y4auYwfEAb/GU4oP1T8bvuFV1TyJdHPmnMpgmJJUtViFns
	 XXJJLIPDYC87tNSMOdgF9jd76jEeStdkajoojsvNGW1r6+blkPrpHDM+dAig146OlhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vXIkTVYOITDYozByGDi4robjpj+nLIOsoTmUM+Uu+44=;
	b=VKb9fozmCaeHvlmzNKzykcBV99gXhDIs/UuQLwE0nSnU0L1betNaAMAwjP/0h2t++NEW
	 orgVtvPjHBkvLpY+M2Pa9HeamAc3tucGDeCTXP3JNW6DvmdTl8tTjPEmqKhCiDMykmGiK
	 /DCusfhtHR6d8XHBE6rCxA4FBPmxNoCgC5tPfMswRr0nHmIW4r9cmFuPgHNaKQM5qyK5t
	 FclzrmB8uRV1k4T1AjJXfJqhmpdYmHdQ4X7oeKZm9po7aq2pAm4j1foFY+PCyKqS4oqi1
	 yzGWeG5vN6MHSBb2b3Z3tT8919vImM2xd7PIlB97z40y2u+FKmodUx6K20hdDEs4Dug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPfXV7Mi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6722606A333;
	Wed, 23 Dec 2026 04:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPfXV7Mi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CCF71F000D9;
	Wed, 23 Dec 2026 04:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998954;
	bh=vXIkTVYOITDYozByGDi4robjpj+nLIOsoTmUM+Uu+44=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HPfXV7Mi7Ks65n0ASJvCJo8nNG6277S2kJU0QkQmrB5cWddMmyGvaPn4PllSvRICM
	 CWfII1dnPvCXpIm/saikRnCBJekmZycimFCmQJeQYkIsRArK3mpCKyqlI7xa7OW7rY
	 MmrGiQnH27kvewMmzUGHCCVRdCtHhwB9AB8jKT3vyqmMdnGNZLJtnZswbU5bKG1Un/
	 jmD2CbPnc3ugTGGgX13Ubhv5eLs6NxLKW3yNBSHhF1G4JqXMlefvRCOLvFjAySTd2I
	 NtFgaoUmuBX1cjHi9S8STlnrtrCRwW4uSh/i4F4DRjVQIcDUQAPgUtoPnMNVLK+cw8
	 wLGF+S45wKmdg==
Message-ID: <sashiko-outbox-285450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 18/86] KVM: arm64: pvm: Fetch guest instructions on
 UNKNOWN exceptions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-19-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-19-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:09:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: pvm: unchecked DISR_EL1 after pvm_host_sync ESB
  on insn fetch fault
- [Medium] KVM: arm64: missing NOKPROBE_SYMBOL on
  kvm_hyp_handle_unknown()
--

commit c5edf01126f506e1ab685dd8f04139a2662146cb
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Fetch guest instructions on UNKNOWN exceptions

This commit adds hyp-side guest instruction fetching for PVM EC=3DUNKNOWN
exits so the host can decode privileged guest instructions without
re-reading guest memory after mappings change.

> diff --git a/arch/arm64/kvm/hyp/include/hyp/switch.h b/arch/arm64/kvm/hyp=
/include/hyp/switch.h
> index 2db3c27e294b3..95056f9bb3d79 100644
> --- a/arch/arm64/kvm/hyp/include/hyp/switch.h
> +++ b/arch/arm64/kvm/hyp/include/hyp/switch.h

[ ... ]

> +static __always_inline int kvm_pvm_guest_insn_read(u32 *insnp)
> +{
> +	u64 elr, spsr, esr, far;
> +	u32 insn =3D 0;
> +	int err;
> +
> +	/* An intervening data abort overwrites these exit registers. */
> +	elr =3D read_sysreg_el2(SYS_ELR);
> +	spsr =3D read_sysreg_el2(SYS_SPSR);
> +	esr =3D read_sysreg_el2(SYS_ESR);
> +	far =3D read_sysreg_el2(SYS_FAR);
> +
> +	if (elr & BIT(55)) {
> +		__uaccess_disable_hw_pan();
> +		err =3D __pvm_load_insn("ldr", elr, insn);
> +		__uaccess_enable_hw_pan();
> +	} else {
> +		err =3D __pvm_load_insn("ldtr", elr, insn);
> +	}
> +
> +	if (err) {
> +		write_sysreg_el2(elr, SYS_ELR);
> +		write_sysreg_el2(spsr, SYS_SPSR);
> +		write_sysreg_el2(esr, SYS_ESR);
> +		write_sysreg_el2(far, SYS_FAR);
> +		*insnp =3D 0;
> +		return err;
> +	}

[Severity: Medium]
Can a faulting instruction load leave a deferred physical SError latched
in SYS_DISR_EL1?

When __pvm_load_insn() takes a data abort while DAIF.A is masked, it
enters pvm_vect pvm_host_sync in arch/arm64/kvm/hyp/pvm-entry.S, which
executes esb before returning through the __KVM_EXTABLE fixup.

On ARM64_HAS_RAS_EXTN CPUs, any pending physical SError is consumed into
SYS_DISR_EL1 and never checked or cleared here.  The next PVM guest exit
on that CPU then reads it in __pvm_guest_exit() and misattributes it as a
guest SError to an unrelated vCPU.

[ ... ]

> diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/swi=
tch.c
> index d5dd0fc05a7fd..044ac4f21e61a 100644
> --- a/arch/arm64/kvm/hyp/vhe/switch.c
> +++ b/arch/arm64/kvm/hyp/vhe/switch.c
> @@ -638,6 +638,7 @@ static bool kvm_hyp_handle_impdef(struct kvm_vcpu *vc=
pu, u64 *exit_code)
> =20
>  static const exit_handler_fn hyp_exit_handlers[] =3D {
>  	[0 ... ESR_ELx_EC_MAX]		=3D NULL,
> +	[ESR_ELx_EC_UNKNOWN]		=3D kvm_hyp_handle_unknown,
>  	[ESR_ELx_EC_PC_ALIGN]		=3D kvm_hyp_handle_pc_align,
>  	[ESR_ELx_EC_CP15_32]		=3D kvm_hyp_handle_cp15_32,
>  	[ESR_ELx_EC_SYS64]		=3D kvm_hyp_handle_sysreg_vhe,

[Severity: Medium]
Does kvm_hyp_handle_unknown() need NOKPROBE_SYMBOL()?

Taking its address in hyp_exit_handlers[] emits an out-of-line symbol in
regular .text, which arch_populate_kprobe_blacklist() does not cover.
Since it runs with VBAR_EL1 still set to __pvm_hyp_vector (or
__kvm_hyp_vector), a kprobe on it traps and triggers hyp_panic().

Also, kvm_hyp_handle_unknown() and kvm_pvm_guest_insn_read() are PVM-only
and only used here, so defining them in hyp/switch.h pulls
linux/uaccess.h into nVHE compilation units; moving both to vhe/switch.c
with NOKPROBE_SYMBOL(kvm_hyp_handle_unknown) would address both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D18
