Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499569;
	b=WZljTi8bhif8SNcG42ZxvEbJodYjfwjoVEXC9HHQl9xEy+vemi//je0Dx4BpxIWmHyrk
	 oTRcFZfCt0BTkr2FMUUxMjCKExc6mWwIHNSfksVl1xtccllzd2oHltv0NYjXn819OUfcU
	 VGT7tLS7yact5Eu1Ghtl4uEimYIdoVqMHhnRyAp+qTD3cqtLypP1GAUphcilvvlkbMenq
	 BIBBx8zxZ0cBP+/QuWdshXB2wJ5relBoVzJampmT5a5aaV9mnP57P6b1Ze2kTCgnuJzkR
	 bUWCfE8AEi6KgLzXcxMRpK77Yt23QUpnal2xag6izvHXPAMaag+M65KilAPnCbzF7iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rlCwFmenzYa/e7vs+Ut7XEraByCnb0LGcEqEehi3WAU=;
	b=utseAuq3GwPb5VqG7wDGG11RUs2cZRqz9MOvuTcNBNhx2lqpc1NG0w+oAn9K9zdtzvUS
	 vSuqPlxryTgh6W/A4QehrDOgHRE8ETGln2SAaWCibUoxkDBqvGPPNGZdd8c70DwjhvjTo
	 +G5Y0nzQ/gfY1N+X98MMuSQPOD6oIKQHTX33ES8prATHyLBAWAvjYts6eqcooPdld/wxP
	 h6xp4N8Wb45RKpaLIypLzkg/lbfMX3ldzeUJf8PjRDdYuQQ2/eihbXE63wjhDPcO83zjH
	 DpTNelFyai06NxmI19FAyF27tC/mpUdU2eX9aoPUv8/VMX+nkfrgt1jl3762Bgr40HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FAZD/dxJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ECC606A31F;
	Mon, 28 Dec 2026 23:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAZD/dxJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D64C01F000DA;
	Mon, 28 Dec 2026 23:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499569;
	bh=rlCwFmenzYa/e7vs+Ut7XEraByCnb0LGcEqEehi3WAU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FAZD/dxJSDQMzDKQGAQH4OOlO6+h406L9Pp3P+29bAmu6i2AE6lt2pjluyq0tubZq
	 UgfF5+jcw+CTXnEMwRP4DaDttomasCouWQvoj2E85bYOdqfS0zHy5vL5fTvs4qPT8W
	 W8kmHVM9VLdjj06NOiiQV/sVMyT+dRItA6HLRMU5ZRx+7GJOtNahU4WxgG53dAekMq
	 DhTdBqcXikc2yNY466oJyJcTeB7HFFfvB9+fPDayQhjChwJ8XdQzkk1BpFmMIUAFsg
	 Edb3oF686vR/apbTMGpF9ZfavCOJxf1DSGX/t1gz651GDyrmh52lVuo/nJ0EJF4UcO
	 fyDvnC56wSXZg==
Message-ID: <sashiko-outbox-290982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/7] perf: arm_pmuv3: reserve cycle counter for
 kernel hardlockup watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228225512.92926-6-xiehongyu1@kylinos.cn>
References: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
 <20261228225512.92926-6-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 23:12:48 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] watchdog: signed-to-unsigned bug in
  hardlockup_detector_perf_uses_cycles()
- [Medium] perf: arm_pmu: strict all-CPU NMI check leaves watchdog
  cycles unprotected
- [Medium] perf: arm_pmuv3: stale hw.idx under-counts GP counters in
  validate_group()
- [Medium] watchdog: sticky wd_attr_using_fallback misclassifies
  watchdog cycle usage
- [Medium] watchdog: lockless reads race with
  __lockup_detector_reconfigure()
- [Medium] watchdog: lockless watchdog_cpumask reads race with sysctl
  mutation
- [Low] perf: arm_pmuv3: avoid watchdog checks when PMCCNTR_EL0 is
  already used
- [Low] watchdog: O(N_cpus) pmu_cpus scan ignores watchdog_cpus when
  disabled
--

commit 74086a98eb63b12a5418de7a942150b034e0fa74
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog

This commit reserves PMCCNTR_EL0 for the perf hardlockup watchdog on
NMI-capable ARMv8 PMUv3 PMUs by redirecting non-watchdog CPU_CYCLES
events to general-purpose counters.

