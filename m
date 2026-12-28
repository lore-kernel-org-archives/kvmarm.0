Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438338;
	b=uernszfN4SgH5fiDJ2bZFzMv10hlTb1dBSZPizhwEcXeqMTf7WS79bj6Gx62Nn1J84JH
	 JhbwyH98f2mg3SU+WM+kcVpq1TLV87vYKemNs9j7necK8NU3B7twStm+mldmHJTrCwXzQ
	 CJolo6l6elBFxQskdGO0i1wdRlgmUzbVBrtwQQ1EOCCKMvinac1R4QS3DMDFkAnvJXCB+
	 y3D87fYjZHl9EZ6dF10TUua2gtLzn/rjel1qRqZWz8mOMsZcvDM9aDME+2+397FARBqWt
	 zKTxJhQ5JZ+KjdmIV6/l7PNBFisOnKmMJRKsVbbG+9kzswatVCIqcZ78GaBOgTI+55w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438338;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ueVckMcLykJ42tILVsRBtxnhIL4Y2rs5qALhSmOLh/Q=;
	b=UNBPFOvvJGgDu8f3xio4VYNFu4mjQ4FAfaCdZ7YTE0j5gQWrmjelLczJnO9BE+oiXh9J
	 7w9NchxXyshycCchq4xUzzT9uJI8HOIm+rMexo+EFZEjtiCEJn9GvoN8qWkT9WDlEfGxy
	 SZhn82zGz0YZe2ZN3HOVhiyCk6A4pJbK1Au2A515pLuYzJ70kbffDTozOR+qGnABOBoWr
	 1LAuWKXZiDHrdI6HIM7ROi715UB7vOroIQROzyBNOCHZEvgBx4tLNMwmQ9L3O09y96aNY
	 T/VQG+wap3+qakkGK+EuU+y1JfQjpygCTysQygFLNtx/Pqctz3JIkEBmrbFJMKVpiuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpscWYDE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E67606A31F;
	Mon, 28 Dec 2026 06:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpscWYDE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 063311F000D9;
	Mon, 28 Dec 2026 06:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438338;
	bh=ueVckMcLykJ42tILVsRBtxnhIL4Y2rs5qALhSmOLh/Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IpscWYDEhCwAJXEEYKOEck7ut06ktK0+b5qSWo9AlbTuKRDHlBxg5+bgixBSBgRMe
	 tVDeQNOu07/VZWiQHRrJp1TKfOpT04l6Lr/J+blqdVgao02E59aF1um6pf3oXJv9xA
	 ER9ygmSYeVH0O3t5L+VD67uMycJ2KIO6Ne+gfBkYOdq2r9Vn66lK+lY9YHOiGs5y15
	 ccZ2D8Caau3XKuHnOKnL2Md0f9pCuYwxeoxM+qUAeJhxKy72X2ikMM+4Yprb+TnTD7
	 pyEpPeF2sfxL0mWRHd3I/VU3bxx5xLfrRZauNu/Ko1oOFdhxF/+ufRhfn3yrOB09gf
	 u1I2mVssf3hlg==
Message-ID: <sashiko-outbox-290051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/7] watchdog: add touch budget limit to detect
 touch_nmi_watchdog() livelocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228055646.13626-2-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228055646.13626-2-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 06:12:16 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] watchdog: default non-zero touch budget breaks
  touch_nmi_watchdog() contract
- [Medium] watchdog: raw check counting causes buddy-vs-perf mismatch
  and early triggers
- [Medium] watchdog: repeated miss_thresh forcing inflates
  hardlockup_count 3x in buddy
- [Medium] watchdog: watchdog_hardlockup_warned not cleared on touch
  recovery or reset
- [Medium] watchdog: data race on touch_consec between buddy touch and
  checker
- [Low] watchdog: redundant local one_hundred duplicates
  SYSCTL_ONE_HUNDRED
- [Low] watchdog: docs omit CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
  applicability
- [Low] watchdog: watchdog_touch_budget_allow() increments consec on
  rejected touches
- [Low] watchdog: premature pr_emerg log in
  watchdog_hardlockup_consume_touch()
- [Low] watchdog: double-read TOCTOU on hrtimer_interrupts in
  consume_touch()
--

commit 2d812391c9f0ff080a7d210e3f4521a0e012a19f
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add touch budget limit to detect touch_nmi_watchdog() livelocks

