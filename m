Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438382;
	b=HFmicV6yW45a5bzoldK4DEnNwWNDCq5lw7D4doMQMSnGybJhEQQsVb3uZKc32Z9B/871
	 PZILh/NX0oJvjT7+zmxqKI3TRYVHPeov+Hy32pAFyf2vBEhZZJaYFVRdc8q4SonzID0MQ
	 7w+98SaBZusPI4Qi19aNqYc4R0lM7lBnFZJ19oPnRj/1LqCdRRot7d4w0BUjmWI3X683B
	 8VRowN1m4rzvk2Oxmk7ZIvGmnqaZg0BcvJJBxLEYBYC+KCJwejaxAZwSICx2BDPn0KM9Y
	 kCAzNX9qEgjNDbCG6U1gpP9f9wh96G2Um/dm4p3uJxv7tyBZtuoBr4yXvs3+9+5rraw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438382;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DoHUBPGbkO1AXyzlJgwf+ebSbl1oRv+U7Ya9gDu4kaI=;
	b=xawLBfc32drTv4AOV7jw3P1TVD6p4i+tMO5t+GVaOsAUwlGyg4gqQy76ZfaObuzwjMEU
	 a/HHo60GuhdKTOOwSJnIZZEHFcMnna+0L4QtD/XvRpKUpO0X0ewAAT9teGW8McYD2rpEe
	 gJi4iARGRQLlPYBM9V+k/oReluo0m1/dfXjjSk3EaKvBMc+wkGi8Efj73s28FwRAS+Ubf
	 tLiDXcRG1OUeN1zdjlzyd2t6AVezHGQ+1NaiKbPkVWCFXdibb0ONDFGNY/eFV5EQAb2Qs
	 iHjNR3R+HL9LHKzyrPyNJfjFPfnd4S7qytwQU/VJf55tirBh0sQeckc6xYdXphikyfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApHQ9MrF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5EB606A685;
	Mon, 28 Dec 2026 06:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApHQ9MrF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260201F000D9;
	Mon, 28 Dec 2026 06:13:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438382;
	bh=DoHUBPGbkO1AXyzlJgwf+ebSbl1oRv+U7Ya9gDu4kaI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ApHQ9MrFZG+TAm/ZjQVfmUvgQoDR1a+OEdbbrTBc7fuDXtHw0SLFY99+AcEqjlcYy
	 22oywDM9eIs++66uKdZIVspN2r6NhACZb/Ukw9M0eIE6yur4+ejHEQThDeJl+0dlPe
	 X6zdZQbx732DFlAKYc7kbnJhkn2ZbWe2FJ4EYlvZO/KUlnEgMzl7OhNrP9zNSHMVSH
	 896M6P6OsJ+ADHhTJ+gLnnSIou1tp5y7xmNgFXBkYgAfmUFo2iIS5rbMYZ9zu72FEQ
	 IpZyY76W5ROBRW6pWmVSptRvxNN8oaOF1IX3B4Qhb7Oud30OQ4uTvVBmJCI0EUlJ6K
	 19TGIKFmRPp7Q==
Message-ID: <sashiko-outbox-290053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] watchdog: add cross-CPU idle diagnostics and
 nohz_full heartbeat monitor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228055646.13626-7-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228055646.13626-7-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 06:13:01 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] watchdog: trigger_single_cpu_backtrace() stalls hardirq in nohz
  check
- [Medium] watchdog: unused-function build failure for KUnit helpers
  when CONFIG_KUNIT=3Dn
- [Medium] watchdog: stale jiffies snapshot causes false nohz stalls
  after backtrace
- [Medium] watchdog: nohz stall check tied to hrtimer cadence and
  hardlockup config
- [Medium] watchdog: watchdog_nohz_thresh enable skips rearm and breaks
  32-bit wrap
- [Medium] watchdog: concurrent nohz scans drop backtraces on
  backtrace_flag
- [Medium] watchdog: nohz heartbeat scan races with CPU hotplug
  online/offline
- [Medium] watchdog: O(online CPUs) hardirq cacheline sweep in nohz
  stall check
- [Low] watchdog: overly broad arm64-specific illegal-WFI heuristic in
  generic code
- [Low] watchdog: nohz heartbeat exports and sysctl lack production
  in-tree callers
- [Low] watchdog: TOCTOU race sends backtrace IPI after heartbeat
  unregister
