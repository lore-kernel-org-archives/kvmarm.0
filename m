Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438496;
	b=FbFNQTxZ1QpIOOfW8V+8izLb4MpR0ObnwzQl7gIG/R/KtP5scgYsTYrsUk2JhdhUq1In
	 S2OK4DUhTaiix2f5p4mi1P4jFPGQGH84TB+kNWyA/C847fV+NweO7tqe+Wo/0xfu0mYno
	 4PQBYSrmOtyZAlaQ8T7daYdFQmNpeOgo7w97aiE1Igs6qfYywbntFA9wugn6folmtPfYL
	 dq+0xCAzarbPjGBXt0qr6iX1pRJsaCpAJjZ1gRI+MDEB+ItKsDL/no5JyrawDLoAmpupj
	 PIwULMzBIvBcD6ZyvvkmftRjIhz5kd4tGhTW6PgCysjWI2wQMyUTH/+8hl6Lfg/o4+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GY5lmO8CQPWGFvXFQSUE6X5hhrKoRaJ06CyOedSxhW0=;
	b=2amzUolVvIeOT3iQQsl5yDghUWo0FtgEw+ZR9LMrRxAyTBeiT9EUBd/xRTgn17I6jdfl
	 uvUZNkXJF3fshz/JrYbkGvZKEudbqeoSWqjyAVHWXeTBXagweBFG54vZj/l2fAgKSMFRj
	 gS4tZRzC08CIUyds5iFwL2XbbkiVyI8NAnqOIYtdUpo/f9pizdXl4B3421tiSsVb+AgQM
	 JlgBTTfvydnYLNLsh5Sb1x2/Yex/ic3NBwV7FMiMteiP/reVhJxdX2CC4p8qlXJaS9wnu
	 4ffuu7n13IfbeBv2Vv5d4MDm6/MiJAFmMpKKdq7u+ww9PEqpYS3vCw87PIoAEX0lMig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiK4YU+8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65716606A31F;
	Mon, 28 Dec 2026 06:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiK4YU+8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D086D1F000DA;
	Mon, 28 Dec 2026 06:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438496;
	bh=GY5lmO8CQPWGFvXFQSUE6X5hhrKoRaJ06CyOedSxhW0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NiK4YU+8yr9n77zaKuqD8W5mmjJwyaivXmaIg+BvBnmDYhxeGXlU9/6F0VqwtiC3M
	 9vJPQxtBfjY6iEyckBYEo35jyjjg0g3HY5Lp+nzYbWKkrsTj4WbBWIONZIlfYskVUh
	 cBPB5lP/B8Sup54l8Ufcay2Wnf7rYcfL109IGm/MxkURoh5+TzGUnaE0aKx2P3fljw
	 Q7pLyFXVJ7MWy5qjsecgO7SZEzipwd1mUN0iRkamCeEJSBirspmRYKppa2GKBXrVcd
	 Zwb7SqhGYsva15Nm8Yeq64CtxfWaGjnc6/csZHRK+RWIlmu1cyyrIESKt9He2LTUPj
	 YzU7LkCx1IhUw==
Message-ID: <sashiko-outbox-290055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] perf: arm_pmuv3: reserve cycle counter for kernel
 hardlockup watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228055646.13626-6-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228055646.13626-6-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 06:14:55 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] perf/arm_pmuv3: armv8pmu_is_watchdog_cycle_event()
  misclassifies events
- [High] perf/arm_pmuv3: reserves PMCCNTR_EL0 when hardlockup watchdog
  is inactive
- [Medium] perf/arm_pmuv3: cycle reservation ignores PMCR_EL0.N and KVM
  vPMU counters
- [Medium] perf/arm_pmuv3: writable reserve_cycle_for_watchdog breaks
  perf invariants
- [Medium] perf: arm_pmuv3: unsynchronized hw.idx read in
  validate_group() after toggle
- [Low] perf/arm_pmuv3: KCSAN data race on writable
  reserve_cycle_for_watchdog param
- [Low] perf/arm_pmuv3: commit message misstates counter exhaustion as
  -ENOSPC
--

commit 0152d21561f9e15f247fb6767ed404047c3f18ff
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog

This commit adds a reserve_cycle_for_watchdog module parameter to arm_pmuv3
(enabled by default when CONFIG_HARDLOCKUP_DETECTOR_PERF is set) so
non-watchdog CPU_CYCLES events decline PMCCNTR_EL0 and fall back to
general-purpose counters instead.

