Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015231;
	b=ar91GQf7gGB61yQjD0jYRRoYWfKHsAwj6m2IZVHyDKpnys8BDXVyalpS3nmpGg4pCDB5
	 SzQ3ljG1MRZ1YGY1b13/58sQGF8YdWPvE81WNR/tXpLs1XV8jewV03kcvCUc35LD5mnEy
	 FT1E3Gpiyowc1E876Ae10aEmwzspTkM8tZf8VfFiTR1hVbqv+alYC9I4gA88yjh4/j4/5
	 rhaW+ogEzZ3MJspOj/qf4NNJQZjYy2Tif6hy7qNmcjJCGR5AxMY0gTGWq3rac8UWSe7Po
	 H1JBJ7L39U2YM5ssSCr4LOQCvKRz0b4GXdyDZS6mGtNPyXOmYoBgvP6hALFgPEnH6wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zjiDOatGIt9vNe58wtreqZKI9Heb8nSjhc+6wqVSwvg=;
	b=qAhzp+bgo7LC9ttRY4toxRdY23VBUZ6Iqq3QWWb/5rVtkMnMhnjQfEfrR3NbmZCPIxuG
	 0RnAH9iqvyNI3nfXeHeabz4OskaFWb1vDN6I3rzhEv3G1m7FbmWOhNmINvn0aW3Ck2YXi
	 cViRxMAIsTp7decn7GgNGYykFUPYpc0snP8A2y5nZkOwsBbXSBThb25/IhDrKFgpputGs
	 L7BeS4DGw+6KzQq642ER0rZ9TYtJyOWetfwKGDxdXlkniq60bqkdVf2mftGvzJuswF4l6
	 VLnLJFYOjIEKpzOGakrChCH7ErYiMineT8RcATOi9PR+RzV+An0n/HTZ5O9bIIh/TYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTMQZZtM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03AF606A31A;
	Fri, 11 Dec 2026 18:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTMQZZtM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 019E71F01562;
	Fri, 11 Dec 2026 18:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015231;
	bh=zjiDOatGIt9vNe58wtreqZKI9Heb8nSjhc+6wqVSwvg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gTMQZZtMIAi4ldxl+BOxkT9fb0NJpWyIPV+MAambto4z7EcukCSYsC8JdFBTwXSE3
	 FW+dFzy4nfcmUBz9S5sf3Br2Wye/H074VPhKlpYaRda+pJX8tWFVtTVFDMX02eKY+9
	 zLixkKWkgfO9nzxsrLtVzHu4FrD6Ug36uYkx9cHa8EysyjrLt9FR6T25BYMZh25aBl
	 sSHu9V4oFPYPFYx9qffcvlqTjYriylSuQ8aa+Mq+jeovFl0iEUwZSZ5Jv8NU5UdKJP
	 V7xesxn2OtKrgCbTbw2lr63N7xnS/q2tkH0X/8adTKQ+41CG6AvDiPlxHA5mMwRkQu
	 WyV9GwLamMVoQ==
Message-ID: <sashiko-outbox-264339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 16/31] KVM: arm64: Enforce PMU event filter at
 vcpu_load()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-17-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-17-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 18:53:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: access_mdcr() leaves emulated PMU perf_event
  filters stale
- [Low] KVM: arm64: MDCR_EL2.HPMD and PMCCNTR_EL0 in
  kvm_pmc_counts_at_el2()
- [Low] KVM: arm64: verify HDFGWTR_EL2 traps indirect PMXEVTYPER_EL0
  writes
--

commit c0d8f160f36a357d4b46ea8dc153a966be130e04
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Enforce PMU event filter at vcpu_load()

This commit enforces the KVM PMU event filter in hardware for Partitioned
PMU on vCPU load and trapped event-type register writes, and updates
kvm_pmc_counts_at_el2() to check MDCR_EL2.HCCD for PMCCNTR_EL0.

> diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
> index 30aa8c628b811..f941f1d377d6f 100644
> --- a/arch/arm64/kvm/pmu-direct.c
> +++ b/arch/arm64/kvm/pmu-direct.c

[ ... ]

> @@ -304,6 +363,7 @@ void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, =
unsigned int reg,
>  		if (reg =3D=3D PMCCFILTR_EL0)
>  			mask &=3D ~kvm_pmu_event_mask(vcpu->kvm);
>  		__vcpu_assign_sys_reg(vcpu, reg, val & mask);
> +		kvm_pmu_apply_single_event_filter(vcpu, reg - PMEVTYPER0_EL0);
>  		break;