- [Low] watchdog: atomic64_inc() adds atomic RMW in
  nohz_heartbeat_kick()
--

commit 46346faf8a69a4919fe388e2e67cca9da163400f
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor

This patch logs remote CPU idle and tick state during buddy hardlockup
detection and adds a per-CPU heartbeat monitor with a watchdog_nohz_thresh
sysctl for isolated nohz_full CPUs.

> diff --git a/kernel/watchdog.c b/kernel/watchdog.c
> index e665d567f7757..23c6ac4544b3a 100644
> --- a/kernel/watchdog.c
> +++ b/kernel/watchdog.c

[ ... ]

> @@ -284,6 +286,13 @@ static bool watchdog_hardlockup_consume_touch(unsign=
ed int cpu)
>  	return false;
>  }
> =20
> +VISIBLE_IF_KUNIT bool watchdog_is_illegal_wfi_suspect(int idle,
> +						      bool tick_stopped)
> +{
> +	return !idle && !tick_stopped;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(watchdog_is_illegal_wfi_suspect);

[ ... ]

> @@ -362,7 +371,19 @@ void watchdog_hardlockup_check(unsigned int cpu, str=
uct pt_regs *regs)
>  	 * get the message about the lockup out.
>  	 */
>  	this_cpu =3D smp_processor_id();
> -	pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n", this_cpu, =
cpu);
> +	if (cpu !=3D this_cpu) {
> +		int idle =3D idle_cpu(cpu);
> +		bool tick_stopped =3D tick_nohz_tick_stopped_cpu(cpu);
> +		bool wfi_suspect =3D watchdog_is_illegal_wfi_suspect(idle,
> +								   tick_stopped);
> +
> +		pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u (idle_cpu=3D%=
d, tick_stopped=3D%d%s)\n",
> +			 this_cpu, cpu, idle, tick_stopped,
> +			 wfi_suspect ? ", active/possible-illegal-WFI" : "");
> +	} else {
> +		pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n",
> +			 this_cpu, cpu);
> +	}

[Severity: Low]
Does watchdog_is_illegal_wfi_suspect() label almost every normal non-idle
hardlockup as an arm64-specific illegal WFI?

Ordinary hardlockups on a running CPU (such as a spinlock deadlock or an
IRQ-disabled loop) have !idle && !tick_stopped, while an active nohz_full
CPU wedged in WFI with tick_stopped=3Dtrue is missed.  WFI is also specific=
 to
ARM/arm64, yet this generic path runs on all SMP architectures with
CONFIG_HARDLOCKUP_DETECTOR_BUDDY.

In addition, when CONFIG_NO_HZ_COMMON is disabled,
tick_nohz_tick_stopped_cpu() is a stub returning 0, so tick_stopped=3D0 is
always printed regardless of tick state.

[ ... ]

> +void watchdog_nohz_heartbeat_register(unsigned int cpu)
> +{
> +	struct watchdog_nohz_hb_cnt *cnt;
> +	struct watchdog_nohz_hb_mon *mon;
> +	unsigned long flags;
> +
> +	if (cpu >=3D nr_cpu_ids)
> +		return;
> +	cnt =3D per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
> +	mon =3D per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
> +	raw_spin_lock_irqsave(&mon->lock, flags);
> +	mon->saved_beats =3D atomic64_read(&cnt->beats);
> +	mon->last_advance_jiffies =3D jiffies;
> +	mon->warned =3D false;
> +	WRITE_ONCE(mon->registered, true);
> +	raw_spin_unlock_irqrestore(&mon->lock, flags);
> +}
> +EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_register);

[Severity: Low]
Are there any production in-tree callers for
watchdog_nohz_heartbeat_register(), watchdog_nohz_heartbeat_unregister(),
and watchdog_nohz_heartbeat_kick()?

Across the series, only KUnit and LKDTM test code calls these exports, so
both the three exported symbols and the new watchdog_nohz_thresh sysctl ABI
have no effect on production workloads (and userspace nohz_full polling
loops cannot invoke the kernel-only kick helper).

[ ... ]

> +void watchdog_nohz_heartbeat_kick(void)
> +{
> +	/*
> +	 * Callers are pinned polling loops on an isolated nohz_full CPU;
> +	 * use raw_cpu_ptr() like arch_touch_nmi_watchdog() so preemptible
> +	 * task-context polling loops do not trip CONFIG_DEBUG_PREEMPT.
> +	 */
> +	atomic64_inc(raw_cpu_ptr(&watchdog_nohz_hb_cnts.beats));
> +}
> +EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_kick);

