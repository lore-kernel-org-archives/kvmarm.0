Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703530;
	b=AGtkAfloGc9BUiR8Tlp+7T9IRfnyE+BkMvfejPp5nCh0eRuF6+cRc/reLOUX/n8UX1nV
	 VqyirGGRjDsGw3nCu4m8K/Svxb0AsbT8/QLeratyNGkrlwUTlnSAoWo2xUM3xkSUTtY21
	 DCfVmOFKAQnWm85fi2X1J3yp9oQ4QXwz5Q96qsutjwEqN/a0gzrdzYgi1XUBlqnaIgowM
	 e4k5Eqmx+RN/YtM8htjfosqPyZOyG/hjJol7LtXmc2tzQrsXQ+nN5Igun4SavkzKPiRgh
	 JhQC8QkotILoyh3RKUwkOlPOOZJXkdJMO+97GKMkjDPIG5DVy8glnKZvC6YsX17wUCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j2kqHRBwP0kDVoqYAifo7AUniV5MX0b0RU1lVNtaeE0=;
	b=X81zfy+pakl4m4sqU8rQ2k3kWpHtz2dot0zCLtmPjGj0H/2Ug8yXnI+Cwo3gorO4P/TC
	 AZhWxGMP1p8z0JuhFxelpWHvryMmi2InC3zd1GcUkW0MHHed7bDFzNiMzAG240/uEMWma
	 zgFYxBvZiGAbarS77soFqSX8LJMvxVdaZNAJboX9woVnNC1HNTyOKw27IfWXgwXW7djEW
	 H3sJDuNs+yjgTUq/xXGPqmi6i76XiR7QNqXLfYmtHlvDjRPaBgHcA1ydsh7Yn3bHI+kiv
	 u8hXOdJ5AABkOoObjvF+LOQIGId6c9ZpZMy5y+rA3X59MOR96adqGtqttgBXsKwpslg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLj0vgdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95567606A31F;
	Thu, 31 Dec 2026 07:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLj0vgdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B775A1F000DC;
	Thu, 31 Dec 2026 07:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703530;
	bh=j2kqHRBwP0kDVoqYAifo7AUniV5MX0b0RU1lVNtaeE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oLj0vgdWMqU6nV8b/usvKkBYFehiUclP/oRFNOxNqZy2eaopkOyWEqQribPu/RP29
	 T0my9db8++4unLjJyY9RCXPlxu2Qc5f5Y+B6dEnaKkFD2t5mkEckNMjZmc6BsPOAuk
	 M3vKzseV7t4iKuoDfK0urBZA/qdlHVPhQSBje14vmDWkVjH4+X6PYJz4/roaOyXA6u
	 YeIPoaf/nkDiVIpbgQjSWmJjFFgbJEk4XVMag/2QoSNVLZbMJ7Pumm+Sqvd963tNoK
	 6zO7tg1VQYfE6XJy8X7KMDxSdwdlQ1F+Sgo2zC/APbdUBqXkjqeXMlemdEy/eIFp+Q
	 HkKuGkn5Cghaw==
Message-ID: <sashiko-outbox-293690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/7] arm64: paravirt: implement
 kvm_check_and_clear_guest_paused() via PV_TIME_ST
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261231073111.22366-3-xiehongyu1@kylinos.cn>
References: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
 <20261231073111.22366-3-xiehongyu1@kylinos.cn>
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
Date: Thu, 31 Dec 2026 07:52:09 +0000

Thank you for your contribution! Sashiko AI review found 17 potential
issues to consider:
- [Medium] arm64: paravirt: paused_cpus =3D=3D online_cpus breaks VM-wide
  pause reset
- [Medium] arm64: paravirt: remote pause consumption skips local
  watchdog touches
- [Medium] arm64: paravirt: mid-loop return drops consumed RCU stall
  resets
- [Medium] arm64: paravirt: pv_steal_current_thresh_ns() ignores
  watchdog_enabled
