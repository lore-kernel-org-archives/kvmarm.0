Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998688;
	b=kz8yPg6nObvq+XEOz2quhMQ4iq2ALoPV3EEKvOmDIZSaDuD8AxCv7Cxe0SovER7G6i6O
	 6+10DBiFVzzdADY7dGnaOI2K5LUDqVjaSL/yEc2WYTQeo1gHSipl5BecSwib71Hv1vV5t
	 d87RDdThuuWyG59xJwttgywcaljm/9A+Zur5SU42Fbu7zvOMj+hDIzdjvZYZ0wbq11Ys7
	 xrK10oYAjBITvADuYIseSnYNlgQj7jnEIWKNjdj2G4e9rzY0KaxeCX8Gj741giPZj9ZBV
	 Z65YS1oXlnjGq2WyymsNwCntUvXvnuNA+h7QuElT9ig8noDuT/YDb59iKOv+dd50zKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998688;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DPV3rG5r7do9Y4P6CbVWxBw30JF3+bGyF7MDyP0hFY4=;
	b=C3WJXrIJSwWNoUOs+BsnwUwRT50ow/66126kaur8foACLc9VDebbcbb4wyVZ9MHUiJzw
	 oaF/H/nnW+s6gggxmpg+HIAlg3EiXXtnfBU1Vlct/bZYgroEbOCKl9op5JB9j8x+DRs0W
	 DeO7cPZVEbJRxBHelJkxrOPIUhVqAEESOkbDvmcZ0dDzqIsm1oPQAAezJglFxwvZYUYUK
	 FmPpl3MIobtfmk2+SbZIVtqNKfnub4g+1MWgKbQ/mvPKrdX+W4+w4TapzMTtvuU3KtMnH
	 22xneCS31Lq3KDh8bnPTTAOA5z/XoDxM6zav283SFNxg2Se9AqDhbQk9x5CnEf+lgHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AnI+SyuA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82308606A31A;
	Wed, 23 Dec 2026 04:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AnI+SyuA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1686E1F000D9;
	Wed, 23 Dec 2026 04:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998688;
	bh=DPV3rG5r7do9Y4P6CbVWxBw30JF3+bGyF7MDyP0hFY4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AnI+SyuAJdp9K/yQaZOsYieAQBnBmgmUYLFQqGwgGnVgJRFR81L3uNhtXo5CF+O/6
	 6VVZvg9edv5VIid+nO5yiIOjMEatAXabamCcTpZyZeUubcTHQQh+d6Qn8juccJ5GWh
	 8d86v8iiS/9oVD3vp2Ps67XQc6YqwrwFc74sNwxkyc+zdzlq88rvTd0yX5+oEh3GHt
	 jscJ4BbueZjCbinJBMEsyYVlDQt/ofnZnkAtSTwEnBsvjdQ4vFcN6WvZDzx4SipcLv
	 6S2A6swwdSJes3Grdddj8L4VmWw8GfIzmd8UTdQ4cp+J6qkJkwdTazzxdD6cFkl1pD
	 Z46zpioKj/qbA==
Message-ID: <sashiko-outbox-285433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 19/86] KVM: arm64: pvm: Emulate guest HVC
 instructions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-20-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-20-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:04:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: pvm: HVC emulation rejects SMCCC arch workaround
  calls
--

commit f066cd29aa1d6fd40b1086147bcedadd5fd8ffe9
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Emulate guest HVC instructions

This commit adds an ESR_ELx_EC_UNKNOWN exit handler for PVM guests that
injects UNDEF for guest userspace and emulates guest kernel HVC
instructions by reconstructing the HVC64 syndrome and calling
handle_hvc().

> diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
> index e842fd02ff15b..232335bdecc0d 100644
> --- a/arch/arm64/kvm/handle_exit.c
> +++ b/arch/arm64/kvm/handle_exit.c

[ ... ]

> @@ -239,6 +240,36 @@ static int kvm_handle_unknown_ec(struct kvm_vcpu *vc=
pu)
>  	return 1;
>  }
> =20
> +static int kvm_handle_unknown(struct kvm_vcpu *vcpu)
> +{
> +	u32 insn;
> +
> +	if (!is_pvm_mode())
> +		return kvm_handle_unknown_ec(vcpu);
> +
> +	if (!vcpu_mode_priv(vcpu)) {
> +		kvm_inject_undefined(vcpu);
> +		return 1;
> +	}
> +
> +	if (!vcpu->arch.trapped_insn_valid)
> +		return -EFAULT;
> +
> +	insn =3D vcpu->arch.trapped_insn;
> +	vcpu->arch.trapped_insn_valid =3D false;
> +
> +	if (aarch64_insn_is_hvc(insn)) {
> +		vcpu->arch.fault.esr_el2 =3D ESR_ELx_IL |
> +			(ESR_ELx_EC_HVC64 << ESR_ELx_EC_SHIFT) |
> +			aarch64_insn_decode_immediate(AARCH64_INSN_IMM_16, insn);
> +		/* HVC at EL0 leaves the return PC on the instruction. */
> +		kvm_incr_pc(vcpu);
> +		return handle_hvc(vcpu);
> +	}

[Severity: Medium]
Does forwarding every decoded HVC straight to handle_hvc() reject
ARM_SMCCC_ARCH_WORKAROUND_{1,2,3} calls from PVM guests?

On VHE and nVHE, el1_sync in arch/arm64/kvm/hyp/hyp-entry.S intercepts
those calls and returns SMCCC_RET_SUCCESS before el1_trap is reached, so
kvm_smccc_default_allowed() denies them.  In PVM mode, pvm_guest_trap in
arch/arm64/kvm/hyp/pvm-entry.S exits directly without intercepting them.

When a guest kernel invokes ARM_SMCCC_ARCH_WORKAROUND_1 or
ARM_SMCCC_ARCH_WORKAROUND_3 on a SPECTRE_MITIGATED host,
kvm_smccc_call_handler() returns SMCCC_RET_NOT_SUPPORTED in x0 even
though ARM_SMCCC_ARCH_FEATURES_FUNC_ID advertises them as supported.

Handling those function IDs in PVM HVC emulation would match VHE/nVHE
behavior and keep the advertised SMCCC ABI consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D19