[Severity: Low]
Does watchdog_nohz_heartbeat_kick() need atomic64_inc() for a single-writer
per-CPU counter?

atomic64_inc() emits a hardware atomic RMW (LOCK INCQ on x86_64, LSE stadd
or LL/SC on arm64, or a spinlock under CONFIG_GENERIC_ATOMIC64), adding
pipeline serialization or far-atomic L1D stalls on every iteration of an
isolated polling loop.  Since watchdog_nohz_hb_check_one() only checks
inequality, a plain unsigned long updated with WRITE_ONCE() would avoid the
atomic RMW overhead.

> +
> +VISIBLE_IF_KUNIT bool watchdog_nohz_heartbeat_is_registered(unsigned int=
 cpu)
> +{
> +	if (cpu >=3D nr_cpu_ids)
> +		return false;
> +	return READ_ONCE(per_cpu_ptr(&watchdog_nohz_hb_mons, cpu)->registered);
> +}
> +EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_is_registered);
> +
> +VISIBLE_IF_KUNIT u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu)
> +{
> +	if (cpu >=3D nr_cpu_ids)
> +		return 0;
> +	return atomic64_read(&per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu)->beats);
> +}
> +EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_read_beats);

[Severity: Medium]
Does this break the build under CONFIG_WERROR=3Dy when CONFIG_KUNIT=3Dn?

Neither watchdog_nohz_heartbeat_is_registered() nor
watchdog_nohz_heartbeat_read_beats() has a caller in kernel/watchdog.c.
When CONFIG_KUNIT is disabled, VISIBLE_IF_KUNIT expands to static and
EXPORT_SYMBOL_IF_KUNIT() expands to nothing, triggering -Wunused-function.
Guarding both definitions with #if IS_ENABLED(CONFIG_KUNIT) would match
their declarations in include/linux/nmi.h.

[ ... ]

> +static void watchdog_nohz_check_stalls(void)
> +{
> +	unsigned int thresh =3D READ_ONCE(sysctl_watchdog_nohz_thresh);
> +	unsigned long now =3D jiffies;
> +	unsigned long prev;
> +	unsigned int cpu;
> +
> +	if (!thresh)
> +		return;
> +
> +	prev =3D atomic_long_read(&watchdog_nohz_last_scan);
> +	if (time_before(now, prev + HZ))
> +		return;
> +	if (!atomic_long_try_cmpxchg(&watchdog_nohz_last_scan, &prev, now))
> +		return;

[Severity: Medium]
Can snapshotting now =3D jiffies once before the per-CPU loop cause false
stall reports on healthy CPUs after an unresponsive backtrace?

If an earlier stalled CPU does not respond to trigger_single_cpu_backtrace(=
),
nmi_trigger_cpumask_backtrace() busy-waits with mdelay(1) for up to 10
seconds.  When the loop resumes for a subsequent healthy CPU whose beats
advanced, watchdog_nohz_hb_check_one() sets mon->last_advance_jiffies to
the stale pre-loop now (up to 10 seconds in the past).

Because watchdog_nohz_last_scan was also set to that pre-loop now, another
housekeeping CPU immediately passes time_before(jiffies, prev + HZ) and can
falsely trigger a stall backtrace on the healthy CPU when
watchdog_nohz_thresh is 10 seconds or less.  Sampling jiffies per CPU and
updating watchdog_nohz_last_scan after the loop would avoid backdating.

> +
> +	for_each_online_cpu(cpu) {
> +		struct watchdog_nohz_hb_cnt *cnt =3D
> +			per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
> +		struct watchdog_nohz_hb_mon *mon =3D
> +			per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
> +		unsigned long flags;
> +		bool stalled =3D false;
> +		u64 beats =3D 0;
> +
> +		if (!READ_ONCE(mon->registered))
> +			continue;

[Severity: Medium]
Does iterating for_each_online_cpu() in hardirq context add an
O(num_online_cpus) remote cacheline sweep even when no CPUs are registered?

watchdog_timer_fn() runs as an HRTIMER_MODE_REL_HARD callback, so once per
second whichever housekeeping CPU wins the cmpxchg fetches a separate
cacheline-aligned watchdog_nohz_hb_mon for every online CPU across NUMA
nodes.  Maintaining a compact cpumask of registered CPUs would keep the
hardirq scan O(1) when empty and O(registered CPUs) when populated.

> +
> +		raw_spin_lock_irqsave(&mon->lock, flags);
> +		if (mon->registered) {
> +			beats =3D atomic64_read(&cnt->beats);
> +			stalled =3D watchdog_nohz_hb_check_one(beats,
> +							     &mon->saved_beats,
> +							     &mon->last_advance_jiffies,
> +							     &mon->warned, now,
> +							     secs_to_jiffies(thresh));
> +		}
> +		raw_spin_unlock_irqrestore(&mon->lock, flags);
> +
> +		if (stalled) {
> +			pr_emerg("nohz_full CPU%u heartbeat stalled for >=3D%us (beats=3D%llu=
, idle_cpu=3D%d, tick_stopped=3D%d)\n",
> +				 cpu, thresh, beats, idle_cpu(cpu),
> +				 tick_nohz_tick_stopped_cpu(cpu));
> +			trigger_single_cpu_backtrace(cpu);
> +		}
> +	}
> +}

