Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527129;
	b=JHxh4ebGM7T7HbBYXEvnagDFQzkVBE2PjzMr9opZx518m7yiE2WthXN2nJk3SP33TYF6
	 Qo905sT46ve8QgiMmiLiGEFkmwxYAa2pw3ozRL0yRshrXslA70YHSzMP2OjHKIdwmsnMr
	 rpQbaIsMGWgwSs8wl9OHuJeU6Vz9W2kPA64akF9wsygkYCg8o2ZpJqb+o2i/ugvb0h65O
	 j1H3u69Q6zT/1YxDeweLElsCFnCUqB1GaI512+GNcUInspLRlwJVyc/vsyVRWWfVKP7jb
	 4U5LyZlCcL+5S8gXiNJyhP5mBBF6jvjnsUw9H04LsH78aWUrrEkJrPPtFg3u9we67oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WO685bpIocra6qJjdtXJ2rVh76y++mFsUcIjMX94NlU=;
	b=FUFbVQeBUeZoPiAJgqma3BagUKyo7xqi8NQ9GLB8hJs7e1DH/bIwgsEJZZhFhGTPwfol
	 AVq89K4Y3Kkcfo/NlWx/YOs+2ok06fMBcTgxNi7MPDYZjSe1RKJ17Sep9KD5si4oofPN/
	 E8rQ9smP9TEVOQOHIhBJkA7Y9zBpjsYmc2Uru0b7EgsFD9OVXu6I5nYy+HN77tz4k0gcm
	 TgovJom8yPvprxQEeY+HaqoHViBhav+ei79gHvEuwpCxcxJhIZP+dSz2hTJmJ2ktx5jX5
	 Qh5i8vz50X1+Ich+qzSArbgdp6vD2sIL0Hf+/+7BEy2nRD87QeNnlXBHQm3dZGfmAUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOOb11Ke;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05F3606A323
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 17:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOOb11Ke
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23D631F000D9;
	Thu, 17 Dec 2026 17:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527129;
	bh=WO685bpIocra6qJjdtXJ2rVh76y++mFsUcIjMX94NlU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DOOb11Kez5VPEgynvy+PnV4MeFWQJSlz0v+tx8N/NhSpYUG3AFRwdmbiBUgmXRr1r
	 m+UDmZbKJt3ze3FRu40E1zNUxACU+i4xHuHKFrLXH8rkAV+FG40fxWIeFGYh+UU8ZD
	 P+Dq79DQ6OD8JruYkQvDH/sC5m6LYVl4GtHHSDPtAQjR9Vq4dtvLVzsckdhlBEbIRK
	 uThne4GGyCsvyovtjUgeYqsVQLTK6R4jk6CjfEaSNUh63XQZCmH7Lp6D0798FcocSj
	 oq4jbNi1o6Tmtll5LkO0693qbenalKEM75YeVbJKdb4b25Kl0XOHumIa39GOgeU2oB
	 19fSdvz/6GEDg==
Message-ID: <sashiko-outbox-275728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: arm64: nv: Sanitize CPTR_EL2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kajetan Puchalski" <kajetan.puchalski@arm.com>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261217164615.1019886-2-kajetan.puchalski@arm.com>
References: <20261217164615.1019886-2-kajetan.puchalski@arm.com>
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
Date: Thu, 17 Dec 2026 17:05:28 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] KVM: arm64: nv: handle_sve() forwards EC_SVE to vEL2 when SVE
  is unexposed
- [Medium] KVM: arm64: nv: vcpu_read_sys_reg() returns unsanitised
  CPTR_EL2 under NV2p1
- [Low] KVM: arm64: nv: CPTR_EL2 in get_reg_fixed_bits() bypasses
  check_feature_map()
- [Low] KVM: arm64: nv: architectural RESx polarity of CPTR_EL2 TFP/FPEN
  without FP
--

commit 9e8a9c3c81f6cb81fa256eb76f19d6b5b48fd414
Author: Kajetan Puchalski <kajetan.puchalski@arm.com>

KVM: arm64: nv: Sanitize CPTR_EL2

This commit moves CPTR_EL2 into the sanitised system register range, defines
its RES0 and RES1 masks for both nVHE and VHE layouts in
get_reg_fixed_bits(), and applies those masks on the CPTR_EL2 write path in
vcpu_write_sys_reg().

> diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
> index e51be90a20bf1..e4ff0a0b73d81 100644
> --- a/arch/arm64/kvm/config.c
> +++ b/arch/arm64/kvm/config.c
> @@ -1838,6 +1838,26 @@ struct resx get_reg_fixed_bits(struct kvm *kvm, en=
um vcpu_sysreg reg)
>  	case ICH_HFGITR_EL2:
>  		resx =3D compute_reg_resx_bits(kvm, &ich_hfgitr_desc, 0, 0);
>  		break;
> +	case CPTR_EL2:
> +		if (kvm_has_feat(kvm, FEAT_E2H0)) {
> +			resx =3D (struct resx) {
> +				.res0 =3D CPTR_NVHE_EL2_RES0 | CPTR_EL2_TAM |
> +					CPTR_EL2_TTA,
> +				.res1 =3D CPTR_NVHE_EL2_RES1 | CPTR_EL2_TSM,
> +			};
> +			if (!kvm_has_feat(kvm, FEAT_SVE))
> +				resx.res1 |=3D CPTR_EL2_TZ;
> +		} else {
> +			resx =3D (struct resx) {
> +				.res0 =3D CPTR_VHE_EL2_RES0 | CPTR_EL2_TAM |
> +					CPACR_EL1_TTA | CPACR_EL1_SMEN,
> +			};
> +			if (!kvm_has_feat(kvm, FEAT_SVE))
> +				resx.res0 |=3D CPACR_EL1_ZEN;

[Severity: High]
Does forcing CPTR_EL2_TZ to RES1 and CPACR_EL1_ZEN to RES0 when FEAT_SVE is
unexposed cause handle_sve() to forward ESR_ELx_EC_SVE to vEL2 instead of
injecting an undefined instruction exception?

Unlike CPTR_EL2.TAM, ZEN =3D=3D 0b00 (which translate_cptr_el2_to_cpacr_el1=
()
produces when TZ =3D=3D 1) enables traps in ____cptr_xen_trap_enabled().
Because handle_sve() does not check vcpu_has_sve(vcpu), an SVE instruction
in a non-SVE nested guest now always injects ESR_ELx_EC_SVE into vEL2.

Gating the forwarding check in handle_sve() or guest_hyp_sve_traps_enabled()
on vcpu_has_sve(vcpu) would keep these traps injecting UNDEF when SVE is not
exposed.

> +			if (!kvm_has_feat(kvm, FEAT_S1POE))
> +				resx.res0 |=3D CPACR_EL1_E0POE;
> +		}
> +		break;

[Severity: Low]
Could CPTR_EL2 be described with DECLARE_FEAT_MAP and compute_reg_resx_bits=
()
like the other registers in get_reg_fixed_bits() (including dual-layout
TCR_EL2)?

Building struct resx manually skips the boot-time 64-bit completeness check
in check_feature_map() and hardcodes TAM, TTA, and TSM/SMEN instead of tying
them to the existing FEAT_AMUv1, FEAT_TRC_SR, and FEAT_SME macros, which
could silently go stale if KVM later exposes those features to NV guests.

[Severity: Low]
This question rests on an ARM architecture detail this review could not
confirm: when neither FEAT_FP nor FEAT_AdvSIMD is implemented, are
CPTR_EL2.TFP (when E2H=3D0) and CPTR_EL2.FPEN (when E2H=3D1) architecturally
fixed as RES1/RES0 rather than writable?

If so, get_reg_fixed_bits() leaves CPTR_EL2_TFP and CPACR_EL1_FPEN
writable on hosts without FP/AdvSIMD instead of sanitising them (which
would also require kvm_handle_fpasimd() to gate
guest_hyp_fpsimd_traps_enabled() on system_supports_fpsimd()).

[ ... ]

> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index 5ca7326079919..fd5dcd213e993 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c
> @@ -397,6 +397,7 @@ void vcpu_write_sys_reg(struct kvm_vcpu *vcpu, u64 va=
l, enum vcpu_sysreg reg)
>  			write_sysreg_el1(val, SYS_CNTKCTL);
>  			break;
>  		case CPTR_EL2:
> +			val =3D kvm_vcpu_apply_reg_masks(vcpu, CPTR_EL2, val);
>  			write_sysreg_el1(val, SYS_CPACR);
>  			break;
>  		default:

[Severity: Medium]
Should vcpu_read_sys_reg() also apply kvm_vcpu_apply_reg_masks() on the
SR_LOC_SPECIAL CPTR_EL2 read path?

On an ARM64_HAS_NV2P1 host, __activate_cptr_traps_vhe() does not set
CPTR_EL2_TCPAC for a VHE nested guest at vEL2, so guest writes to CPACR_EL1
update hardware SYS_CPACR_EL12 directly and can retain host feature bits
that KVM hides from the guest.

While SYSREGS_ON_CPU is set, vcpu_read_sys_reg() returns raw
read_sysreg_el1(SYS_CPACR) without masking, exposing unsanitised bits and
disagreeing with the masked value saved by __sysreg_save_vel2_state().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217164615.1019=
886-2-kajetan.puchalski@arm.com?part=3D1
