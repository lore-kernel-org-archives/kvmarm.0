Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016064;
	b=DPsnMpVpnANtSzOh3Z5lp1wQVh5BJg/U2K1ZUuZNjlEalAMJoGPNBzkk+MeJ7eOB7RPW
	 NNR5k8LjAV5nxdSX9s+2sLVL0qBYDr7QbB+3Z9Sf3nSypTETjGo8E0GlR0GeEfjbMA3JP
	 TPnfW3BJfYrGBPPd1qFiVrvznIzZoQO5ToBLqPYE/ypfjEoJEpALdZQC9OCrxL4p61H8r
	 Xyfar5CFETlDu09GRTpL6XJgjq984RKHGqswiEj1R/phKvFS3qOoG5ySnafSxWHIGKFHj
	 2dV8qtWhVT1cUuaKy8NPf8HRar5mf/P88hhf9JXgrU/daWTj1UKfbvzWLGnYk6V+NYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l6y20Q3jDG8KRl29MW70qOS7pgg5kCQK6I7tLgCnOo0=;
	b=UWnfNpqPXr8HDsGRhjkcGkhNPU/Na6leZ889m7qiavt8QQj5aMc1iCz0fLl+5kiwHA+t
	 0wSpxucJV0EL0KH5/CWtl+JzdUEa3nE8a+oqMLgTdCbunQN9WSIwa/QdgO03cfHMRW8Lg
	 LJpR6ks90ntzM2/p+UIC0ukE8kGx6FDyejVkrhPemeR7A9rdEZWCETf5cSFOiwyz2b4hz
	 bVXtKAI62UXm8CSwl9D3mT8BXxihDqkvGkotFMR26FhAdOK7fo7UBd3NKK2iinqJ8Mi3D
	 7gkO9pQzZhrTtw1laG2GTsYmsEZ7bXlb1gYCLtLbADGCiJ0k9FHYnubMky8S2xCQHAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPbi9QLL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DCF606A31A;
	Fri, 11 Dec 2026 19:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPbi9QLL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FC4C1F01564;
	Fri, 11 Dec 2026 19:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016063;
	bh=l6y20Q3jDG8KRl29MW70qOS7pgg5kCQK6I7tLgCnOo0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PPbi9QLLQRyWDxoL/r54TfSll6pEMMgt22wApDNv5ecolLCrvk48qlPIP7YBm/Zzq
	 KlnOe+3Exy9Eq+wQ0D1GqpplCkrib43nnnK1KFXbYQQm18VXSsFxDJpX82VEvNXqRD
	 Re3Z2WTkw/fYtRa9KCdboP5i0oZ1R5KDKwzuTPzHSvfHdpL+NslD2zo20Nnw9btsGE
	 rj9QidRcO3mwrWNKrN84LdugOG5XlHjwSdZcoXpBeTuExfnemfwmRGYUIgL3zzW0+r
	 C0A66CckSX4ZyDOBdTDu98HBSUqfXekRFtuqAPTVkoYAAwpZU/3ZkZP4xPi1elqpoE
	 qJuuDbdM2bE5Q==
Message-ID: <sashiko-outbox-264368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 25/31] KVM: arm64: Emulate mismatched LP and HLP
 overflow widths for sub-partitioned L1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-26-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-26-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 19:07:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: arm64: unconditional ovf32_mask counter polling on every
  VM entry/exit
- [Low] KVM: arm64: does forcing PMCR_EL0.LP=3D1 suppress CHAIN for
  ovf32_mask?
- [Low] KVM: arm64: ovf32_offset splits hot struct kvm_pmu fields across
  cachelines
- [Low] KVM: arm64: verify HDFG{R,W}TR_EL2.PMEVCNTRn_EL0 traps
  PMXEVCNTR_EL0
--

commit 9ebbdf67d8d6c5b19c0f09f534a6c2d65157206d
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Emulate mismatched LP and HLP overflow widths for sub-partition=
ed L1