This commit bounds consecutive touch_nmi_watchdog() exemptions without
hrtimer progress using a per-CPU counter and a new watchdog_touch_budget
sysctl and boot parameter.

> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index 674db46c694d5..de5236193de15 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -8615,6 +8615,13 @@ Kernel parameters
>  			disables both lockup detectors. Default is 10
>  			seconds.
> =20
> +	watchdog_touch_budget=3D
> +			[KNL]
> +			Maximum number of consecutive hard lockup check
> +			intervals exempted by touch_nmi_watchdog() without
> +			any hrtimer interrupt progress (0..100, default 3).
> +			Setting 0 restores legacy unlimited exemptions.
> +
>  	workqueue.unbound_cpus=3D
>  			[KNL,SMP] Specify to constrain one or some CPUs
>  			to use in unbound workqueues.

[Severity: Low]
Should this entry (and the new watchdog_touch_budget section in
Documentation/admin-guide/sysctl/kernel.rst) document the parameter
format and note that it only applies when
CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER is enabled?

Both the boot parameter and sysctl are compiled only for the perf and
buddy detectors, so architectures using arch-specific detectors such as
PowerPC or SPARC64 do not support them.

[ ... ]

> diff --git a/kernel/watchdog.c b/kernel/watchdog.c
> index b755642605624..e665d567f7757 100644
> --- a/kernel/watchdog.c
> +++ b/kernel/watchdog.c

[ ... ]

> @@ -142,11 +144,39 @@ __setup("nmi_watchdog=3D", hardlockup_panic_setup);
> =20
>  #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
> =20
> +/*
> + * Maximum number of consecutive hardlockup watchdog checks exempted by
> + * touch_nmi_watchdog() without any intervening hrtimer progress.
> + * Setting to 0 restores legacy unlimited touch exemptions.
> + */
> +static unsigned int __read_mostly sysctl_watchdog_touch_budget =3D 3;

[Severity: High]
Does enabling a default budget of 3 break the existing
touch_nmi_watchdog() contract?

include/linux/nmi.h documents touch_nmi_watchdog() as stateless and
intended for code that intentionally disables interrupts for a long
time.  Legitimate callers such as ftrace_dump(), mark_free_pages()
during hibernation, and multi_cpu_stop() loop with IRQs disabled for
durations that scale with trace buffer size, RAM size, or slow serial
consoles.  With a default budget of 3 (only 12-16s in buddy mode), those
paths can now trigger spurious hardlockup warnings or panics when
hardlockup_panic is enabled.

Defaulting sysctl_watchdog_touch_budget to 0 (opt-in) or explicitly
exempting legitimate unbounded callers would avoid this regression.

[ ... ]

> @@ -164,7 +194,20 @@ EXPORT_SYMBOL(arch_touch_nmi_watchdog);
> =20
>  void watchdog_hardlockup_touch_cpu(unsigned int cpu)
>  {
> -	per_cpu(watchdog_hardlockup_touched, cpu) =3D true;
> +	/*
> +	 * Internal buddy-ring hotplug handoff grace touch: grant a baseline
> +	 * reset on the next buddy check without consuming the target CPU's
> +	 * touch_nmi_watchdog() livelock budget.
> +	 */
> +	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
> +	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), true);
> +}

[Severity: Medium]
Can this WRITE_ONCE() on watchdog_hardlockup_touch_consec race with the
active buddy checker?

Under CONFIG_HARDLOCKUP_DETECTOR_BUDDY, watchdog_hardlockup_enable()
calls watchdog_hardlockup_touch_cpu(next_cpu) before adding the CPU to
watchdog_cpus, while next_cpu's existing buddy is still running
watchdog_hardlockup_check(next_cpu, NULL) in hardirq context:

CPU0 (process)                    CPU1 (<hardirq>)
watchdog_hardlockup_enable()
  watchdog_hardlockup_touch_cpu()
    touch_consec =3D 0              watchdog_hardlockup_check()
                                    buddy_grace is false
                                    watchdog_hardlockup_consume_touch()
                                      ++(*consec)  <-- data race
    buddy_grace =3D true
  cpumask_set_cpu()

A similar race occurs in watchdog_disable() before hrtimer_cancel()
runs.  Because watchdog_touch_budget_allow() and is_hardlockup() access
watchdog_hardlockup_touch_consec with plain reads and writes, this
causes a data race, premature zeroing before buddy_grace is observed, or
a lost reset.  Since watchdog_hardlockup_check() already zeroes
watchdog_hardlockup_touch_consec when consuming buddy_grace, this remote
write can be removed.

