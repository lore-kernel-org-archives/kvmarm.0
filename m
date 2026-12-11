Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015206;
	b=p7TB+EyJcnLw5h9tA1yjXevCi8+LtmRch8a+0J+K2gi52Statu/uJ39DMl0sxx8p6Sks
	 zpEE/w2KQMlC2yZT2bSzIPP8BPiak77iJADtAzQCXFydjwFUavhbLdqc0AH2Mc7Ais7ru
	 7xaNGECB585as6ABSz+0AmpNi5fiwA6PFylzpTCzNOEmoeGFcio8MgY71jfNYYKiknBcv
	 2cT+8r5Q4UNqXVt8ZfktP1FHLmmDVr+zrP7MtecHD5bk8Eob9xMLIn84Pzp7cDrDQwzov
	 RdelIPwTt3eOM19lZtN45TOagcgSWXTdVhdHU3Z0vr+NGY5U0yvY3pCXAnBlp1CGJKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=owvuc6YCv1+59ihZ+w/RIf292Htj5PIWzogu8fP54hM=;
	b=IYuBqlPwv5FZflrVZCF5kTHz5f2cnA90xLodvJRMlwWiyoTV1zNeh0XS4rkwTQk/rxKF
	 uvu99XRfzzYtdtEH/3z2pvOKtmru5YW37dhhnTrN9lC1oTM5W+gXYInNE+2iW8ZtBN2ZL
	 7kYNkygN8+UTz20vH0beTdD5dyURQ4+VeoMUs0c1zoBUfQazNQB9eLOthG2gaBU3jcfl4
	 8pbpLCjmhhNL0SVCPf5uw44ywFZEhoEeKHljdfyVcFIC+pZ0fT94SpNKhvSqVYux+LQF5
	 t8/SgTHo3VrP42o64RviRZ+nUVp6EtV2w1N8o8xc/9w33ZN4dkrgesyPf3njcJozWPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiWufka8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48853606A31A;
	Fri, 11 Dec 2026 18:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiWufka8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C6291F01562;
	Fri, 11 Dec 2026 18:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015205;
	bh=owvuc6YCv1+59ihZ+w/RIf292Htj5PIWzogu8fP54hM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hiWufka82+Fxflz1tSa0iRDnz79Ml89Mvhy5GKHbSeIOOZBfhhJ6wMzjIpdLVq/a+
	 beFtG8809R49ru22SXTad5707gL9uDrMO5pBn2zMP5Mi3rpg0XmdPBV9vVfryswI+3
	 RKU3Mfd1BVrX1QeZx3JIZOutj02Q94furvfJVWQg1Hth1oXFUTQvttMJKQTL5ZPhmg
	 sYJbaNjOBtJGsMBoUbK1f+0Ond1ii3L719IjAqmJLw3Qq4SKH/mNrJ8Ae/1P0Zi7Fq
	 HqGI25zywaXzIyXa/0ZifJjnt6iZE++99fJNkJ2PktdTWi6XV9C571Faif1kqQ2gWi
	 aTXkk2hRX1WiA==
Message-ID: <sashiko-outbox-264338@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 14/31] KVM: arm64: Set up MDCR_EL2 to handle a
 Partitioned PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-15-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-15-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 18:53:24 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] KVM: arm64: hot-path overhead in kvm_pmu_host_start() and
  kvm_pmu_host_stop()
- [Medium] perf: arm_pmuv3: redundant kvm_pmu_host_stop() in
  armv8pmu_reset() on idle exit
- [Medium] KVM: arm64: mismatched cpumask check in
  kvm_arm_setup_mdcr_el2()
- [Low] KVM: arm64: unconditional MDCR_EL2_HPMD in
  kvm_arm_setup_mdcr_el2()
- [Low] KVM: arm64: duplicated logic in kvm_pmu_host_start() and
  kvm_pmu_host_stop()
--

commit ab3a18290294000991bbeda9b87e3d35dfcbab17
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Set up MDCR_EL2 to handle a Partitioned PMU

This commit configures MDCR_EL2 for Partitioned PMU guests, tracks
per-CPU FEAT_PMUv3p5 support and host PMU enablement in kvm_host_data,
and updates nested MDCR_EL2 handling for sub-partitioned counters.