> On arm64 platforms using CONFIG_HARDLOCKUP_DETECTOR_PERF, pinned
> userspace or profiling CPU_CYCLES events can occupy PMCCNTR_EL0 and
> exhaust hardware counters, causing hardlockup watchdog registration or
> hotplug re-enablement to fail with -ENOSPC (Scenario S5).

[Severity: Low]
Is the commit message accurate in saying that counter exhaustion causes
hardlockup watchdog registration to fail with -ENOSPC?

validate_group() validates against a zeroed fake_pmu rather than currently
occupied counters, so perf_event_create_kernel_counter() succeeds.  When
perf_event_enable() later tries to schedule the event onto a full PMU,
armv8pmu_get_single_idx() returns -EAGAIN and merge_sched_in() moves the
pinned event to PERF_EVENT_STATE_ERROR.

> diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
> index 6dff978deca3b..75f0d4fc700cd 100644
> --- a/drivers/perf/arm_pmuv3.c
> +++ b/drivers/perf/arm_pmuv3.c

[ ... ]

> @@ -31,6 +33,12 @@
>  /* ARMv8 Cortex-A53 specific event types. */
>  #define ARMV8_A53_PERFCTR_PREF_LINEFILL				0xC2
> =20
> +static bool reserve_cycle_for_watchdog =3D
> +	IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF);

[Severity: High]
Should PMCCNTR_EL0 be reserved based only on compile-time
CONFIG_HARDLOCKUP_DETECTOR_PERF when the hardlockup watchdog is not active
at runtime?

On arm64, irqchip.gicv3_pseudo_nmi defaults to off, so
arch_perf_nmi_is_available() returns false and the perf hardlockup watchdog
never runs; it is also inactive with nmi_watchdog=3D0 or on nohz_full CPUs.
Reserving PMCCNTR_EL0 anyway causes __armv8_pmuv3_map_event() to reject
64-bit userspace rdpmc CPU_CYCLES events on pre-ARMv8.5 CPUs with
-EOPNOTSUPP and reduces available hardware counters from N+1 to N while
PMCCNTR_EL0 sits idle.

> +module_param(reserve_cycle_for_watchdog, bool, 0644);
> +MODULE_PARM_DESC(reserve_cycle_for_watchdog,
> +		 "Reserve PMCCNTR_EL0 for kernel hardlockup watchdog cycle event");

[Severity: Medium]
Can toggling reserve_cycle_for_watchdog from 0 to 1 at runtime break
already-opened perf events and leave PMCCNTR_EL0 occupied?

Because the parameter uses default param_ops_bool without stopping or
rescheduling active PMU events, already-opened 64-bit rdpmc CPU_CYCLES
events on pre-ARMv8.5 PMUs (and N+1-event groups) begin returning -EAGAIN
on every armpmu_add(), moving pinned events permanently into
PERF_EVENT_STATE_ERROR.  Non-watchdog events already holding PMCCNTR_EL0
are also never evicted, and a toggle during validate_group() can evaluate a
leader and its siblings under conflicting policies.

Making the parameter read-only (0444) avoids these state inconsistencies.

[ ... ]

> @@ -983,6 +991,24 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_even=
ts *cpuc,
>  	return -EAGAIN;
>  }
> =20
> +VISIBLE_IF_KUNIT bool
> +armv8pmu_is_watchdog_cycle_event(const struct perf_event *event)
> +{
> +	return !(event->attach_state & PERF_ATTACH_TASK) &&
> +	       event->attr.pinned &&
> +	       event->overflow_handler &&
> +	       event->attr.type =3D=3D PERF_TYPE_HARDWARE &&
> +	       event->attr.config =3D=3D PERF_COUNT_HW_CPU_CYCLES;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(armv8pmu_is_watchdog_cycle_event);

[Severity: High]
Does armv8pmu_is_watchdog_cycle_event() misclassify both userspace
CPU_CYCLES events and raw watchdog events?

perf_event_alloc() assigns perf_event_output_forward or
perf_event_output_backward whenever no custom handler is passed, so
event->overflow_handler is always non-NULL.  Any pinned per-CPU or cgroup
hardware CPU_CYCLES event opened via perf_event_open(2) by a CAP_PERFMON
process (or an unprivileged user when kernel.perf_event_paranoid <=3D 0)
satisfies all five checks and can still occupy PMCCNTR_EL0.

Conversely, booting with nmi_watchdog=3Dr11 sets wd_hw_attr.type to
PERF_TYPE_RAW in hardlockup_config_perf_event(), so the actual hardlockup
watchdog fails the PERF_TYPE_HARDWARE check and is denied PMCCNTR_EL0.
Checking !is_default_overflow_handler(event) distinguishes kernel handlers
from default userspace events.

> +static bool armv8pmu_cycle_reserved_for_watchdog(const struct perf_event=
 *event)
> +{
> +	return IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) &&
> +	       READ_ONCE(reserve_cycle_for_watchdog) &&
> +	       !armv8pmu_is_watchdog_cycle_event(event);
> +}