> diff --git a/drivers/perf/arm_pmu.c b/drivers/perf/arm_pmu.c
> index 1150695653892..d392461fa07f9 100644
> --- a/drivers/perf/arm_pmu.c
> +++ b/drivers/perf/arm_pmu.c
> @@ -614,6 +614,35 @@ armpmu_find_irq_ops(const struct cpumask *affinity, =
int irq)
>  	return ops;
>  }
> =20
> +static int armpmu_get_cpu_irq(struct arm_pmu *pmu, int cpu)
> +{
> +	struct pmu_hw_events __percpu *hw_events =3D pmu->hw_events;
> +
> +	return per_cpu(hw_events->irq, cpu);
> +}
> +
> +void armpmu_update_irq_nmi(struct arm_pmu *pmu)
> +{
> +	bool has_irq =3D false, all_nmi =3D true;
> +	int cpu;
> +
> +	for_each_cpu(cpu, &pmu->supported_cpus) {
> +		const struct pmu_irq_ops *ops;
> +
> +		if (!armpmu_get_cpu_irq(pmu, cpu)) {
> +			all_nmi =3D false;
> +			break;
> +		}
> +		has_irq =3D true;
> +		ops =3D per_cpu(cpu_irq_ops, cpu);
> +		if (ops !=3D &pmunmi_ops && ops !=3D &percpu_pmunmi_ops) {
> +			all_nmi =3D false;
> +			break;
> +		}
> +	}
> +	WRITE_ONCE(pmu->irq_is_nmi, has_irq && all_nmi);
> +}

[Severity: Medium]
Does requiring every CPU in pmu->supported_cpus to have an NMI leave
active watchdog events unprotected on partially-NMI PMUs?

On arm64, arch_perf_nmi_is_available() checks the global has_nmi flag via
arm_pmu_irq_is_nmi(), which becomes true as soon as any CPU gets an NMI.
Once that probe succeeds, watchdog_hardlockup_enable() creates a pinned
CPU_CYCLES watchdog event on every online CPU in watchdog_cpumask.  If a
single CPU in pmu->supported_cpus has irq =3D=3D 0 or falls back to a normal
IRQ, armpmu_update_irq_nmi() clears pmu->irq_is_nmi for the entire PMU,
disabling PMCCNTR_EL0 reservation in
armv8pmu_cycle_reserved_for_watchdog() even on sibling CPUs that do have
NMI interrupts and active watchdogs.

> diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
> index 6dff978deca3b..e5aaaf6d7ec79 100644
> --- a/drivers/perf/arm_pmuv3.c
> +++ b/drivers/perf/arm_pmuv3.c

[ ... ]