[Severity: High]
Can calling trigger_single_cpu_backtrace() here stall hardirq on the
housekeeping CPU long enough to trigger a cascading hardlockup?

watchdog_nohz_check_stalls() runs inside watchdog_timer_fn(), an
HRTIMER_MODE_REL_HARD callback with local IRQs disabled, before the
watchdog hrtimer is re-armed.  trigger_single_cpu_backtrace() calls
nmi_trigger_cpumask_backtrace(), which busy-waits with mdelay(1) for up to
10 seconds per unresponsive CPU without calling touch_nmi_watchdog().

On arm64 without pseudo-NMI or SDEI, arch_trigger_cpumask_backtrace() falls
back to a maskable IPI that cannot preempt an IRQ-disabled stalled CPU.  A
single unresponsive isolated CPU blocks hardirq for 10 seconds (matching
the default perf hardlockup threshold), and two or more block it for 20+
seconds, causing false hardlockup reports or panics under
hardlockup_panic=3D1 on the housekeeping CPU itself.  Deferring backtraces =
to
a workqueue would keep hardirq bounded.

[Severity: Medium]
Can concurrent scans on two housekeeping CPUs silently lose a stalled CPU's
backtrace because mon->warned is latched before
trigger_single_cpu_backtrace()?

CPU0 (housekeeping)               CPU1 (housekeeping)
watchdog_nohz_check_stalls()
  cmpxchg(last_scan, now)
  mon[X]->warned =3D true
  trigger_single_cpu_backtrace(X)
    test_and_set_bit(backtrace_flag)
    mdelay(1) ... (>=3D 1s)
                                  watchdog_nohz_check_stalls()
                                    cmpxchg(last_scan, now + HZ)
                                    mon[Y]->warned =3D true
                                    trigger_single_cpu_backtrace(Y)
                                      test_and_set_bit(backtrace_flag)
                                      return  <-- backtrace dropped

Because watchdog_nohz_last_scan advances before the scan loop, CPU1 can
start a new scan 1 second later while CPU0 still holds the global
backtrace_flag.  nmi_trigger_cpumask_backtrace() silently drops CPU Y's
backtrace, and because mon[Y]->warned is already true, CPU Y is never
retried while stalled.

[Severity: Low]
Can watchdog_nohz_check_stalls() inject a backtrace NMI/IPI onto a CPU
after watchdog_nohz_heartbeat_unregister() has returned?

CPU0 (housekeeping)               CPU3 (or control CPU)
watchdog_nohz_check_stalls()
  raw_spin_lock(&mon->lock)
  stalled =3D true
  raw_spin_unlock(&mon->lock)
                                  watchdog_nohz_heartbeat_unregister(3)
                                    raw_spin_lock(&mon->lock)
                                    mon->registered =3D false
                                    raw_spin_unlock(&mon->lock)
                                    return
  pr_emerg(...)
  trigger_single_cpu_backtrace(3) <-- backtrace after unregister

Because mon->lock is dropped before pr_emerg() and
trigger_single_cpu_backtrace(), unregister returns without waiting for an
in-flight stall check to finish.

[ ... ]

> @@ -914,6 +1109,7 @@ static enum hrtimer_restart watchdog_timer_fn(struct=
 hrtimer *hrtimer)
>  					1 : sysctl_softlockup_all_cpu_backtrace;
> =20
>  	watchdog_hardlockup_kick();
> +	watchdog_nohz_check_stalls();