[Severity: Low]
Does reading reserve_cycle_for_watchdog with READ_ONCE() here race with
sysfs writes under KCSAN?

param_set_bool() passes &reserve_cycle_for_watchdog directly to
kstrtobool(), which performs a plain unmarked store under
kernel_param_lock() while armpmu_event_init() and armpmu_add() read it
without that lock.  Making the parameter read-only (0444) or using a custom
setter with WRITE_ONCE() prevents the data race.

>  static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
>  				     struct perf_event *event)
>  {
> @@ -993,6 +1019,9 @@ static bool armv8pmu_can_use_pmccntr(struct pmu_hw_e=
vents *cpuc,
>  	if (evtype !=3D ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
>  		return false;
> =20
> +	if (armv8pmu_cycle_reserved_for_watchdog(event))
> +		return false;

[Severity: Medium]
What happens here on PMUs with PMCR_EL0.N =3D=3D 0 (or PMCR_EL0.N =3D=3D 1 =
for
64-bit events on pre-ARMv8.5 hardware) and on KVM hosts running vPMU
workloads?

When PMCR_EL0.N is 0, cpu_pmu->cntr_mask contains only ARMV8_PMU_CYCLE_IDX,
so denying PMCCNTR_EL0 makes armv8pmu_get_single_idx() return -EAGAIN and
causes validate_group() to reject all non-watchdog CPU_CYCLES events with
-EINVAL.  Similarly, on pre-ARMv8.5 PMUs with PMCR_EL0.N =3D=3D 1, 64-bit
CPU_CYCLES events cannot chain two general-purpose counters and fail with
-EINVAL.

On KVM hosts, kvm_pmu_create_perf_event() backs guest PMCCNTR_EL0 with a
task-bound host CPU_CYCLES event that is denied host PMCCNTR_EL0 and
consumes 1-2 host general-purpose counters, while
kvm_arm_pmu_get_max_counters() still advertises all host general-purpose
counters to the guest.

[ ... ]

> @@ -1024,12 +1053,13 @@ static int armv8pmu_get_event_idx(struct pmu_hw_e=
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

[Severity: Medium]
Can falling through to armv8pmu_event_is_chained() during validate_group()
read a stale event->hw.idx and undercount chained counters after a runtime
toggle?

On a pre-ARMv8.5 PMU with reserve_cycle_for_watchdog set to 0, a 64-bit
non-rdpmc CPU_CYCLES group leader L can be actively scheduled on
PMCCNTR_EL0 (L->hw.idx =3D=3D 31).  After toggling the parameter to 1, addi=
ng a
sibling S runs validate_group() holding only ctx->mutex, not ctx->lock:

CPU0                                  CPU1
                                      armpmu_add(L)
                                        L->hw.idx =3D 31 (ARMV8_PMU_CYCLE_I=
DX)
perf_try_init_event(S)
  validate_group(S)
    armv8pmu_get_event_idx(..., L)
      armv8pmu_can_use_pmccntr() -> false
      armv8pmu_event_is_chained(L)
        reads L->hw.idx =3D=3D 31         <-- unsynchronized read; 31 < 31 =
false
      armv8pmu_get_single_idx()       <-- reserves 1 counter instead of 2

Because ARMV8_PMU_CYCLE_IDX equals ARMV8_PMU_MAX_GENERAL_COUNTERS (31),
armv8pmu_event_is_chained() returns false and validate_group() reserves
only 1 general-purpose counter instead of 2 consecutive chained counters.
Once L is descheduled and armpmu_del() resets L->hw.idx to -1, the admitted
group can never be scheduled together.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228055646.1362=
6-1-xiehongyu1@kylinos.cn?part=3D5
