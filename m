Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499570;
	b=uw4vDl7FVebPYpKwdtbMYGtSO+IY9/7BtnDPTQZ6DI/K901XytRvlyaCzMhP2d6bqQVx
	 8czHYBRagVKQBMxkJ/uSvr6/iQiccxIQ5auJw+CkvDIl0hg8vYmf/Lf6DJ8t6C1WVcJ2h
	 9zDcZ8xOwvSW99/nMbXqpUtY7XwHOxf3mZt+V2cF2GwWJz1nzqOIGPsfHmUxq8spAPIgs
	 AZ8X4bJ4xav44ug8HR3ooNsPbtO8Xr6Vh1GBGqbZOiKSPTm/CJGHsIYpEf7NAyfw/HsB7
	 kNSzJpL4NBDb4HrzLpL1F21M1EuraVKti4gyQU3kotEA3nv7Wg8je+WQgwQSurWLucA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499570;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rRdNeJ4wUzHKg3mBzoOpptZ/AI67agqtAJksNVXPmjI=;
	b=UE1SpiHuvEwsoR/+h1e1iuBv+BW0RWOVM9EZmX5LeYJHQyqioHAfhwrxD7mKY2yVoKah
	 6GKbMdqByEbPP4HY1ew1mSUlrTZonmonKpMfUzzKHMtZW440T2J1eH6+p1IkeZWNBsbDF
	 2mEihINDA7aWWQmVpGNNOQdak8hArUyyNcfvRi6I4Qzwy4kk57RmgDbBwtqgAC/2rvzTy
	 8aQZiipzj0zrtAB1je9aq461XxUB9l/33zTC9SP2qOvBmIE4oAyHCPjhHYaOXr5OjFy9X
	 l+XbZGTPGmHNEtYrWwlWHXFDM3ubFaM76bIDgNVgaEcApFu6YMkXsJKKV/H/LOfAceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NY1gaZSv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8768A606A68A;
	Mon, 28 Dec 2026 23:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NY1gaZSv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7121F000D9;
	Mon, 28 Dec 2026 23:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499570;
	bh=rRdNeJ4wUzHKg3mBzoOpptZ/AI67agqtAJksNVXPmjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NY1gaZSvdEm0tGF5qq9/s4SBvP65AyI9EwhjBFZEaDzYBdlg2Nvp1JIIKVDxWHw4j
	 OJVph2unUZXK9vKtFWBpjNAfbDzWRiZPd3kZo8uEndY9Pa6JXVqDVAihotqDrFGS6k
	 gCQjoEai26GenuYNQLsGy2aiCeXKbJdj0UnTWkUCUiwHJBh5SqTWNYpZYBu6hJsQSv
	 4EVBPDEJWPKfOyVJCGCETqGAKQHNfO2su/Mn29ENMKrMiCptqRyR47Y0OmvwE2dqkd
	 SbpZ418vpTI9ZRQxJEXCHzqc7nHOYSH60tJb7jMFOmjRo4amUxCykbFb4ZvEG6pUuP
	 atIsvIPcihaxg==
Message-ID: <sashiko-outbox-290983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/7] arm64: paravirt: implement
 kvm_check_and_clear_guest_paused() via PV_TIME_ST
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228225512.92926-3-xiehongyu1@kylinos.cn>
References: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
 <20261228225512.92926-3-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 23:12:49 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] arm64: paravirt: per-vCPU steal bursts reset global RCU stall
  detection
- [Medium] arm64: paravirt: stale baselines break pause detection on
  unpolled CPUs
- [Medium] arm64: paravirt: thresh_ns equals sample_period, missing
  pauses on jitter
- [Medium] arm64: paravirt: local PV_TIME_ST check misses remote starved
  SMP vCPUs
- [Low] arm64: paravirt: thresh_ns can exceed rcu_cpu_stall_timeout in
  RCU check
--

commit d8c0afeb76a194cacb295a7588e7b643ef3a595a
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST

This commit adds standalone arm64 kvm_para.h headers and implements
kvm_check_and_clear_guest_paused() using SMCCC PV_TIME_ST stolen-time
deltas and per-CPU baseline tracking.

> diff --git a/arch/arm64/kernel/paravirt.c b/arch/arm64/kernel/paravirt.c
> index ef77fcab7f61a..0548ec961ff93 100644
> --- a/arch/arm64/kernel/paravirt.c
> +++ b/arch/arm64/kernel/paravirt.c

[ ... ]

> @@ -165,3 +198,122 @@ int __init pv_time_init(void)
> =20
>  	return 0;
>  }
> +
> +VISIBLE_IF_KUNIT u64 arm64_pv_steal_thresh_ns(unsigned int thresh_sec)
> +{
> +	/*
> +	 * Match one watchdog sample_period (2 * watchdog_thresh / 5, 4s at
> +	 * default 10s) with a 1s floor so any host pause lasting at least
> +	 * one watchdog hrtimer period is caught within a single interval.
> +	 */
> +	return max_t(u64, (u64)thresh_sec * NSEC_PER_SEC * 2 / 5, NSEC_PER_SEC);
> +}

