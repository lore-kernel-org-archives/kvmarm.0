Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621926;
	b=frAnJJ824zD35HD5xVVfcHsm4eWfiR01V2TyhEphgY5FVrNMsgXh/IsitII06YD7qWCM
	 j53ujwRsOdaJMvcdMao5j6VF+ed5QjSkb0AePGBWDBRbRTKc5xRMSpULeslrwsSoSrVog
	 EX5vV0BnhIk6L8olQVQ8xEPPS3ETUgY+vY+KRzW4zxmGaKXjEUsu/Jv+7OEeV50HeCOGr
	 K/PJ0/FWG2qxGzUMvzoWdQkApMFfdfbIMXo5GWZjVovcRNmZo1WtKv8TDL3NLrMF2FsC9
	 QSpvfkFuE/BAtXpl3C+jMLSnVDXSZh6R9UqxG0gytSp+tVs1Vk8t8mGxQ87JD+aRw4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GmtbHZI/LQMHZPlLCIRJ8mH2O0mUlqghs+XjMoreAB4=;
	b=e+zaGCXztWKKvoN+s/XlwtqocwaxQykConrQWopJ3C363RD5FnPGrFngxVxqkfYWysp4
	 97JMXUNCSq7bzq33s5HlX4rcvWkpIjucWeXDoBSxdBdW3rHz5p9WCWPk6OyQNQd+W6LAl
	 3lGwuqX4kqjv88I1LalZPcV8RMUt8xIisgKkD6/o18kCXPXl1hBm2UTO0HdBk7sGMoUEm
	 MW42w0q3xYP/tAdavG0u0jSuHyvEdB8word2Km1DQgFnP1KmT3H7jyQyFoCHdgx2HXKIK
	 sktZEzkcMhqHNWBjjyjsvYISschuc17nj94MMea8/jnN+a/xZHvM7wcToNm21C86ZGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyHrTckd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732A9606A31F
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 09:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyHrTckd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB8871F000DA;
	Wed, 30 Dec 2026 09:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621926;
	bh=GmtbHZI/LQMHZPlLCIRJ8mH2O0mUlqghs+XjMoreAB4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hyHrTckdmSnY4iypP+yYQSTuCbcypr2abC2l9eWMpEmjlQZVVBs3QSp9zJuNjhubO
	 Yugfv+Hdjbj0jMgj2kmF563z4zfc9ed0/Ha7vd7XigO63NfxEJ/nZpcLS1/Sf8F2dK
	 dXXYW0V0wEmcaX5nYEGd32echS9Wj15tuziSxwxReXAG9L6Lmg8TUYIociBJmEgMfC
	 azUT3AcGY0ZnoE9LJwZF7HLdO3frRSaoE7+QaNAS0ScTEhCB75UQxSSoReY+gtVnyr
	 iLqTlotMsYipO5126CkZPrCDLPMS9SodAApoivjGcrdleYqTAObx/kCKxj5oa9ZxXu
	 d7NDyf3pyLMGQ==
Message-ID: <sashiko-outbox-292559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/3] KVM: arm64: Run __kvm_init_el2_state() with the
 MMU on on hVHE CPU entry
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?7LCo64+Z7ZiE?= <dhyun.cha@samsung.com>, =?utf-8?b?a3ZtYXJt?=
 =?utf-8?b?QGxpc3RzLmxpbnV4LmRldg==?= <kvmarm@lists.linux.dev>
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261230085915epcms1p2981f5054c7c5cae4fdde1ee0947860e3@epcms1p2>
References: <20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
 <CGME20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
 <20261230085915epcms1p2981f5054c7c5cae4fdde1ee0947860e3@epcms1p2>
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
Date: Wed, 30 Dec 2026 09:12:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: arm64: __kvm_init_el2_state_late() zeroes live VTTBR_EL2
  without TLBI
- [Low] KVM: arm64: dead msr_hcr_el2 write and stale comments in
  __kvm_hyp_init_cpu()
--

