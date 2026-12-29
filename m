Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527425;
	b=CgFLkH2ZTTSVrEo/nXwJ3naRscl63ITgAkKn2gt2H6Y0vSPS2peSKlWEnD6Vr9P5HRRp
	 nBRW1xxHhqyMFHtmvyaxkH5qs85tYdzLDD90vVsSv6SB87czw55oat1q+zHmJg4HY1jpZ
	 cHCeOgfdeDo86YofVJLU0q28YR+7mbT7fBQzgNz4kjxyEJGZ1vc+oSM+GFD4v1BZM+3pw
	 xbFlKmuOfI6Xcc28JrZ1rTGgoF4aAOJfN2b/jGNG4Ne5XaWgLz4UEApQa0Xkgkn5TvtcD
	 KrIEdMgllNOEWa7SgOYj7AJRHvD0LLAi0T1GoyR51CJtTLZ4sDQEc04VpTIjs/wNkFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527425;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TFfSQxqTfzaC0lVYlhGCSRAMXAWiNPuRTLplWPgDNww=;
	b=GeU+gC8sUXHrShk9C8NDOy3q0mmN8ud9+HfwW4LP4qWWZGWyn8Xv0rV6dImfIe+PTpsj
	 laSKus2KlnlVwTThO239sB2IuNNOmlHogzdRIu4zLAAbBH2EZddl4wrDeNFqSGRfG8dPC
	 CbK/tCaSYuzD6u+59BP/zd13tj9HAr3JlZm0G0IoOQtkUqxQLDz5ZVXHkHbM0NZbhCWKl
	 9uvzH8/2xE87lZnSFXQ+f4X8J9gMozJB18LSMbRWQ6wClh+rgvp6WloFsGtUx1r78OqUC
	 2aUlOeaOf/x7+IFR5n0F/5BmFwBVm+45rwF2mMRdaXMzpizdQ+YfIiYKH8gubroES8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMb117se;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C247606A31F;
	Tue, 29 Dec 2026 06:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMb117se
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26AB1F000D9;
	Tue, 29 Dec 2026 06:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798527425;
	bh=TFfSQxqTfzaC0lVYlhGCSRAMXAWiNPuRTLplWPgDNww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bMb117setiFSqgQGErWARtNR8m78Q/1MdtGD6SqocXEly0V1p7AB1IBwMVvxDLADB
	 C0tBiGRrZ9l+xuxEqyo0YPe1Ho1IHDRGlv81xq/6e5oWn15SRMToxKyC0i1PR0higc
	 6VNpgQJEttiPisoFP+Wj4gSoZIOAqEiA75ZV8VrOrn759GjACZlE8hI6AToIgF4uNw
	 K+bm7hyQXGGYezSw99LMM93J2ZcCPIzLrfX4wDLivbgn1gwuzyXNjyWdLCwdyj8/PK
	 Rj0MPaMMLfwjBtfo/rC5uLKpx+iVHO3ZJ5DEUVeaAePdtKQq1/0NA296Q1YhgcGY5M
	 A5CxfDyBxdpOQ==
Message-ID: <sashiko-outbox-291222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/7] arm64: paravirt: implement
 kvm_check_and_clear_guest_paused() via PV_TIME_ST
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229063607.31193-3-xiehongyu1@kylinos.cn>
References: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
 <20261229063607.31193-3-xiehongyu1@kylinos.cn>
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
Date: Tue, 29 Dec 2026 06:57:04 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] arm64: paravirt: sustained >75% overcommit disables stall
  detectors
- [Medium] arm64: paravirt: per-vCPU steal bursts reset global RCU stall
  detection
- [Medium] arm64: paravirt: PV_TIME_ST does not measure VM pause,
  freeze, or migration
- [Medium] arm64: paravirt: redundant touch_nmi_watchdog() and missing
  hung-task reset
- [Medium] arm64: paravirt: RCU cap shrinks dt_run ceiling below
  sample_period, missing freezes
- [Medium] arm64: paravirt: RCU-capped thresh_ns triggers pause under
  ~50% overcommit
- [Medium] arm64: paravirt: baseline refresh zeroes pause_accum_ns
  instead of decaying it
- [Medium] arm64: paravirt: stale steal baselines mask host freezes on
  unpolled CPUs
- [Medium] arm64: paravirt: local-only pause check and
  wq_watchdog_touch() miss SMP vCPUs
- [Medium] arm64: paravirt: jiffies load and trylock added to
  para_steal_clock() hot path
- [Low] arm64: paravirt: ad-hoc extern of RCU-private
  rcu_cpu_stall_timeout