This commit emulates mismatched vPMCR_EL0.LP and vMDCR_EL2.HLP overflow
widths for sub-partitioned L1 guests on FEAT_PMUv3p5 by forcing physical
PMCR_EL0.LP to 1, biasing the 32-bit sub-range counters in hardware, and
trapping PMEVCNTRn_EL0 accesses to translate between biased and
architectural values.

> diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
> index 81769e153dd49..dcaea59642d37 100644
> --- a/arch/arm64/kvm/config.c
> +++ b/arch/arm64/kvm/config.c
> @@ -1910,6 +1910,8 @@ static void __compute_hdfgrtr(struct kvm_vcpu *vcpu)
> =20
>  		if (kvm_pmu_hyp_counter_mask(vcpu))
>  			set |=3D HDFGRTR_EL2_PMCNTEN;
> +		if (kvm_pmu_part_ovf32_mask(vcpu))
> +			set |=3D HDFGRTR_EL2_PMEVCNTRn_EL0;
> =20
>  		*vcpu_fgt(vcpu, HDFGRTR_EL2) |=3D set;
>  	}
> @@ -1932,6 +1934,8 @@ static void __compute_hdfgwtr(struct kvm_vcpu *vcpu)
> =20
>  		if (kvm_pmu_hyp_counter_mask(vcpu))
>  			set |=3D HDFGWTR_EL2_PMCNTEN;
> +		if (kvm_pmu_part_ovf32_mask(vcpu))
> +			set |=3D HDFGWTR_EL2_PMEVCNTRn_EL0;
> =20
>  		*vcpu_fgt(vcpu, HDFGWTR_EL2) |=3D set;
>  	}

[Severity: Low]
This rests on an architecture detail the review could not confirm: when
physical MDCR_EL2.TPM and HDFG{R,W}TR_EL2.PMSELR_EL0 are clear, does
hardware leave indirect PMXEVCNTR_EL0 accesses untrapped even though
HDFG{R,W}TR_EL2.PMEVCNTRn_EL0 is set?

If so, a guest with a non-zero ovf32_mask can select a biased counter via
PMSELR_EL0 and access PMXEVCNTR_EL0 directly, bypassing
kvm_pmu_direct_cntr_read() and kvm_pmu_direct_cntr_write().  Reads would
then observe raw biased hardware values and writes would overwrite the
hardware counter without updating ovf32_offset[idx].

> diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
> index a78add78e6afe..60c3701e38a85 100644
> --- a/arch/arm64/kvm/pmu-direct.c
> +++ b/arch/arm64/kvm/pmu-direct.c

[ ... ]

> @@ -123,12 +161,111 @@ static void kvm_pmu_part_sync_hw_enables(struct kv=
m_vcpu *vcpu)
>  	pmcr &=3D pmcr_mask;
>  	if (mdcr & MDCR_EL2_HPME)
>  		pmcr |=3D ARMV8_PMU_PMCR_E;
> +	if (kvm_has_feat(vcpu->kvm, ID_AA64DFR0_EL1, PMUVer, V3P5)) {
> +		if (ev_mask && !(ev_mask & ~hyp_mask)) {
> +			if (mdcr & MDCR_EL2_HLP)
> +				pmcr |=3D ARMV8_PMU_PMCR_LP;
> +			else
> +				pmcr &=3D ~ARMV8_PMU_PMCR_LP;
> +		} else if (vcpu->arch.pmu.ovf32_mask) {
> +			pmcr |=3D ARMV8_PMU_PMCR_LP;
> +		}
> +	}
> =20
>  	write_sysreg(~cnten & guest_mask, pmcntenclr_el0);
>  	write_sysreg(cnten & guest_mask, pmcntenset_el0);
>  	write_sysreg(pmcr, pmcr_el0);
>  }

[Severity: Low]
This rests on an architecture detail the review could not confirm: when
physical PMCR_EL0.LP is forced to 1 on FEAT_PMUv3p5 hardware, does
hardware suppress generating the CHAIN event (ARMV8_PMUV3_PERFCTR_CHAIN)
on odd counter 2n+1 when even counter 2n below physical MDCR_EL2.HPMN
overflows?

