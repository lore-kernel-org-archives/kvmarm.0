Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015754;
	b=nqGWLpHseffD6284eaC9WfDi2/wCA5hmgaEcH5m3FhF40RHy7aMknfu7NfvCeXnYJYM9
	 ygPHQ0IvFbeCuBY8nMeOsb33z3q6PwcPyQIqGPMjas7ATQ5UzRqFTq985CHhVrRhsID+7
	 5OQbjagq/3FoR/XDwiqNo3ekM97x48KwWy+vH92jPWmZDh2N0FFHP3lLj6pD8o++z1hkq
	 gs0TJtjp2iKvWcybcbxR6unk8rCaTATi7hchyGjUqJIbABCpTOcdpSjXM9B1BoDkQfzBx
	 VsTifQ1iYQ/kFXhaea9cpC5a3jxJAqF6TDFELFqS5qyTiAxNI7S/mMgV8JzgwuTfjXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FoB1UgtJ2HQ+e5QEJlBkmJGyFFuealKJyWsn1cKdlXc=;
	b=CruE8eVFSYNEp4T4qCmCs2t+e09w3yL48F7pf0IimpfgnwGBDmwWLkK2hCJQ4m1XxB9b
	 YnuzO/Ro26RzH6NvlmACKWmT8hzpjp0W6fxBgRz5YsX/IIzsPc4Hk7mItBa1Z2of8RhFn
	 Tir/hVW5gyBrsRHoet6S/Ex0VJYALFLqZ26FD9aPVKmS34ncqnHmpiebZN7GHtOh5DAGJ
	 smp9ITZ+98oFluMjHuFrIvet8SYyH7Crs1d5h7yKAevYexJMkevRkOQ5ETmE7ac3nhvWg
	 O2WYA/QEApPhm+tlixsO547swo1bgAFb4pMApai9EdUu3S7aQnmPs7sTK35BzMSpaww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbGToavA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B844606A31A;
	Fri, 11 Dec 2026 19:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbGToavA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BA7F1F01562;
	Fri, 11 Dec 2026 19:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015753;
	bh=FoB1UgtJ2HQ+e5QEJlBkmJGyFFuealKJyWsn1cKdlXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LbGToavAecrUpLJqAJExYVxCp/YJuE2bxHV4Pk+ynw7nhyOfyGwSZXda56P1R9YkA
	 NEhzDYDY/x4jyCX5PvyKyuzpCk99OQLfmAa7NWoweGfbXLV803Xj4b5Z3IHqD4Y0d5
	 qhmRU/BoFQCd6kPrrXE/68cIz6pI3y+mo1qtY7GsP8xS9H0f7e0kVvUj9pIam9ztUI
	 rF4HWmzJyZ0rx6/19JwoIm8DzoKyqjk3hVqVXDNaU77PB6E8ov7Bz6yF3PsiHqMDdV
	 jlRBL6htJkYrhqw2Qu9G4IET+Mz8ylwiUN5u98uxIqPNPStLWj+GGcjnsg4LyFwu9E
	 mCJPfKR/kUtlA==
Message-ID: <sashiko-outbox-264360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 24/31] KVM: arm64: Multiplex PMCR_EL0.E and
 MDCR_EL2.HPME for sub-partitioned L1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-25-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-25-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 19:02:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: torn two-step PMCR_EL0 update in __kvm_pmu_put()
--

commit 939b24f059772565ecbbf92fc80cff096f4bdf1f
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Multiplex PMCR_EL0.E and MDCR_EL2.HPME for sub-partitioned L1

This commit traps PMCR_EL0 and PMCNTENSET_EL0/PMCNTENCLR_EL0 when a nested
L1 hypervisor sub-partitions its PMU counters, and multiplexes the vPMCR_EL=
0.E
and vMDCR_EL2.HPME enables onto the hardware registers while keeping the
architectural values in sys_regs[].

> diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
> index c3d70fb477d4b..a78add78e6afe 100644
> --- a/arch/arm64/kvm/pmu-direct.c
> +++ b/arch/arm64/kvm/pmu-direct.c

[ ... ]

> @@ -707,12 +786,14 @@ static void __kvm_pmu_put(struct kvm_vcpu *vcpu, bo=
ol release_counters)
>  		write_sysreg(ARMV8_PMU_USERENR_MASK, pmuserenr_el0);
>  	}
> =20
> -	val =3D read_sysreg(pmcr_el0);
> -	pmcr_mask =3D ARMV8_PMU_PMCR_MASK;
> -	if (!kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P5))
> -		pmcr_mask &=3D ~ARMV8_PMU_PMCR_LP;
> -	__vcpu_rmw_sys_reg(vcpu, PMCR_EL0, &=3D, ~ARMV8_PMU_PMCR_MASK);
> -	__vcpu_rmw_sys_reg(vcpu, PMCR_EL0, |=3D, val & pmcr_mask);
> +	if (!vcpu->arch.pmu.multiplex_enables) {
> +		pmcr_mask =3D ARMV8_PMU_PMCR_MASK;
> +		if (!kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P5))
> +			pmcr_mask &=3D ~ARMV8_PMU_PMCR_LP;
> +		val =3D read_sysreg(pmcr_el0);
> +		__vcpu_rmw_sys_reg(vcpu, PMCR_EL0, &=3D, ~ARMV8_PMU_PMCR_MASK);
> +		__vcpu_rmw_sys_reg(vcpu, PMCR_EL0, |=3D, val & pmcr_mask);
> +	}

[Severity: Low]
Can this two-step update to PMCR_EL0 expose a transiently cleared
ARMV8_PMU_PMCR_E to a lockless cross-CPU reader?

When multiplex_enables is false, the first __vcpu_rmw_sys_reg() clears
ARMV8_PMU_PMCR_E with a plain store before the second restores it.  If vCPU=
 0
is preempted after prepare_to_rcuwait() in kvm_vcpu_block(), another vCPU in
kvm_vcpu_on_spin() can sample shadow PMCR_EL0 concurrently:

CPU0 (vCPU 0)                     CPU1
kvm_vcpu_block()
  prepare_to_rcuwait()
  kvm_sched_out()
    ... -> __kvm_pmu_put()
      PMCR_EL0 &=3D ~PMCR_MASK
                                  kvm_vcpu_on_spin()
                                    ... -> kvm_pmu_part_overflow_status()
                                      READ_ONCE(PMCR_EL0)  <-- sees E =3D=
=3D 0
      PMCR_EL0 |=3D val & pmcr_mask

In a VM with a userspace irqchip, this can cause a spurious false negative =
in
directed yield and trigger a KCSAN data race report.  Computing the new val=
ue
locally and publishing it with a single WRITE_ONCE(), as
kvm_pmu_direct_pmcr_write() already does, avoids both the torn state and the
data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D24