- [Low] arm64: paravirt: false sharing between stolen_time_region and
  pv_steal_state
- [Low] arm64: paravirt: O(nr_pools) pause checks in
  wq_watchdog_timer_fn() softirq
--

commit 4f34f766bc4b483f9d955da120d76ee937d8f1aa
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST

This patch implements kvm_check_and_clear_guest_paused() on arm64 using
SMCCC PV_TIME_ST stolen time to detect host CPU starvation bursts and
touch local watchdogs and RCU stall state upon resume.

> diff --git a/arch/arm64/kernel/paravirt.c b/arch/arm64/kernel/paravirt.c
> index ef77fcab7f61a..e65aa67afe9b1 100644
> --- a/arch/arm64/kernel/paravirt.c
> +++ b/arch/arm64/kernel/paravirt.c

[ ... ]

> @@ -29,7 +40,22 @@ struct pv_time_stolen_time_region {
>  	struct pvclock_vcpu_stolen_time __rcu *kaddr;
>  };
> =20
> +struct pv_steal_state {
> +	raw_spinlock_t lock;
> +	u64 last_steal_ns;
> +	u64 last_mono_ns;
> +	u64 pause_accum_ns;
> +	unsigned long last_refresh_jiffies;
> +	bool inited;
> +};
> +
>  static DEFINE_PER_CPU(struct pv_time_stolen_time_region, stolen_time_reg=
ion);
> +static DEFINE_PER_CPU(struct pv_steal_state, pv_steal_state);
> +static bool pv_time_active __ro_after_init;

[Severity: Low]
Will placing pv_steal_state immediately after stolen_time_region cause
false sharing?  Together they are 56 bytes in .data..percpu, so local
writes to pv_steal_state will invalidate remote CPUs' cached copies of
stolen_time_region.kaddr during cross-CPU update_rq_clock_task() calls.
Using DEFINE_PER_CPU_READ_MOSTLY for stolen_time_region or
DEFINE_PER_CPU_ALIGNED for pv_steal_state would separate them.

> +#ifdef CONFIG_RCU_STALL_COMMON
> +extern int rcu_cpu_stall_timeout;
> +#endif

[Severity: Low]
Should arch/arm64 reach directly into RCU's private rcu_cpu_stall_timeout
via an ad-hoc extern?  rcu_cpu_stall_timeout is only declared in
kernel/rcu/rcu.h, and pv_steal_current_thresh_ns() duplicates RCU's
internal [3, 300] clamping logic (omitting RCU_STALL_DELAY_DELTA) instead
of calling a public helper declared in include/linux/rcupdate.h.

[ ... ]

> @@ -66,18 +92,137 @@ static u64 para_steal_clock(int cpu)

[ ... ]

> +#ifdef CONFIG_RCU_STALL_COMMON
> +	{
> +		int rcu_thresh =3D clamp(READ_ONCE(rcu_cpu_stall_timeout), 3, 300);
> +
> +		/*
> +		 * Cap thresh_ns below rcu_cpu_stall_timeout so a large
> +		 * watchdog_thresh or lowered rcu_cpu_stall_timeout cannot
> +		 * cause check_cpu_stall() to miss a full host freeze.
> +		 */
> +		thresh_ns =3D min_t(u64, thresh_ns,
> +				  max_t(u64, (u64)rcu_thresh * NSEC_PER_SEC / 2,
> +					NSEC_PER_SEC));
> +	}
> +#endif

[Severity: Medium]
Can PV_TIME_ST actually detect a full host freeze, VM pause, or live
migration downtime?  In arch/arm64/kvm/pvtime.c:kvm_update_stolen_time(),
stolen_time is derived solely from current->sched_info.run_delay, which
only accrues while the host vCPU thread is in TASK_RUNNING waiting on a
runqueue.

When a VM is paused via QEMU stop/cont, SIGSTOP, the cgroup freezer, or
host suspend/resume, the vCPU thread is sleeping or stopped so stolen_time
does not advance over the pause.  And if live migration resets stolen_time
on the destination host (now_steal < *last_steal),
arm64_pv_steal_check_pause() resets the baseline and returns false, so
false-positive stall warnings still fire on resume.

[ ... ]

