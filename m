Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500093;
	b=ZQ5FUMpS3Z+9C56BcK5uiumzaCale+49RoXlQOhRTCe2F+/NEr3HfXgh2j0q/46MHsR3
	 UWmkilobqDsnmBlfr1nNCshS8Y5rtAclMcUn2pSnWaB1iYbsTFfkdEnRef8o/MRV3+Aaq
	 TbhTgeveNPvme9o43rNrXwWlGvoz4g5coBSZ6DtW5O9A2b/EvSW/tmIWPpyVnj8wHBs+T
	 XKxZWq9DALfogdD1xf4Lvr2U9p34ZlxAqyUGXxUSLksWk0nTPDWQR0ExoN/kAACs5NGVt
	 949GNWhUe/ZxuuMVkzBF+K9LXNwTQKzouJiP+yyEkezsj27RZUu+VRt3a03kDrjp89w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500093;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CIcIARcSi2SIT1NC/QnOzYTPnwLbIoq7K2VyHGFc1hw=;
	b=TtUra+0Cn2XZdGAAnpl8N0t/m6FxDLHkft1Ay78x6z8ajUPoZmOSjFu9UeQ8ZjMqyspy
	 m0fwwgpzzNVs+19ogWXg6ZENTJQZMoaGYf4+BRH/NF2FNMuWnPYl/laLDXbrW7tjvHnZf
	 b9U9LuHgCFboFLZoHDxVIfn7VpdnMQ/AZ7Nu7m7bOZP7C1uieXybYZkJeGJw5kddSKzpl
	 DHK49dZAQMpM3CZRfKWl6goIhZEapAjuyqkzTOvYztXwdwTVvzX0rit6NkT3/MXjRadQ9
	 XYoXthJ9hE/tZlwYUr9egE703JNc6U6PDWPzAEOown6okLeE2bb8Iva7AIfO3NMWWLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhsFDGfu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF21C606A31F;
	Mon, 28 Dec 2026 23:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhsFDGfu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0494C1F000D9;
	Mon, 28 Dec 2026 23:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500093;
	bh=CIcIARcSi2SIT1NC/QnOzYTPnwLbIoq7K2VyHGFc1hw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HhsFDGfu0f5siZjP6kbGeFBr0++gxyqI3F9VcSWHSNyXr5rhO06H/mUfjUeBhzjjG
	 CUUF2m2PP0UUzRbRY7M7pYr/8JJ5IY6S/0PbAIQbx5Yt2pHCOiasySLC9vDmaLS5Jz
	 CyQ2KCgubptt8sH84tS/a6+MaCGRrbMOhX+63avuLIQUm2jEGuWR9McKtIKpLB9v3E
	 U1dlz47HMmmypRU2uPlsT/BSvNXyJjQBgSxSQD14sIHZb/MILTbS7Q3+5Lxt2gW/l+
	 jmrb5SvtZc7geQNsJho9sTmVV7sPqixfJ9g76GYPaKfbRtX0f6Ba0RYlamIPTZSG8Q
	 /WyNlexzvezNA==
Message-ID: <sashiko-outbox-290990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/7] watchdog: add touch budget limit to detect
 touch_nmi_watchdog() livelocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228225512.92926-2-xiehongyu1@kylinos.cn>
References: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
 <20261228225512.92926-2-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 23:21:32 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] watchdog: buddy grace path swallows hrtimer progress and
  leaks touch state
- [Medium] watchdog: fast-forwarding missed count breaks buddy touch
  budget semantics
- [Medium] watchdog: buddy hotplug race on buddy_grace and touch budget
  state RMWs
- [Low] watchdog: unconditional hrtimer_interrupts_missed rewind on
  touch exhaustion
- [Low] watchdog: missed-check charging in consume_touch() breaks budget
  updates
- [Low] watchdog: watchdog_hardlockup_reset_touch_state() leaves missed
  count stale
--

commit 5c60b359afd8ad5e1b9a2538abbd053b5df813d4
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add touch budget limit to detect touch_nmi_watchdog() livelocks

This commit adds a per-CPU consecutive touch exemption counter
(watchdog_hardlockup_touch_consec), bounded by a new watchdog_touch_budget
sysctl and boot parameter, to detect IRQ-disabled loops that repeatedly call
touch_nmi_watchdog() without hrtimer progress.

> diff --git a/kernel/watchdog.c b/kernel/watchdog.c
> index b755642605624..f9fb8223b7e49 100644
> --- a/kernel/watchdog.c
> +++ b/kernel/watchdog.c

[ ... ]

