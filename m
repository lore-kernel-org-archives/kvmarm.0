Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015760;
	b=QFWIY+fq198io8k8kmV6x0F41tb9ySTnnj+kbtboUnc71R6phfcbDBmaxOBTgsJNCMPf
	 unoC8h+MZpl30jHaZV0Q00AhZyhC+FDmO3YXPm9tESa7V9wEtPEuKJ+cj/tvTldXUd78k
	 uuCVZIWWErZQWgHk4fYkSYuGWSnywbKeoRkwhq5qFM3ksbyEPloNE5rMa7WflN3QmMqQz
	 sN8Ae/t6aOBV22WKVQY1Y/86UFavXq8q7cewl8FhYrY1dOw9rBu5j7klkAbUCpXGM7UGY
	 QOVRovoPImGRHAADh8T6bFdTn0iFU7t8nefQzs1KalFA4Q+O9BQH6DOkOeNuNwN9pZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015760;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nTZ2N/Rpf+klyhWACJPh4436zz4esDBuiaYEuBRjDmQ=;
	b=fmBzKnTcFKgRRwApy9VGwZrrZCdVGIHcTU1+2CJIx5vonbaV3bHAX386iQkQAtfKlu3p
	 wtER7+MRAIY/e09rLkD562kMGmcgHJ0TKOZ/mfiyLzMLE3u4eiKONyn9/W2RWPeO4AR1U
	 ZbDo702ONRF+i3jcnC5wLxGwOWLr/eNPVeVK4r01u27S2KexNxRxzxI5+44WhSvV65R8F
	 enCuevVHLVPHBNR8vrVoZPAhYBeowTgQuokKBOZtGf313shBmbSfAU3r7tgx1m2qyhCwL
	 TOBfGLrH8S/1TFeF/faGmWafXjMXF7QT500FRQXKMvUXo+fllmJgBDUNeFxo3Y2OK8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LR9QfF6Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664E0606A32D;
	Fri, 11 Dec 2026 19:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LR9QfF6Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F38E1F01565;
	Fri, 11 Dec 2026 19:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015760;
	bh=nTZ2N/Rpf+klyhWACJPh4436zz4esDBuiaYEuBRjDmQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LR9QfF6YEeKLLopZgqQgQ1Rx8cCJHVUaPU6+tsDn2ZCfo3bOxZdrR7lkOSMFYPJwm
	 kiresPGXNDE7HdRGW64aDdXODf/7bVU1obhJHZEdnEXEoYjCgAhdpM20tydwMZ6ycV
	 NQSj9jRFs9jj6MC4ZVup4rag439mDRRVwElBciw8sNI9yf2w80h6rrVc9p0MFhOk/1
	 DaxKCkgS9cHZE5OPaeCDh8m3rnGU0orT51Mx9acxex0KLjQL+eM9Uq1KhS3AmoT8Zr
	 t+hNgCn5lGD0j9QhrvGuwX3H/91S15XB/Kfdeyl/ZU99IOjMfkjzwg+R/kJP8C6myl
	 cw+PjMp7B5WBA==
Message-ID: <sashiko-outbox-264361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 26/31] KVM: arm64: Emulate trapped PMSWINC_EL0
 writes for Partitioned PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-27-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-27-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 19:02:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: arm64: Unconfirmed CHAIN EL filtering in
  kvm_pmu_counter_increment()
- [Low] KVM: arm64: unmarked PMOVSSET_EL0 write in
  kvm_pmu_counter_increment()
--

commit 59704a3a7ff5a64bb4b6ca2d26f0538585d35c1e
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Emulate trapped PMSWINC_EL0 writes for Partitioned PMU

This commit adds trapped PMSWINC_EL0 emulation for Partitioned PMU vCPUs by
flushing live PMU state, reusing kvm_pmu_software_increment(), and reloading
hardware, while also trapping PMSWINC_EL0 via HDFGWTR_EL2 when L1
sub-partitions counters.  It updates kvm_pmu_counter_increment() and
kvm_pmu_counter_can_chain() to check per-counter enablement, current EL
filtering for SW_INCR, and sub-partition chaining boundaries.

> diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
> index 60c3701e38a85..a02b8be8f4e51 100644
> --- a/arch/arm64/kvm/pmu-direct.c
> +++ b/arch/arm64/kvm/pmu-direct.c
> @@ -947,6 +947,40 @@ void kvm_pmu_put(struct kvm_vcpu *vcpu)
>  	__kvm_pmu_put(vcpu, release);
>  }
> =20
> +/**
> + * kvm_pmu_direct_swinc() - Emulate trapped PMSWINC_EL0 writes
> + * @vcpu: Pointer to vcpu struct
> + * @val: Accessible counter bitmask written to PMSWINC_EL0
> + *
> + * Executing MSR PMSWINC_EL0 at physical EL2 is ignored by hardware beca=
use
> + * physical MDCR_EL2.HPMD is set and guest PMEVTYPER<n>_EL0.NSH is clear=
ed.
> + * Flush live hardware state if loaded, apply kvm_pmu_software_increment=
(),
> + * and reload hardware.
> + */
> +void kvm_pmu_direct_swinc(struct kvm_vcpu *vcpu, u64 val)
> +{
> +	bool was_loaded;
> +
> +	guard(preempt)();
> +
> +	val &=3D kvm_vcpu_pmu_guest_counter_mask(vcpu) &
> +	       ~BIT_ULL(ARMV8_PMU_CYCLE_IDX);
> +	if (!val)
> +		return;
> +
> +	was_loaded =3D kvm_pmu_part_on_cpu(vcpu);
> +	if (was_loaded)
> +		__kvm_pmu_put(vcpu, false);
> +
> +	kvm_pmu_software_increment(vcpu, val);

[Severity: Low]
Can kvm_pmu_software_increment() race with a cross-CPU reader of shadow
PMOVSSET_EL0 in kvm_pmu_part_overflow_status()?

On overflow, kvm_pmu_counter_increment() updates shadow PMOVSSET_EL0 using
__vcpu_rmw_sys_reg(vcpu, PMOVSSET_EL0, |=3D, BIT(i)), which expands to a pl=
ain
unmarked store.  Other Partitioned PMU writers (kvm_pmu_part_rebias_single(=
),
kvm_pmu_drain_pending_ovf(), and kvm_pmu_direct_reg_write()) use WRITE_ONCE=
()
because kvm_pmu_part_overflow_status() reads shadow PMOVSSET_EL0 with
READ_ONCE() without holding vcpu->mutex when called from another CPU.

In a multi-vCPU guest without an in-kernel irqchip, another vCPU in
kvm_vcpu_on_spin() can reach kvm_pmu_part_overflow_status() in the window
after vcpu0 wakes from kvm_vcpu_block() and re-enters the guest:

CPU0 (vCPU 0)                      CPU1 (vCPU 1)
kvm_vcpu_block() (waking)          kvm_vcpu_on_spin()
                                     kvm_vcpu_is_blocking(vcpu0) =3D=3D true
  finish_rcuwait()
  ...
  kvm_pmu_direct_swinc()
    kvm_pmu_counter_increment()
      __vcpu_rmw_sys_reg(...,
        PMOVSSET_EL0, |=3D, BIT(i))
                                     vcpu_dy_runnable(vcpu0)
                                       ...
                                       kvm_pmu_part_overflow_status()
                                         READ_ONCE(... PMOVSSET_EL0)
                                           <-- data race

This triggers a KCSAN data race and leaves the store open to compiler teari=
ng
or reordering, though the cross-CPU reader only feeds the directed-yield
heuristic.  Updating PMOVSSET_EL0 with WRITE_ONCE() in
kvm_pmu_counter_increment() would match the other Partitioned PMU writers.

[ ... ]

> diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
> index aa30b1c597c54..6b08a51ca503b 100644
> --- a/arch/arm64/kvm/pmu-emul.c
> +++ b/arch/arm64/kvm/pmu-emul.c

[ ... ]

> @@ -317,12 +346,19 @@ static void kvm_pmu_counter_increment(struct kvm_vc=
pu *vcpu,
>  		struct kvm_pmc *pmc =3D kvm_vcpu_idx_to_pmc(vcpu, i);
>  		u64 type, reg;
> =20
> +		if (!kvm_pmu_counter_is_enabled(pmc))
> +			continue;
> +
>  		/* Filter on event type */
>  		type =3D __vcpu_sys_reg(vcpu, counter_index_to_evtreg(i));
>  		type &=3D kvm_pmu_event_mask(vcpu->kvm);
>  		if (type !=3D event)
>  			continue;
> =20
> +		if (event =3D=3D ARMV8_PMUV3_PERFCTR_SW_INCR &&
> +		    !kvm_pmc_counts_at_current_el(pmc))
> +			continue;

[Severity: Low]
This question rests on an ARM64 architecture detail that could not be
confirmed from the kernel source alone: when an even counter overflows on a
software increment and generates an ARMV8_PMUV3_PERFCTR_CHAIN event for the
adjacent odd counter, does PMUv3 hardware evaluate the odd counter's
PMEVTYPER<n>_EL0 EL filter bits (P, U, NSH, NSK, NSU) and MDCR_EL2.HPMD?

In drivers/perf/arm_pmuv3.c, armv8pmu_write_event_type() explicitly programs
the odd CHAIN counter with ARMV8_PMU_INCLUDE_EL2 and cleared EL0/EL1
exclusion bits to count at all ELs, and kvm_pmu_apply_single_event_filter()
similarly translates guest EL filter bits into hardware PMEVTYPER<n>_EL0 for
CHAIN counters when PMSWINC_EL0 runs untrapped.

If hardware does apply EL filtering to CHAIN events, gating the
kvm_pmc_counts_at_current_el() check on ARMV8_PMUV3_PERFCTR_SW_INCR causes a
trapped PMSWINC_EL0 write to increment a chained odd counter even when its
PMEVTYPER<n>_EL0 filter or MDCR_EL2.HPMD excludes the current guest EL,
diverging from untrapped hardware execution.  If EL filtering is added for
synchronous SW_INCR chaining, the asynchronous kvm_pmu_perf_overflow() path
would need to remain distinct because vcpu_cpsr may have moved past the EL
where the overflow occurred.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D26
