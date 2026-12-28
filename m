Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458078;
	b=mzpQozZCzBO7hoBjUjuWGq+mu9IlgIwWI7geJd4esxZDrClTJ1JRf5C/2wHTXEnHcuVZ
	 sHovVl5J/woQ7WKB6+GgOovGoq2ux8/peZBPRjWFX9TsB+oKnHcWmvHdb+QnP4+S20+WX
	 CcwWy1dBCprn0os3YUKMZrujghSwRMbQf7nv9jyt4jAmo+X8zExSvUmTe8AhGrCv7A9Hc
	 f+h8GnxQ/efPKxsxhYSQJy+THgDynFsLYbsbOJvuL0nrmSjNcex7/HxWeUlry2NuQsQ4a
	 PGhIm2HxTzDONXsSxXX19t7bb6q8qEVx4UxU+UfEUK2Spdw+gBWpmliRzj4xbvui+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458078;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gF6YLm9T5TTl1ilVCuL+Gm/ub7unoX4E75gRrMHRusI=;
	b=ZArAgASY1Oa7EvUTor335SAnveSdFayCEbUfek81mTeKxYbfjkQiYECJf92e/7a8lw79
	 5KpTOIzRfIQ5XMxJCMLKnLr3ygxGSFw+sv9LQiCozOV96RaJPVTKDAG1o1Z0lZhfMiNhM
	 xPHE9JS63cB1yOuPneOWQPsptngK8w7EmMXsr32QluRlgDiRfeCExNsSAE3jlUN6sMMZi
	 K02Upo6dBuEM+L7zZJaDwUZ0Wih/tZhqAC6XKvYnkJRwM1l/rJoDyar95onCmFRTMqX/X
	 OTQLNsQnFg8ro3bX4AL6xrjejQv7OEdmAd11Kd2xXeNfcmkDArnfGn7Z7+XVInzlvaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zogv2s3m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CE6606A31F;
	Mon, 28 Dec 2026 11:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zogv2s3m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87CC21F000D9;
	Mon, 28 Dec 2026 11:41:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458077;
	bh=gF6YLm9T5TTl1ilVCuL+Gm/ub7unoX4E75gRrMHRusI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zogv2s3mDj2+4K4rAdwOS8YSY12+KpxiKM1SxVYkdu8AU+uL0E/7Lr6cBLe8Z47gn
	 VJFT1oYBaH3qZoCFE1xidA21NpQkZwnpDahKyzYpQkX4b3XgrCkstGROO3TB4osEvR
	 BVRGap9jhiSmwN6qSMn3L3oqrvMBw4xO3RNA7zGiIkUcGNuigm4WR9cJmDJySk2pXX
	 qYhVmYyB0GCHdY+Tjlkr9sqU7h3zk3ocd76FtRFFMbhdZIfJFNkACuq1CNWG5TNtsX
	 hRD60GK0yZ+3wocfLkqWd6WUbunSFHR5jqZPKAB2h0RwF+RPa+jiYMW7vvYZr5jxPv
	 Zc8tGuUZff2tA==
Message-ID: <sashiko-outbox-290322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/7] watchdog: add touch budget limit to detect
 touch_nmi_watchdog() livelocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228112309.71726-2-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-2-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 11:41:17 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] watchdog: intermittent touches bypass touch budget in buddy
  mode
- [Medium] watchdog: buddy_grace resets neighbor touch_consec and warned
  on hotplug
- [Medium] watchdog: buddy_grace clear-before-reset races with
  concurrent buddy checks
- [Low] watchdog: runtime budget decrease breaks first_exhaust check in
  buddy mode
- [Low] watchdog: double read of sysctl_watchdog_touch_budget logs stale
  budget
- [Low] watchdog: budget_exhausted pr_emerg() precedes warn gate and
  console_verbose()
- [Low] watchdog: budget + 1 sentinel breaks runtime
  watchdog_touch_budget updates
--

commit 599202e3bb304c53fe3ad0870841a278cb371245
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add touch budget limit to detect touch_nmi_watchdog() livelocks

This commit adds a per-CPU touch_nmi_watchdog() exemption budget
controlled by the watchdog_touch_budget sysctl and boot parameter so
IRQ-disabled loops that repeatedly touch the watchdog can still trigger
hardlockup detection.

