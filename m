Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527748;
	b=yrK6b0983dePXaTNdYOuceflrkTafEBH7mKzSG7twDoExnGYy/5q8g+9wqSN0J8Js/OX
	 YB+xQ6IcqoRs8VvhkJNNFtGmTH0tUKBG23K2wWrld/m2wbFQkfb4SjBoFGeV5MlI2atVG
	 OzjegClw9ffven8NeWPKW0xL+g2QIUYSBVcJkZjt5GNSK77/fLBvaFB/Pj9jn82YRW4IZ
	 MxQFhWHKTsknwQvkyvQU/L7TVTn4Gg8zN7A0rzdL3ehqBoO2bg3jMryjMK14nPzAgoNVA
	 vtpKbIVwv1etpWhoLynAVBLB7xKsYyr3kteJdjEAnYcfLwXwZIzPj/apIz5ZFAGJaGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527748;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZYVLxoq6/ZJ9iVTFJEL6TQ7D8HdkKb5fIh8PlqaZ7Dg=;
	b=NGNdj+Rwj3HVFwBLPkBKErjiftnboqS+z/2Upfzlsb+JI5KGTN9OXDLPnAtKOHcmYOUl
	 viDbD5iMaUzrqoSjOkE2k90hBSbFwTyix/uJGtfAQLl9ZFVUbvrMaDRx29Eqben+8IhnO
	 m1ZFL092HNKnSLwlRwin2mUxZx0BcWIdL3I06p9gH5nHKR53WgvL3oUIg/1AH8ll/9MUf
	 AHBWVx2UWmB7WDBPwgFf44kvt3WY/ot1dIGHHa8DEzEZG3Uk+SO/dnvptu3RhQGruHCLi
	 IemjqGVscMD37TOKOepiuh48C+eiOFGD5XNyG1bThWFWFTMQPZcgPAHDPS1+Fy6iRNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxmeHy8R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361F2606A687;
	Tue, 29 Dec 2026 07:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxmeHy8R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486A91F000DA;
	Tue, 29 Dec 2026 07:02:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798527747;
	bh=ZYVLxoq6/ZJ9iVTFJEL6TQ7D8HdkKb5fIh8PlqaZ7Dg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CxmeHy8R09rra2gshXTSsP3cowFCE+zsO99+S6V3vw9iuEPMKRYQtRC4fNgXw+zfu
	 FIwGrn9Rm7a6N4fJ7QDTVQ3/rc1J9HOnwnOl0LFIQQ0vz+3grffw1eFUci1r6mjAhV
	 pKXaakbeqKcG6Ta9xBk7qvxUtLnORmPdTAJuPZJKMzMsUP6DZs4Vo0zhy3NUNFJBxP
	 Tn9LHIjmpbYOEbhMMyUib+FRqzDqg6IYuYZjADS4Z1PQrWgb+8v4it6Jt2SpGDJQP+
	 Ph4GVWgvrLWsBJp0yrv+lXk8UBO9qzEHa+/0Qw+dLEUMLwC8BBmc32/9bh9uC5B3SH
	 R3XSfMOLGE2EA==
Message-ID: <sashiko-outbox-291229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/7] perf: arm_pmuv3: reserve cycle counter for
 kernel hardlockup watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229063607.31193-6-xiehongyu1@kylinos.cn>
References: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
 <20261229063607.31193-6-xiehongyu1@kylinos.cn>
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
Date: Tue, 29 Dec 2026 07:02:26 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] perf: arm_pmuv3: PMU-wide cycle reservation breaks per-task
  events on non-watchdog CPUs
- [Medium] watchdog: stale watchdog_configured_cpu keeps PMCCNTR_EL0
  reserved on error
- [Medium] watchdog: watchdog_hardlockup_start() publishes reservation
  after CPU start
- [Medium] watchdog: watchdog_hardlockup_disable() drops fallback cycle
  reservation
- [Medium] perf: armv8pmu_can_use_pmccntr() trips merge_sched_in() error
  on watchdog
- [Low] perf: arm_pmuv3: 64-bit rdpmc cycle events bypass watchdog
  reservation on 1-GP-counter PMUs
- [Low] perf: arm_pmuv3: per-PMU irq_is_nmi gate mismatches global
  has_nmi watchdog enablement
- [Low] watchdog/perf: O(N) remote per-CPU scan in
  hardlockup_detector_perf_uses_cycles()
