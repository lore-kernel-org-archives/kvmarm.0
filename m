Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499743;
	b=OmQW3pz/y1aNSUlt1I1SNtuemOFMduVhsw9AWpBXQZ3wj9rXHksY4TN1Af6d/2FXqUaP
	 e/56rTV6K11b7Q17ucW6VzOvspz5dm4Iws/k04ATiErCd6EntyrGJd3HS9PiPgZ8/wa/w
	 iyUUumIBXPqVg7REacCTBN5W7JXsXRA1azHK59dO5udJKu2OX7Quc/kiVjqCcMoEA6Mcf
	 0iv1a3wFgB8fncko1lp6Y3/F9zZd4lIBppeSAEn+v1Mkq9gz380jkJUD7UC01GoBY0Cua
	 xL+a6MqItLpm5v+NfaaTX1C1sHZp4w3bkf0dv+LzSy4NbpEHMJtrUEvoE5IcEOO/mdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0a8sckcy8e3kH6e/gA04KM7qC1CHwUYvm8j+TkIeWOM=;
	b=udRZFlRftl8GsYRlLfthDwWA2bTh5Oh6dnpvj28Xl7qcQI81fPd1gVRNgFC4BHxPWx4v
	 /2UCrACI2AN/WKlkzuPeSvyZ+gJAM4mCzJj9sjLNClvj0XdM5unAUxts1wrblpizRi5Br
	 hNO5mfVLWaYjI2AQCrVed2o8Kb5SiJkKRfnfCVodQaTMAKDT2+hxBDYH2WBqOK3vJkNWF
	 r8vKuyh7bKyofkqzGakv5ac0H7zRPguov9h2xWHz3HX4iCGcSMcUmCayQKH7WJv4GNkHQ
	 U44Git8d1D4eaY52cpuV3HtbY6CFexlai4aGPcQRoqLNN+Lt+eeuBfFPZsWQmXgNwzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFgJTf1o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA9B606A31F;
	Mon, 28 Dec 2026 23:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFgJTf1o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627801F000DA;
	Mon, 28 Dec 2026 23:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499742;
	bh=0a8sckcy8e3kH6e/gA04KM7qC1CHwUYvm8j+TkIeWOM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NFgJTf1oYNWYa/PpOJlz8gbr0GxTqF6712yWpfkKSpS5bcaI2GPCpf7GLJijpePuW
	 MlZb8wdX/GnQER1EQkGi8HoikkNPTmrptEmHlZufNc1+Mh2rAatdLgtsB0VbPF5To2
	 7ABCBrZJIjxGyPh4Kfl/3D/oH43hIf5o7ZjwcsLRcAEiwIPNWDExFH7h2aZbdm4YU6
	 O2z+4KhqDaWz4QQYcu6wPdWZkQcke7kR+3LYKDmdJv2IPzTj+h6y75kFzhtoRVyojT
	 e5UPlQ5d39cp9bn6aXTWsoTdTjAtMgK2OSYVdvqUHe6N7HkFMbtrjySjQm44p6OZL5
	 onCcpYbWfh44g==
Message-ID: <sashiko-outbox-290986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/7] watchdog: add cross-CPU idle diagnostics and
 nohz_full heartbeat monitor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228225512.92926-7-xiehongyu1@kylinos.cn>
References: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
 <20261228225512.92926-7-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 23:15:41 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] watchdog: nohz monitor breaches HK_TYPE_DOMAIN and can starve
  WQ_PERCPU work
- [Medium] watchdog: nohz heartbeat register APIs clobber callers and
  lack kernel-doc
- [Medium] watchdog: pre-lock jiffies read in watchdog_nohz_mon_workfn()
- [Medium] watchdog: add_timer_on()/add_timer_global() migrates running
  monitor timer
- [Low] watchdog: undocumented hotplug lock ordering in nohz heartbeat
  API
- [Low] watchdog: nohz heartbeat exports and sysctl have no production
  callers
--

commit 87b20e2d830eafbfb085fa157b2ea416d23c6718
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor

This patch adds idle_cpu() and tick_nohz_tick_stopped_cpu() diagnostics to
remote hardlockup reports and introduces a per-CPU lockless heartbeat
monitor for isolated nohz_full CPUs controlled via the new
/proc/sys/kernel/watchdog_nohz_thresh sysctl.

