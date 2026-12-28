Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458126;
	b=ATKrtVpy4kB2gJBe0l3Um6rl90QG+vBNk3mroVOPrpovKdTM90qFvaxHFiaJUMIvP4bQ
	 yVf6FHnXWBFVhmOj5JAxoJdQyah4SQjpEyd28kD2wdqpSKkA7yc+82cPW0mwMvo1D/rr6
	 RaWXkuwDWIL5z6a2+0ZUOM0C2dLfJB469BcPJpmhoZrWmqXCdgafhptFqtILlMGZFOPnh
	 tIYwsv338kvthNSnA10LF74PM1gA8TmAS5N7tXZFxUtsJiOkeqhK5SBMbzFcbRYogli2a
	 DphmOJDyZ34vitv2DZEBP9OSCqc9GrvhWynNYeqBiuRfZDxnBmAnp1pKRJPd74bLLZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458126;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=arEpbFWCbhhNrIFVZkJH/NSnw9UgxyszSVBw22g8w84=;
	b=emUxPy6EvTPGX8n9JqbMqK46gU3xAI/oFrdABNp2xs67yik3988MZSrL+SdMjyQdSHSi
	 34lJK+Hx2NyI3ItZYjopJb1WTacxVIbgh3iKjTfm2tgV7yAectnvhuoyQrxKgUfE/ofS4
	 d3HeWMsJNb4eWiRYBSlk9haDFDzP7ANfdZ3yYr2iDo4dpPnJeEd7V9iIpSJcQK3/WFvP7
	 CYpk1cIFSLXhZczjCYNgfBcClqR21W2eg4tDiFw0jpBfx9g8fottRbWoZoXqMXyZuGzYm
	 CnHtv+dWOxriZ0iHOPblsqWlfmbC0llNXtskkD+gNyKEWBL8IjPmS7wbpJckRlJWAwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKMMew2E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E96606A31F;
	Mon, 28 Dec 2026 11:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKMMew2E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22CBA1F000D9;
	Mon, 28 Dec 2026 11:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458125;
	bh=arEpbFWCbhhNrIFVZkJH/NSnw9UgxyszSVBw22g8w84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LKMMew2EXl0UK9zQi19/hbxnZCDTZPSLSkFYmH+513EwK0w//cRari5TgrgG35kvW
	 T9osq0r5Ym9Ri+yY6sQiMVfuReA+FKcDACo7OrkhzvsWa0a09wsdZ+FYdOKray6XJB
	 go3N+RUOFW2lVlztd1x0pajixN8/Ur5vzUoomGSqnZbhHK/Pm3T4+8fuxw6S1/8fzr
	 noxjypPi/anUzTEHrwOgZ+FBX7oNUYXn/Y2TnIpinK6IhIk9OODXNXHpUkfpTbfFd6
	 WsCCvbPJoglvc284Vz2vfkNUAXggxOKxb+1oKvTT/RUGE2+NJNLsJPm/cZJU0EL38e
	 980Y5pApp6a8w==
Message-ID: <sashiko-outbox-290326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/7] watchdog: add cross-CPU idle diagnostics and
 nohz_full heartbeat monitor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228112309.71726-7-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-7-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 11:42:04 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] watchdog: schedule_delayed_work() breaks isolation and starves
  nohz monitor
- [Medium] watchdog: nohz hotplug hooks gated on SOFTLOCKUP_DETECTOR
  break build and mask
- [Medium] watchdog: on-stack cpumask_t scan_mask in
  watchdog_nohz_mon_workfn()
- [Medium] watchdog: races in proc_watchdog_nohz_thresh() threshold
  update and cancel
- [Medium] watchdog: CPU hotplug race leaves offline CPUs armed in
  watchdog_nohz_hb_mask
- [Medium] watchdog: nohz hotplug hooks missing when
  CONFIG_SOFTLOCKUP_DETECTOR=3Dn