> @@ -164,38 +195,142 @@ EXPORT_SYMBOL(arch_touch_nmi_watchdog);
> =20
>  void watchdog_hardlockup_touch_cpu(unsigned int cpu)
>  {
> -	per_cpu(watchdog_hardlockup_touched, cpu) =3D true;
> +	/*
> +	 * Internal buddy-ring hotplug handoff grace touch: grant a baseline
> +	 * reset on the next buddy check without consuming the target CPU's
> +	 * touch_nmi_watchdog() livelock budget.
> +	 */
> +	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), true);
>  }
> =20
> -static void watchdog_hardlockup_update_reset(unsigned int cpu)
> +static void watchdog_hardlockup_reset_touch_state(unsigned int cpu)
>  {
> -	int hrint =3D atomic_read(&per_cpu(hrtimer_interrupts, cpu));
> +	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
> +	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
> +	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
> +	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_exhausted, cpu), false);
> +	WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), false);
> +}

[Severity: Low]
Should watchdog_hardlockup_reset_touch_state() also reset
hrtimer_interrupts_missed?

In perf mode, watchdog_hardlockup_enable() does not set
watchdog_hardlockup_buddy_grace or clear hrtimer_interrupts_missed.  On
architectures without CONFIG_HARDLOCKUP_CHECK_TIMESTAMP, an early perf NMI
can increment hrtimer_interrupts_missed before watchdog_hrtimer expires.

If watchdog_disable() then cancels the timer before it fires, that stale
missed count survives across watchdog_enable().  watchdog_hardlockup_consum=
e_touch()
will charge it against the freshly reset watchdog_hardlockup_touch_consec on
the first touch check, prematurely exhausting the budget.

[ ... ]

> +	/*
> +	 * Charge any elapsed missed checks accumulated prior to this touch
> +	 * so intermittent touches in buddy mode cannot reset
> +	 * hrtimer_interrupts_missed for free and inflate the budget up to
> +	 * miss_thresh times.
> +	 */
> +	if (!advanced && limit && !in_debugger && missed) {
> +		if (consec >=3D limit || missed >=3D limit - consec)
> +			consec =3D limit;
> +		else
> +			consec +=3D missed;
> +	}
> +
> +	if (watchdog_touch_budget_allow(advanced, &consec, limit,
> +					in_debugger)) {
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu),
> +			   consec);
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_exhausted, cpu),
> +			   false);
> +		if (advanced)
> +			WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu),
> +				   false);
> +		watchdog_hardlockup_update_reset_hrint(cpu, hrint);
> +		return true;
> +	}
> +
> +	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), consec);

[Severity: Low]
Can persisting the missed-adjusted consec on the rejection path double-count
hrtimer_interrupts_missed if watchdog_touch_budget is raised at runtime?

On the rejection path, hrtimer_interrupts_missed is not cleared (and on fir=
st
exhaustion it is pre-loaded with watchdog_hardlockup_miss_thresh - 1), yet
the updated consec is written back to watchdog_hardlockup_touch_consec.

If watchdog_touch_budget is raised during an active touch livelock, the next
check adds the same cumulative missed count again, granting zero additional
exemptions on successive budget increases.  Lowering the budget while
consec > limit and missed > 0 also shrinks consec down to limit.

> +	*budget_exhausted =3D true;
> +	*exhausted_budget =3D budget;
> +	/*
> +	 * Force immediate lockup reporting on the first check where the budget
> +	 * is exhausted; subsequent checks advance at the normal miss_thresh
> +	 * cadence so hardlockup_count is not inflated.
> +	 */
> +	if (!READ_ONCE(per_cpu(watchdog_hardlockup_touch_exhausted, cpu))) {
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_exhausted, cpu),
> +			   true);
> +		WRITE_ONCE(per_cpu(hrtimer_interrupts_missed, cpu),
> +			   watchdog_hardlockup_miss_thresh - 1);
> +	}
> +	return false;
> +}

[Severity: Medium]
Does fast-forwarding hrtimer_interrupts_missed to miss_thresh - 1 break bud=
dy
mode budget semantics?

In buddy mode (watchdog_hardlockup_miss_thresh =3D=3D 3, 4s period), normal
no-touch detection fires at check 3.  With budget =3D=3D 1 (limit =3D=3D 3)=
, checks
1..3 consume consec; on check 4, writing miss_thresh - 1 makes is_hardlocku=
p()
fire immediately, adding only one 4s period instead of a full watchdog_thre=
sh.

This is also non-monotonic: if the CPU stops calling touch_nmi_watchdog()
after check 3, is_hardlockup() counts missed 1, 2, 3 and fires at check 6.
Calling touch_nmi_watchdog() on check 4 therefore triggers a hardlockup
warning or panic 8s earlier than not touching at all.

[Severity: Low]
Can this unconditionally rewind hrtimer_interrupts_missed backwards when a
hardlocked CPU has already passed watchdog_hardlockup_miss_thresh?