If so, compute_pmceid0() still advertises CHAIN and
kvm_pmu_apply_single_event_filter() allows it in hardware PMEVTYPERn_EL0,
while neither kvm_pmu_part_rebias_single() nor kvm_pmu_drain_pending_ovf()
propagates CHAIN increments to counter idx + 1 in software, so chained odd
counters paired with an even counter in ovf32_mask will silently stop
incrementing.  Even if hardware does generate CHAIN at bit 63 while LP is
1, an even counter in ovf32_mask with PMINTENSET_EL1 clear that wraps more
than once before a guest exit rebiases it will not wrap at bit 63 again
until rebiased.

[ ... ]

> @@ -965,6 +1078,8 @@ bool kvm_pmu_part_overflow_status(struct kvm_vcpu *v=
cpu)
>  		if (kvm_pmu_part_on_cpu(vcpu)) {
>  			local_irq_save(flags);
>  			irqs_saved =3D true;
> +			if (vcpu->arch.pmu.ovf32_mask)
> +				kvm_pmu_part_rebias_ovf32(vcpu);
>  			kvm_pmu_drain_pending_ovf(vcpu);
>  		} else if (running) {
>  			kvm_pmu_drain_pending_ovf(vcpu);

[Severity: Medium]
Does calling kvm_pmu_part_rebias_ovf32() unconditionally here add
read_pmevcntrn() overhead for every counter in ovf32_mask on every VM
exit and entry, even when no counter overflowed?

kvm_arch_vcpu_ioctl_run() invokes kvm_pmu_sync_hwstate() on every exit
and kvm_pmu_flush_hwstate() on every entry, both reaching
kvm_pmu_part_overflow_status().  When an L1 hypervisor runs an L2 guest
with MDCR_EL2.HLP=3D1 and PMCR_EL0.LP=3D0, ovf32_mask stays non-zero and
kvm_pmu_part_rebias_ovf32() reads every counter in ovf32_mask under
local_irq_save() before checking pmovsset_el0 or pmovs_pending; because
guest counters exclude host EL2, the VM-entry scan is also redundant.

Since biased counters start with upper_32_bits =3D=3D U32_MAX and cannot wr=
ap
past it without setting their overflow bit in pmovsset_el0 or
pmovs_pending, rebiasing could be restricted to counters with a recorded
overflow.

> diff --git a/include/kvm/arm_pmu.h b/include/kvm/arm_pmu.h
> index 1d2af875b6b0e..38349f5278932 100644
> --- a/include/kvm/arm_pmu.h
> +++ b/include/kvm/arm_pmu.h
> @@ -44,6 +44,8 @@ struct kvm_pmu {
>  	struct kvm_pmu_events events;
>  	struct kvm_pmc pmc[KVM_ARMV8_PMU_MAX_COUNTERS];
>  	atomic64_t pmovs_pending;
> +	u64 ovf32_offset[ARMV8_PMU_MAX_GENERAL_COUNTERS];
> +	u64 ovf32_mask;
>  	int irq_num;
>  	bool created;
>  	bool loaded_on_cpu;

[Severity: Low]
Does placing the 248-byte ovf32_offset[] array between pmovs_pending and
the rest of the hot control fields split struct kvm_pmu's VM-entry/exit
and PMU-IRQ metadata across separate cachelines?

kvm_pmu_part_overflow_status() and kvm_pmu_handle_guest_irq() access
pmovs_pending alongside loaded_on_cpu, ovf32_mask, and irq_num on every
VM entry, exit, and guest PMU interrupt for all partitioned-PMU vCPUs,
including non-nested VMs that never touch ovf32_offset[].  Moving
ovf32_offset[] to the end of struct kvm_pmu keeps the hot fields
contiguous, and since kvm_pmu_part_write_hw_cntr() only stores
upper-32-bit offsets with zeroed low bits, storing u32 entries would also
halve the array from 248 to 124 bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D25