[Severity: Low]
This rests on an ARM64 architectural detail that could not be confirmed
from the kernel source: when MDCR_EL2.TPM is cleared on a FEAT_FGT host
with HDFGWTR_EL2 setting PMEVTYPERn_EL0 and PMCCFILTR_EL0 but not
PMSELR_EL0, can an indirect PMXEVTYPER_EL0 write bypass trapping?

On FEAT_FGT hosts with a Partitioned PMU, kvm_arm_setup_mdcr_el2() clears
MDCR_EL2_TPM and __compute_hdfgwtr() relies on HDFGWTR_EL2_PMEVTYPERn_EL0
and HDFGWTR_EL2_PMCCFILTR_EL0 to trap event-type writes into
kvm_pmu_direct_reg_write().

If indirect PMXEVTYPER_EL0 (or AArch32 PMXEVTYPER) writes do not trap
under those bits, a guest could write PMSELR_EL0 and PMXEVTYPER_EL0
directly in hardware, bypassing vcpu->kvm->arch.pmu_filter and the
clearing of ARMV8_PMU_INCLUDE_EL2 until the next kvm_pmu_load().

[ ... ]

> diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
> index 29e65a314a8a5..8d8cfc71408db 100644
> --- a/arch/arm64/kvm/pmu.c
> +++ b/arch/arm64/kvm/pmu.c
> @@ -970,8 +970,13 @@ bool kvm_pmc_counts_at_el2(struct kvm_pmc *pmc)
>  	struct kvm_vcpu *vcpu =3D kvm_pmc_to_vcpu(pmc);
>  	u64 mdcr =3D __vcpu_sys_reg(vcpu, MDCR_EL2);
> =20
> -	if (!kvm_pmu_counter_is_hyp(vcpu, pmc->idx) && (mdcr & MDCR_EL2_HPMD))
> +	if (pmc->idx =3D=3D ARMV8_PMU_CYCLE_IDX) {
> +		if (mdcr & MDCR_EL2_HCCD)
> +			return false;
> +	} else if (!kvm_pmu_counter_is_hyp(vcpu, pmc->idx) &&
> +		   (mdcr & MDCR_EL2_HPMD)) {
>  		return false;
> +	}
> =20
>  	return kvm_pmc_read_evtreg(pmc) & ARMV8_PMU_INCLUDE_EL2;
>  }

[Severity: Medium]
Does honoring MDCR_EL2.HCCD here leave emulated PMU perf_event filters
stale when a nested hypervisor toggles MDCR_EL2.HCCD?

kvm_pmc_counts_at_el2() is shared with arch/arm64/kvm/pmu-emul.c, but
access_mdcr() in arch/arm64/kvm/sys_regs.c only requests
KVM_REQ_RELOAD_PMU on MDCR_EL2_HPME changes for emulated PMU, and
kvm_pmc_enable_perf_event() only re-enables an existing perf_event.

If an L1 guest at vEL2 with PMUv3p5 sets PMCCFILTR_EL0 to count EL1 and
EL2 (P=3D0, NSH=3D1) while MDCR_EL2.HCCD=3D1, pmc->perf_event is created wi=
th
attr.exclude_kernel set.  Clearing MDCR_EL2.HCCD does not recreate it, so
PMCCNTR_EL0 still does not count in vEL2.

On a subsequent ERET to L2, kvm_pmu_nested_transition() then sees
kvm_pmc_counts_at_el1(pmc) =3D=3D kvm_pmc_counts_at_el2(pmc) and skips
recreating pmc->perf_event, leaving L2 EL1 cycle counting disabled as
well.

Commit "KVM: arm64: Implement lazy PMU context swaps" updates
access_mdcr() to reload on MDCR_EL2.HCCD changes for Partitioned PMU, but
leaves the emulated PMU path unchanged.

[Severity: Low]
This rests on an ARM64 architectural detail that could not be confirmed
from the kernel source: does MDCR_EL2.HPMD also prohibit PMCCNTR_EL0 from
counting at EL2, either unconditionally or when FEAT_PMUv3p5 and
MDCR_EL2.HCCD are not implemented?

mdcr_el2_feat_map in arch/arm64/kvm/config.c exposes MDCR_EL2_HPMD from
PMUv3p1 while MDCR_EL2_HCCD is only exposed from PMUv3p5, leaving HCCD
RES0 on PMUv3p1-PMUv3p4 guests.

If MDCR_EL2.HPMD also applies to PMCCNTR_EL0, skipping the MDCR_EL2_HPMD
check for ARMV8_PMU_CYCLE_IDX causes kvm_pmc_counts_at_el2() to return
true when HPMD is 1 and HCCD is 0, allowing PMCCNTR_EL0 to count at vEL2
in both partitioned and emulated PMU modes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D16
