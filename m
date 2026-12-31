Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703498;
	b=dSrzohYEhmod7vhhSwmwcxXkIvZJfaVz7KUwozVYM2sIvDJ979jIHiRCPRxD1CIuIjgL
	 08OOqJVxqeI/IfLc0a5HLYpvn/7QbS7ki0wBD8IlAS4yWkqSqFPaRrik46VxTbwHCJJeA
	 kLawRu+sCzVhVODM5heLJ2fqHOJQvuWZSMNYH9rY34aJtJ7x7oISolsWVkMSr8B3XeydV
	 tmfIgwYMU9xoKwcuzWC7x1LVUAYWnfILGJgom5ojP2nixgdLB30csuthqoZBWCjsOMem9
	 vYApllhyXZ2kN+uk+uXDFGdhSdlEn7VX5tx/v21VSUd1u4Zd4iqdDgeltt1LeDt1hEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+tSyYxZ0w3z9qyNbzj9/7nNx/Hn0ouHk/zAGcEpPKCM=;
	b=gP6i42lSs497EmHTnn/SB04jvPZCq3xRIT2W6KaEBW/sawt8lqBVEJIvtzfryXq9lJUW
	 4ylYQdiXEtq8Eb7lF5eHNZWNPSNqVEPkZ/rmtJbE0FtMBwcQFLqqv5VojHvHxZ+aSL5hw
	 oDQm7AZBtpD7IpY3X6M036KoFUfum+KBI84EZo/bFKYz/EkMbcFPNjrM/8iWO60QPis0S
	 iO8vlJ6xv28HjiUEikvPuPgbp2AJ69P5KGbYPozD3f0JiwMNbXZB/8slxqc/1BBqHr02U
	 O2Tbd1V+vpCYglyj+YNTkGsMbLUGUqG/JpDnQSYuf1aFUsREwDU8vyEZCi2Za75Dynw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgAHp6B0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735CE606A31F;
	Thu, 31 Dec 2026 07:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgAHp6B0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9834D1F000DB;
	Thu, 31 Dec 2026 07:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703498;
	bh=+tSyYxZ0w3z9qyNbzj9/7nNx/Hn0ouHk/zAGcEpPKCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hgAHp6B0zMfpdKQdk+OjnJw7LIuCZaSo4HcPRtd2fCWxiPJD/2a6IxMFbj408fwd/
	 lHkVwOwy60MdnCCacOSHS+mQG1jPjtN7EKuFYwRUKYR0fOOpRk93zjUbU7Shbb7StO
	 kbADXnBopunhR/xyGRwgdw5qdyOS3jMkpHPXmPBjZrq55buZSDXlpEuiF3njmKmUN2
	 uBl5wXYL1SD1ygjULS/bbyeWR7cBG9t/WEdIoQJzF0nOfOslagOR9f1EGXFF0I8iau
	 VwaWtbQ4AYT18Z9fT/+rALu4QeLDiCAe4EZoT+1kZy4vGaXIs65WS7rMQfaY167feK
	 FYSR7Osze2/fQ==
Message-ID: <sashiko-outbox-293688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/7] perf: arm_pmuv3: reserve cycle counter for
 kernel hardlockup watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261231073111.22366-6-xiehongyu1@kylinos.cn>
References: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
 <20261231073111.22366-6-xiehongyu1@kylinos.cn>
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
Date: Thu, 31 Dec 2026 07:51:37 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] perf: arm_pmuv3: PMU-wide cycle reservation rejects isolated
  non-watchdog tasks
- [Medium] perf: arm_pmuv3: unlocked task->cpus_ptr read without
  task->pi_lock
- [Medium] perf: armv8pmu_can_use_pmccntr() breaks watchdog in
  merge_sched_in()
- [Medium] watchdog: watchdog_hardlockup_start() publishes reservation
  too late
- [Medium] watchdog: watchdog_hardlockup_start() restores reservation
  after enable fails
- [Low] perf: arm_pmu: armpmu_update_irq_nmi() reads global cpu_irq not
  hw_events->irq