- [Medium] watchdog: TOCTOU races in watchdog_nohz_mon_workfn() before
  backtrace NMI
- [Medium] watchdog: serial backtrace calls on system_percpu_wq stall
  housekeeping CPU
- [Low] watchdog: dead KUnit helper watchdog_is_illegal_wfi_suspect()
  has broken logic
- [Low] watchdog: lockless u64 READ_ONCE/WRITE_ONCE on beats can tear on
  32-bit SMP
- [Low] watchdog: nohz heartbeat exports and sysctl have no production
  callers
--

commit d54ddc683eae80a7ecd0b66d6482a3b030d212c9
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor

This patch logs remote idle_cpu() and tick_nohz_tick_stopped_cpu() state
during cross-CPU hardlockup checks and adds a per-CPU nohz_full heartbeat
monitoring API and watchdog_nohz_thresh sysctl.

> diff --git a/kernel/watchdog.c b/kernel/watchdog.c
> index a323597bae136..3a48c3583ce76 100644
> --- a/kernel/watchdog.c
> +++ b/kernel/watchdog.c

[ ... ]

> @@ -300,6 +301,15 @@ static bool watchdog_hardlockup_consume_touch(unsign=
ed int cpu,
>  	return false;
>  }
> =20
> +#if IS_ENABLED(CONFIG_KUNIT)
> +VISIBLE_IF_KUNIT bool watchdog_is_illegal_wfi_suspect(int idle,
> +						      bool tick_stopped)
> +{
> +	return !idle && !tick_stopped;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(watchdog_is_illegal_wfi_suspect);
> +#endif

[Severity: Low]
Is watchdog_is_illegal_wfi_suspect() dead code?  It is declared in
include/linux/nmi.h and exported for KUnit without being mentioned in the
commit message, yet watchdog_hardlockup_check() prints idle_cpu and
tick_stopped directly and nothing in production calls this helper.

Its predicate (!idle && !tick_stopped) also returns false for an active
kernel thread on a nohz_full CPU whose tick is stopped, so it would
misclassify a wedged nohz_full thread as non-suspect.

[ ... ]

> @@ -421,6 +440,224 @@ static inline void watchdog_hardlockup_reset_touch_=
state(unsigned int cpu) { }
> =20
>  #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
> =20
> +/*
> + * Split the isolated nohz_full writer counter (beats) from the housekee=
ping
> + * monitor state (lock, saved_beats, last_advance_jiffies, registered, w=
arned)
> + * onto separate SMP cache lines so 1 Hz housekeeping updates never dirt=
y or
> + * invalidate the isolated CPU's L1D cache line.
> + */
> +struct watchdog_nohz_hb_cnt {
> +	u64 beats;
> +} ____cacheline_aligned_in_smp;

[Severity: Low]
Can cross-CPU READ_ONCE()/WRITE_ONCE() accesses to 64-bit beats tear on
32-bit SMP architectures?

watchdog_nohz_heartbeat_kick() updates beats locklessly while remote CPUs
read it via READ_ONCE().  On 32-bit platforms without 64-bit single-copy
atomicity (such as x86-32 or non-LPAE ARM32), a remote read racing with a
32-bit carry can return a torn, non-monotonic value or delay stall detection
by one poll cycle.  Using unsigned long or u64_stats_sync avoids torn
accesses.

[ ... ]

> +static void watchdog_nohz_mon_workfn(struct work_struct *work)
> +{
> +	unsigned int thresh =3D READ_ONCE(sysctl_watchdog_nohz_thresh);
> +	cpumask_t scan_mask;

[Severity: Medium]
Should scan_mask be moved off the kworker stack?  Under
CONFIG_CPUMASK_OFFSTACK with NR_CPUS=3D8192 (such as x86_64 CONFIG_MAXSMP),
cpumask_t is 1024 bytes, risking -Wframe-larger-than build failures and
kernel stack overflow before calling pr_emerg() and
trigger_single_cpu_backtrace().

Because watchdog_nohz_mon_work is a single non-reentrant delayed work item,
a static cpumask_t (or cpumask_var_t) can be used instead.

[ ... ]

> +		raw_spin_unlock_irqrestore(&mon->lock, flags);
> +
> +		if (stalled) {
> +			pr_emerg("nohz_full CPU%u heartbeat stalled for >=3D%us (beats=3D%llu=
, idle_cpu=3D%d, tick_stopped=3D%d)\n",
> +				 cpu, thresh, beats, idle_cpu(cpu),
> +				 tick_nohz_tick_stopped_cpu(cpu));
> +			if (cpu_online(cpu) && READ_ONCE(mon->registered))
> +				trigger_single_cpu_backtrace(cpu);
> +		}

[Severity: Medium]
Can cpu go offline or be unregistered between releasing mon->lock and
calling trigger_single_cpu_backtrace()?

CPU0 (kworker)                        CPU1
watchdog_nohz_mon_workfn()
  raw_spin_unlock_irqrestore(...)
  if (cpu_online(cpu) && ...)
                                      takedown_cpu(cpu)
                                        set_cpu_online(cpu, false)
  trigger_single_cpu_backtrace(cpu)
    nmi_trigger_cpumask_backtrace(...)  <-- spins 10s with preempt off

Because cpus_read_lock() is not held across the cpu_online(cpu) check and
trigger_single_cpu_backtrace(), nmi_trigger_cpumask_backtrace() can wait
with preemption disabled for NMI_BT_TIMEOUT_SEC (10s) on an offline CPU
while holding backtrace_flag.

Similarly, watchdog_nohz_heartbeat_unregister() returns immediately after
clearing mon->registered without synchronizing with an in-flight
watchdog_nohz_mon_workfn(), so pr_emerg() and
trigger_single_cpu_backtrace() can still fire onto an isolated CPU after
unregistration has completed.

[Severity: Medium]
Can serially calling trigger_single_cpu_backtrace() inside this loop on
system_percpu_wq stall a housekeeping CPU for 10 * K seconds?

nmi_trigger_cpumask_backtrace() disables preemption and busy-spins with
mdelay(1) for up to 10 seconds per unresponsive CPU, violating
system_percpu_wq's short-duration contract and delaying backtraces for the
remaining stalled CPUs.  Collecting stalled CPUs into a cpumask and calling
trigger_cpumask_backtrace() once on system_dfl_long_wq would raise all
backtraces concurrently within a single 10-second timeout.

[ ... ]

> +	if (keep_polling)
> +		schedule_delayed_work(&watchdog_nohz_mon_work, HZ);
> +}