If a CPU stalls without touching for 3 checks (missed =3D=3D 3, firing the =
first
report) and then calls touch_nmi_watchdog() before check 4 or 5,
watchdog_hardlockup_touch_exhausted is still false.  Overwriting
hrtimer_interrupts_missed with miss_thresh - 1 rewinds it to 2.

is_hardlockup() then fires off-cadence, inflating hardlockup_count and, on
check 5, logging a spurious budget-exhausted message despite zero exemptions
being granted.  Only raising hrtimer_interrupts_missed when
raw_missed < watchdog_hardlockup_miss_thresh - 1 would avoid rewinding it.

[ ... ]

> @@ -207,15 +342,34 @@ static void watchdog_hardlockup_kick(void)
>  void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
>  {
>  	int hardlockup_all_cpu_backtrace;
> +	bool budget_exhausted =3D false;
> +	unsigned int exhausted_budget =3D 0;
>  	unsigned int this_cpu;
>  	unsigned long flags;
> =20
> -	if (per_cpu(watchdog_hardlockup_touched, cpu)) {
> +	/*
> +	 * Pair with smp_store_release() below so a concurrent buddy check
> +	 * observing false during hotplug handoff sees the reset baseline.
> +	 */
> +	if (smp_load_acquire(&per_cpu(watchdog_hardlockup_buddy_grace, cpu))) {
> +		/*
> +		 * Do not reset touch_consec or warned so neighbor hotplug
> +		 * cannot grant a livelocked CPU a fresh touch budget.
> +		 */
>  		watchdog_hardlockup_update_reset(cpu);
> -		per_cpu(watchdog_hardlockup_touched, cpu) =3D false;
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
> +		/* Order baseline reset before clearing the grace flag. */
> +		smp_store_release(&per_cpu(watchdog_hardlockup_buddy_grace, cpu),
> +				  false);
>  		return;
>  	}

[Severity: Medium]
Does the watchdog_hardlockup_buddy_grace branch swallow real hrtimer progre=
ss
and leave touch_consec, touch_exhausted, and warned stale?

Suppose a CPU reaches touch_consec =3D=3D limit on a legitimate slow path,
re-enables IRQs so hrtimer_interrupts advances, and a neighbor CPU hotplugs
before the next buddy check.  watchdog_hardlockup_update_reset() overwrites
hrtimer_interrupts_saved without checking if hrtimer_interrupts changed.

If that CPU enters another touch_nmi_watchdog() section before the next tic=
k,
the buddy check sees advanced =3D=3D false with stale touch_consec =3D=3D l=
imit and
immediately triggers a false-positive hardlockup warning or panic.

Comparing hrint against hrtimer_interrupts_saved here and resetting
touch_consec, touch_exhausted, and warned when they differ would avoid
discarding the progress event.

[Severity: Medium]
Can a departing buddy CPU consume watchdog_hardlockup_buddy_grace before
hrtimer_cancel(), leaving the incoming buddy without the grace reset and
racing on the touch-budget state?

In watchdog_disable(), watchdog_hardlockup_disable() sets buddy_grace on
next_cpu and clears cpu from watchdog_cpus before hrtimer_cancel() runs.
Because watchdog_buddy_check_hardlockup() does not check watchdog_cpus, the
departing CPU's timer can still fire and clear buddy_grace first:

CPU0 (departing buddy)            CPU1 (incoming buddy)
watchdog_disable(0)
  watchdog_hardlockup_disable(0)
    watchdog_hardlockup_touch_cpu(next)
    cpumask_clear_cpu(0, &watchdog_cpus)
  <hardirq>
    watchdog_buddy_check_hardlockup()
      watchdog_hardlockup_check(next)
        buddy_grace -> false      <-- clears grace before hrtimer_cancel()
                                  <hardirq>
                                    watchdog_buddy_check_hardlockup()
                                      watchdog_hardlockup_check(next)
                                        sees buddy_grace =3D=3D false
                                        consumes touch / exhausts budget
  hrtimer_cancel(hrtimer)

If next_cpu is in a legitimate touch_nmi_watchdog() loop, CPU1 charges
touch_consec with no elapsed sample period and can prematurely exhaust the
budget and report a hardlockup or panic.

In addition, acquire/release on buddy_grace and READ_ONCE()/WRITE_ONCE() do
not serialize overlapping buddy checks once buddy_grace is false; both CPUs
can perform concurrent multi-variable read-modify-writes on touch_consec,
touch_exhausted, hrtimer_interrupts_missed, and hrtimer_interrupts_saved.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228225512.9292=
6-1-xiehongyu1@kylinos.cn?part=3D1