--

commit 3637da15be77e26d59515eb3c2bba72fce45aec6
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog

This commit reserves the arm64 PMCCNTR_EL0 cycle counter for the perf
hardlockup watchdog on NMI-capable arm_pmuv3 PMUs, redirecting
non-watchdog CPU_CYCLES events to general-purpose counters.

> diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
> index 6dff978deca3b..0d8c18bdbca6c 100644
> --- a/drivers/perf/arm_pmuv3.c
> +++ b/drivers/perf/arm_pmuv3.c

[ ... ]

> @@ -983,16 +997,62 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_eve=
nts *cpuc,
>  	return -EAGAIN;
>  }
> =20
> +VISIBLE_IF_KUNIT bool
> +armv8pmu_is_watchdog_cycle_event(struct perf_event *event)
> +{
> +	if (hardlockup_detector_perf_is_watchdog_event(event))
> +		return true;
> +
> +	return false;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(armv8pmu_is_watchdog_cycle_event);
> +
> +static bool armv8pmu_cycle_reserved_for_watchdog(struct arm_pmu *armpmu,
> +						 struct perf_event *event,
> +						 int cpu)
> +{
> +	unsigned int min_gp;
> +
> +	if (!IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) ||
> +	    !reserve_cycle_for_watchdog || !READ_ONCE(armpmu->irq_is_nmi))
> +		return false;

[Severity: Low]
Does gating reservation on per-PMU armpmu->irq_is_nmi leave non-NMI PMUs
unprotected when another PMU has NMIs?

arch_perf_nmi_is_available() checks the global has_nmi via
arm_pmu_irq_is_nmi(), so on a heterogeneous system where one CPU PMU gets
an NMI and another falls back to a normal IRQ, watchdog_hardlockup_enable()
still installs a live CPU_CYCLES watchdog event on the non-NMI PMU.
Returning false here leaves that PMU's watchdog event exposed to
PMCCNTR_EL0 contention despite an active watchdog_ev.

[ ... ]

> +	/*
> +	 * Pre-FEAT_PMUv3p5 64-bit cycle events require an even/odd chainable
> +	 * pair of general-purpose counters; only reserve PMCCNTR_EL0 if the
> +	 * PMU has enough GP counters to host the redirected event.
> +	 */
> +	min_gp =3D (!armv8pmu_has_long_event(armpmu) &&
> +		  armv8pmu_event_is_64bit(event)) ? 2 : 1;
> +
> +	return bitmap_weight(armpmu->cntr_mask, ARMV8_PMU_CYCLE_IDX) >=3D min_g=
p;
> +}

[Severity: Low]
Can 64-bit direct user-access (rdpmc) CPU_CYCLES events bypass reservation
on a pre-FEAT_PMUv3p5 PMU with only one general-purpose counter?

Because min_gp is 2 for all pre-FEAT_PMUv3p5 64-bit events, a PMU with
PMCR_EL0.N =3D=3D 1 evaluates 1 >=3D 2 as false here, allowing 64-bit rdpmc
CPU_CYCLES events to skip the -EOPNOTSUPP check in
__armv8_pmuv3_map_event() and claim PMCCNTR_EL0 even though 32-bit cycle
events are reserved on that PMU.  User-access events cannot be chained
regardless of counter count, so min_gp =3D 2 should not apply when
armv8pmu_event_want_user_access(event) is true.

> +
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
Does this break perf_event_open() for per-task events pinned to isolated
CPUs where the hardlockup watchdog is disabled?

On a system booted with nohz_full, lockup_detector_init() restricts
watchdog_cpumask to housekeeping CPUs while isolated CPUs share the same
arm_pmu.  At open time, validate_group() passes a stack-local fake_pmu as
cpuc, so cpu stays -1 and hardlockup_detector_perf_uses_cycles() returns
true because a housekeeping CPU in supported_cpus runs the watchdog.

As a result, perf_event_open() rejects per-task groups of N_gp + 1 events
with -EINVAL, and __armv8_pmuv3_map_event() likewise rejects 64-bit rdpmc
CPU_CYCLES events on pre-FEAT_PMUv3p5 PMUs with -EOPNOTSUPP, even though
PMCCNTR_EL0 is free on the isolated CPUs where the task runs.

[ ... ]

> diff --git a/kernel/watchdog_perf.c b/kernel/watchdog_perf.c
> index a4f677c16b206..3c079b3cc558c 100644
> --- a/kernel/watchdog_perf.c
> +++ b/kernel/watchdog_perf.c