> +static void pv_steal_maybe_refresh_baseline(int cpu, u64 now_steal)
> +{
> +	struct pv_steal_state *st;
> +	unsigned long flags, now_jiffies =3D jiffies;
> +	u64 now_mono, dt_mono, dt_steal, thresh_ns;
> +
> +	if (cpu !=3D raw_smp_processor_id())
> +		return;
> +
> +	st =3D this_cpu_ptr(&pv_steal_state);
> +	if (time_before(now_jiffies, READ_ONCE(st->last_refresh_jiffies) + HZ))
> +		return;
> +
> +	if (!raw_spin_trylock_irqsave(&st->lock, flags))
> +		return;
> +
> +	if (!st->inited)
> +		goto unlock;
> +
> +	WRITE_ONCE(st->last_refresh_jiffies, now_jiffies);

[Severity: Medium]
Is it safe to add an unconditional jiffies load and periodic trylock work
to the para_steal_clock() scheduler hot path?  Because jiffies is volatile,
now_jiffies =3D jiffies cannot be sunk past the cpu !=3D raw_smp_processor_=
id()
check, pulling the globally dirtied jiffies cacheline on every local and
remote update_rq_clock_task() call under rq->lock.

When !st->inited (such as during secondary CPU bringup, teardown, or a
failed online callback), last_refresh_jiffies is never updated, so every
para_steal_clock() call executes raw_spin_trylock_irqsave() unthrottled.
Even in steady state, this runs a spinlock, ktime_get_mono_fast_ns(), and
64-bit division under rq->lock once per second.

[ ... ]

> +	if (dt_steal <=3D (dt_mono >> 2) &&
> +	    (dt_steal < (NSEC_PER_SEC >> 1) ||
> +	     (dt_mono - dt_steal) >=3D thresh_ns + (thresh_ns >> 1))) {
> +		st->last_steal_ns =3D now_steal;
> +		st->last_mono_ns =3D now_mono;
> +		st->pause_accum_ns =3D 0;
> +	}

[Severity: Medium]
Does zeroing st->pause_accum_ns here defeat the multi-interval accumulator
in arm64_pv_steal_check_pause()?

With default thresh_ns =3D 4s, a 3.5s pause stores pause_accum_ns =3D 3.5s =
on
the watchdog tick.  After just 1s of normal guest execution with zero
steal, pv_steal_maybe_refresh_baseline() sees dt_mono >=3D 1s and
dt_steal < 500ms and wipes pause_accum_ns to 0 instead of decaying it by
dt_mono - dt_steal, so a subsequent 3.5s pause again stays below 4s and
escapes detection.

[Severity: Medium]
Can stale baselines here still mask genuine host freezes on unpolled or
moderately overcommitted CPUs?

Because baseline advancement is gated on dt_steal <=3D (dt_mono >> 2),
sustained 30% steal pins last_steal_ns and last_mono_ns even after
dt_run >=3D 1.5 * thresh_ns; a subsequent 25s host freeze then arrives at
arm64_pv_steal_check_pause() with a large dt_run and <=3D75% total steal and
is discarded.  Similarly, on a nohz_full or idle CPU without softlockup
polling, resuming from a long tickless interval (e.g. 100s) plus a 25s
freeze into para_steal_clock() satisfies dt_steal <=3D (dt_mono >> 2) and
overwrites the baseline, erasing the freeze before
kvm_check_and_clear_guest_paused() runs.

[ ... ]

> @@ -165,3 +330,105 @@ int __init pv_time_init(void)

[ ... ]

> +	if (dt_steal >=3D thresh_ns && dt_run < thresh_ns + (thresh_ns >> 1)) {
> +		*accum_ns =3D 0;
> +		return true;
> +	}

[Severity: Medium]
Does capping thresh_ns against rcu_cpu_stall_timeout shrink the
1.5 * thresh_ns dt_run ceiling below watchdog_hrtimer's sample_period?

With watchdog_thresh =3D 60 (sample_period =3D 24s) and default
rcu_cpu_stall_timeout =3D 21, thresh_ns is capped to 10.5s, making the
dt_run ceiling 15.75s.  If a CPU sits in NOHZ idle for 16s within a single
24s sample_period and then hits a 25s host freeze, dt_run (16s) exceeds
15.75s and dt_steal (25s) is below 75% of dt_mono (41s), so
arm64_pv_steal_check_pause() returns false and check_cpu_stall() emits a
false-positive RCU stall.

[Severity: Medium]
Conversely, can the RCU cap cause this check to fire on every watchdog tick
under sustained ~50% overcommit?

With watchdog_thresh =3D 60 (sample_period =3D 24s) and default
rcu_cpu_stall_timeout =3D 21 (thresh_ns =3D 10.5s, 1.5 * thresh_ns =3D 15.7=
5s),
50% host overcommit produces dt_steal =3D 12s >=3D 10.5s and
dt_run =3D 12s < 15.75s on every 24s watchdog tick, returning true
indefinitely and masking genuine softlockups, workqueue lockups, and RCU
stalls.  The same occurs at default watchdog_thresh =3D 10 when
rcu_cpu_stall_timeout is set to 3 or 4.

> +	if (dt_steal > dt_mono - dt_mono / 4) {
> +		accum =3D (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
> +		accum +=3D dt_steal;
> +	} else {
> +		accum =3D (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
> +	}
> +	if (accum >=3D thresh_ns) {
> +		*accum_ns =3D 0;
> +		return true;
> +	}

[Severity: Medium]
Will sustained host overcommit above 75% disable stall detectors
indefinitely?

At default watchdog_thresh =3D 10 (sample_period =3D 4s, thresh_ns =3D 4s),
sustained 80% steal yields dt_steal =3D 3.2s and dt_run =3D 0.8s per tick, =
so
accum crosses 4s and resets to 0 every 8s forever.  Because each trigger
touches the local watchdogs and calls global rcu_cpu_stall_reset(), genuine
softlockups, workqueue lockups, and VM-wide RCU stalls are permanently
suppressed.

[ ... ]

> +bool kvm_check_and_clear_guest_paused(void)
> +{
> +	struct pv_steal_state *st;
> +	u64 now_steal, now_mono, thresh_ns;
> +	unsigned long flags;
> +	bool local_paused;
> +	int cpu;
> +
> +	if (!static_branch_unlikely(&paravirt_steal_enabled) || !pv_time_active)
> +		return false;
> +
> +	thresh_ns =3D pv_steal_current_thresh_ns();
> +
> +	local_irq_save(flags);
> +	cpu =3D smp_processor_id();
> +	if (!rcu_access_pointer(this_cpu_ptr(&stolen_time_region)->kaddr)) {
> +		local_irq_restore(flags);
> +		return false;
> +	}
> +
> +	now_mono =3D ktime_get_mono_fast_ns();
> +	now_steal =3D __para_steal_clock(cpu);
> +	st =3D this_cpu_ptr(&pv_steal_state);
> +
> +	raw_spin_lock(&st->lock);

[Severity: Low]
Is this work too heavy for wq_watchdog_timer_fn(), which calls
kvm_check_and_clear_guest_paused() once per non-empty worker pool in a
single timer softirq?  On large guests with hundreds of active pools, every
iteration repeats the IRQ disable, synchronizing arch-timer counter read in
ktime_get_mono_fast_ns(), RCU read section, and spinlock acquire/release
against the same local CPU's unchanged stolen_time.

[ ... ]

> +	if (local_paused) {
> +		touch_softlockup_watchdog_sync();
> +		wq_watchdog_touch(cpu);
> +		touch_nmi_watchdog();
> +		rcu_cpu_stall_reset();
> +	}

[Severity: Medium]
Should a local per-vCPU steal burst call global rcu_cpu_stall_reset()?

Because PV_TIME_ST tracks per-vCPU run_delay rather than a VM-wide stop, a
single contended vCPU hitting a local steal burst parks global
rcu_state.jiffies_stall and re-arms the full RCU stall timeout across all
CPUs.  This can delay or suppress genuine RCU CPU stall reports on
unstarved sibling vCPUs indefinitely.

[Severity: Medium]
Why call touch_nmi_watchdog() here, and shouldn't this call
reset_hung_task_detector() instead?

touch_nmi_watchdog() sets watchdog_hardlockup_touched =3D true and again
calls touch_softlockup_watchdog() (which already calls
wq_watchdog_touch()).  Since watchdog_timer_fn() has already kicked the
hardlockup detector, setting watchdog_hardlockup_touched skips the next
hardlockup check and delays detection of a real post-resume hardlockup.
Meanwhile, omitting reset_hung_task_detector() (unlike x86's
pvclock_touch_watchdogs()) leaves CONFIG_DETECT_HUNG_TASK exposed to
false-positive hung-task warnings after long starvation bursts.

[Severity: Medium]
Does touching only wq_watchdog_touch(cpu) and checking only the local CPU's
stolen_time miss remote vCPUs on SMP guests?

wq_watchdog_timer_fn() runs on one CPU and iterates over every bound
per-CPU worker pool, checking per_cpu(wq_watchdog_touched_cpu, pool->cpu).
After a whole-VM pause, the first iteration clears the timer CPU's pause
state and touches only its own timestamp, so subsequent iterations for
remote CPUs' bound pools still see stale timestamps and emit false-positive
workqueue lockup warnings.  Likewise, when a remote vCPU is starved
independently, an unstarved CPU in check_cpu_stall() only inspects its own
local stolen_time and still emits a cross-CPU RCU stall warning blaming the
starved vCPU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229063607.3119=
3-1-xiehongyu1@kylinos.cn?part=3D2