[Severity: High]
Does scheduling watchdog_nohz_mon_work with schedule_delayed_work() break
CPU isolation and blind stall detection when a monitored CPU stalls?

schedule_delayed_work() targets system_percpu_wq (WQ_PERCPU), not an
unbound workqueue.  In __queue_delayed_work(), timer redirection to a
housekeeping CPU only happens when HK_TYPE_TIMER is enabled and the caller
is outside HK_TYPE_TIMER; otherwise (for example with isolcpus=3Ddomain,
cgroup v2 isolated cpuset partitions, or ordinary SMP), the timer stays on
the calling CPU and __queue_work() pins the work to raw_smp_processor_id(),
bypassing wq_unbound_cpumask.

On domain- or cpuset-isolated CPUs, this injects 1 Hz timer interrupts and
kworker wakeups onto the isolated CPU and keeps rearming itself there.
Worse, if a monitored CPU schedules watchdog_nohz_mon_work onto itself and
then stalls with IRQs or preemption disabled, the single global monitor
work cannot run, blinding stall detection for that CPU and every other CPU
in watchdog_nohz_hb_mask.  Queueing onto an unbound housekeeping workqueue
(such as system_dfl_wq or system_dfl_long_wq) and explicitly scheduling the
timer onto an online housekeeping CPU distinct from the monitored CPU would
avoid this.