> diff --git a/kernel/watchdog.c b/kernel/watchdog.c
> index b755642605624..a323597bae136 100644
> --- a/kernel/watchdog.c
> +++ b/kernel/watchdog.c

[ ... ]

> @@ -196,6 +245,61 @@ static bool is_hardlockup(unsigned int cpu)
>  	return true;
>  }
> =20
> +VISIBLE_IF_KUNIT bool watchdog_touch_budget_allow(bool hrint_advanced,
> +						  unsigned int *consec,
> +						  unsigned int budget,
> +						  bool in_debugger)
> +{
> +	if (hrint_advanced) {
> +		*consec =3D 0;
> +		return true;
> +	}
> +
> +	if (!budget || in_debugger)
> +		return true;
> +
> +	if (*consec < budget) {
> +		(*consec)++;
> +		return true;
> +	}
> +
> +	*consec =3D budget + 1;
> +	return false;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(watchdog_touch_budget_allow);

[Severity: Low]
Does setting *consec =3D budget + 1 break runtime increases of
watchdog_touch_budget?

In perf mode with budget 3, three granted exemptions and one rejected
touch leave *consec at 4.  Raising watchdog_touch_budget from 3 to 4
then fails *consec < limit and grants zero additional exemptions (and
larger increases grant one fewer check than configured).  Using
*consec =3D=3D limit for first_exhaust also breaks when the budget is
lowered below *consec.  Tracking first exhaustion in a separate per-CPU
boolean and saturating *consec at budget avoids both problems.

> +
> +static bool watchdog_hardlockup_consume_touch(unsigned int cpu,
> +					      bool *budget_exhausted)
> +{
> +	int hrint =3D atomic_read(&per_cpu(hrtimer_interrupts, cpu));
> +	unsigned int budget =3D READ_ONCE(sysctl_watchdog_touch_budget);
> +	unsigned int limit =3D budget * watchdog_hardlockup_miss_thresh;
> +	unsigned int *consec =3D per_cpu_ptr(&watchdog_hardlockup_touch_consec,=
 cpu);
> +	bool advanced =3D (per_cpu(hrtimer_interrupts_saved, cpu) !=3D hrint);
> +	bool first_exhaust =3D (*consec =3D=3D limit);
> +
> +	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
> +
> +	if (watchdog_touch_budget_allow(advanced, consec, limit,
> +					watchdog_kgdb_active())) {
> +		if (advanced)
> +			per_cpu(watchdog_hardlockup_warned, cpu) =3D false;
> +		watchdog_hardlockup_update_reset_hrint(cpu, hrint);
> +		return true;
> +	}
> +
> +	*budget_exhausted =3D true;
> +	/*
> +	 * Force immediate lockup reporting on the first check where the budget
> +	 * is exhausted; subsequent checks advance at the normal miss_thresh
> +	 * cadence so hardlockup_count is not inflated.
> +	 */
> +	if (first_exhaust)
> +		per_cpu(hrtimer_interrupts_missed, cpu) =3D
> +			watchdog_hardlockup_miss_thresh - 1;
> +	return false;
> +}

[Severity: Medium]
Can intermittent touch_nmi_watchdog() calls inflate the effective budget
up to 3x in buddy mode?

Buddy mode sets watchdog_hardlockup_miss_thresh to 3, so limit is
3 * budget.  If a stuck CPU does not touch during checks 1 and 2,
is_hardlockup() increments hrtimer_interrupts_missed to 2 without
advancing watchdog_hardlockup_touch_consec.  A single touch before check
3 then increments *consec by only 1 while
watchdog_hardlockup_update_reset_hrint() zeroes
hrtimer_interrupts_missed, discarding those two elapsed checks and
letting the loop run up to 3x the configured budget before detection.

[Severity: Low]
Can lowering watchdog_touch_budget at runtime skip the first_exhaust
priming in buddy mode?

If a stalling CPU has already accumulated *consec greater than the new
limit (or if the budget was temporarily set to 0, where
watchdog_touch_budget_allow() leaves *consec unchanged, and later
restored to a smaller value), *consec =3D=3D limit is false.
hrtimer_interrupts_missed then stays 0 instead of being primed to
watchdog_hardlockup_miss_thresh - 1, delaying hardlockup reporting by
extra buddy sample periods.

> @@ -207,15 +311,24 @@ static void watchdog_hardlockup_kick(void)
>  void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
>  {
>  	int hardlockup_all_cpu_backtrace;
> +	bool budget_exhausted =3D false;
>  	unsigned int this_cpu;
>  	unsigned long flags;
> =20
> -	if (per_cpu(watchdog_hardlockup_touched, cpu)) {
> +	if (READ_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu))) {
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
> +		per_cpu(watchdog_hardlockup_warned, cpu) =3D false;
>  		watchdog_hardlockup_update_reset(cpu);
> -		per_cpu(watchdog_hardlockup_touched, cpu) =3D false;
>  		return;
>  	}

[Severity: Medium]
Should the watchdog_hardlockup_buddy_grace branch reset
watchdog_hardlockup_touch_consec and watchdog_hardlockup_warned?

In kernel/watchdog_buddy.c, watchdog_hardlockup_enable() and
watchdog_hardlockup_disable() call watchdog_hardlockup_touch_cpu() on an
already-online next_cpu.  Zeroing watchdog_hardlockup_touch_consec here
gives a livelocked next_cpu a fresh touch budget on every neighbor
hotplug event without any hrtimer progress and clears its warned state.
A newly onlined CPU already resets its own state in watchdog_enable().

[Severity: Medium]
Can clearing watchdog_hardlockup_buddy_grace and
watchdog_hardlockup_touched before watchdog_hardlockup_update_reset()
trigger a spurious hardlockup during buddy hotplug?

watchdog_disable() calls watchdog_hardlockup_disable() before
hrtimer_cancel(), and watchdog_buddy_check_hardlockup() does not verify
that smp_processor_id() is still in watchdog_cpus, so the offlining CPU
and its predecessor can check next_cpu concurrently:

CPU0 (predecessor)                CPU1 (offlining)
                                  watchdog_disable()
                                    watchdog_hardlockup_disable()
                                      watchdog_hardlockup_touch_cpu(next)
                                      cpumask_clear_cpu(...)
                                    <hardirq>
                                      watchdog_hardlockup_check(next)
                                        buddy_grace =3D false
                                        touched =3D false
watchdog_buddy_check_hardlockup()
  watchdog_hardlockup_check(next)
    is_hardlockup(next)  <-- stale hrtimer_interrupts_saved
                                        watchdog_hardlockup_update_reset()

Because this reverses the pre-patch order of resetting before clearing
the flag, CPU0 can see both flags false before
watchdog_hardlockup_update_reset() runs and report a false hardlockup
warning or panic.  In the same window, WRITE_ONCE() on
watchdog_hardlockup_touch_consec also data-races with the plain accesses
in is_hardlockup(), watchdog_hardlockup_consume_touch(), and
watchdog_touch_budget_allow().

[ ... ]

> @@ -246,6 +359,11 @@ void watchdog_hardlockup_check(unsigned int cpu, str=
uct pt_regs *regs)
>  	if (per_cpu(watchdog_hardlockup_warned, cpu))
>  		return;
> =20
> +	if (budget_exhausted)
> +		pr_emerg("CPU%u: Watchdog touch budget (%u) exhausted on cpu %u\n",
> +			 smp_processor_id(),
> +			 READ_ONCE(sysctl_watchdog_touch_budget), cpu);
> +

[Severity: Low]
Can this second READ_ONCE(sysctl_watchdog_touch_budget) log a stale or
contradictory budget value?

watchdog_hardlockup_consume_touch() already snapshots
sysctl_watchdog_touch_budget to decide exhaustion, while
proc_douintvec_minmax can update it concurrently from another CPU.  A
write (including setting it to 0) between the two reads causes
pr_emerg() to print the new value instead of the budget that was
exhausted; passing the snapshotted value out of
watchdog_hardlockup_consume_touch() avoids the double read.

[Severity: Low]
Should this pr_emerg() be placed after the hard_lockup_nmi_warn gate and
console_verbose()?

With hardlockup_all_cpu_backtrace enabled, CPUs that fail
test_and_set_bit_lock(0, &hard_lockup_nmi_warn) return early before
setting watchdog_hardlockup_warned, so they interleave unserialized
exhaustion lines into the active backtrace dump and repeat them on later
intervals.  On a silent console with hardlockup_panic enabled, logging
before console_verbose() can also suppress the exhaustion message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228112309.7172=
6-1-xiehongyu1@kylinos.cn?part=3D1