> diff --git a/arch/arm64/kvm/debug.c b/arch/arm64/kvm/debug.c
> index f4d7b12045e8f..a4af5b9573a1d 100644
> --- a/arch/arm64/kvm/debug.c
> +++ b/arch/arm64/kvm/debug.c

[ ... ]

> @@ -52,6 +60,38 @@ static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vc=
pu)
>  				MDCR_EL2_TDRA |
>  				MDCR_EL2_TDOSA);
> =20
> +	if (kvm_pmu_is_partitioned(vcpu->kvm) &&
> +	    cpumask_test_cpu(smp_processor_id(),
> +			     vcpu->kvm->arch.supported_cpus)) {

[Severity: Medium]
Can this cpumask check diverge from &pmu->supported_cpus checked by
kvm_pmu_part_on_cpu() (and by __kvm_pmu_load() in commit "KVM: arm64:
Implement lazy PMU context swaps")?

On ACPI systems, arm_pmu_acpi_associate_pmu_cpu() adds hotplugged CPUs
to pmu->supported_cpus dynamically, while kvm->arch.supported_cpus is a
one-time snapshot.  If a partitioned-PMU vCPU is loaded onto a
newly-onlined CPU, kvm_arch_vcpu_load() runs vcpu_ops->vcpu_load()
before setting ON_UNSUPPORTED_CPU.

In that window, kvm_arm_setup_mdcr_el2() leaves MDCR_EL2 unpartitioned
(HPMN equal to nr_host_cntr) while kvm_pmu_part_on_cpu() still returns
true, so writing guest PMCR_EL0 clobbers host perf counters and
kvm_pmu_host_start()/stop() toggle MDCR_EL2.HPME (which governs zero
counters) instead of PMCR_EL0.E until vcpu_put().  Checking
vcpu->kvm->arch.supported_cpus consistently in both paths would avoid
this divergence.

> +		u8 nr_host_cntr =3D *host_data_ptr(nr_event_counters);
> +		u8 nr_guest_cntr =3D vcpu->kvm->arch.nr_pmu_counters;
> +
> +		if (nr_guest_cntr >=3D nr_host_cntr) {
> +			bugged =3D true;
> +		} else if (cpus_have_final_cap(ARM64_HAS_HPMN0) ||
> +			   nr_guest_cntr > 0) {
> +			vcpu->arch.mdcr_el2 |=3D MDCR_EL2_HPMD;
> +			if (host_data_test_flag(HAS_PMUV3P5))
> +				vcpu->arch.mdcr_el2 |=3D MDCR_EL2_HLP |
> +						       MDCR_EL2_HCCD;
> +			if (host_data_test_flag(HOST_PMU_ENABLED))
> +				vcpu->arch.mdcr_el2 |=3D MDCR_EL2_HPME;

[Severity: Low]
Can a VHE-capable CPU implement PMUv3 without FEAT_PMUv3p1?

This rests on an architecture detail that could not be confirmed from
the kernel tree: mdcr_el2_feat_map in arch/arm64/kvm/config.c gates
MDCR_EL2_HPMD on feat_pmuv3p1, while has_host_pmu_partition_support()
only checks has_vhe() && system_supports_pmuv3().  If a VHE CPU without
FEAT_PMUv3p1 is architecturally permitted, setting MDCR_EL2_HPMD
unconditionally writes to an unimplemented bit and cannot rely on HPMD
to stop guest event counters from counting at EL2.

Separately, the commit message says HPME, HPMD, and HCCD are set with
only HLP gated on FEAT_PMUv3p5, whereas the code gates both
MDCR_EL2_HCCD and MDCR_EL2_HLP on HAS_PMUV3P5 and gates MDCR_EL2_HPME
on HOST_PMU_ENABLED.

[ ... ]

> diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
> index 2c747a750e2b8..6b4119c1b15cb 100644
> --- a/arch/arm64/kvm/pmu-direct.c
> +++ b/arch/arm64/kvm/pmu-direct.c

[ ... ]

> +bool kvm_pmu_host_start(void)
> +{
> +	struct kvm_vcpu *vcpu;
> +	unsigned long daif =3D 0;
> +	bool nmi;
> +
> +	if (!has_vhe())
> +		return false;
> +
> +	nmi =3D in_nmi();
> +	if (!nmi)
> +		daif =3D local_daif_save();
> +
> +	host_data_set_flag(HOST_PMU_ENABLED);
> +
> +	vcpu =3D kvm_get_running_vcpu();
> +	if (vcpu && kvm_pmu_part_on_cpu(vcpu)) {
> +		vcpu->arch.mdcr_el2 |=3D MDCR_EL2_HPME;
> +		isb();
> +		write_sysreg(vcpu->arch.mdcr_el2, mdcr_el2);
> +		isb();
> +	} else {
> +		u64 pmcr =3D (read_pmcr() & ARMV8_PMU_PMCR_MASK) |
> +			   ARMV8_PMU_PMCR_E;
> +
> +		isb();
> +		write_pmcr(pmcr);
> +		isb();
> +	}
> +
> +	if (!nmi)
> +		local_daif_restore(daif);
> +	return true;
> +}

[Severity: Medium]
Does calling kvm_pmu_host_start() and kvm_pmu_host_stop()
unconditionally from armv8pmu_start() and armv8pmu_stop() regress host
perf overhead on VHE hosts with no partitioned-PMU VMs?

On every task context switch with active perf events and every PMU
overflow interrupt, both helpers execute local_daif_save()/restore()
(including SYS_ICC_PMR_EL1 writes and pmr_sync() under GICv3
pseudo-NMI), an atomic bitop on kvm_host_data.flags, an out-of-line
kvm_get_running_vcpu(), and an extra trailing isb() in the else branch.

Gating this path with a static key active only when a partitioned-PMU VM
exists, and using non-atomic bitops while DAIF is masked, would avoid
the hot-path penalty when partitioned PMUs are unused.

[ ... ]

> +bool kvm_pmu_host_stop(void)
> +{
> +	struct kvm_vcpu *vcpu;
> +	unsigned long daif =3D 0;
> +	bool nmi;
> +
> +	if (!has_vhe())
> +		return false;
> +
> +	nmi =3D in_nmi();
> +	if (!nmi)
> +		daif =3D local_daif_save();
> +
> +	host_data_clear_flag(HOST_PMU_ENABLED);

[Severity: Low]
Could the shared body of kvm_pmu_host_start() and kvm_pmu_host_stop() be
factored into a single helper taking a bool enable parameter?  The two
functions duplicate the VHE check, DAIF masking, vCPU dispatch, and
MDCR_EL2/PMCR_EL0 write sequences, differing only in setting vs clearing
the enable bits.

[ ... ]

> diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
> index 1676f13cc7c38..ff86dcf48c1cc 100644
> --- a/drivers/perf/arm_pmuv3.c
> +++ b/drivers/perf/arm_pmuv3.c

[ ... ]

> @@ -1217,6 +1219,7 @@ static void armv8pmu_reset(void *info)
>  	if (armv8pmu_has_long_event(cpu_pmu))
>  		pmcr |=3D ARMV8_PMU_PMCR_LP;
> =20
> +	kvm_pmu_host_stop();
>  	armv8pmu_pmcr_write(pmcr);
>  }

[Severity: Medium]
Does calling kvm_pmu_host_stop() here add redundant PMCR_EL0 and ISB
overhead to every deep-idle CPU wakeup?

cpu_pm_pmu_notify() calls armpmu->reset() unconditionally on every
CPU_PM_EXIT even when no perf events or KVM VMs are active.
kvm_pmu_host_stop() runs DAIF masking, kvm_get_running_vcpu(), a
PMCR_EL0 read-modify-write, and two ISBs, only for armv8pmu_pmcr_write()
on the next line to issue a third ISB and overwrite PMCR_EL0 with
ARMV8_PMU_PMCR_E already clear.

Because armv8pmu_reset() never runs with a loaded vCPU and writes
PMCR_EL0 itself, clearing HOST_PMU_ENABLED directly would avoid the
extra idle-exit latency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D14
