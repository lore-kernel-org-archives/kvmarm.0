Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621827;
	b=R8SSUSMfKpyV4i6gdBDHY0oAMjUPF3tx90S6Z7KkSftreNXpo38puLfL41EZ1rk3UUuO
	 i6Id1yXzAuTg6oCBBmQMLPojQIMIB3MReA5uNn3RjxREQRkOXsDvhFaHEzUHFkOVeqyHv
	 Rk+9OwohgXfDgFDOlMbFfp7PdDDyRoVhHb9s+XPEyl7Tzn/QfscCUv33AlGGc+2MTRaDV
	 63Q4XRMJ8LX1zMLR+zj1OfJi4JbmKT+rk3IpSFC2dBihXTY4W9YtdkwXNACbs+uys+dby
	 XqejV30x/W9SblOlZbLGwdYzATqRx8lZnmg7QolJuHvAzh+bA+fpSydtN/sGlFC7mwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LSIZC7wP+N//VAbjERK+wCIX3L3fY7ObMyNjshiWFVs=;
	b=16MUk2bFmrYcONWiN+aDRixDJ5ScLsCMD63gpMeZTWuoxA3EveENU81RNj7g5S3g43EH
	 PLB6mX5zVHI3MRrGK4+ewmyiCoJVrjm/iKqhbD051HCB67Vi3RGFYtX0bTwBhXyVtHUXN
	 FQSpzPt+EKwms70dJu99hXOZ2+/3CippFo8fdbBHIt8un+enfhN+LXCPtEmA0I8exJ901
	 FerjDGx98Bh5M211oXedt6aonOudJdcKe8kkztThVYKfio4RDCm8L7vGS7Qeg8NCQI6nK
	 Q8BeduoMy6aCVDZqQ84Hy4R+DuesJJA7guxw6XwcwzKrlVVvxKo3h5FLuYdFNGd8arw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B394zdcf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D89606A682
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 09:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B394zdcf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EDE01F000D9;
	Wed, 30 Dec 2026 09:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621827;
	bh=LSIZC7wP+N//VAbjERK+wCIX3L3fY7ObMyNjshiWFVs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B394zdcfkQGWksoHpKCjCN01uWWPteXBSK6xr98wLbgBbdkkqfYhjRRxiiv32dYJ6
	 WxL4E+uXo7MB960C9Vdt+tZGUA2KS0TYcoTMtfBrJLrhrsiKKRDgBabTYZgURRnVq7
	 8/5Zi8nupBZmMLKQh8jBcO5eA6X2Nqam3H8zciEBVhelpRr8atoHRidZBBrSW8Rrvc
	 ppmobrTgAe6jVjqkg6RKkMdCIlYhOK8UBEdaPSHgycYV20Ctj9ZV0qwgCEwWMVvauU
	 O+KaUTeFbN+xKjZW6oTacOLWGw4cU5Qo/bKkZ1t8w/xI4b+GEm9LEmqGC2U3cBj9nn
	 WyjQH8Cej01Fw==
Message-ID: <sashiko-outbox-292554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/3] KVM: arm64: Skip the hVHE replay on CPU_ON and
 CPU_SUSPEND entry
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?7LCo64+Z7ZiE?= <dhyun.cha@samsung.com>, =?utf-8?b?a3ZtYXJt?=
 =?utf-8?b?QGxpc3RzLmxpbnV4LmRldg==?= <kvmarm@lists.linux.dev>
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261230085800epcms1p29d209a0db5ae2eb7c1df310b6ae5c1aa@epcms1p2>
References: <20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
 <CGME20261230085532epcms1p2dca588f65dfbb082cfc662187a816715@epcms1p2>
 <20261230085800epcms1p29d209a0db5ae2eb7c1df310b6ae5c1aa@epcms1p2>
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
Date: Wed, 30 Dec 2026 09:10:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: arm64: host GCSCR_EL1 left uninitialized on hVHE CPU entry
- [Low] KVM: arm64: duplicate prologue in ___kvm_hyp_init_hvhe_resume()
  in idmap
--

commit 6b220574191ae4ed3188b44b211dccb4b2296fbd
Author: Donghyun Cha <dhyun.cha@samsung.com>

KVM: arm64: Skip the hVHE replay on CPU_ON and CPU_SUSPEND entry

On hVHE systems, this patch sets HCR_EL2.E2H before the first call to
__kvm_init_el2_state() on PSCI CPU_ON and CPU_SUSPEND entry and adds
___kvm_hyp_init_hvhe_resume() to skip the second EL2 setup pass in
___kvm_hyp_init().

> diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-init.S b/arch/arm64/kvm/hyp/nvhe=
/hyp-init.S
> index 49127e03cf93e..318598e41f3ae 100644
> --- a/arch/arm64/kvm/hyp/nvhe/hyp-init.S
> +++ b/arch/arm64/kvm/hyp/nvhe/hyp-init.S

[ ... ]

> @@ -170,6 +170,23 @@ alternative_else_nop_endif
>  	ret
>  SYM_CODE_END(___kvm_hyp_init)
> =20
> +/*
> + * Same as ___kvm_hyp_init, for a CPU whose __kvm_init_el2_state() alrea=
dy ran
> + * with HCR_EL2.E2H set. The hVHE replay is not needed.
> + */
> +SYM_CODE_START_LOCAL(___kvm_hyp_init_hvhe_resume)
> +	ldr	x1, [x0, #NVHE_INIT_STACK_HYP_VA]
> +	mov	sp, x1
> +
> +	ldr	x1, [x0, #NVHE_INIT_MAIR_EL2]
> +	msr	mair_el2, x1
> +
> +	ldr	x1, [x0, #NVHE_INIT_HCR_EL2]
> +	msr_hcr_el2 x1
> +
> +	b	.Lhyp_init_after_replay
> +SYM_CODE_END(___kvm_hyp_init_hvhe_resume)

[Severity: Low]
Is ___kvm_hyp_init_hvhe_resume() needed here?  It duplicates the prologue of
___kvm_hyp_init() verbatim inside the single-page .hyp.idmap.text section
(enforced by vmlinux.lds.S) and branches across function boundaries into
.Lhyp_init_after_replay.

Reading the previous hcr_el2 into x2 before msr_hcr_el2 x1 in
___kvm_hyp_init() and only replaying when HCR_EL2.E2H transitions from 0 to
1 (e.g. via bic x2, x1, x2) would let both paths share ___kvm_hyp_init() and
avoid the duplicate code.

[ ... ]

> @@ -197,6 +214,26 @@ SYM_INNER_LABEL(__kvm_hyp_init_cpu, SYM_L_LOCAL)
> =20
>  	msr	SPsel, #1			// We want to use SP_EL2
> =20
> +	/*
> +	 * On a hVHE system E2H must be set before running
> +	 * __kvm_init_el2_state(), or the replay in ___kvm_hyp_init() is needed.
> +	 * The init params already tell whether this is hVHE, so use them
> +	 * instead of probing the CPU.
> +	 */
> +	ldr	x1, [x28, #NVHE_INIT_HCR_EL2]
> +	mov	x0, #HCR_EL2_E2H
> +	tst	x1, x0
> +	b.eq	.Lhyp_init_cpu_nvhe
> +
> +	msr_hcr_el2 x0
> +	bl	__kvm_init_el2_state
> +
> +	/* Enable MMU, set vectors and stack. */
> +	mov	x0, x28
> +	bl	___kvm_hyp_init_hvhe_resume	// Clobbers x0..x2
> +	b	.Lhyp_init_cpu_leave

[Severity: High]
Does this leave host GCSCR_EL1 uninitialized on hVHE systems with FEAT_GCS
and FEAT_E2H0?

finalise_el2_state in arch/arm64/include/asm/el2_setup.h clears
SYS_GCSCR_EL1 unconditionally without checking HCR_EL2.E2H or writing
SYS_GCSCR_EL12:

arch/arm64/include/asm/el2_setup.h:finalise_el2_state {
    ...
	msr_s	SYS_GCSCR_EL1, xzr
	msr_s	SYS_GCSCRE0_EL1, xzr
    ...
}

When HCR_EL2.E2H is set, writing SYS_GCSCR_EL1 from EL2 redirects to
GCSCR_EL2 instead of host EL1's GCSCR_EL1.  Previously, the first E2H=3D0 p=
ass
cleared host GCSCR_EL1 and the replay cleared GCSCR_EL2.

With only the E2H=3D1 pass left, PSCI CPU_ON or deep CPU_SUSPEND returns to
host EL1 with HCRX_EL2.GCSEn enabled and GCSCR_EL1 still in its unknown
reset or firmware state (neither __kvm_host_psci_cpu_entry() nor
cpu_do_resume() initializes it), risking immediate faults on host EL1
function calls or returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230085532epcms=
1p2dca588f65dfbb082cfc662187a816715@epcms1p2?part=3D1