> diff --git a/kernel/watchdog.c b/kernel/watchdog.c
> index f9fb8223b7e49..d763e39c7645c 100644
> --- a/kernel/watchdog.c
> +++ b/kernel/watchdog.c

[ ... ]

> +static void watchdog_nohz_mon_timer_fn(struct timer_list *t)
> +{
> +	unsigned long flags;
> +	int cpu;
> +
> +	raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, flags);
> +	if (!READ_ONCE(sysctl_watchdog_nohz_thresh) ||
> +	    cpumask_empty(&watchdog_nohz_hb_mask)) {
> +		watchdog_nohz_mon_armed =3D false;
> +	} else {
> +		cpu =3D watchdog_nohz_mon_cpu;
> +		if (cpu !=3D WORK_CPU_UNBOUND && cpu_online(cpu))
> +			queue_work_on(cpu, system_long_wq,
> +				      &watchdog_nohz_mon_work);
> +		else
> +			queue_work(system_long_wq, &watchdog_nohz_mon_work);
> +	}
> +	raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, flags);
> +}
> +
> +static void watchdog_nohz_queue_mon_work_locked(int exclude_cpu)
> +{
> +	int hk_cpu =3D WORK_CPU_UNBOUND;
> +	int c;
> +
> +	lockdep_assert_held(&watchdog_nohz_mask_lock);
> +
> +	/*
> +	 * Pin both the 1 Hz timer and per-CPU system_long_wq work onto an
> +	 * online housekeeping CPU outside watchdog_nohz_hb_mask without
> +	 * calling smp_processor_id(), avoiding isolated-CPU timer jitter
> +	 * and self-starvation if a monitored housekeeping CPU stalls.
> +	 */
> +	for_each_cpu_and(c, housekeeping_cpumask(HK_TYPE_TIMER),
> +			 cpu_online_mask) {
> +		if (c !=3D exclude_cpu &&
> +		    !cpumask_test_cpu(c, &watchdog_nohz_hb_mask)) {
> +			hk_cpu =3D c;
> +			break;
> +		}
> +	}

[ ... ]

> +	if (watchdog_nohz_mon_armed) {
> +		bool timer_cpu_valid =3D
> +			watchdog_nohz_mon_timer_cpu !=3D WORK_CPU_UNBOUND &&
> +			watchdog_nohz_mon_timer_cpu !=3D exclude_cpu &&
> +			cpu_online(watchdog_nohz_mon_timer_cpu) &&
> +			!cpumask_test_cpu(watchdog_nohz_mon_timer_cpu,
> +					  &watchdog_nohz_hb_mask);
> +
> +		if (timer_cpu_valid ||
> +		    (hk_cpu =3D=3D WORK_CPU_UNBOUND &&
> +		     watchdog_nohz_mon_timer_cpu =3D=3D WORK_CPU_UNBOUND))
> +			return;
> +		if (!timer_delete(&watchdog_nohz_mon_timer))
> +			return;
> +	} else {
> +		watchdog_nohz_mon_timer.expires =3D jiffies + HZ;
> +		watchdog_nohz_mon_armed =3D true;
> +	}

[Severity: Medium]
Can this pin the 1 Hz monitor timer and work item onto a domain-isolated
CPU, and can the WQ_PERCPU work item be stranded if the monitor CPU
registers itself?

watchdog_nohz_queue_mon_work_locked() only filters candidate CPUs against
housekeeping_cpumask(HK_TYPE_TIMER), ignoring HK_TYPE_DOMAIN (isolcpus=3Ddo=
main
and dynamic cpuset isolated partitions).  Because add_timer_on() sets
TIMER_PINNED and system_long_wq is WQ_PERCPU, any domain- or cpuset-isolated
CPU chosen here receives 1 Hz timer interrupts and kworker wakeups
indefinitely.

Using WQ_PERCPU system_long_wq also creates a starvation race when the
current monitor CPU registers itself right after the timer fires:

CPU0 (timer softirq)              CPU1 (monitor CPU)
watchdog_nohz_mon_timer_fn()
  queue_work_on(1, system_long_wq,
                &watchdog_nohz_mon_work)
                                  watchdog_nohz_heartbeat_register(1)
                                    watchdog_nohz_queue_mon_work_locked()
                                      timer_delete() -> 0
                                      return;
                                  <enters RT/non-preemptible poll loop>
                                  <events_long kworker never runs>
                                    <-- monitor permanently blinded

Because watchdog_nohz_mon_work remains pending on CPU1's per-CPU worker pool
and watchdog_nohz_mon_armed stays true, stall detection is permanently
blinded for CPU1 and every other registered CPU.  Filtering candidate CPUs
against HK_TYPE_DOMAIN in addition to HK_TYPE_TIMER and queueing onto an
unbound workqueue such as system_dfl_long_wq avoids both issues.

> +	watchdog_nohz_mon_timer_cpu =3D hk_cpu;
> +	if (hk_cpu !=3D WORK_CPU_UNBOUND)
> +		add_timer_on(&watchdog_nohz_mon_timer, hk_cpu);
> +	else
> +		add_timer_global(&watchdog_nohz_mon_timer);
> +}

