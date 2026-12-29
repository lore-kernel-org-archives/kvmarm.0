Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527362;
	b=Rg6jzlxJRR/wozIEwC8DtpeCJ9OzAuSkC8GvzMQQ/l84T/PNGzBGbRs8a0oLoA43LSn6
	 tQ6+TVU9a6Xt3EN2fL8S//HORJ0imSo7RrRj5kTeudUGthM5JLUBDrAU83Q+p1s0WJhYc
	 42opnHn8W1z5iJYm6+x+CMbEMkZdvnKADJYyybop71jtdSLhyBv4tzE8fJZ1AzHxmGosr
	 9/Iw/YuCVyJveGNcJxECzxh+7GAbLM2qcy7DVtw7WOWvJddDvavIfrkiDU3Yml366OjTQ
	 Mmsc42xCS2X0AspwknTwe+dN9gZFSXwDXzYA4189IxQwXkHYdYgkraNUsccrIE0ruZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527362;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C1yy54LjXO4d/bn1qQJc7GnjvfJ5DbVdVuGmwVum3ZU=;
	b=irsoMYnGBRL5BVTAm/URn9Vi3vpxSXAi4W1Bpi1DGHRP8cIeuUeVqrjRkaXLlTLhxK2F
	 mXJYlOES7Pg1ANv0pC4c1W/BN+soEjigQoB8/GEuQEFyCNd0tCDDjoXxZJyGjkEZnF47z
	 xSsN4pidGpWhkQHGO2y1axusD+yOYuvnlAyQ6Dbd5Ekd/GqM6HfgI7XrTLWAL8EzChCiw
	 O5cprYOpkcJR0b6THqSEilMwxVHVH1o57SZwCbHlXl12HWc3ZMyYDYfLC6HzpaMneLNsZ
	 9EwJYrMhHTEtyNxlX+If8DBj4RFx2ncWrgxggOHlJMnD3MNTJU9V0Ycj1SbCVy4ItPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JevLL4Pc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DF0606A31F;
	Tue, 29 Dec 2026 06:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JevLL4Pc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3301D1F000D9;
	Tue, 29 Dec 2026 06:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798527361;
	bh=C1yy54LjXO4d/bn1qQJc7GnjvfJ5DbVdVuGmwVum3ZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JevLL4Pc6qmJOC7+J38thJiobmPZat3+CPwOxOYS3Nhoe20W9md5IGZnbWGs08zii
	 LF8IhuWbS+t4s1xCLmiBae4qDrw8UvBpA1LsKtfhR2czbpJxpw5n32eXyO6ioutG+P
	 nyFsEQ80BIqs84F0xenT5tmQmKblDVnRAZL5G4Ib18SJDf+4rpjX1niLCbNw9mxGo6
	 KKL3BzHwM52lhZEw9XqwhPAIHRnOrhZkY+TCfbM4DNjNA+jNUYfD/NxHb5qoGlKEM4
	 M8lX68LYoxxm2UEK1QdCXReFNnAIxlfLE+UXrWcDUA2aJcNibeuokeGpjlTurHnVdI
	 ohZplbZbllVGQ==
Message-ID: <sashiko-outbox-291217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/7] watchdog: add cross-CPU idle diagnostics and
 nohz_full heartbeat monitor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229063607.31193-7-xiehongyu1@kylinos.cn>
References: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
 <20261229063607.31193-7-xiehongyu1@kylinos.cn>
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
Date: Tue, 29 Dec 2026 06:56:00 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] watchdog: nohz monitor lacks HK_TYPE_KERNEL_NOISE and
  monitored-CPU filtering
- [Medium] watchdog: unregister-register ABA race in
  watchdog_nohz_heartbeat_unregister()
- [Medium] watchdog: watchdog_nohz_mon_workfn() holds cpus_read_lock()
  across backtrace
- [Low] watchdog: nohz_full heartbeat monitor unreachable when
  CONFIG_SYSCTL=3Dn
- [Low] watchdog: missing fallback for trigger_cpumask_backtrace() in
  nohz monitor
- [Low] watchdog: nohz heartbeat exports and sysctl have no production
  callers
--

commit 2090465ae7187c2287150167160619e3f268bae1
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor

This commit logs idle_cpu() and tick_nohz_tick_stopped_cpu() when a buddy
CPU detects a remote hardlockup, and adds an external 1 Hz heartbeat monitor
for isolated nohz_full CPUs controlled by /proc/sys/kernel/watchdog_nohz_th=
resh.

> diff --git a/kernel/watchdog.c b/kernel/watchdog.c
> index 8c668024235bf..802e6a0377b94 100644
> --- a/kernel/watchdog.c
> +++ b/kernel/watchdog.c

[ ... ]

> @@ -494,6 +506,346 @@ static inline void watchdog_hardlockup_reset_touch_=
state(unsigned int cpu) { }
> =20
>  #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
> =20
> +/*

[ ... ]

> +static unsigned int __read_mostly sysctl_watchdog_nohz_thresh;

[ ... ]

[Severity: Low]
Can watchdog_nohz_thresh ever be enabled when CONFIG_SYSCTL is disabled?

sysctl_watchdog_nohz_thresh defaults to 0 and is only written by
proc_watchdog_nohz_thresh() under CONFIG_SYSCTL, with no boot parameter
or setter.  On CONFIG_LOCKUP_DETECTOR=3Dy, CONFIG_SYSCTL=3Dn kernels,
watchdog_nohz_heartbeat_register() still returns 0 and registers a hotplug
state, yet monitoring can never run.

[ ... ]

> +static void watchdog_nohz_arm_mon_locked(void)
> +{
> +	lockdep_assert_held(&watchdog_nohz_mask_lock);
> +
> +	if (watchdog_nohz_mon_armed)
> +		return;
> +
> +	/*
> +	 * Queue onto the unbound system_dfl_long_wq so monitoring respects
> +	 * HK_TYPE_DOMAIN (isolcpus=3Ddomain and dynamic cpuset isolation) and
> +	 * cannot be starved if a monitored CPU stops preempting kworkers.
> +	 * The work item re-arms the unpinned global timer via mod_timer()
> +	 * from a housekeeping CPU.
> +	 */
> +	watchdog_nohz_mon_armed =3D true;
> +	queue_work(system_dfl_long_wq, &watchdog_nohz_mon_work);
> +}

[Severity: High]
Can watchdog_nohz_mon_work and watchdog_nohz_mon_timer still run on a
nohz_full or monitored CPU here?

nohz_full=3D only sets HK_FLAG_KERNEL_NOISE in
housekeeping_nohz_full_setup(), not HK_FLAG_DOMAIN.  Because
system_dfl_long_wq only excludes HK_TYPE_DOMAIN and
wq_select_unbound_cpu() prefers the local CPU, queueing monitor work from
a pure nohz_full or registered CPU runs watchdog_nohz_mon_workfn() on that
CPU, injecting 1 Hz kworker and timer jitter.

At the end of watchdog_nohz_mon_workfn(), mod_timer() then places the sole
global watchdog_nohz_mon_timer on that CPU's local BASE_GLOBAL without
HK_TYPE_TIMER redirection.  Remote timer migration skips active non-idle
CPUs in tmigr_handle_remote_cpu(), so if that CPU later stalls with IRQs
disabled, the timer never expires and stall detection stops permanently
for all registered CPUs.

If the work item instead runs on a monitored CPU that stopped kicking
while still preemptible, trigger_cpumask_backtrace() self-backtraces the
kworker rather than the stalled task.  Explicitly queueing onto a
non-monitored HK_TYPE_TIMER / HK_TYPE_WQ housekeeping CPU would avoid both
the isolation jitter and timer starvation.

[ ... ]

> +static void watchdog_nohz_mon_workfn(struct work_struct *work)
> +{
> +	unsigned long mflags;
> +	unsigned int thresh;
> +	unsigned int cpu;
> +
> +	cpus_read_lock();

[ ... ]

> +	if (!cpumask_empty(&watchdog_nohz_stalled_mask))
> +		trigger_cpumask_backtrace(&watchdog_nohz_stalled_mask);

[Severity: Low]
Should this check the return value of trigger_cpumask_backtrace()?

On architectures without arch_trigger_cpumask_backtrace (such as s390 or
parisc), trigger_cpumask_backtrace() returns false without printing
anything, leaving only the single pr_emerg() line.  Falling back to
sched_show_task(cpu_curr(cpu)) for each stalled CPU, as dump_cpu_task()
does, would still emit a stack trace.

> +
> +	raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
> +	if (READ_ONCE(sysctl_watchdog_nohz_thresh) &&
> +	    !cpumask_empty(&watchdog_nohz_hb_mask)) {
> +		watchdog_nohz_mon_armed =3D true;
> +		mod_timer(&watchdog_nohz_mon_timer, jiffies + HZ);
> +	} else {
> +		watchdog_nohz_mon_armed =3D false;
> +	}
> +	raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, mflags);
> +	cpus_read_unlock();
> +}

