Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999026;
	b=BFndFOvQYbit+0oLoAZbVGEG5KFLquN2K7z11tD1Eu5qMiS8yTHGKnsis/PyAuchWs3b
	 MM54MPHjPyMGdTfRPulCQWMF8z/YWfTrZhCp08npKuama+1nqz9DTJX60snPyBMXxH4Jl
	 K+8/bM1ruI6eZJUuQFhGKRSO85mKem5BxK3hcOK6KNgXj18QVKFCa18tp0XK3bsTISUnP
	 1kk0K4MH7o0hQmF3FZBnpcgeHGw0FpvIIRTBiuPEvRBOstxR9sTnaZCo/wo0b9QqvHQjf
	 MuN1ldqxo8MRdzi4TbuUrFkKJEGFAAX3NMSgajYKJof6PcSSAJWhlKMwkF2BEPxnwpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999026;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k4A1rJV+ByjXDcKnOK5e2sAWEtFkeVfLA3jjzFeRSXA=;
	b=G/gh63fWsseOm7pRJKB5o1U/icEce1ZgKttWJabbyK7mC5YAsL9Q7rPq8QWYFlsrLQS7
	 ZDhtORKJeoUqTowxQQAmsK1bjZhZHqn846FmHf3FGhVFEFH9clP8kQPE73y4XUTahL3tW
	 QHYFkJQ6DtrMzRHpchhW4hGEqFGQluRUx9ND3WFw8iQsN3a222//CeRo58oi6MnPws8tV
	 oksSfzA4h5Uvn02U9ou1BgguYyGyGZm7T76LN+Xv0xb8QoeGOipQ1V9VD5J4pNSEad1JT
	 xF4BfF/p5D8UOJ2bR4yiregnVohpTV2+OqFCD0StEINP6ILcTWyXqQrM3ePR9rfgcfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhAfFrxt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BC7606A31A;
	Wed, 23 Dec 2026 04:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhAfFrxt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07AF31F000D9;
	Wed, 23 Dec 2026 04:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999026;
	bh=k4A1rJV+ByjXDcKnOK5e2sAWEtFkeVfLA3jjzFeRSXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nhAfFrxtYvLlJ7jR8aPj2OtsRg2fv9Rj2CNLGZnKWkhx8xGdaw+LlR7c+xh4U8s/m
	 RssHlShHdYqaW0nRovHFcZazj/6BH4/a5WiQdpUaQeLQYepVH4QkgMJFRlkl9kH4jK
	 R8lRL3zcY76Yd7mbICJXTrKPwbMFecUIEozhVhKZA0jGBAl7SYsgXtPdwZOJD2OtEH
	 iY/ajoSOqhOYWN7h/nILfu+iITvXwv+2lluXE7UaMYuLokbuPTZbdmvNp3SLH6h4Ro
	 uh+dak0gvurN5ldOJXJOlP3aHNNemzJAOThurUr4bYbkpMT3bev/jDtHnnO5k4v8u6
	 dLPsAV9TJpaPw==
Message-ID: <sashiko-outbox-285453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 27/86] KVM: arm64: pvm: Emulate SCTLR_EL1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-28-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-28-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:10:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: PVM_SCTLR_UNSUPPORTED omits PAuth, SME, and MTE
  control bits
- [Low] KVM: arm64: pvm_access_sctlr() leaves RES0 and NMI bits unmasked
--

commit 5eebb29b43ba66655cf3ab83bf1f0eaac7ccb07f
Author: Xiaodong Xie <xiexiaodong16@huawei.com>

KVM: arm64: pvm: Emulate SCTLR_EL1

This commit adds PVM-specific SCTLR_EL1 write masking in pvm_access_sctlr()
and userspace restore validation in set_sctlr() to keep endianness, alignme=
nt
checking, and unsupported feature controls clear.

> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index a2467bc59760a..d69d7491f5790 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c
> @@ -635,6 +635,35 @@ static void get_access_mask(const struct sys_reg_des=
c *r, u64 *mask, u64 *shift)
>  	}
>  }
> =20
> +/* PVM requires little-endian guests with A clear and hides these featur=
es. */
> +#define PVM_SCTLR_UNSUPPORTED	(SCTLR_ELx_A | SCTLR_ELx_EE | SCTLR_EL1_E0=
E | \
> +				 SCTLR_EL1_BT0 | SCTLR_EL1_BT1 | \
> +				 SCTLR_EL1_ATA | SCTLR_EL1_ATA0 | \
> +				 SCTLR_EL1_TCF_MASK | SCTLR_EL1_TCF0_MASK | \
> +				 SCTLR_EL1_EnALS | SCTLR_EL1_EnASR | \
> +				 SCTLR_EL1_EnAS0 | SCTLR_EL1_MSCEn | \
> +				 SCTLR_EL1_EnRCTX | SCTLR_EL1_EnFPM)

[Severity: Medium]
Should PVM_SCTLR_UNSUPPORTED also include the PAuth, SME, and remaining MTE
control bits?

PVM_SCTLR_CLEAR in arch/arm64/kvm/hyp/vhe/switch.c unconditionally clears
SCTLR_EL1_EnIA, SCTLR_EL1_EnIB, SCTLR_EL1_EnDA, SCTLR_EL1_EnDB, and
SCTLR_ELx_ENTP2 on every guest run because PVM hides PAuth and SME.  In
addition, sctlr_el1_feat_map in arch/arm64/kvm/config.c maps SCTLR_EL1_ITFS=
B,
SCTLR_EL1_TCSO, and SCTLR_EL1_TCSO0 as MTE controls alongside ATA, ATA0, TC=
F,
and TCF0.

Because these bits are omitted from PVM_SCTLR_UNSUPPORTED, a PVM guest
writing them reads them back as 1 instead of 0, and set_sctlr() accepts a
userspace restore with them set rather than returning -EINVAL even though
PVM cannot honour that state.

> +
> +static bool pvm_access_sctlr(struct kvm_vcpu *vcpu,
> +			     struct sys_reg_params *p,
> +			     const struct sys_reg_desc *r)
> +{
> +	if (p->is_write)
> +		p->regval &=3D ~PVM_SCTLR_UNSUPPORTED;
> +
> +	return access_rw(vcpu, p, r);
> +}

[Severity: Low]
This rests on an ARM architecture detail that could not be confirmed from
the kernel source: must SCTLR_EL1 RES0 bits (SCTLR_EL1_RES0) and hidden
FEAT_NMI controls (SCTLR_EL1_NMI, SCTLR_EL1_SPINTMASK) be strictly RAZ/WI
rather than allowing a written 1 to read back as 1?

If so, PVM keeps guest SCTLR_EL1 in memory (SYSREGS_ON_CPU is clear in
kvm_vcpu_load_pvm()) and skips kvm_vcpu_apply_reg_masks() with NV disabled.
Because pvm_access_sctlr() only masks PVM_SCTLR_UNSUPPORTED, a guest writing
1 to those bits reads back 1 and set_sctlr() accepts them on restore.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D27