- [Low] perf: arm_pmuv3: task->cpus_ptr check bypasses heterogeneous PMU
  validation
- [Low] watchdog: unused EXPORT_SYMBOL_GPL exports in
  kernel/watchdog_perf.c
- [Low] perf: arm_pmuv3: per-PMU irq_is_nmi gate mismatches global
  has_nmi watchdog
- [Low] perf: arm_pmuv3: 64-bit non-rdpmc cycles bypass reservation on
  1-GP PMUs
- [Low] watchdog: watchdog_hardlockup_start() misses fallback state for
  offline CPUs
- [Low] watchdog: racy watchdog_cpumask read in
  watchdog_hardlockup_disable()
- [Low] watchdog/perf: O(N) per-CPU scan in
  hardlockup_detector_perf_uses_cycles()
--

commit 1f4544bb3f642a38e67193ec1d055404cf70398a
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog

This commit reserves PMCCNTR_EL0 on NMI-capable arm_pmuv3 PMUs for the
kernel perf hardlockup watchdog when CONFIG_HARDLOCKUP_DETECTOR_PERF is
enabled, routing non-watchdog CPU_CYCLES events to general-purpose
counters.  It also adds per-PMU NMI tracking in arm_pmu and lockless
watchdog cycle-usage queries in kernel/watchdog_perf.c.

> diff --git a/drivers/perf/arm_pmu.c b/drivers/perf/arm_pmu.c
> index 1150695653892..c6bd20487681e 100644
> --- a/drivers/perf/arm_pmu.c
> +++ b/drivers/perf/arm_pmu.c
> @@ -614,6 +614,33 @@ armpmu_find_irq_ops(const struct cpumask *affinity, =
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
> +	bool any_nmi =3D false;
> +	int cpu;
> +
> +	for_each_cpu(cpu, &pmu->supported_cpus) {
> +		const struct pmu_irq_ops *ops;
> +
> +		/* Pairs with smp_store_release() in armpmu_request_irq(). */
> +		if (!smp_load_acquire(&per_cpu(cpu_irq, cpu)))
> +			continue;
> +		ops =3D READ_ONCE(per_cpu(cpu_irq_ops, cpu));
> +		if (ops =3D=3D &pmunmi_ops || ops =3D=3D &percpu_pmunmi_ops) {
> +			any_nmi =3D true;
> +			break;
> +		}
> +	}
> +	WRITE_ONCE(pmu->irq_is_nmi, any_nmi);
> +}

[Severity: Low]
Can armpmu_update_irq_nmi() inherit NMI state from an IRQ that does not
belong to pmu?

It inspects the global per_cpu(cpu_irq, cpu) and per_cpu(cpu_irq_ops, cpu)
without verifying that armpmu_get_cpu_irq(pmu, cpu) is non-zero and
matches.  On an interrupt-less DT PMU (where pmu_parse_irqs() sets
PERF_PMU_CAP_NO_INTERRUPT and all CPUs in supported_cpus while leaving
hw_events->irq zero), or an ACPI PMU with a mismatched PPI, this falsely
sets pmu->irq_is_nmi =3D true and reserves PMCCNTR_EL0 on a PMU that cannot
run the sampling watchdog on that IRQ.

[ ... ]

> diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
> index 6dff978deca3b..13cfdacac1b15 100644
> --- a/drivers/perf/arm_pmuv3.c
> +++ b/drivers/perf/arm_pmuv3.c

[ ... ]

> +static bool armv8pmu_cycle_reserved_for_watchdog(struct arm_pmu *armpmu,
> +						 struct perf_event *event,
> +						 int cpu)
> +{
> +	if (!IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) ||
> +	    !reserve_cycle_for_watchdog ||
> +	    !READ_ONCE(armpmu->irq_is_nmi))
> +		return false;

[Severity: Low]
Does gating on per-PMU armpmu->irq_is_nmi here leave PMCCNTR_EL0
unreserved on a regular-IRQ PMU that still runs the watchdog?