[Severity: Medium]
Can add_timer_on() or add_timer_global() migrate watchdog_nohz_mon_timer
while watchdog_nohz_mon_timer_fn() is still running on the old timer base?

watchdog_nohz_mon_timer_fn() releases watchdog_nohz_mask_lock before
returning to expire_timers(), leaving base_old->running_timer set:

CPU0 (base_old)                   CPU1
expire_timers()
  base_old->running_timer =3D timer
  watchdog_nohz_mon_timer_fn()
    watchdog_nohz_mon_armed =3D false
    unlock(&watchdog_nohz_mask_lock)
                                  watchdog_nohz_heartbeat_register()
                                    watchdog_nohz_queue_mon_work_locked()
                                      add_timer_on(timer, hk_cpu)
                                        migrates timer->flags to new_base
                                          <-- base_old->running_timer stale
  base_old->running_timer =3D NULL

add_timer_on() sets TIMER_PINNED before lock_timer_base() and migrates
timer->flags to new_base without checking base->running_timer !=3D timer.
Switching between add_timer_on() and add_timer_global() similarly flips
TIMER_PINNED before lock_timer_base(), switching between BASE_LOCAL and
BASE_GLOBAL and bypassing __mod_timer()'s running_timer guard.  Once
migrated, timer_delete_sync() in proc_watchdog_nohz_thresh() locks the new
base and can return while watchdog_nohz_mon_timer_fn() is still executing on
base_old.

[ ... ]