[Severity: Medium]
Does setting thresh_ns identically equal to the watchdog sample_period miss
host pauses when normal hrtimer jitter pushes dt_run past thresh_ns?

watchdog_timer_fn() rearms its hrtimer via hrtimer_forward_now() with
sample_period =3D 2 * watchdog_thresh / 5 (4s at default watchdog_thresh=3D=
10).
Any normal timer delivery latency or brief IRQ-disabled window crossing the
4s mark yields dt_run >=3D thresh_ns, which fails the dt_run < thresh_ns bu=
rst
check in arm64_pv_steal_check_pause().  Control then falls through to
dt_steal > dt_mono - dt_mono / 4 (equivalent to dt_steal > 3 * dt_run), so
continuous host pauses between 4s and 12s are discarded and can still trigg=
er
false-positive stall warnings.

[ ... ]

> +	if (dt_steal >=3D thresh_ns && dt_run < thresh_ns) {
> +		*accum_ns =3D 0;
> +		return true;
> +	}
> +
> +	if (dt_steal > dt_mono - dt_mono / 4) {

[Severity: Medium]
Will stale baselines break pause detection on CPUs that watchdog_timer_fn()
does not poll?

pv_last_steal_ns and pv_last_mono_ns are initialized in
stolen_time_cpu_online() and only updated inside
kvm_check_and_clear_guest_paused().  On nohz_full CPUs (excluded from
watchdog_cpumask by lockup_detector_init()) or when the softlockup detector
is disabled, a CPU that runs normally for uptime U before a host pause P se=
es
dt_run =3D U and dt_steal =3D P.  Once U >=3D thresh_ns and U >=3D P / 3, b=
oth checks
return false, so check_cpu_stall() and wq_watchdog_timer_fn() still emit
false-positive warnings.

[ ... ]

> +#ifdef CONFIG_LOCKUP_DETECTOR
> +	{
> +		int wthresh =3D READ_ONCE(watchdog_thresh);
> +
> +		if (wthresh > 0)
> +			thresh_sec =3D wthresh;
> +	}
> +#endif
> +	thresh_ns =3D arm64_pv_steal_thresh_ns(thresh_sec);

[Severity: Low]
Can thresh_ns exceed rcu_cpu_stall_timeout and cause check_cpu_stall() to
miss a 100% host freeze?

Because thresh_ns is computed solely from watchdog_thresh, setting
watchdog_thresh to 60 via sysctl produces a 24s thresh_ns against the
default 21s rcu_cpu_stall_timeout (and rcu_cpu_stall_timeout can also be
lowered to 3s below the default 4s thresh_ns).  A host freeze lasting betwe=
en
rcu_cpu_stall_timeout and thresh_ns then returns false and triggers a
false-positive RCU stall warning.

[ ... ]

> +	cpu =3D smp_processor_id();
> +	now_mono =3D ktime_get_mono_fast_ns();
> +	now_steal =3D paravirt_steal_clock(cpu);
> +	paused =3D arm64_pv_steal_check_pause(now_steal, now_mono,
> +					    this_cpu_ptr(&pv_last_steal_ns),
> +					    this_cpu_ptr(&pv_last_mono_ns),
> +					    this_cpu_ptr(&pv_pause_accum_ns),
> +					    this_cpu_ptr(&pv_steal_inited),
> +					    thresh_ns);

[Severity: Medium]
Does checking only the local CPU's steal clock miss remotely starved vCPUs
on SMP guests?

PV_TIME_ST tracks per-vCPU run_delay independently, so one vCPU can be
starved while others keep running.  wq_watchdog_timer_fn() runs on a single
timer CPU, iterates all bound per-CPU pools, and checks
per_cpu(wq_watchdog_touched_cpu, pool->cpu), which a local
wq_watchdog_touch(cpu) does not update for remote CPUs.  Similarly,
check_cpu_stall() on the !self_detected path checks only the reporting CPU's
own steal clock before calling print_other_cpu_stall(), leaving
false-positive warnings for remotely starved vCPUs.

[ ... ]

> +	if (paused) {
> +		touch_softlockup_watchdog_sync();
> +		wq_watchdog_touch(cpu);
> +		touch_nmi_watchdog();
> +		rcu_cpu_stall_reset();
> +	}

[Severity: Medium]
Can calling rcu_cpu_stall_reset() on a local per-vCPU steal burst suppress
genuine RCU stall detection on other vCPUs?

Every online CPU in watchdog_cpumask polls kvm_check_and_clear_guest_paused=
()
every 4s, and PV_TIME_ST reflects only that vCPU's run_delay rather than a
VM-wide stop.  rcu_cpu_stall_reset() sets rcu_state.nr_fqs_jiffies_stall =
=3D 3
and rcu_state.jiffies_stall =3D ULONG_MAX globally, after which rcu_gp_fqs()
re-arms a fresh stall timeout across the entire VM.  A single noisy vCPU
hitting a 4s steal burst at least once per rcu_cpu_stall_timeout (21s
default) can delay or suppress a genuine RCU stall on an unstarved vCPU
indefinitely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228225512.9292=
6-1-xiehongyu1@kylinos.cn?part=3D2