arch_perf_nmi_is_available() checks the global has_nmi flag from
arm_pmu_irq_is_nmi().  On a heterogeneous system where one PMU obtains
NMIs and another falls back to normal IRQs, watchdog_hardlockup_enable()
still installs a pinned CPU_CYCLES watchdog_ev on the regular-IRQ PMU,
but !READ_ONCE(armpmu->irq_is_nmi) returns false and lets pinned
non-watchdog CPU_CYCLES events contend with it.

> +	if (armv8pmu_is_watchdog_cycle_event(event))
> +		return false;
> +
> +	if (cpu < 0) {
> +		struct task_struct *task;
> +
> +		scoped_guard(rcu) {
> +			task =3D event->hw.target;
> +			if (!task && event->ctx)
> +				task =3D READ_ONCE(event->ctx->task);
> +			if (task &&
> +			    !cpumask_intersects(READ_ONCE(task->cpus_ptr),
> +						&armpmu->supported_cpus))
> +				return false;
> +		}
> +	}

[Severity: Medium]
Is reading task->cpus_ptr under rcu_read_lock() alone a data race with
task affinity updates?

set_cpus_allowed_common() updates p->cpus_ptr and p->cpus_mask with plain
stores under p->pi_lock and rq->lock, not RCU, so reading them without
task->pi_lock causes a data race and can produce torn multi-word cpumask
reads when NR_CPUS > 64.  In addition, migrate_disable_switch()
temporarily points task->cpus_ptr to cpumask_of(rq->cpu), which does not
reflect task->cpus_mask and can falsely make cpumask_intersects() return
false.

[Severity: Low]
Does filtering on transient task->cpus_ptr here bypass open-time PMU
reservation checks on heterogeneous systems?

event->pmu is fixed for the lifetime of the event while task affinity can
change at any time.  If a task currently affined to another PMU cluster
opens a per-task event bound to armpmu, this returns false and skips both
the -EOPNOTSUPP check in __armv8_pmuv3_map_event() for pre-FEAT_PMUv3p5
64-bit rdpmc CPU_CYCLES events and reservation accounting in
validate_group(), accepting an event or group that can never schedule on
either PMU.

> +	if (!hardlockup_detector_perf_uses_cycles(cpu, &armpmu->supported_cpus,
> +						  ARMV8_PMU_EVTYPE_EVENT,
> +						  ARMV8_PMUV3_PERFCTR_CPU_CYCLES))
> +		return false;

[Severity: Medium]
Does passing the full armpmu->supported_cpus mask here reject per-task
events for tasks pinned to isolated non-watchdog CPUs?

On a homogeneous arm64 system booted with nohz_full=3D,
lockup_detector_init() restricts watchdog_cpumask to housekeeping CPUs
while isolated CPUs share the same arm_pmu.  For per-task events (cpu =3D=3D
-1 in __armv8_pmuv3_map_event() and in validate_group(), where fake_pmu
leaves cpu =3D=3D -1), hardlockup_detector_perf_uses_cycles() returns true =
as
soon as any housekeeping CPU runs the watchdog, so perf_event_open()
rejects 64-bit rdpmc CPU_CYCLES events with -EOPNOTSUPP on
pre-FEAT_PMUv3p5 PMUs and shrinks validate_group() capacity even for tasks
pinned to isolated CPUs where PMCCNTR_EL0 is free.

> +	/*
> +	 * Reserve PMCCNTR_EL0 whenever at least one GP counter exists (or
> +	 * an even/odd chainable GP pair for non-rdpmc pre-FEAT_PMUv3p5 64-bit
> +	 * events) so user 64-bit rdpmc cycle events cannot bypass watchdog
> +	 * reservation on 1-GP-counter PMUs.
> +	 */
> +	if (!armv8pmu_has_long_event(armpmu) &&
> +	    armv8pmu_event_is_64bit(event) &&
> +	    !armv8pmu_event_want_user_access(event))
> +		return armv8pmu_has_chainable_gp_pair(armpmu);
> +
> +	return bitmap_weight(armpmu->cntr_mask,
> +			     ARMV8_PMU_MAX_GENERAL_COUNTERS) >=3D 1;
> +}