- [Medium] arm64: paravirt: overwriting recent_pause_ns blocks
  cumulative RCU reset
- [Medium] arm64: paravirt: unconditional 2*thresh_ns check causes false
  pause hits
- [Medium] arm64: paravirt: sampling outside st->lock rewinds steal
  baselines
- [Medium] arm64: paravirt: concurrent watchdogs clear pause state for
  check_cpu_stall()
- [Medium] arm64: paravirt: hot-path jiffies load and 1 Hz sampling
  under rq->lock
- [Medium] arm64: paravirt: sustained >75% steal permanently disables
  stall detectors
- [Medium] arm64: paravirt: capped thresh_ns and stale baselines drop
  host freezes
- [Medium] arm64: paravirt: PV_TIME_ST cannot detect VM suspension or
  migration
- [Medium] arm64: paravirt: O(N^2) cross-CPU lock sweep in guest pause
  checks
- [Medium] rcu: rcu_cpu_owes_gp_qs() misses preempted readers on
  rnp->gp_tasks
- [Medium] arm64: paravirt: buddy hardlockup check runs before guest
  pause check
- [Medium] arm64: paravirt: unrefreshed steal baselines and buddy_grace
  mask lockups
- [Low] arm64: paravirt: dead fallback in pv_steal_sample_cpu() leaves
  stale mono
--

commit f86d567e77a75115bfad1a2d968c9c2774a9347b
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST

This commit adds standalone arm64 kvm_para.h headers and implements
kvm_check_and_clear_guest_paused() using SMCCC PV_TIME_ST stolen-time
tracking to suppress guest lockup, workqueue, and RCU stall warnings after
host pauses.

> When a VM or vCPU experiences severe host CPU starvation
> or VM-wide suspension, guest stall detectors can emit false-positive
> softlockup, hardlockup, RCU CPU stall, or workqueue stall warnings upon
> resume.

[Severity: Medium]
Can PV_TIME_ST stolen_time detect VM-wide suspension or live migration on
KVM/arm64?

Unlike x86 kvmclock, KVM/arm64 derives stolen_time strictly from
current->sched_info.run_delay in kvm_update_stolen_time().  Because
sched_info_depart() only accumulates run_delay while a vCPU thread stays
runnable, VMM-driven pauses (such as QEMU stop/cont, cgroup freezer, or
live migration downtime) do not advance stolen_time.  When live migration
resets stolen_time on the destination host so now_steal < last_steal,
__arm64_pv_steal_eval_pause() also resets the baseline and returns false,
so post-resume stall warnings still fire.

> diff --git a/arch/arm64/kernel/paravirt.c b/arch/arm64/kernel/paravirt.c
> index ef77fcab7f61a..bb58c4886c23f 100644
> --- a/arch/arm64/kernel/paravirt.c
> +++ b/arch/arm64/kernel/paravirt.c

[ ... ]

> @@ -63,6 +95,184 @@ static u64 para_steal_clock(int cpu)

[ ... ]

> +	s1 =3D le64_to_cpu(READ_ONCE(kaddr->stolen_time));
> +	for (i =3D 0; i < 3; i++) {
> +		mono =3D ktime_get_mono_fast_ns();
> +		s2 =3D le64_to_cpu(READ_ONCE(kaddr->stolen_time));
> +		if (s1 =3D=3D s2)
> +			break;
> +		s1 =3D s2;
> +	}
> +	if (s1 !=3D s2)
> +		mono =3D ktime_get_mono_fast_ns();

[Severity: Low]
Can the post-loop if (s1 !=3D s2) fallback ever execute?  Because s1 =3D s2=
 runs
unconditionally at the end of the final iteration, s1 =3D=3D s2 always holds
after the loop, so three consecutive mid-sample preemptions return a stale
pre-preemption mono paired with a post-preemption stolen_time.

[ ... ]