[ ... ]

> +static void watchdog_nohz_heartbeat_rearm_cpu(unsigned int cpu, bool onl=
ine)
> +{
> +	struct watchdog_nohz_hb_cnt *cnt =3D per_cpu_ptr(&watchdog_nohz_hb_cnts=
, cpu);

[Severity: Medium]
Does defining watchdog_nohz_heartbeat_rearm_cpu() unconditionally under
CONFIG_LOCKUP_DETECTOR break -Werror builds when CONFIG_SOFTLOCKUP_DETECTOR
and CONFIG_SYSCTL are both disabled?

CONFIG_HARDLOCKUP_DETECTOR selects LOCKUP_DETECTOR without selecting
SOFTLOCKUP_DETECTOR (for example on architectures using
CONFIG_HARDLOCKUP_DETECTOR_ARCH such as PowerPC).  Because its only callers
are gated on CONFIG_SOFTLOCKUP_DETECTOR and CONFIG_SYSCTL, this static
function has no callers in that config and triggers -Wunused-function.
Without the hotplug callers, offlined CPUs also remain in
watchdog_nohz_hb_mask and log spurious pr_emerg() stall warnings, while
CPUs registered while offline are never added when brought online.

[ ... ]

> @@ -1115,6 +1352,7 @@ static void softlockup_start_all(void)
> =20
>  int lockup_detector_online_cpu(unsigned int cpu)
>  {
> +	watchdog_nohz_heartbeat_rearm_cpu(cpu, true);
>  	if (cpumask_test_cpu(cpu, &watchdog_allowed_mask))
>  		watchdog_enable(cpu);
>  	return 0;
> @@ -1122,6 +1360,7 @@ int lockup_detector_online_cpu(unsigned int cpu)
> =20
>  int lockup_detector_offline_cpu(unsigned int cpu)
>  {
> +	watchdog_nohz_heartbeat_rearm_cpu(cpu, false);
>  	if (cpumask_test_cpu(cpu, &watchdog_allowed_mask))
>  		watchdog_disable(cpu);
>  	return 0;

[Severity: Medium]
Are these hotplug hooks missed whenever CONFIG_LOCKUP_DETECTOR is enabled
without CONFIG_SOFTLOCKUP_DETECTOR?

lockup_detector_online_cpu() and lockup_detector_offline_cpu() live inside
#ifdef CONFIG_SOFTLOCKUP_DETECTOR and are defined to NULL in
include/linux/nmi.h when softlockup detection is disabled.  On
CONFIG_HARDLOCKUP_DETECTOR_ARCH builds without CONFIG_SOFTLOCKUP_DETECTOR,
CPUHP_AP_WATCHDOG_ONLINE has NULL callbacks, so CPU hotplug never removes
offlined CPUs from watchdog_nohz_hb_mask or rearms newly onlined CPUs.

[ ... ]

> @@ -1336,6 +1575,31 @@ static int proc_watchdog_cpumask(const struct ctl_=
table *table, int write,
>  }
> =20
>  static const int sixty =3D 60;
> +static const int six_hundred =3D 600;
> +
> +static int proc_watchdog_nohz_thresh(const struct ctl_table *table, int =
write,
> +				     void *buffer, size_t *lenp, loff_t *ppos)
> +{
> +	unsigned int old_val, new_val;
> +	int err;
> +
> +	mutex_lock(&watchdog_mutex);
> +	old_val =3D READ_ONCE(sysctl_watchdog_nohz_thresh);
> +	err =3D proc_douintvec_minmax(table, write, buffer, lenp, ppos);
> +	new_val =3D READ_ONCE(sysctl_watchdog_nohz_thresh);
> +	if (!err && write) {
> +		if (!new_val) {
> +			cancel_delayed_work(&watchdog_nohz_mon_work);

[Severity: Medium]
Can proc_watchdog_nohz_thresh() trigger false stall alerts when lowering
the threshold, and leave watchdog_nohz_mon_work armed when disabling it?

Because watchdog_sysctls points .data directly at
sysctl_watchdog_nohz_thresh, proc_douintvec_minmax() publishes a smaller
threshold before the rearm loop refreshes mon->last_advance_jiffies, so a
concurrent watchdog_nohz_mon_workfn() can compare against stale timestamps
and send unwanted backtrace NMIs to isolated CPUs.

On disable (!new_val), cancel_delayed_work() does not wait for an executing
watchdog_nohz_mon_workfn() or prevent self-rearming:

CPU0                                  CPU1 (kworker)
proc_watchdog_nohz_thresh()           watchdog_nohz_mon_workfn()
                                        keep_polling =3D true
  sysctl_watchdog_nohz_thresh =3D 0
  cancel_delayed_work(...)
                                        schedule_delayed_work(...)
                                          <-- work remains armed

Staging threshold updates (as proc_watchdog_thresh() does) and using
cancel_delayed_work_sync(&watchdog_nohz_mon_work) under watchdog_mutex
would close both races.

> +		} else if (!old_val || new_val < old_val) {
> +			unsigned int cpu;
> +
> +			for_each_online_cpu(cpu)
> +				watchdog_nohz_heartbeat_rearm_cpu(cpu, true);
> +		}

[Severity: Medium]
Can CPU hotplug race with this loop and leave an offline CPU permanently
set in watchdog_nohz_hb_mask?

CPU0                                  CPU1
proc_watchdog_nohz_thresh()
  for_each_online_cpu(cpu)  /* cpu=3DX */
                                      lockup_detector_offline_cpu(X)
                                        rearm_cpu(X, false)
                                          cpumask_clear_cpu(X, ...)
  rearm_cpu(X, true)
    cpumask_set_cpu(X, ...)           <-- offline CPU X stays in mask

Because cpus_read_lock() is not held here, an offline CPU can be re-added
after its offline callback has already run.  watchdog_nohz_heartbeat_regist=
er()
has a similar window because cpu_online(cpu) remains true after
CPUHP_AP_WATCHDOG_ONLINE teardown until CPUHP_TEARDOWN_CPU clears it.  In
watchdog_nohz_mon_workfn(), the per-CPU check only retests mon->registered
(which stays true across offline) before pr_emerg(), so an offline CPU left
in the mask polls at 1 Hz indefinitely and logs spurious stall warnings.

[ ... ]

> @@ -1363,6 +1627,15 @@ static const struct ctl_table watchdog_sysctls[] =
=3D {
>  		.mode		=3D 0644,
>  		.proc_handler	=3D proc_watchdog_cpumask,
>  	},
> +	{
> +		.procname	=3D "watchdog_nohz_thresh",
> +		.data		=3D &sysctl_watchdog_nohz_thresh,
> +		.maxlen		=3D sizeof(unsigned int),
> +		.mode		=3D 0644,
> +		.proc_handler	=3D proc_watchdog_nohz_thresh,
> +		.extra1		=3D SYSCTL_ZERO,
> +		.extra2		=3D (void *)&six_hundred,
> +	},

[Severity: Low]
Are there any production in-tree callers for watchdog_nohz_thresh and the
three new EXPORT_SYMBOL_GPL watchdog_nohz_heartbeat_*() APIs?

Across the patch series, only KUnit and LKDTM test harnesses call these
exports, and userspace nohz_full polling threads cannot invoke the
kernel-only watchdog_nohz_heartbeat_kick() symbol, leaving dead exports and
a permanent user-facing sysctl ABI that monitors nothing on production
workloads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228112309.7172=
6-1-xiehongyu1@kylinos.cn?part=3D6