>  static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
>  				     struct perf_event *event)
>  {
>  	struct arm_pmu *cpu_pmu =3D to_arm_pmu(event->pmu);
>  	struct hw_perf_event *hwc =3D &event->hw;
>  	unsigned long evtype =3D hwc->config_base & ARMV8_PMU_EVTYPE_EVENT;
> +	int cpu =3D event->cpu;
> =20
>  	if (evtype !=3D ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
>  		return false;
> =20
> +	if (cpu < 0 && cpuc =3D=3D raw_cpu_ptr(cpu_pmu->hw_events))
> +		cpu =3D raw_smp_processor_id();
> +
> +	if (armv8pmu_cycle_reserved_for_watchdog(cpu_pmu, event, cpu))
> +		return false;

[Severity: Medium]
Can declining PMCCNTR_EL0 dynamically here cause validate_group() to
under-count general-purpose counters for an already-active 64-bit
CPU_CYCLES group leader on pre-FEAT_PMUv3p5 CPUs?

If a 64-bit non-rdpmc CPU_CYCLES leader with attr.exclusive =3D 1 is opened
while nmi_watchdog is disabled, armpmu_add() places it on PMCCNTR_EL0
(event->hw.idx =3D ARMV8_PMU_CYCLE_IDX).  Enabling nmi_watchdog then fails
with -EBUSY on that CPU without rescheduling the leader, leaving its
hw.idx at 31 while armv8pmu_cycle_reserved_for_watchdog() now returns
true.  When perf_event_open() later adds siblings, validate_group() calls
armv8pmu_get_event_idx() with leader->hw.idx still 31, so after declining
PMCCNTR_EL0, armv8pmu_event_is_chained() checks
idx < ARMV8_PMU_MAX_GENERAL_COUNTERS (31 < 31) and returns false.

armv8pmu_get_event_idx() then reserves 1 GP counter instead of a chained
pair, admitting an over-committed group that cannot be scheduled once the
leader moves onto GP counters.  Checking chaining capability directly
instead of relying on event->hw.idx after PMCCNTR_EL0 is declined avoids
the mismatch.

[ ... ]

> @@ -1024,12 +1078,13 @@ static int armv8pmu_get_event_idx(struct pmu_hw_e=
vents *cpuc,
>  	if (armv8pmu_can_use_pmccntr(cpuc, event)) {
>  		if (!test_and_set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
>  			return ARMV8_PMU_CYCLE_IDX;
> -		else if (armv8pmu_event_is_64bit(event) &&
> -			   armv8pmu_event_want_user_access(event) &&
> -			   !armv8pmu_has_long_event(cpu_pmu))
> -				return -EAGAIN;
>  	}
> =20
> +	if (armv8pmu_event_is_64bit(event) &&
> +	    armv8pmu_event_want_user_access(event) &&
> +	    !armv8pmu_has_long_event(cpu_pmu))
> +		return -EAGAIN;

[Severity: Low]
Can this check !test_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask) before
calling armv8pmu_can_use_pmccntr()?

Now that the 64-bit rdpmc -EAGAIN check is hoisted out, calling
armv8pmu_can_use_pmccntr() first runs the cross-TU watchdog helpers and
bitmap_weight() on every CPU_CYCLES armpmu_add() during context switches
and multiplexing ticks, even though ARMV8_PMU_CYCLE_IDX is already set in
cpuc->used_mask whenever the watchdog is active.

> diff --git a/kernel/watchdog_perf.c b/kernel/watchdog_perf.c
> index a4f677c16b206..443127850fec5 100644
> --- a/kernel/watchdog_perf.c
> +++ b/kernel/watchdog_perf.c

[ ... ]

> +bool hardlockup_detector_perf_uses_cycles(int cpu,
> +					  const struct cpumask *pmu_cpus,
> +					  u64 raw_mask, u64 raw_cycles)
> +{
> +	const struct perf_event_attr *attr =3D READ_ONCE(wd_attr_using_fallback=
) ?
> +					     &fallback_wd_hw_attr : &wd_hw_attr;
> +	bool is_cycles;
> +
> +	if (attr->type =3D=3D PERF_TYPE_HARDWARE &&
> +	    attr->config =3D=3D PERF_COUNT_HW_CPU_CYCLES)
> +		is_cycles =3D true;
> +	else if (raw_mask && attr->type =3D=3D PERF_TYPE_RAW &&
> +		 (attr->config & raw_mask) =3D=3D raw_cycles)
> +		is_cycles =3D true;
> +	else
> +		is_cycles =3D false;
> +
> +	if (!is_cycles || cpu >=3D nr_cpu_ids)
> +		return false;

[Severity: High]
Does cpu >=3D nr_cpu_ids convert negative cpu values to unsigned int and
make the entire cpu < 0 path unreachable dead code?

nr_cpu_ids is unsigned int, so for per-task events where cpu is -1,
(unsigned int)-1 is UINT_MAX >=3D nr_cpu_ids and this returns false
immediately.  That breaks perf_event_open() validation for per-task
CPU_CYCLES events: __armv8_pmuv3_map_event() fails to reject 64-bit rdpmc
events with -EOPNOTSUPP on pre-FEAT_PMUv3p5 CPUs, and validate_group()
admits unschedulable full counter groups that then fail with -EAGAIN in
armpmu_add().

Checking (cpu >=3D 0 && (unsigned int)cpu >=3D nr_cpu_ids) fixes the
comparison.

> +	if (cpu >=3D 0) {
> +		if (READ_ONCE(per_cpu(watchdog_ev, cpu)))
> +			return true;
> +		return (READ_ONCE(watchdog_enabled) &
> +			WATCHDOG_HARDLOCKUP_ENABLED) &&
> +		       READ_ONCE(watchdog_thresh) > 0 &&

[Severity: Medium]
Can these lockless reads race with __lockup_detector_reconfigure() and
briefly bypass PMCCNTR_EL0 reservation while the hardlockup detector
stays enabled?

CPU0                                CPU1
__lockup_detector_reconfigure()
  softlockup_stop_all()
    watchdog_ev =3D NULL
  lockup_detector_update_enable()
    watchdog_enabled =3D 0
                                    hardlockup_detector_perf_uses_cycles()
                                      READ_ONCE(watchdog_ev) =3D=3D NULL
                                      READ_ONCE(watchdog_enabled) =3D=3D 0
                                        <-- returns false
    watchdog_enabled |=3D HARDLOCKUP

Because lockup_detector_update_enable() zeroes watchdog_enabled before
re-setting WATCHDOG_HARDLOCKUP_ENABLED, a concurrent perf_event_open()
during a sysctl update (such as changing watchdog_thresh) can admit
64-bit rdpmc cycle events or over-committed groups.  The plain writes to
watchdog_enabled, watchdog_thresh, and this_cpu_write(watchdog_ev, ...)
also introduce data races against these READ_ONCE() loads.

Computing the new watchdog_enabled value in a local variable and
publishing it, watchdog_thresh, and watchdog_ev with WRITE_ONCE() closes
the window and the data races.

> +		       cpumask_test_cpu(cpu, &watchdog_cpumask);
> +	}

[Severity: Medium]
Does reading watchdog_cpumask locklessly here (and via
cpumask_intersects() and cpumask_empty() below) race with sysctl updates?

CPU0                              CPU1
proc_watchdog_cpumask()
  proc_do_large_bitmap()
    bitmap_copy(watchdog_cpumask)
                                  hardlockup_detector_perf_uses_cycles()
                                    cpumask_test_cpu(cpu, &watchdog_cpumask)
                                      <-- data race / torn read
  proc_watchdog_update()
    cpumask_and(&watchdog_cpumask, ...)

proc_watchdog_cpumask() mutates watchdog_cpumask in place under
watchdog_mutex with non-atomic multi-word bitmap operations, while
armpmu_add() calls this under ctx->lock without watchdog_mutex.  This
causes data races, torn reads when NR_CPUS > BITS_PER_LONG, and transient
observation of unmasked impossible CPU bits before cpumask_and() strips
them.

> +	if (pmu_cpus) {
> +		unsigned int c;
> +
> +		for_each_cpu(c, pmu_cpus) {
> +			if (READ_ONCE(per_cpu(watchdog_ev, c)))
> +				return true;
> +		}

[Severity: Low]
Once the cpu >=3D nr_cpu_ids bug above is fixed, will this loop scan every
remote per-CPU watchdog_ev cacheline in pmu_cpus even when the watchdog
is disabled?

watchdog_cpus is already maintained across watchdog_hardlockup_enable()
and watchdog_hardlockup_disable(), so atomic_read(&watchdog_cpus) =3D=3D 0
guarantees all per_cpu(watchdog_ev, c) entries are NULL.  Gating this
loop on atomic_read(&watchdog_cpus) > 0 avoids an unnecessary O(N_cpus)
scan on every per-task CPU_CYCLES perf_event_open() and validate_group()
when nmi_watchdog is off.

[ ... ]

> @@ -134,6 +194,8 @@ static struct perf_event *hardlockup_detector_event_c=
reate(unsigned int cpu)
>  		wd_attr->sample_period =3D hw_nmi_get_sample_period(watchdog_thresh);
>  		evt =3D perf_event_create_kernel_counter(wd_attr, cpu, NULL,
>  						       watchdog_overflow_callback, NULL);
> +		if (!IS_ERR(evt))
> +			WRITE_ONCE(wd_attr_using_fallback, true);
>  	}

[Severity: Medium]
Can latching a single global wd_attr_using_fallback flag here permanently
misclassify non-cycle watchdogs on other CPUs or PMUs?

Nothing ever clears wd_attr_using_fallback on primary success or watchdog
disablement, and hardlockup_detector_perf_uses_cycles() applies it
globally instead of checking per-CPU state.  When nmi_watchdog=3Dr<raw>
selects a non-cycle event, a single fallback on one CPU (for example due
to a heterogeneous cluster rejecting the raw event or a transient -EBUSY)
permanently forces PMCCNTR_EL0 reservation on all CPUs and PMUs,
stranding PMCCNTR_EL0 and rejecting pre-FEAT_PMUv3p5 64-bit rdpmc cycle
events even where the watchdog is not using CPU_CYCLES.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228225512.9292=
6-1-xiehongyu1@kylinos.cn?part=3D5