> +	for_each_cpu(cpu, &watchdog_nohz_scan_mask) {
> +		struct watchdog_nohz_hb_cnt *cnt =3D
> +			per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
> +		struct watchdog_nohz_hb_mon *mon =3D
> +			per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
> +		unsigned long cpu_now =3D jiffies;
> +		unsigned long flags;
> +		unsigned long beats =3D 0;
> +		bool stalled =3D false;
> +
> +		if (!cpu_online(cpu) || !READ_ONCE(mon->registered))
> +			continue;
> +
> +		raw_spin_lock_irqsave(&mon->lock, flags);
> +		if (mon->registered) {
> +			beats =3D READ_ONCE(cnt->beats);
> +			stalled =3D watchdog_nohz_hb_check_one(beats,
> +							     &mon->saved_beats,
> +							     &mon->last_advance_jiffies,
> +							     &mon->warned,
> +							     cpu_now,
> +							     secs_to_jiffies(thresh));
> +		}
> +		raw_spin_unlock_irqrestore(&mon->lock, flags);

[Severity: Medium]
Can reading jiffies outside mon->lock move mon->last_advance_jiffies
backwards and trigger spurious stall alerts?

If the kworker is preempted between sampling cpu_now and locking mon->lock,
a concurrent proc_watchdog_nohz_thresh() lowering the threshold can rearm
mon->last_advance_jiffies =3D jiffies under mon->lock.  When the kworker
resumes and observes a beat increment, watchdog_nohz_hb_check_one()
overwrites mon->last_advance_jiffies with the older cpu_now, causing the
next scan to fire a spurious stall alert and NMI backtrace on a healthy
isolated CPU.  Sampling jiffies inside mon->lock alongside
READ_ONCE(cnt->beats) closes this window.

[ ... ]

> +void watchdog_nohz_heartbeat_register(unsigned int cpu)
> +{
> +	struct watchdog_nohz_hb_cnt *cnt;
> +	struct watchdog_nohz_hb_mon *mon;
> +	unsigned long flags;
> +	bool online;
> +
> +	if (cpu >=3D nr_cpu_ids)
> +		return;
> +	cnt =3D per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
> +	mon =3D per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
> +
> +	cpus_read_lock();
> +	raw_spin_lock_irqsave(&mon->lock, flags);
> +	mon->saved_beats =3D READ_ONCE(cnt->beats);
> +	mon->last_advance_jiffies =3D jiffies;
> +	mon->warned =3D false;
> +	WRITE_ONCE(mon->registered, true);

[Severity: Medium]
Can concurrent callers of watchdog_nohz_heartbeat_register() on the same CPU
clobber each other's monitoring state?

Because struct watchdog_nohz_hb_mon tracks only a single boolean registered
flag and watchdog_nohz_heartbeat_register() returns void, a second caller on
the same CPU (such as an LKDTM test racing with a polling thread or driver)
silently overwrites saved_beats, last_advance_jiffies, and warned, and the
first caller to invoke watchdog_nohz_heartbeat_unregister() unconditionally
disarms stall monitoring for the other caller.  Invalid CPU numbers
(cpu >=3D nr_cpu_ids) are also silently ignored rather than returning -EINV=
AL.

None of the five newly exported APIs (watchdog_nohz_heartbeat_register(),
watchdog_nohz_heartbeat_unregister(), watchdog_nohz_heartbeat_kick(),
watchdog_nohz_heartbeat_is_registered(), and
watchdog_nohz_heartbeat_thresh()) have kernel-doc comments documenting their
locking, sleepability, or single-writer pinned-CPU requirements.

[ ... ]

> +void watchdog_nohz_heartbeat_unregister(unsigned int cpu)
> +{
> +	struct watchdog_nohz_hb_mon *mon;
> +	unsigned long flags;
> +
> +	if (cpu >=3D nr_cpu_ids)
> +		return;
> +	mon =3D per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
> +	raw_spin_lock_irqsave(&mon->lock, flags);
> +	WRITE_ONCE(mon->registered, false);
> +	mon->warned =3D false;
> +	raw_spin_lock(&watchdog_nohz_mask_lock);
> +	cpumask_clear_cpu(cpu, &watchdog_nohz_hb_mask);
> +	raw_spin_unlock(&watchdog_nohz_mask_lock);
> +	raw_spin_unlock_irqrestore(&mon->lock, flags);
> +
> +	/* Ensure no in-flight monitor work still targets this CPU. */
> +	flush_work(&watchdog_nohz_mon_work);
> +}
> +EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_unregister);

[Severity: Low]
Does flush_work(&watchdog_nohz_mon_work) introduce an undocumented ABBA
deadlock with cpu_hotplug_lock if watchdog_nohz_heartbeat_unregister() is
called from CPU hotplug teardown or while holding cpus_read_lock()?

CPU0 (hotplug teardown)           CPU1 (kworker)
----                              ----
lock(&cpu_hotplug_lock)
flush_work(&watchdog_nohz_mon_work)
                                  watchdog_nohz_mon_workfn()
                                    lock(&cpu_hotplug_lock)

 *** DEADLOCK ***

CPU0: cpuhp teardown -> watchdog_nohz_heartbeat_unregister() -> flush_work()
CPU1: watchdog_nohz_mon_workfn() -> cpus_read_lock()

watchdog_nohz_heartbeat_register() also acquires cpus_read_lock() directly
and would deadlock if called from a CPU hotplug online or smpboot unpark
callback.  Neither exported function documents these sleepability and
hotplug-context restrictions.

[ ... ]

> @@ -1402,6 +1816,15 @@ static const struct ctl_table watchdog_sysctls[] =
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
Are there any production in-tree callers for the five new EXPORT_SYMBOL_GPL
heartbeat functions and the /proc/sys/kernel/watchdog_nohz_thresh sysctl?

Across this series, the only in-tree callers are KUnit and LKDTM tests, and
userspace nohz_full polling workloads cannot invoke kernel-only exports,
leaving five unused exports and an inert permanent sysctl ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228225512.9292=
6-1-xiehongyu1@kylinos.cn?part=3D6