[ ... ]

> +void watchdog_hardlockup_start(void)
> +{
> +	bool active =3D (watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED) &&
> +		      watchdog_thresh > 0;
> +	int cpu, count =3D 0;
> +
> +	for_each_possible_cpu(cpu) {
> +		bool on =3D active && cpumask_test_cpu(cpu, &watchdog_cpumask);
> +
> +		WRITE_ONCE(per_cpu(watchdog_configured_cpu, cpu), on);
> +		if (on)
> +			count++;
> +	}
> +	atomic_set_release(&watchdog_configured_cpus, count);
> +}

[Severity: Medium]
Does publishing watchdog_configured_cpu in watchdog_hardlockup_start()
leave a race window during runtime watchdog reconfiguration?

In __lockup_detector_reconfigure(), softlockup_start_all() enables
per-CPU watchdogs sequentially before watchdog_hardlockup_start() runs:

CPU0 (sysctl reconfigure)         CPU1 (perf_event_open)
__lockup_detector_reconfigure()
  softlockup_start_all()
    ... starting earlier CPUs
                                  perf_event_open(pinned CPU_CYCLES)
                                    watchdog_ev =3D=3D NULL &&
                                    watchdog_configured_cpu =3D=3D false
                                    validate_group() passes
                                    installs with lower group_index
    watchdog_hardlockup_enable()
      perf_event_enable(evt)
        merge_sched_in()          <-- earlier pinned event fails (-EAGAIN),
                                      clears msd->can_add_hw, watchdog
                                      enters PERF_EVENT_STATE_ERROR
  watchdog_hardlockup_start()

When general-purpose counters are full on the target CPU, the racing
pinned cycle event trips merge_sched_in() and leaves the newly enabled
watchdog in PERF_EVENT_STATE_ERROR even though PMCCNTR_EL0 is free.
Separately, because watchdog_hardlockup_stop() is not overridden,
watchdog_configured_cpu stays stale true across softlockup_stop_all()
until watchdog_hardlockup_start() finally clears it.

[ ... ]

> +	if (primary_uses_cycles) {
> +		if (!atomic_read_acquire(&watchdog_cpus) &&
> +		    !atomic_read_acquire(&watchdog_configured_cpus))
> +			return false;
> +		if (!pmu_cpus)
> +			return true;
> +
> +		for_each_cpu(c, pmu_cpus) {
> +			if (READ_ONCE(per_cpu(watchdog_ev, c)) ||
> +			    READ_ONCE(per_cpu(watchdog_configured_cpu, c)))
> +				return true;
> +		}
> +		return false;
> +	}

[Severity: Low]
Can the system-wide atomic fast-path counters still fall back to an O(N)
remote per-CPU scan on multi-PMU or partial watchdog_cpumask setups?

When the watchdog is enabled on one PMU cluster (or on higher-numbered
CPUs) while another PMU cluster is excluded via watchdog_cpumask, the
global counters stay non-zero.  Every per-task (cpu =3D=3D -1) query during
validate_group() -- including KVM guest PMCCNTR_EL0 reload traps via
kvm_pmu_create_perf_event() -- then scans up to all CPUs in pmu_cpus,
reading remote per-CPU cachelines on each call.

[ ... ]

