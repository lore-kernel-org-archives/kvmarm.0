Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703057;
	b=qafwGd7pUQG6ur4mFykX8Hg7FDnGj6XXm6Pe4VOfzPp1gytzSebomB7TUxhMLpk2rmO1
	 Q9/bOuB+KDUrsC1tvlEflrnA5qwarWVETAQuRZQc9ktCVmgtVBxejOpo2wvP5ASDGYJxd
	 GvaaZTf56CHsP+YnphRrlLYSIIbFYI86/iKtYiztmUzu3/sLsCCNlKEwsJNwECDHaPq+r
	 oPm6d9RPLtyXLboIdRqryJ71nfYqgRQDXObDaaYV7HEWA2nicNE5e5+1uc8ZKpL5kIKRr
	 QexpN04gxAthtUyha5u7+pW+uIoku4OQMikI0rbcSzJdB/wohfNrRE75MLOEW7snbuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1pOqZsl5pCsVomwr7hM7O7/CDuzNpTXkK4Yiw2/ULTc=;
	b=L3hxsV8w/8OUYvPvnL5sp3/uZtOyQvoj9rfc2t3Q2U0EiSync3c/fSV8FENrpe17E/DM
	 g3lB74Ij7oV2DjA4X7ViTowm+u0jvZ+EqSU9rK64VllJGkM2jkQFuRyJOB/vjvZdLNfxs
	 RYT1CENaHOibXdyVtNrUiY07UzHj72MMdtCvSZ7arhVlwy3XU060CER1vCDhrUKp92Vgr
	 ezHs26UuLWfD1mGRdMgYzBmCr/WhuICwjYkkMaKhpT4UWenWgjIEoAKvsqd0YaJ1+/IEs
	 NLy3Q5OB1F7Ube9Yu8x32+sUNRbaujGdV5tLhT3aZ8kKub0AO6VW+JsVlBns9D/YW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bb0zR4m8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F102C606A31F;
	Thu, 31 Dec 2026 07:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bb0zR4m8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76BE81F000DB;
	Thu, 31 Dec 2026 07:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703056;
	bh=1pOqZsl5pCsVomwr7hM7O7/CDuzNpTXkK4Yiw2/ULTc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bb0zR4m8rLkGkE9g4EnC7Sessw7dCIRxa7Yv0EDEiIG5U4I+yKNEUgy5ySqICCtH7
	 dne9f/mRfQEarVc8j9OW1HI2i7bRj8YkaC9dszBU60Kwssgut4NfOHqchXtC7VmjiR
	 GmUK1NVGXRq501E0achKB7aeoAfM+KTIq2lQuqhk4QPHUq/5gitweNcwyHxHyFjFTV
	 8K4eu0OWE2SWavr6VM+StAciYbLUrW+SveDmgQ5QRKypAK8SUlIhjARsx4JxMpkYXS
	 M/xaQK6JFJTmuhHHMZl0kcsK0Mu/Pq4bF22sZAZ0IE7lSTwjDvbDS1sg9xzF8eFu6Q
	 ZP3LFH0ZEV1aA==
Message-ID: <sashiko-outbox-293684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/7] watchdog: add cross-CPU idle diagnostics and
 nohz_full heartbeat monitor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261231073111.22366-7-xiehongyu1@kylinos.cn>
References: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
 <20261231073111.22366-7-xiehongyu1@kylinos.cn>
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
Date: Thu, 31 Dec 2026 07:44:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] watchdog: unbound wq and mod_timer() allow monitor on nohz_full
  CPUs
- [Medium] watchdog: watchdog_nohz_mon_workfn() holds cpus_read_lock()
  across backtrace
- [Low] watchdog: concurrent watchdog_nohz_heartbeat_unregister()
  returns early
- [Low] watchdog: nohz heartbeat exports and sysctl have no production
  callers
--

commit 9e72f40764d4473b6816f4b502d566004fe00d5d
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor

This patch adds remote idle and tick state logging to hardlockup reports and
introduces a per-CPU heartbeat monitoring API with a watchdog_nohz_thresh
sysctl and boot parameter for isolated nohz_full CPUs.

> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index 76df7f0c483b0..59867f1d87c48 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -8664,6 +8664,13 @@ Kernel parameters
>  			disables both lockup detectors. Default is 10
>  			seconds.
> =20
> +	watchdog_nohz_thresh=3D
> +			[KNL]
> +			Format: <uint>
> +			Stall threshold in seconds for the nohz_full heartbeat
> +			monitor (0..600, default 0). Setting 0 disables the
> +			monitor.
> +

[Severity: Low]
Should this series add a permanent boot parameter, sysctl, and four
EXPORT_SYMBOL_GPL interfaces (watchdog_nohz_heartbeat_register(),
unregister(), kick(), and thresh()) without any production in-tree callers?
Across the series only KUnit and LKDTM tests call these functions, so
enabling watchdog_nohz_thresh on a production kernel monitors no CPUs.

Also, the kernel-parameters.txt entry does not mention that
watchdog_nohz_thresh=3D requires CONFIG_LOCKUP_DETECTOR and only monitors C=
PUs
explicitly registered via watchdog_nohz_heartbeat_register(), which could
mislead administrators into expecting nohz_full=3D CPUs to be monitored
automatically.

> diff --git a/kernel/watchdog.c b/kernel/watchdog.c
> index 130083ae0ba40..a11fe49b1f8b0 100644
> --- a/kernel/watchdog.c
> +++ b/kernel/watchdog.c

[ ... ]

> +static void watchdog_nohz_mon_timer_fn(struct timer_list *t)
> +{
> +	unsigned long flags;
> +
> +	raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, flags);
> +	if (!READ_ONCE(sysctl_watchdog_nohz_thresh) ||
> +	    cpumask_empty(&watchdog_nohz_hb_mask)) {
> +		watchdog_nohz_mon_armed =3D false;
> +	} else {
> +		queue_work_on(watchdog_nohz_pick_hk_cpu(),
> +			      system_dfl_long_wq, &watchdog_nohz_mon_work);
> +	}
> +	raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, flags);
> +}
> +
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
> +	queue_work_on(watchdog_nohz_pick_hk_cpu(),
> +		      system_dfl_long_wq, &watchdog_nohz_mon_work);
> +}

[Severity: High]
Can queue_work_on() on system_dfl_long_wq still run watchdog_nohz_mon_workf=
n()
and re-arm watchdog_nohz_mon_timer directly on an isolated nohz_full or
monitored CPU?

system_dfl_long_wq is WQ_UNBOUND with non-strict affinity, so queue_work_on=
()
only picks the target CPU's unbound pool rather than pinning execution to t=
hat
CPU.  Unbound worker affinity is restricted by wq_unbound_cpumask, which on=
ly
excludes HK_TYPE_DOMAIN (isolcpus=3Ddomain) and does not exclude
HK_TYPE_KERNEL_NOISE (the only flag set by nohz_full=3D) or
watchdog_nohz_hb_mask.

When nohz_full=3D is used without matching isolcpus=3Ddomain, the monitor k=
worker
can run on an isolated or monitored CPU, where mod_timer() attaches
watchdog_nohz_mon_timer to that CPU's local BASE_GLOBAL.  Besides injecting
1 Hz kworker wakeups and timer softirqs onto the isolated core, if that
monitored CPU wedges with IRQs disabled without going idle, remote timer
migration skips active CPUs and the sole global timer never fires again,
blinding stall detection for all registered CPUs.  If the monitored CPU
instead stops kicking while remaining preemptible and runs the work item
itself, trigger_cpumask_backtrace() dumps the kworker stack rather than the
stalled thread.

[ ... ]

> +static void watchdog_nohz_mon_workfn(struct work_struct *work)
> +{
> +	unsigned long mflags;
> +	unsigned int thresh;
> +	unsigned int cpu;
> +
> +	cpus_read_lock();

[ ... ]

> +	raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
> +	if (READ_ONCE(sysctl_watchdog_nohz_thresh) &&
> +	    !cpumask_empty(&watchdog_nohz_hb_mask)) {
> +		watchdog_nohz_mon_armed =3D true;
> +		mod_timer(&watchdog_nohz_mon_timer, jiffies + HZ);
> +	} else {
> +		watchdog_nohz_mon_armed =3D false;
> +	}
> +	raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, mflags);
> +
> +	if (!cpumask_empty(&watchdog_nohz_stalled_mask) &&
> +	    !trigger_cpumask_backtrace(&watchdog_nohz_stalled_mask)) {
> +		for_each_cpu(cpu, &watchdog_nohz_stalled_mask)
> +			pr_emerg("nohz_full CPU%u: NMI backtrace unavailable\n",
> +				 cpu);
> +	}
> +	cpus_read_unlock();
> +}

