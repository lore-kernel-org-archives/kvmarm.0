Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611592;
	b=OCtasizBncDpUQEVw+N3GqwdqmSaJ/YefLbovNxDuexm1qM3FLPqusr+dNF9xI+DErSJ
	 bduvAz0dKXd3LjBhlJPQ7d9eB7W2AONtMgxSppVIfFstS9XkSsnLLSaRlyNspvxWWyo3J
	 MZ40oZemckoUeYn1Dv/pgFRpNlw4IKQ3DszM4x7eGvTGdRNEWKNwA31wZD5Take1hmS0j
	 5038O6gp81juLUe9D0VjmMKH2KGOXgUohcOmB3C0P+mvy6w60cl45P18YKdvdA7e7jJlC
	 KXfTiWD1SefBDBCtUuwimu17UgIiXXc12PWuHT7Kkr1qG2XXC6Nt99EUeCaevx7GM1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611592;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vY6bPxiYG6jV/5jz5qZvESg8LVVwGqK8ZaKKUERGvmQ=;
	b=dKKv630bnsZQsM16Hqum5hZdqUVPpYUElPVaYTK68IdusXUv47viK3FVW3AoRn8u4W1V
	 FUDUtR2Lw8SRrHjzl4ABRHsFAPCYSpHSCr6CdreYTzp2XRXhff8Z6eMaam2MdzfT8k0mX
	 055euDfwJnUy1T78C3yYcQL633oEihGhSjf3t+i+l77Pty3WIROkrPuGgmWBX80/CpO3l
	 rnjOrlB/aIK4zgolwxh4yJp3k0bMSX2/w6izdrSbF85CQp250d8+RpePChrWSE68nzF5F
	 zLAIneSPxdxhBFQh9yj7Ta5axDtz5OZuoQl/q4Dlqo7D70HODAsHqep/hbGPmbpyPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZV+KG4d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9912F606A32D
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 16:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZV+KG4d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 126C61F000DB;
	Fri, 18 Dec 2026 16:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611592;
	bh=vY6bPxiYG6jV/5jz5qZvESg8LVVwGqK8ZaKKUERGvmQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IZV+KG4d4WLp5o15uOqD53wtFY/5p+O0DPTaoRr08ixHoRqzbIBkrcx8HLdPtf+nQ
	 tNVkeU8+wTiGuujVQhpab2Fpq/H/qgLg1eKEZOk+WUzPkare/JmiNaQgN9aNuurgV6
	 c+O8hsUF+D2WeqC4o3rHdaKdGj3XeCxKEDtP/yLFHc4pGtBP8uUxUEV8NPUab5/opp
	 q18tp4sCthO31G5maHE1GugboruUG07AYgtCGfWBcmv/p2TZTWM1chpkhhdXyrzKEM
	 hbuDuvYzQl63k+IIQTXZsK7j05b1Q8cqEfUsgJkJ9x7JJilW64dhioxJ5qZaZWPsCe
	 GWTOa5NagMneQ==
Message-ID: <sashiko-outbox-278177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] KVM: arm64: nv: Sanitize CPTR_EL2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kajetan Puchalski" <kajetan.puchalski@arm.com>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261218161620.1059050-2-kajetan.puchalski@arm.com>
References: <20261218161620.1059050-2-kajetan.puchalski@arm.com>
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
Date: Fri, 18 Dec 2026 16:33:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] KVM: arm64: nv: undefined FEAT_SVE macro breaks config.c
  compilation
- [High] KVM: arm64: nv: handle_sve() forwards EC_SVE to vEL2 when SVE
  is unexposed
- [Low] KVM: arm64: nv: unconfirmed RESx status of CPTR_EL2 TFP/FPEN
  without FP
--

commit 9b19517cba02d7a6176a93d58fee4ed1f52b32f9
Author: Kajetan Puchalski <kajetan.puchalski@arm.com>

KVM: arm64: nv: Sanitize CPTR_EL2

This commit moves CPTR_EL2 into the sanitised system register range,
defines feature maps for its VHE and nVHE layouts, and applies the
resulting RES0/RES1 masks in the vcpu_read_sys_reg() and
vcpu_write_sys_reg() fast paths.

> diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
> index adaf26ab93b85..f7a07119e481e 100644
> --- a/arch/arm64/kvm/config.c
> +++ b/arch/arm64/kvm/config.c
> @@ -1295,6 +1295,33 @@ static const struct reg_bits_to_feat_map mdcr_el2_=
feat_map[] =3D {
>  static const DECLARE_FEAT_MAP(mdcr_el2_desc, MDCR_EL2,
>  			      mdcr_el2_feat_map, FEAT_AA64EL2);
> =20
> +static const struct reg_bits_to_feat_map vhe_cptr_el2_feat_map[] =3D {
> +	NEEDS_FEAT(CPTR_EL2_TCPAC | CPACR_EL1_FPEN, FEAT_AA64EL2),

[Severity: Low]
This question rests on an architecture detail that could not be confirmed
from the kernel source: when neither FEAT_FP nor FEAT_AdvSIMD is
implemented on the system, are CPTR_EL2.FPEN (when E2H=3D1) and CPTR_EL2.TFP
(when E2H=3D0) architecturally fixed as RES0/RES1 rather than writable?

If so, gating CPACR_EL1_FPEN here and CPTR_EL2_TFP in cptr_el2_feat_map[]
only on FEAT_AA64EL2 lets an NV guest on a non-FP/AdvSIMD host write
non-RESx values to them (and sanitising them to trap-enabled values would
also require gating kvm_handle_fpasimd() on system_supports_fpsimd()).

> +	NEEDS_FEAT(CPTR_EL2_TAM, FEAT_AMUv1),
> +	NEEDS_FEAT(CPACR_EL1_E0POE, FEAT_S1POE),
> +	NEEDS_FEAT(CPACR_EL1_TTA, FEAT_TRC_SR),
> +	NEEDS_FEAT(CPACR_EL1_SMEN, FEAT_SME),
> +	NEEDS_FEAT(CPACR_EL1_ZEN, FEAT_SVE),

[Severity: High]
Is FEAT_SVE defined anywhere?

Unlike the other FEAT_* triples in arch/arm64/kvm/config.c, FEAT_SVE is
not defined in this file or any header, so NEEDS_FEAT() and
NEEDS_FEAT_FLAG() (also in cptr_el2_feat_map[] below) expand via
__NEEDS_FEAT_1() to .match =3D (FEAT_SVE) and fail to compile.

Defining FEAT_SVE alongside the other FEAT_* macros (for example, as
ID_AA64PFR0_EL1, SVE, IMP) would fix the build.

> +	FORCE_RES0(CPTR_VHE_EL2_RES0),
> +	FORCE_RES1(CPTR_VHE_EL2_RES1),
> +};
> +
> +static const DECLARE_FEAT_MAP(vhe_cptr_el2_desc, CPTR_VHE_EL2,
> +			      vhe_cptr_el2_feat_map, FEAT_AA64EL2);
> +
> +static const struct reg_bits_to_feat_map cptr_el2_feat_map[] =3D {
> +	NEEDS_FEAT(CPTR_EL2_TCPAC | CPTR_EL2_TFP, FEAT_AA64EL2),
> +	NEEDS_FEAT(CPTR_EL2_TAM, FEAT_AMUv1),
> +	NEEDS_FEAT(CPTR_EL2_TTA, FEAT_TRC_SR),
> +	NEEDS_FEAT_FLAG(CPTR_EL2_TSM, AS_RES1, FEAT_SME),
> +	NEEDS_FEAT_FLAG(CPTR_EL2_TZ, AS_RES1, FEAT_SVE),

[Severity: High]
Can forcing CPTR_EL2.TZ to RES1 here (and CPACR_EL1_ZEN to RES0 in
vhe_cptr_el2_feat_map[]) cause handle_sve() to forward ESR_ELx_EC_SVE to
vEL2 when SVE is not exposed to the guest?

Unlike CPTR_EL2.TAM, TZ=3D1 (which translate_cptr_el2_to_cpacr_el1() maps to
ZEN=3D0b00) and ZEN=3D0b00 have trap-enabled polarity, so
____cptr_xen_trap_enabled() unconditionally returns true.

On an SVE-capable host running an NV guest without KVM_ARM_VCPU_SVE, an SVE
instruction exits to handle_sve(), which calls
guest_hyp_sve_traps_enabled() without checking vcpu_has_sve(vcpu).

handle_sve() then injects ESR_ELx_EC_SVE into vEL2 instead of UNDEF,
regressing nVHE NV guests (where TZ previously reset to 0) and leaking host
SVE presence.  Gating trap forwarding in handle_sve() or
guest_hyp_sve_traps_enabled() on vcpu_has_sve(vcpu) should prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218161620.1059=
050-2-kajetan.puchalski@arm.com?part=3D1