> +static u64 pv_steal_current_thresh_ns(void)
> +{
> +	u64 thresh_ns =3D U64_MAX;
> +	u64 rcu_ns =3D pv_steal_rcu_thresh_ns();
> +	unsigned long wq_sec =3D wq_watchdog_thresh_secs();
> +
> +#ifdef CONFIG_LOCKUP_DETECTOR
> +	{
> +		int wthresh =3D READ_ONCE(watchdog_thresh);
> +
> +		if (wthresh > 0)
> +			thresh_ns =3D min(thresh_ns,
> +					arm64_pv_steal_thresh_ns(wthresh));
> +	}
> +#endif

[Severity: Medium]
Should pv_steal_current_thresh_ns() check READ_ONCE(watchdog_enabled) before
applying watchdog_thresh?

Disabling lockup detectors via nowatchdog or kernel.watchdog=3D0 clears
watchdog_enabled while leaving watchdog_thresh at 10.  Capping thresh_ns at
4s shrinks window_j from 21s to 8s and lets an unpolled 8s burst pin
last_steal_ns for up to 30s and falsely suppress a real workqueue stall.

> +	thresh_ns =3D min(thresh_ns, rcu_ns);
> +	if (wq_sec > 0) {
> +		u64 wq_ns =3D (wq_sec > U64_MAX / NSEC_PER_SEC) ?
> +			    U64_MAX : (u64)wq_sec * NSEC_PER_SEC;
> +
> +		thresh_ns =3D min(thresh_ns, max_t(u64, wq_ns / 2, NSEC_PER_SEC));
> +	}

[Severity: Medium]
Can capping thresh_ns to rcu_ns or wq_ns drop genuine host freezes in
[thresh_ns, 2 * thresh_ns)?

watchdog_hrtimer still fires at sample_period =3D 2 * watchdog_thresh / 5, =
so
raising watchdog_thresh (for example to 60s, sample_period =3D 24s) with the
default 21s RCU stall timeout gives thresh_ns =3D 10.5s and a 1.5 * thresh_=
ns
dt_run limit of 15.75s.  After 16s of NOHZ idle followed by a 20s freeze,
dt_run >=3D 1.5 * thresh_ns fails all four checks in
__arm64_pv_steal_eval_pause() and drops the freeze, which also breaks
VM-wide consensus if any idle or nohz_full CPU hits this.

[ ... ]

> +	if (!pv_steal_sample_cpu(cpu, &now_steal, &now_mono))
> +		return;
> +
> +	if (!raw_spin_trylock_irqsave(&st->lock, flags))
> +		return;
> +
> +	if (!st->inited)
> +		goto unlock;
> +
> +	WRITE_ONCE(st->last_refresh_jiffies, now_jiffies);
> +
> +	if (now_mono < st->last_mono_ns || now_steal < st->last_steal_ns) {
> +		st->last_steal_ns =3D now_steal;
> +		st->last_mono_ns =3D now_mono;
> +		st->win_steal_ns =3D now_steal;
> +		st->win_mono_ns =3D now_mono;
> +		st->pause_accum_ns =3D 0;
> +		st->post_pause_run_ns =3D 0;
> +		goto unlock;
> +	}

[Severity: Medium]
Can sampling (now_steal, now_mono) before acquiring st->lock rewind
st->last_steal_ns and st->last_mono_ns backwards and wipe pause_accum_ns?

Both pv_steal_maybe_refresh_baseline() and kvm_check_and_clear_guest_paused=
()
call pv_steal_sample_cpu() outside st->lock:

CPU0 (target)                     CPU1 (remote scan)
pv_steal_maybe_refresh_baseline()
  pv_steal_sample_cpu() -> (s1,m1)
                                  kvm_check_and_clear_guest_paused()
                                    pv_steal_sample_cpu() -> (s2,m2)
                                    raw_spin_lock(&st->lock)
                                    st->last_steal_ns =3D s2
                                    st->last_mono_ns =3D m2
                                    raw_spin_unlock(&st->lock)
  raw_spin_trylock_irqsave(&st->lock)
  now_mono < st->last_mono_ns
  st->last_steal_ns =3D s1          <-- rewinds baseline, zeroes accum
  st->pause_accum_ns =3D 0

This can replay an already-consumed pause on the next poll or wipe
accumulated >75% steal time and miss a real pause.  Sampling under st->lock
(or ignoring samples older than the stored baseline) would avoid the rewind.

[ ... ]

> +static u64 para_steal_clock(int cpu)
> +{
> +	u64 ret =3D __para_steal_clock(cpu);
> +
> +	if (cpu =3D=3D raw_smp_processor_id())
> +		pv_steal_maybe_refresh_baseline(cpu);
> +	return ret;
> +}

[Severity: Medium]
Does calling pv_steal_maybe_refresh_baseline() from para_steal_clock()
introduce a hot-path regression under rq->lock?

update_rq_clock_task() calls paravirt_steal_clock() with rq->lock held and
IRQs disabled on every context switch, wakeup, and enqueue/dequeue.  Every
local call now reads global jiffies and st->last_refresh_jiffies, which
shares a cacheline (or 128-byte coherency granule on arm64) with
remote-scanned pause fields and st->lock.  At 1 Hz (or repeatedly while a
remote watchdog scan holds st->lock, since last_refresh_jiffies is only
updated after trylock succeeds), it also repeats RCU/stolen_time sampling,
ktime_get_mono_fast_ns(), an atomic trylock, and global threshold loads
while holding rq->lock.

[ ... ]

> @@ -165,3 +416,235 @@ int __init pv_time_init(void)

[ ... ]

> +	if (dt_steal >=3D thresh_ns &&
> +	    (dt_run < thresh_ns + (thresh_ns >> 1) ||
> +	     dt_steal >=3D (dt_run << 1) ||
> +	     dt_steal >=3D (thresh_ns << 1))) {
> +		if (pause_ns_out)
> +			*pause_ns_out =3D dt_steal;
> +		*accum_ns =3D 0;
> +		return true;
> +	}

[Severity: Medium]
Can the unconditional dt_steal >=3D (thresh_ns << 1) check misclassify mode=
st
steady overcommit as a host pause?

On a tickless nohz_full CPU running a compute workload, ticks are stopped
so para_steal_clock() does not refresh the baseline at 1 Hz; steady 20%
overcommit over 40s reaches dt_steal =3D 8s >=3D 2 * thresh_ns (with 80% gu=
est
run time) and triggers false pause detection.  On CPUs excluded from
watchdog_cpumask, the 30s baseline pinning in
pv_steal_maybe_refresh_baseline() also lets an old 8s burst suppress a
genuine workqueue or RCU stall developing up to 29s later.

> +	if (dt_steal > dt_mono - dt_mono / 4) {
> +		accum =3D (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
> +		accum +=3D dt_steal;
> +	} else {
> +		accum =3D (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
> +	}
> +	if (accum >=3D thresh_ns) {
> +		if (pause_ns_out)
> +			*pause_ns_out =3D max(dt_steal, accum);
> +		*accum_ns =3D 0;
> +		return true;
> +	}

[Severity: Medium]
Does sustained >75% host overcommit permanently disable stall detection?

Under 80% steady steal at default watchdog_thresh =3D 10 (4s sample_period,
4s thresh_ns), pv_steal_maybe_refresh_baseline() never refreshes the
baseline because steal exceeds 75%.  Every two watchdog ticks accumulate
(3.2s - 0.8s) + 3.2s =3D 5.6s >=3D 4s, resetting *accum_ns and touching the
watchdogs every 8s indefinitely, which permanently masks genuine lockups
(and resets all VM-wide detectors if all online vCPUs see >75% steal).

[ ... ]

> +static void pv_touch_hardlockup_cpu(int cpu, bool is_local)
> +{
> +#if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
> +	watchdog_hardlockup_touch_cpu(cpu);
> +#else
> +	if (is_local)
> +		arch_touch_nmi_watchdog();
> +#endif
> +}

[Severity: Medium]
Does pv_touch_hardlockup_cpu() run too late to suppress buddy hardlockups?

In kernel/watchdog.c:watchdog_timer_fn(), watchdog_hardlockup_kick() runs
before kvm_check_and_clear_guest_paused().  Under
CONFIG_HARDLOCKUP_DETECTOR_BUDDY, if a starved vCPU just resumed (so KVM
updated stolen_time on guest entry before its hrtimer fired), its buddy
calls watchdog_hardlockup_check(next_cpu, NULL) while
watchdog_hardlockup_buddy_grace is still 0 and reports a false-positive
hardlockup before kvm_check_and_clear_guest_paused() is reached.  If the
vCPU is still preempted on the host at that 3rd missed tick, KVM has not
written stolen_time yet either.

> +bool kvm_check_and_clear_guest_paused(void)
> +{
> +	u64 thresh_ns, rcu_thresh_ns;
> +	unsigned long flags, now_j, window_j;
> +	unsigned int online_cpus =3D 0, paused_cpus =3D 0;
> +	bool rcu_blocker_paused =3D false;
> +	int local_cpu, c;

[ ... ]

> +	local_irq_save(flags);
> +	local_cpu =3D smp_processor_id();
> +	now_j =3D jiffies;
> +
> +	for_each_online_cpu(c) {

[Severity: Medium]
Does scanning every online CPU with IRQs disabled and taking every
st->lock in 0..N-1 order scale on large SMP guests?

watchdog_timer_fn() calls kvm_check_and_clear_guest_paused() every 4s in
hardirq context on every online CPU, and wq_watchdog_timer_fn() calls it
once per non-empty worker pool in a single timer softirq.  On a 64-256+
vCPU guest, both turn into O(N_cpus^2) IRQ-off cross-CPU raw_spin_lock
sweeps with remote stolen_time and arch-timer reads, and upon VM resume all
vCPUs form an N-way hardirq lock convoy across st->lock (twice when the
VM-wide branch runs).

> +		have_sample =3D pv_steal_sample_cpu(c, &now_steal, &now_mono);
> +		if (!have_sample && is_local) {
> +			local_irq_restore(flags);
> +			return false;
> +		}

[Severity: Medium]
Can this mid-loop return discard a pending RCU stall reset after latching
st->rcu_pause_consumed =3D true for lower-numbered CPUs?

Because CPUHP_AP_WATCHDOG_ONLINE, CPUHP_AP_WORKQUEUE_ONLINE, and
CPUHP_AP_RCUTREE_ONLINE all precede CPUHP_AP_ONLINE_DYN, a secondary CPU
(local_cpu > 0) can run kvm_check_and_clear_guest_paused() during hotplug
bringup or teardown while its reg->kaddr is NULL.  Any c < local_cpu with a
qualifying pause already gets its baseline advanced and
st->rcu_pause_consumed set to true before this early return drops
rcu_blocker_paused without calling rcu_cpu_stall_reset().

[ ... ]

> +			} else if (now_steal > st->last_steal_ns) {
> +				u64 ls =3D st->last_steal_ns;
> +				u64 lm =3D st->last_mono_ns;
> +				u64 acc =3D st->pause_accum_ns;
> +				bool ini =3D st->inited;
> +
> +				/*
> +				 * Only consume a remote CPU's baseline when it
> +				 * has re-entered the guest with a completed
> +				 * pause burst so unpaused or still-preempted
> +				 * remote vCPUs never have last_mono_ns skewed.
> +				 */
> +				if (__arm64_pv_steal_eval_pause(now_steal,
> +								now_mono, &ls,
> +								&lm, &acc, &ini,
> +								thresh_ns,
> +								&pause_ns)) {
> +					cpu_paused =3D true;
> +					st->last_steal_ns =3D ls;
> +					st->last_mono_ns =3D lm;

[Severity: Medium]
Can pinning a remote CPU's baseline across negative checks and calling
watchdog_hardlockup_touch_cpu(c) permanently mask genuine hardlockups and
bound workqueue stalls under moderate host overcommit?

On a hardlocked CPU (IRQs disabled), local para_steal_clock() baseline
refreshes stop while KVM keeps incrementing stolen_time.  Under 50% steady
overcommit at default watchdog_thresh =3D 10, a sibling CPU's remote scan
leaves st->last_steal_ns pinned at t =3D 4s (dt_steal =3D 2s), then at t =
=3D 8s
sees dt_steal =3D 4s >=3D thresh_ns with dt_run =3D 4s < 1.5 * thresh_ns and
calls watchdog_hardlockup_touch_cpu(c).  Because that sets
watchdog_hardlockup_buddy_grace, watchdog_hardlockup_check() resets
hrtimer_interrupts_missed and returns early before checking
sysctl_watchdog_touch_budget or is_hardlockup(), masking the hardlockup
indefinitely.  The same remote pinning also lets 30% steal on a hardlocked
or nohz_full CPU hit dt_steal >=3D 2 * thresh_ns every 26.7s and permanently
suppress bound workqueue lockups (and RCU stalls when thresholds align).

> +			if (cpu_paused) {
> +				st->recent_pause_jiffies =3D now_j;
> +				st->recent_pause_ns =3D pause_ns;
> +				st->recent_pause_valid =3D true;
> +				st->rcu_pause_consumed =3D false;
> +			}
> +		}
> +
> +		if (have_sample && st->recent_pause_valid &&
> +		    time_before_eq(now_j, st->recent_pause_jiffies + window_j)) {
> +			paused_cpus++;
> +			if (st->recent_pause_ns >=3D rcu_thresh_ns &&
> +			    !st->rcu_pause_consumed &&
> +			    rcu_cpu_owes_gp_qs(c)) {
> +				rcu_blocker_paused =3D true;
> +				st->rcu_pause_consumed =3D true;
> +			}
> +		}

[Severity: Medium]
Does overwriting st->recent_pause_ns on each burst prevent cumulative
pauses from reaching rcu_thresh_ns?

At default settings (thresh_ns =3D 4s, rcu_thresh_ns =3D 10.5s), repeated 6s
host pauses on an RCU-blocking vCPU each trigger watchdog_timer_fn(),
advance st->last_steal_ns, and overwrite st->recent_pause_ns with 6s.  Even
after 24s of cumulative stolen time, st->recent_pause_ns >=3D rcu_thresh_ns
never becomes true and check_cpu_stall() reports a false-positive RCU stall.

> +		if (cpu_paused) {
> +			if (is_local)
> +				touch_softlockup_watchdog_sync();
> +			wq_watchdog_touch_cpu(c);
> +			pv_touch_hardlockup_cpu(c, is_local);
> +		}

[Severity: Medium]
If a sibling CPU consumes a paused vCPU's steal baseline first, does the
paused vCPU miss touch_softlockup_watchdog_sync() and non-hrtimer
arch_touch_nmi_watchdog()?

CPU0 (sibling)                    CPU1 (paused vCPU)
                                  <resumes, KVM updates stolen_time>
watchdog_timer_fn()
  kvm_check_and_clear_guest_paused()
    evaluates CPU1 -> cpu_paused
    st->last_steal_ns =3D ls
    is_local is false, skips
      touch_softlockup_watchdog_sync()
                                  watchdog_timer_fn()
                                    kvm_check_and_clear_guest_paused()
                                      dt_steal ~ 0 -> cpu_paused =3D false
                                    is_softlockup() <-- false positive

Recording a pending local touch in struct pv_steal_state when a remote CPU
consumes the baseline would let CPU1 apply the local touches on its own
watchdog_timer_fn().

> +	if (online_cpus > 0 && paused_cpus =3D=3D online_cpus) {
> +		for_each_online_cpu(c) {
> +			struct pv_steal_state *st =3D per_cpu_ptr(&pv_steal_state,
> +								c);
> +
> +			raw_spin_lock(&st->lock);
> +			st->recent_pause_valid =3D false;
> +			st->rcu_pause_consumed =3D false;
> +			raw_spin_unlock(&st->lock);
> +			wq_watchdog_touch(c);
> +		}
> +		touch_all_softlockup_watchdogs();
> +		clocksource_touch_watchdog();
> +		reset_hung_task_detector();
> +		rcu_cpu_stall_reset();
> +		local_irq_restore(flags);
> +		return true;
> +	}

[Severity: Medium]
Will paused_cpus =3D=3D online_cpus ever hold on an SMP guest when any onli=
ne
vCPU is idle in WFI or has not yet re-entered the guest?

Under KVM/arm64, kvm_update_stolen_time() only adds host run_delay and only
writes stolen_time when a vCPU re-enters the guest.  An idle online vCPU
blocked in WFI accumulates zero run_delay, and active vCPUs resume
asynchronously, so paused_cpus stays strictly below online_cpus and skips
all global resets (including unbound workqueue, hung-task, clocksource, and
RCU stall resets).

> +	if (rcu_blocker_paused) {
> +		rcu_cpu_stall_reset();
> +		local_irq_restore(flags);
> +		return true;
> +	}

[Severity: Medium]
Can a concurrent watchdog caller clear recent_pause_valid or set
rcu_pause_consumed before check_cpu_stall() runs
kvm_check_and_clear_guest_paused()?

In kernel/rcu/tree_stall.h:check_cpu_stall(), once cmpxchg() claims
rcu_state.jiffies_stall, a concurrent rcu_cpu_stall_reset() does not abort
the stall report; only returning true from
kvm_check_and_clear_guest_paused() prevents a false-positive RCU stall or
panic:

CPU0 (check_cpu_stall)            CPU1 (watchdog_timer_fn)
cmpxchg(&jiffies_stall, js, jn)
                                  kvm_check_and_clear_guest_paused()
                                    st->recent_pause_valid =3D false
                                    (or st->rcu_pause_consumed =3D true)
kvm_check_and_clear_guest_paused()
  sees cleared state -> false
  ++rcu_stall_count               <-- false-positive RCU stall
                                    rcu_cpu_stall_reset()

> diff --git a/kernel/rcu/tree_stall.h b/kernel/rcu/tree_stall.h
> index 9f66cc7b68407..86865b78aee0b 100644
> --- a/kernel/rcu/tree_stall.h
> +++ b/kernel/rcu/tree_stall.h
> @@ -201,6 +201,18 @@ void rcu_cpu_stall_reset(void)
>  	WRITE_ONCE(rcu_state.jiffies_stall, ULONG_MAX);
>  }
> =20
> +bool rcu_cpu_owes_gp_qs(int cpu)
> +{
> +	struct rcu_data *rdp;
> +	struct rcu_node *rnp;
> +
> +	if (!rcu_gp_in_progress() || (unsigned int)cpu >=3D nr_cpu_ids)
> +		return false;
> +	rdp =3D per_cpu_ptr(&rcu_data, cpu);
> +	rnp =3D rdp->mynode;
> +	return !!(READ_ONCE(rnp->qsmask) & rdp->grpmask);
> +}

[Severity: Medium]
Does rcu_cpu_owes_gp_qs() miss preempted RCU readers tracked on
rnp->gp_tasks under CONFIG_PREEMPT_RCU?

When an RCU reader is preempted, rcu_note_context_switch() queues it onto
rnp->blkd_tasks / rnp->gp_tasks and calls rcu_qs(), clearing that CPU's bit
in rnp->qsmask.  If that vCPU then suffers a long single-vCPU host pause
while running the reader, rcu_cpu_owes_gp_qs() returns false and
check_cpu_stall() emits a false-positive RCU stall warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231073111.2236=
6-1-xiehongyu1@kylinos.cn?part=3D2