[Severity: Medium]
Does calling watchdog_nohz_check_stalls() from watchdog_timer_fn() tie
nohz_full monitoring to the softlockup hrtimer period and hardlockup
Kconfig?

On a typical nohz_full=3D1-N system with a single housekeeping CPU,
watchdog_timer_fn() only fires every sample_period (4 seconds by default,
up to 24 seconds at watchdog_thresh=3D60), breaking the 1 Hz polling
granularity and delaying detection for small watchdog_nohz_thresh values.

Setting watchdog_thresh=3D0, watchdog=3D0, or clearing watchdog_cpumask also
stops all watchdog hrtimers via softlockup_stop_all(), silently disabling
nohz_full monitoring even when watchdog_nohz_thresh is non-zero.  In
addition, gating the APIs and sysctl on
CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER unnecessarily compiles the
feature out on softlockup-only and CONFIG_HARDLOCKUP_DETECTOR_ARCH kernels.

[ ... ]

> @@ -1092,6 +1288,7 @@ static void softlockup_start_all(void)
> =20
>  int lockup_detector_online_cpu(unsigned int cpu)
>  {
> +	watchdog_nohz_heartbeat_rearm_cpu(cpu);
>  	if (cpumask_test_cpu(cpu, &watchdog_allowed_mask))
>  		watchdog_enable(cpu);
>  	return 0;

[Severity: Medium]
Does watchdog_nohz_check_stalls() race with CPU hotplug online and offline
transitions?

CPU0 (housekeeping)               CPU3 (registered, coming online)
                                  secondary_start_kernel()
                                    set_cpu_online(3, true)
watchdog_nohz_check_stalls()
  for_each_online_cpu() sees 3
  mon[3]->last_advance_jiffies
    is stale from pre-offline
  trigger_single_cpu_backtrace(3) <-- sent before DAIF unmasked / rearm
                                    local_daif_restore(DAIF_PROCCTX)
                                    ...
                                    lockup_detector_online_cpu(3)
                                      watchdog_nohz_heartbeat_rearm_cpu(3)

During offline teardown, lockup_detector_offline_cpu() also does not pause
monitoring, so CPU3 remains in cpu_online_mask after sched_cpu_deactivate
migrates tasks away and can trigger false stall backtraces until
CPUHP_TEARDOWN_CPU.  Tracking active CPUs in a hotplug-gated cpumask set
only after rearming and cleared in lockup_detector_offline_cpu() would
close both windows.

[ ... ]

> @@ -1392,6 +1590,15 @@ static const struct ctl_table watchdog_sysctls[] =
=3D {
>  		.extra1		=3D SYSCTL_ZERO,
>  		.extra2		=3D (void *)&one_hundred,
>  	},
> +	{
> +		.procname	=3D "watchdog_nohz_thresh",
> +		.data		=3D &sysctl_watchdog_nohz_thresh,
> +		.maxlen		=3D sizeof(unsigned int),
> +		.mode		=3D 0644,
> +		.proc_handler	=3D proc_douintvec_minmax,
> +		.extra1		=3D SYSCTL_ZERO,
> +		.extra2		=3D (void *)&six_hundred,
> +	},

[Severity: Medium]
Can enabling or toggling watchdog_nohz_thresh fire immediate false stalls,
suppress re-detection, or disable scanning on 32-bit kernels after jiffies
wraparound?

Because this entry uses proc_douintvec_minmax directly, a 0 to non-zero
transition (or re-enabling watchdog_thresh/watchdog) never refreshes
watchdog_nohz_last_scan or rearms registered watchdog_nohz_hb_mon entries.
A CPU registered while disabled has a stale last_advance_jiffies and can
trigger an immediate false backtrace, while a stale mon->warned from before
disabling suppresses future stall detection until beats advance.

On 32-bit kernels, watchdog_nohz_last_scan also stays frozen at
INITIAL_JIFFIES - HZ while watchdog_nohz_thresh is 0; if uptime exceeds
LONG_MAX jiffies (~24.85 days at HZ=3D1000) before enabling,
time_before(now, prev + HZ) wraps negative and silently disables all scans
for the next ~24.85 days (with the same wraparound affecting an aged
mon->last_advance_jiffies).  A custom proc_handler that rearms registered
CPUs and refreshes watchdog_nohz_last_scan on enable would fix both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228055646.1362=
6-1-xiehongyu1@kylinos.cn?part=3D6