[Severity: Low]
Can a pinned 64-bit non-rdpmc CPU_CYCLES event bypass watchdog reservation
on a pre-FEAT_PMUv3p5 PMU with only one general-purpose counter?

On a 1-GP-counter PMU, armv8pmu_has_chainable_gp_pair() returns false, so
the event passes validate_group() and can claim PMCCNTR_EL0 during
watchdog absence windows such as CPU hotplug or reconfiguration.  When the
watchdog later re-enables, it cannot reclaim PMCCNTR_EL0 and enters
PERF_EVENT_STATE_ERROR if the sole GP counter is also occupied.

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
Can denying PMCCNTR_EL0 to a pre-existing CPU-pinned CPU_CYCLES event here
force the newly enabled watchdog event into PERF_EVENT_STATE_ERROR?

When nmi_watchdog is enabled at runtime on a CPU that already has all GP
counters filled by pinned events plus one pinned CPU_CYCLES event,
perf_event_groups_insert() gives the new watchdog event a higher
group_index.  watchdog_hardlockup_enable() publishes reservation state
before perf_event_enable() -> ctx_resched() reschedules pinned_groups in
ascending group_index order.

When visit_groups_merge() reaches the earlier pinned CPU_CYCLES event,
this check denies PMCCNTR_EL0, GP allocation returns -EAGAIN, and
merge_sched_in() clears msd->can_add_hw =3D 0.  When visit_groups_merge()
then reaches the watchdog event, group_can_go_on() sees can_add_hw =3D=3D 0
and skips group_sched_in(), forcing the watchdog into
PERF_EVENT_STATE_ERROR even though PMCCNTR_EL0 is free.

[ ... ]

> diff --git a/kernel/watchdog_perf.c b/kernel/watchdog_perf.c
> index a4f677c16b206..12852c3e09708 100644
> --- a/kernel/watchdog_perf.c
> +++ b/kernel/watchdog_perf.c

[ ... ]

> @@ -118,11 +127,129 @@ static void watchdog_overflow_callback(struct perf=
_event *event,
>  	watchdog_hardlockup_check(smp_processor_id(), regs);
>  }
> =20
> -static struct perf_event *hardlockup_detector_event_create(unsigned int =
cpu)
> +bool hardlockup_detector_perf_is_watchdog_event(const struct perf_event =
*event)
> +{
> +	return event && event->overflow_handler =3D=3D watchdog_overflow_callba=
ck;
> +}
> +EXPORT_SYMBOL_GPL(hardlockup_detector_perf_is_watchdog_event);

[Severity: Low]
Are EXPORT_SYMBOL_GPL(hardlockup_detector_perf_is_watchdog_event) and
EXPORT_SYMBOL_GPL(hardlockup_detector_perf_uses_cycles) needed?

Their only caller is drivers/perf/arm_pmuv3.c, and CONFIG_ARM_PMUV3 is
bool (built-in only), so neither symbol has a modular caller in the tree.

[ ... ]

> +void watchdog_hardlockup_start(void)
> +{
> +	bool active =3D (watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED) &&
> +		      watchdog_thresh > 0;
> +	unsigned long flags;
> +	int cpu;
> +
> +	raw_spin_lock_irqsave(&watchdog_perf_cfg_lock, flags);
> +	for_each_possible_cpu(cpu) {
> +		bool on =3D active && cpumask_test_cpu(cpu, &watchdog_cpumask);
> +		bool fb =3D on && per_cpu(watchdog_configured_fallback, cpu);
> +
> +		watchdog_perf_update_cpu_cfg_locked(cpu, on, fb);
> +	}
> +	raw_spin_unlock_irqrestore(&watchdog_perf_cfg_lock, flags);
> +}

[Severity: Medium]
Does publishing watchdog_configured_cpu in watchdog_hardlockup_start()
leave an unreserved window during reconfiguration?

In __lockup_detector_reconfigure(), softlockup_start_all() runs
watchdog_hardlockup_enable() across online CPUs before
watchdog_hardlockup_start() runs, and watchdog_hardlockup_enable() creates
the event before publishing watchdog_configured_cpu or watchdog_ev:

CPU0 (__lockup_detector_reconfigure)  CPU1 (perf_event_open)
softlockup_start_all()
  watchdog_hardlockup_enable(cpu)
    hardlockup_detector_event_create()
                                      perf_event_open(CPU_CYCLES)
                                        watchdog_ev/cfg still false
                                        pinned event gets lower group_index
    watchdog_perf_set_cpu_cfg(true)
    perf_event_enable(evt)            <-- merge_sched_in() -> STATE_ERROR
watchdog_hardlockup_start()

Also, during disable (nmi_watchdog=3D0 or watchdog_thresh=3D0),
softlockup_stop_all() calls watchdog_hardlockup_disable() before
watchdog_enabled and watchdog_thresh are updated, leaving
watchdog_configured_cpu stale true until watchdog_hardlockup_start() runs.

[Severity: Medium]
Does watchdog_hardlockup_start() restore reservation after
watchdog_hardlockup_enable() fails on an online CPU?

In __lockup_detector_reconfigure(), softlockup_start_all() runs
watchdog_hardlockup_enable(cpu) first.  If
hardlockup_detector_event_create() fails (for example with -EBUSY from
exclusive_event_installable()), watchdog_hardlockup_enable() clears
watchdog_configured_cpu and leaves watchdog_ev NULL, but
watchdog_hardlockup_start() immediately sets watchdog_configured_cpu back
to true for every CPU in watchdog_cpumask, leaking PMCCNTR_EL0 reservation
for a nonexistent watchdog event.

[Severity: Low]
Does computing fb from per_cpu(watchdog_configured_fallback, cpu) miss
fallback reservation for offline CPUs?

When a non-cycles raw watchdog event falls back to fallback_wd_hw_attr
(CPU_CYCLES), watchdog_hardlockup_probe() discards used_fallback and
softlockup_start_all() only runs on online CPUs, so CPUs offline at boot
or across a disable/re-enable cycle keep watchdog_configured_fallback
false.  When such a CPU later comes online, CPUHP_AP_PERF_ONLINE runs
before CPUHP_AP_WATCHDOG_ONLINE, leaving PMCCNTR_EL0 unreserved during
that window.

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
Can the global atomic fast path still fall into an O(N) per-CPU scan
across pmu_cpus?

When another PMU cluster runs the watchdog while armpmu->supported_cpus is
excluded from watchdog_cpumask (or lower-numbered CPUs in pmu_cpus are
excluded), watchdog_cpus and watchdog_configured_cpus remain non-zero, so
every cpu < 0 query from validate_group() (including KVM guest PMCCNTR_EL0
writes via kvm_pmu_create_perf_event()) scans remote per-CPU cachelines
across pmu_cpus.

[ ... ]

> @@ -180,9 +318,22 @@ void watchdog_hardlockup_disable(unsigned int cpu)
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
> +	/*
> +	 * Keep watchdog_configured_cpu set across temporary CPU hotplug
> +	 * offline while this CPU remains in watchdog_cpumask so system-wide
> +	 * CPU_CYCLES events cannot claim PMCCNTR_EL0 before hotplug online.
> +	 */
> +	if (!(watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED) ||
> +	    watchdog_thresh <=3D 0 ||
> +	    !cpumask_test_cpu(cpu, &watchdog_cpumask))
> +		watchdog_perf_set_cpu_cfg(cpu, false, false);
>  }

[Severity: Low]
Is reading watchdog_cpumask here a data race with watchdog sysctl writes?

During CPU hotplug offline, lockup_detector_offline_cpu() calls
watchdog_hardlockup_disable() under cpu_hotplug_lock without
watchdog_mutex.  Meanwhile, proc_watchdog_cpumask() writes
watchdog_cpumask via proc_do_large_bitmap() and proc_watchdog_update()
modifies it with cpumask_and() under watchdog_mutex before acquiring
cpus_read_lock().  Checking watchdog_allowed_mask instead, which is
protected by cpus_read_lock(), would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231073111.2236=
6-1-xiehongyu1@kylinos.cn?part=3D5
