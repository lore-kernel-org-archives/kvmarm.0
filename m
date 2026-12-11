Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015613;
	b=jwTfAXX+DiwzfWv5Zrkq5tg6smxr6MHSBvSQrXUHvpAtW8/Uzq8iqZaAzx1w7Imp5i+/
	 OK/FGOZFusk/anzp9JDQFEEL1vWmaqQbHjqZofYdTiJ9HxE7JOAFV392XFBsMAV8oGbL0
	 tojipJAzsRj3VWsRCpI2ZAlLevZwlPiPbbiFbLUrx+pHqup2SSbf4GCtYGkS4kk/m10di
	 kup0CptvrpL4GgpngcfhuI9pPSbsa8hFUcRjGNktsKOXUuMkHCAnKdJ/weQ/7kVjZ11+u
	 erAVnWQ7B3GqvXdCqc5MUt4ggAmxJbeA6n74/GU2nwyqw0rBbL7yFg802L4IbhhFKGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OKGLxFD+7jxEwBcWGS2GytVg5qkyT/QW4H1XzXgnp2o=;
	b=0veV2KcyfYZerMb0kIxH+McBIxPZ3nlCh5A+gNChKgu+k1R35I72Qqk54NNJNyddfAhF
	 CYzOx91TTLpMVbhxtvR+ZOY3WeHbpHqwQjfYYh4WJE/ZE9LOxeF3ZMmWaZKGalsDNWQlP
	 3d7WIwpq+xCw0PBZZqbDnJ/xdJWvphU3oVrvN2f5wvkdUhFeiQqD0C5dH6bYFfExaWotJ
	 9gkyS14zs3UHh54cXiUKa/qUxEITm5d/HXQfQHbg1I0mWKdgaFlamWV1g8n2Cp9XcHCMw
	 b8KyNluDnVKgN1ipwO3eQa2PPjoOv07Q6Du7Nw/0FwEJ1SYLl1vdKrMvTXOS9ROxbaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jR3ickvN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B0C606A31A;
	Fri, 11 Dec 2026 19:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jR3ickvN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BC2C1F01563;
	Fri, 11 Dec 2026 19:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015613;
	bh=OKGLxFD+7jxEwBcWGS2GytVg5qkyT/QW4H1XzXgnp2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jR3ickvN3S8IC+HL7BLxppbQZuBLNUtdFFusGXh/4yJI01ocF9xxqjIK4WmoOE9pC
	 ovDS7ON0q7UdceNB5wrbEQiRwnz7fX7UKUsu3qykpzFspYGyzkx1z1eY5bilS+dSzS
	 SVLgfvwsZVtX94SgESU97Ma5DDewq0ej/ej/9PEfsHcAI9/woFKhJVd4Bni6rYWZB6
	 w9ZOfjwLwXQ9vSEezXiXNiwySR9JpVwdNKiyzV+aPaBWaT35ry41oG3er2e8hf3xbU
	 yiNC4KguDbUCGT6l0lHh1sv99wdtKUEebsrU6Cli/QL0n8dtmTH5RO2VHG/jdLnkq7
	 glDzo1XLXgDcQ==
Message-ID: <sashiko-outbox-264352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 27/31] KVM: arm64: Forward FGT traps for
 PMXEVTYPER_EL0 and PMXEVCNTR_EL0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-28-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-28-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 19:00:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: arm64: unconfirmed FGT rule for PMXEVCNTR_EL0 when
  PMSELR_EL0.SEL =3D=3D 31
- [Low] KVM: arm64: missing Fixes trailer for commit d0be0b2ede13
--

commit 1aa3263b646a68cb7bcd69dd5bbfec945a849338
Author: Colton Lewis <coltonlewis@google.com>

> KVM: arm64: Forward FGT traps for PMXEVTYPER_EL0 and PMXEVCNTR_EL0
>
> When an L1 hypervisor runs a nested L2 guest with a Partitioned PMU
> (vMDCR_EL2.TPM =3D=3D 0), L1 relies on fine-grained traps in HDFGRTR_EL2 =
and
> HDFGWTR_EL2 (PMEVTYPERn_EL0, PMCCFILTR_EL0, and PMEVCNTRn_EL0) rather
> than coarse-grained MDCR_EL2.TPM traps.
>
> Add SYS_PMXEVTYPER_EL0 and SYS_PMXEVCNTR_EL0 to encoding_to_fgt[] in
> arch/arm64/kvm/emulate-nested.c so L0 forwards fine-grained traps on
> selector-indexed PMU accesses to L1, using PMSELR_SEL to check
> HDFG{R,W}TR_EL2.PMCCFILTR_EL0 when PMSELR_EL0.SEL =3D=3D 31 and
> HDFG{R,W}TR_EL2.PMEVTYPERn_EL0 otherwise.
>
> Tested-by: James Clark <james.clark@linaro.org>
> Signed-off-by: Colton Lewis <coltonlewis@google.com>

[Severity: Low]
This fixes an omission in commit d0be0b2ede13 ("KVM: arm64: nv: Add trap
forwarding for HDFGxTR_EL2"), which added HDFGRTR_EL2/HDFGWTR_EL2 entries
for the other PMU registers but left out SYS_PMXEVTYPER_EL0 and
SYS_PMXEVCNTR_EL0.  Should this include:

  Fixes: d0be0b2ede13 ("KVM: arm64: nv: Add trap forwarding for HDFGxTR_EL2=
")

> diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nes=
ted.c
> index 5fa2570db639b..bd353aa2d0f18 100644
> --- a/arch/arm64/kvm/emulate-nested.c
> +++ b/arch/arm64/kvm/emulate-nested.c

[ ... ]

> @@ -1875,6 +1876,8 @@ static const struct encoding_to_trap_config encodin=
g_to_fgt[] __initconst =3D {
>  	SR_FGT(SYS_PMCNTENSET_EL0, 	HDFGRTR, PMCNTEN, 1),
>  	SR_FGT(SYS_PMCCNTR_EL0, 	HDFGRTR, PMCCNTR_EL0, 1),
>  	SR_FGT(SYS_PMCCFILTR_EL0, 	HDFGRTR, PMCCFILTR_EL0, 1),
> +	SR_FGF(SYS_PMXEVTYPER_EL0,	HDFGRTR, PMEVTYPERn_EL0, 1, PMSELR_SEL),
> +	SR_FGT(SYS_PMXEVCNTR_EL0,	HDFGRTR, PMEVCNTRn_EL0, 1),

[Severity: Low]
When PMSELR_EL0.SEL =3D=3D 31 and HDFG{R,W}TR_EL2.PMEVCNTRn_EL0 is set, does
the architecture avoid taking an EL2 fine-grained trap on PMXEVCNTR_EL0
(for example, taking UNDEF at EL1 or behaving as RAZ/WI locally)?

This rests on an architecture detail that could not be confirmed from the
kernel source, where __activate_traps_common() notes that PMSELR_EL0
selecting the cycle counter can make PMXEVCNTR_EL0 UNDEF at EL1 instead
of trapping to EL2.

If the answer is yes, then whenever L0 intercepts PMXEVCNTR_EL0 with
virtual PMSELR_EL0.SEL =3D=3D 31 and L1 has HDFG{R,W}TR_EL2.PMEVCNTRn_EL0
set, triage_sysreg_trap() will forward the trap to L1 instead of handling
it locally.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D27