[Severity: Medium]
Can holding cpus_read_lock() across trigger_cpumask_backtrace() inside the
single watchdog_nohz_mon_work item stall hotplug and heartbeat management f=
or
up to 10 seconds?

When a stalled CPU does not respond to the backtrace NMI or IPI (for exampl=
e,
on arm64 without pseudo-NMI or SDEI where arch_trigger_cpumask_backtrace()
falls back to a regular IPI), nmi_trigger_cpumask_backtrace() busy-spins for
up to NMI_BT_TIMEOUT_SEC (10 seconds).  During that window, holding the
writer-fair cpus_read_lock() blocks CPU hotplug and other cpus_write_lock()
callers, and occupying the single non-reentrant watchdog_nohz_mon_work item
pauses 1 Hz monitoring of other CPUs, blocks
watchdog_nohz_heartbeat_unregister() in flush_work(), and stalls disabling
watchdog_nohz_thresh in cancel_work_sync() while holding watchdog_mutex.

Dropping cpus_read_lock() before the backtrace and offloading
trigger_cpumask_backtrace() to a separate work item would avoid these stall=
s.

[ ... ]

> +void watchdog_nohz_heartbeat_unregister(unsigned int cpu)
> +{
> +	struct watchdog_nohz_hb_mon *mon;
> +	unsigned long flags;
> +	bool was_registered;
> +	bool wait_inflight;
> +
> +	might_sleep();
> +
> +	if (cpu >=3D nr_cpu_ids || !cpu_possible(cpu))
> +		return;
> +	mon =3D per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
> +	raw_spin_lock_irqsave(&mon->lock, flags);
> +	wait_inflight =3D mon->registered || mon->unregistering;
> +	was_registered =3D mon->registered && !mon->unregistering;
> +	if (was_registered) {
> +		WRITE_ONCE(mon->unregistering, true);
> +		raw_spin_lock(&watchdog_nohz_mask_lock);
> +		cpumask_clear_cpu(cpu, &watchdog_nohz_hb_mask);
> +		raw_spin_unlock(&watchdog_nohz_mask_lock);
> +	}
> +	raw_spin_unlock_irqrestore(&mon->lock, flags);
> +
> +	if (!wait_inflight)
> +		return;
> +
> +	/* Drain any in-flight monitor work before allowing re-registration. */
> +	flush_work(&watchdog_nohz_mon_work);
> +
> +	if (!was_registered)
> +		return;
> +
> +	raw_spin_lock_irqsave(&mon->lock, flags);
> +	WRITE_ONCE(mon->registered, false);
> +	WRITE_ONCE(mon->unregistering, false);
> +	mon->warned =3D false;
> +	raw_spin_unlock_irqrestore(&mon->lock, flags);
> +}

[Severity: Low]
Can a concurrent watchdog_nohz_heartbeat_unregister() return before
mon->registered and mon->unregistering are cleared?

CPU0                                CPU1
..._heartbeat_unregister(c)
  mon->unregistering =3D true
  flush_work(...)
                                    ..._heartbeat_unregister(c)
                                      was_registered =3D false
                                      flush_work(...)
                                      return  <-- registered still true
                                    ..._heartbeat_register(c)
                                      return -EBUSY  <-- spurious failure
  mon->registered =3D false
  mon->unregistering =3D false

Because flush_work() only drains the monitor work item and does not wait for
CPU0 to finish clearing mon->registered and mon->unregistering, an immediate
re-registration after CPU1 returns can fail with -EBUSY.  Serializing
unregister teardown with a mutex or wait_var_event() would close this windo=
w.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231073111.2236=
6-1-xiehongyu1@kylinos.cn?part=3D6