[Severity: Medium]
Does holding cpus_read_lock() across trigger_cpumask_backtrace() stall
unrelated subsystems when a locked-up CPU ignores the backtrace IPI?

nmi_trigger_cpumask_backtrace() busy-waits up to NMI_BT_TIMEOUT_SEC (10
seconds) when a target CPU does not respond, such as on arm64 without
pseudo-NMI when IRQs are masked.  Holding cpus_read_lock() across that
wait stalls concurrent cpus_write_lock() callers and subsequent readers
system-wide.

Keeping watchdog_nohz_mon_work occupied before re-arming the timer also
delays monitoring for other CPUs and blocks unrelated
watchdog_nohz_heartbeat_unregister() calls and proc_watchdog_nohz_thresh()
disables (under watchdog_mutex) for up to 10 seconds.

[ ... ]

> +void watchdog_nohz_heartbeat_unregister(unsigned int cpu)
> +{
> +	struct watchdog_nohz_hb_mon *mon;
> +	unsigned long flags;
> +	bool was_registered;
> +
> +	might_sleep();
> +
> +	if (cpu >=3D nr_cpu_ids || !cpu_possible(cpu))
> +		return;
> +	mon =3D per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
> +	raw_spin_lock_irqsave(&mon->lock, flags);
> +	was_registered =3D mon->registered;
> +	WRITE_ONCE(mon->registered, false);
> +	mon->warned =3D false;
> +	raw_spin_lock(&watchdog_nohz_mask_lock);
> +	cpumask_clear_cpu(cpu, &watchdog_nohz_hb_mask);
> +	raw_spin_unlock(&watchdog_nohz_mask_lock);
> +	raw_spin_unlock_irqrestore(&mon->lock, flags);
> +
> +	/* Ensure no in-flight monitor work still targets this CPU. */
> +	if (was_registered)
> +		flush_work(&watchdog_nohz_mon_work);
> +}

[Severity: Medium]
Can clearing mon->registered before flush_work() allow an ABA race with a
concurrent watchdog_nohz_heartbeat_register() on the same CPU?

CPU0 (unregister)      CPU1 (register)        kworker (mon_workfn)
                                              lock(&mon->lock)
                                              stalled =3D true
                                              unlock(&mon->lock)
lock(&mon->lock)
registered =3D false
unlock(&mon->lock)
flush_work(...)
                       lock(&mon->lock)
                       registered =3D true
                       unlock(&mon->lock)
                       return 0
                                              if (stalled && registered)
                                                pr_emerg(...)
                                                trigger_cpumask_backtrace()
                                                  <-- hits new registrant

Because mon->registered is cleared before flush_work() drains the
in-flight monitor work, a new registrant can take the CPU and receive a
stale pr_emerg() stall report and NMI backtrace meant for the previous
owner.  Serializing register and unregister (or tracking a draining state
until flush_work() completes) would close this window.

[ ... ]

> @@ -1449,6 +1868,15 @@ static const struct ctl_table watchdog_sysctls[] =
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
Are there any in-tree production callers for the new
watchdog_nohz_heartbeat_*() exports and the watchdog_nohz_thresh sysctl?

Across the series, the four EXPORT_SYMBOL_GPL() functions are only called
from KUnit (kernel/watchdog_kunit.c) and LKDTM
(drivers/misc/lkdtm/bugs.c).  Exposing four exported symbols and a
permanent /proc/sys/kernel/watchdog_nohz_thresh ABI with no production
in-tree consumer means the monitor watches nothing on real workloads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229063607.3119=
3-1-xiehongyu1@kylinos.cn?part=3D6