[ ... ]

> @@ -196,6 +240,50 @@ static bool is_hardlockup(unsigned int cpu)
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
> +	if (++(*consec) <=3D budget)
> +		return true;
> +
> +	return false;
> +}

[Severity: Low]
Should *consec only be incremented when *consec < budget?

Incrementing *consec unconditionally on rejected checks inflates it past
the number of granted exemptions.  If an administrator raises
watchdog_touch_budget at runtime while a CPU is stuck with
hardlockup_panic=3D0, *consec may already exceed the new budget and block
the extra exemptions (and in the extreme, *consec can wrap from UINT_MAX
to 0 and re-grant exemptions).

> +EXPORT_SYMBOL_IF_KUNIT(watchdog_touch_budget_allow);
> +
> +static bool watchdog_hardlockup_consume_touch(unsigned int cpu)
> +{
> +	int hrint =3D atomic_read(&per_cpu(hrtimer_interrupts, cpu));
> +	unsigned int budget =3D READ_ONCE(sysctl_watchdog_touch_budget);
> +	unsigned int *consec =3D per_cpu_ptr(&watchdog_hardlockup_touch_consec,=
 cpu);
> +	bool advanced =3D (per_cpu(hrtimer_interrupts_saved, cpu) !=3D hrint);
> +
> +	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
> +
> +	if (watchdog_touch_budget_allow(advanced, consec, budget,
> +					watchdog_kgdb_active())) {
> +		watchdog_hardlockup_update_reset(cpu);
> +		return true;
> +	}

[Severity: Low]
Can watchdog_hardlockup_update_reset() swallow a concurrent hrtimer tick
in buddy mode?

watchdog_hardlockup_consume_touch() samples hrtimer_interrupts to
compute advanced, charges *consec when advanced is false, and then calls
watchdog_hardlockup_update_reset(), which performs a second
atomic_read() of hrtimer_interrupts:

CPU0 (buddy <hardirq>)         CPU1 (target <hardirq>)
watchdog_hardlockup_consume_touch()
  hrint =3D atomic_read() /* N */
  advanced =3D false
  ++(*consec)
                               watchdog_timer_fn()
                                 atomic_inc(hrtimer_interrupts) /* N+1 */
  watchdog_hardlockup_update_reset()
    hrint =3D atomic_read() /* N+1 */
    hrtimer_interrupts_saved =3D N+1  <-- tick swallowed

Because hrtimer_interrupts_saved is overwritten with N+1, the next check
cannot observe that progress and reset *consec.  Passing the already
sampled hrint to watchdog_hardlockup_update_reset() would avoid losing
the tick.

> +
> +	if (!per_cpu(watchdog_hardlockup_warned, cpu))
> +		pr_emerg("CPU%u: Watchdog touch budget (%u) exhausted on cpu %u\n",
> +			 smp_processor_id(), budget, cpu);

[Severity: Low]
Is this pr_emerg() emitted too early in the hardlockup reporting path?

watchdog_hardlockup_consume_touch() logs before is_hardlockup(),
scx_hardlockup(), hard_lockup_nmi_warn serialization, and
console_verbose() run in watchdog_hardlockup_check().  If is_hardlockup()
observes concurrent buddy-mode progress, or if scx_hardlockup() or
hard_lockup_nmi_warn returns early without setting
watchdog_hardlockup_warned, this message can be emitted spuriously or
repeatedly, and when hardlockup_panic is set it is printed before
console_verbose().

> +
> +	/* Force immediate lockup reporting on the following is_hardlockup() ch=
eck. */
> +	per_cpu(hrtimer_interrupts_missed, cpu) =3D watchdog_hardlockup_miss_th=
resh - 1;
> +	return false;
> +}

[Severity: Medium]
Does counting raw check intervals and forcing hrtimer_interrupts_missed
to watchdog_hardlockup_miss_thresh - 1 cause a buddy-vs-perf mismatch
and early triggers?

In perf mode, watchdog_hardlockup_check() runs every watchdog_thresh
(10s) with miss_thresh =3D 1, whereas in buddy mode it runs every
sample_period (4s) with miss_thresh =3D 3 (normally firing on check K+3,
at 8-12s).  Forcing missed to miss_thresh - 1 on budget exhaustion makes
buddy mode fire on check K+B+1:

- budget=3D1 fires at check K+2 (4-8s), 4s earlier than never calling
  touch_nmi_watchdog() and shorter than watchdog_thresh.
- budget=3D2 fires at check K+3 (8-12s), granting zero extra grace.
- budget=3D3 fires at check K+4 (12-16s), 2.5x shorter than perf mode's
  30-40s for the same sysctl value.

Scaling the budget by watchdog_hardlockup_miss_thresh (or measuring it
in watchdog_thresh intervals) would align buddy and perf behavior and
prevent touch_nmi_watchdog() from shortening the baseline timeout.

[Severity: Medium]
Does unconditionally setting hrtimer_interrupts_missed to
watchdog_hardlockup_miss_thresh - 1 inflate hardlockup_count 3x during
an ongoing buddy-mode livelock?

When hardlockup_panic is 0 and a stuck CPU keeps calling
touch_nmi_watchdog() after exhausting its budget, every subsequent 4s
buddy check overwrites hrtimer_interrupts_missed with 2.  The
immediately following is_hardlockup() increments it to 3, making the
modulo check pass every 4s instead of every 12s, which increments
/sys/kernel/hardlockup_count and calls scx_hardlockup() 3x too often.

[ ... ]

> @@ -210,12 +298,19 @@ void watchdog_hardlockup_check(unsigned int cpu, st=
ruct pt_regs *regs)
>  	unsigned int this_cpu;
>  	unsigned long flags;
> =20
> -	if (per_cpu(watchdog_hardlockup_touched, cpu)) {
> +	if (READ_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu))) {
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
>  		watchdog_hardlockup_update_reset(cpu);
> -		per_cpu(watchdog_hardlockup_touched, cpu) =3D false;
>  		return;
>  	}
> =20
> +	if (READ_ONCE(per_cpu(watchdog_hardlockup_touched, cpu))) {
> +		if (watchdog_hardlockup_consume_touch(cpu))
> +			return;
> +	}

[Severity: Medium]
Should watchdog_hardlockup_warned be cleared on touch-budget recovery,
buddy grace handoff, and watchdog_hardlockup_reset_touch_state()?

watchdog_hardlockup_warned is only cleared in the !is_hardlockup(cpu)
branch of watchdog_hardlockup_check().  If a CPU recovers from an
earlier lockup (with hardlockup_panic=3D0) while touch_nmi_watchdog() is
active, watchdog_hardlockup_consume_touch() sees advanced =3D=3D true,
resets touch_consec, and returns early without clearing
watchdog_hardlockup_warned; the buddy_grace early return and
watchdog_enable() via watchdog_hardlockup_reset_touch_state() do the
same.  If that CPU later hits a new touch livelock without an untouched
healthy check in between, the stale warned flag silently suppresses the
exhaustion log, hardlockup report, stack dump, and nmi_panic().

[ ... ]

> @@ -1216,6 +1313,9 @@ static int proc_watchdog_cpumask(const struct ctl_t=
able *table, int write,
>  }
> =20
>  static const int sixty =3D 60;
> +#if defined(CONFIG_HARDLOCKUP_DETECTOR) && defined(CONFIG_HARDLOCKUP_DET=
ECTOR_COUNTS_HRTIMER)
> +static const int one_hundred =3D 100;
> +#endif

[ ... ]

> @@ -1282,6 +1382,17 @@ static const struct ctl_table watchdog_sysctls[] =
=3D {
>  #endif /* CONFIG_SMP */
>  #endif
>  #ifdef CONFIG_HARDLOCKUP_DETECTOR
> +#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
> +	{
> +		.procname	=3D "watchdog_touch_budget",
> +		.data		=3D &sysctl_watchdog_touch_budget,
> +		.maxlen		=3D sizeof(unsigned int),
> +		.mode		=3D 0644,
> +		.proc_handler	=3D proc_douintvec_minmax,
> +		.extra1		=3D SYSCTL_ZERO,
> +		.extra2		=3D (void *)&one_hundred,
> +	},
> +#endif

[Severity: Low]
Can this use the existing SYSCTL_ONE_HUNDRED from include/linux/sysctl.h
instead of adding a local one_hundred constant?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228055646.1362=
6-1-xiehongyu1@kylinos.cn?part=3D1