commit b9dd3a2ef222886ab9f86cd4ad352bb0ff9d601f
Author: Donghyun Cha <dhyun.cha@samsung.com>

KVM: arm64: Run __kvm_init_el2_state() with the MMU on on hVHE CPU entry

This commit defers EL2 state initialization on hVHE PSCI CPU_ON and
CPU_SUSPEND entry until after ___kvm_hyp_init_hvhe_resume() enables the
MMU, invoking a new __kvm_init_el2_state_late() helper that skips
__init_el2_sctlr and saving/restoring VTTBR_EL2 across the call.

> diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-init.S b/arch/arm64/kvm/hyp/nvhe=
/hyp-init.S
> index 318598e41f3ae..d7c3245b57cee 100644
> --- a/arch/arm64/kvm/hyp/nvhe/hyp-init.S
> +++ b/arch/arm64/kvm/hyp/nvhe/hyp-init.S
> @@ -226,11 +226,24 @@ SYM_INNER_LABEL(__kvm_hyp_init_cpu, SYM_L_LOCAL)
>  	b.eq	.Lhyp_init_cpu_nvhe
> =20
>  	msr_hcr_el2 x0
> -	bl	__kvm_init_el2_state

[Severity: Low]
Is this msr_hcr_el2 write now dead code?

Now that __kvm_init_el2_state() no longer runs here, nothing reads
HCR_EL2 before ___kvm_hyp_init_hvhe_resume() overwrites it with
NVHE_INIT_HCR_EL2, which already has HCR_EL2_E2H set.  This leaves an
unused HCR_EL2 write and barrier executing with the MMU and caches off.

The comments above ___kvm_hyp_init_hvhe_resume() and in
__kvm_hyp_init_cpu() also still state that __kvm_init_el2_state() runs
with E2H set before ___kvm_hyp_init_hvhe_resume(), which no longer
matches the code.

> +
> +	/*
> +	 * Run __kvm_init_el2_state() with the MMU and the caches on. It
> +	 * overwrites VTTBR_EL2, which ___kvm_hyp_init_hvhe_resume() sets from
> +	 * the init params, so keep the value in x24 (free on this path) and
> +	 * write it back afterwards.
> +	 */
> +	ldr	x24, [x28, #NVHE_INIT_VTTBR]
> =20
>  	/* Enable MMU, set vectors and stack. */
>  	mov	x0, x28
>  	bl	___kvm_hyp_init_hvhe_resume	// Clobbers x0..x2
> +
> +	/* The init code reads hyp data, so run it from the hyp mapping. */
> +	ldr	x1, =3D__kvm_init_el2_state_late
> +	blr	x1				// Clobbers x0..x2
> +
> +	msr	vttbr_el2, x24
>  	b	.Lhyp_init_cpu_leave

[Severity: High]
Can zeroing VTTBR_EL2 while HCR_EL2.VM is already enabled risk
speculative Stage-2 walks to physical address 0 and stale VMID 0 TLB
entries?

On pKVM with hVHE, ___kvm_hyp_init_hvhe_resume() enables HCR_EL2.VM,
installs host_mmu's VTTBR_EL2 (VMID 0), and runs tlbi alle1 while EL1
Stage-1 registers are still uninitialized.  __kvm_init_el2_state_late()
then runs __init_el2_stage2 (msr vttbr_el2, xzr) followed by isb.

Restoring VTTBR_EL2 from x24 has no preceding dsb nsh, no subsequent
isb, and no Stage-2 TLB invalidation before entering EL1.  On CPUs with
ARM64_WORKAROUND_SPECULATIVE_AT, this can speculatively allocate VMID 0
TLB entries from PA 0x0, risking external aborts or isolation breaks.

Omitting __init_el2_stage2 from __init_el2_state_no_sctlr alongside
__init_el2_sctlr would leave VTTBR_EL2 intact and drop the x24
save/restore altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230085532epcms=
1p2dca588f65dfbb082cfc662187a816715@epcms1p2?part=3D2