> @@ -146,23 +239,30 @@ static struct perf_event *hardlockup_detector_event=
_create(unsigned int cpu)
>  void watchdog_hardlockup_enable(unsigned int cpu)
>  {
>  	struct perf_event *evt;
> +	bool used_fallback;
> =20
>  	WARN_ON_ONCE(cpu !=3D smp_processor_id());
> =20
> -	evt =3D hardlockup_detector_event_create(cpu);
> +	evt =3D hardlockup_detector_event_create(cpu, &used_fallback);
>  	if (IS_ERR(evt)) {
>  		pr_debug("Perf event create on CPU %d failed with %ld\n", cpu,
>  			 PTR_ERR(evt));
>  		return;
>  	}

[Severity: Medium]
Does a failure in hardlockup_detector_event_create() leave PMCCNTR_EL0
permanently reserved on that online CPU?

If perf_event_create_kernel_counter() fails (for example with -EBUSY from
exclusive_event_installable() when an exclusive perf event is active),
watchdog_hardlockup_enable() returns with watchdog_ev still NULL.
Immediately afterward, watchdog_hardlockup_start() unconditionally sets
watchdog_configured_cpu for every CPU in watchdog_cpumask, so
hardlockup_detector_perf_uses_cycles() keeps returning true and denying
PMCCNTR_EL0 (and rejecting 64-bit rdpmc CPU_CYCLES opens with
-EOPNOTSUPP) until a later reconfiguration.

> =20
> +	WARN_ONCE(this_cpu_read(watchdog_ev), "unexpected watchdog_ev leak");
> +	WRITE_ONCE(*this_cpu_ptr(&watchdog_ev), evt);
> +	if (used_fallback) {
> +		WRITE_ONCE(*this_cpu_ptr(&watchdog_ev_fallback), true);
> +		atomic_inc_return_release(&watchdog_fallback_cpus);
> +	} else {
> +		WRITE_ONCE(*this_cpu_ptr(&watchdog_ev_fallback), false);
> +	}
> +
>  	/* use original value for check */
>  	if (!atomic_fetch_inc(&watchdog_cpus))
>  		pr_info("Enabled. Permanently consumes one hw-PMU counter.\n");
> =20
> -	WARN_ONCE(this_cpu_read(watchdog_ev), "unexpected watchdog_ev leak");
> -	this_cpu_write(watchdog_ev, evt);
> -
>  	watchdog_init_timestamp();
>  	perf_event_enable(evt);

[Severity: Medium]
Can enabling the watchdog on a CPU that already has N_gp pinned GP events
and a pinned CPU_CYCLES event still put the watchdog into
PERF_EVENT_STATE_ERROR?

perf_event_groups_insert() assigns the new watchdog event a higher
group_index than the pre-existing pinned events.  When perf_event_enable()
triggers ctx_resched() -> visit_groups_merge() -> merge_sched_in(), the
pre-existing pinned CPU_CYCLES event is visited first, denied PMCCNTR_EL0
by armv8pmu_cycle_reserved_for_watchdog(), and fails with -EAGAIN because
all GP counters are occupied.

merge_sched_in() then sets msd->can_add_hw =3D 0 and moves that event to
PERF_EVENT_STATE_ERROR.  When merge_sched_in() next visits the watchdog
event, group_can_go_on(evt, 0) returns 0 without calling group_sched_in(),
putting the watchdog into PERF_EVENT_STATE_ERROR even though PMCCNTR_EL0
is unused.

[ ... ]

> @@ -180,7 +280,11 @@ void watchdog_hardlockup_disable(unsigned int cpu)
>  	if (event) {
>  		perf_event_disable(event);
>  		perf_event_release_kernel(event);
> -		this_cpu_write(watchdog_ev, NULL);
> +		WRITE_ONCE(*this_cpu_ptr(&watchdog_ev), NULL);
> +		if (this_cpu_read(watchdog_ev_fallback)) {
> +			WRITE_ONCE(*this_cpu_ptr(&watchdog_ev_fallback), false);
> +			atomic_dec(&watchdog_fallback_cpus);
> +		}
>  		atomic_dec(&watchdog_cpus);
>  	}

[Severity: Medium]
Does clearing watchdog_ev_fallback here drop PMCCNTR_EL0 reservation
across CPU hotplug online and reconfiguration windows?

In fallback-to-cycles mode (for example nmi_watchdog=3Dr1e),
hardlockup_detector_perf_uses_cycles() checks only the live
watchdog_ev_fallback flag with no persistent configured state:

CPU0 (hotplug online)             CPU1 (perf_event_open)
CPUHP_AP_PERF_ONLINE
  perf_event_init_cpu()
                                  perf_event_open(pinned CPU_CYCLES)
                                    watchdog_ev_fallback =3D=3D false
                                    validate_group() passes
                                    installs with lower group_index
CPUHP_AP_WATCHDOG_ONLINE
  watchdog_hardlockup_enable()
    perf_event_enable(evt)
      merge_sched_in()            <-- earlier pinned event fails (-EAGAIN),
                                      clears msd->can_add_hw, watchdog
                                      enters PERF_EVENT_STATE_ERROR

A similar unreserved window exists during reconfiguration between
softlockup_stop_all() and softlockup_start_all(), allowing a racing
pinned cycle event to break fallback watchdog re-enablement when GP
counters are full.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229063607.3119=
3-1-xiehongyu1@kylinos.cn?part=3D5
