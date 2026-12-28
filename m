Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458370;
	b=KCFg2rxJMKPibXD/+3Ap6VOGozqu4VvTU8aPxlqIu4G4VfR9l/+c0B/OeM6Dnns4Jqx/
	 WJAYg8np1cU+57pzQroiNOhS5DvbAxRUKtIpsIGgYEq9e6oh3dPxUxNmu2tPe6RqzhMS4
	 NYGv7lOoslVtJOqjhbd7Lqe1v8meA9/Vmh4tWIYW/aMQ8S91o8jA9ogX4QRXk0Zxl78dU
	 juCyGprN2j8Q1dGWALsYIu2QCEnwhzvW2Vb7QuNV5bbiO8OmRTQeYM4tFiGwg8uwOxUYu
	 rsf0ijJET/4RJIUUNz0m3+iZvI1dIl69lfhjfZnUuXJn9YmvDy8zmdj4PDSaZ5ygkTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458370;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3xjtaAD30LHdMbJEGKt0a3n9AyLwdZ2Irb2x8myU/FI=;
	b=ufoLg7VqJQ+LcdLeO6ZHkX5C2+tvmX/SAwtiap3nbkpr1EZGHteZoFHiYR3kTaDVR57a
	 G/3g8bb2ZZwU60S2F0m96uc+ZaJMiO13RHmCIgq4bWiJE2EzZ3UYVTK66CZj8wlopXmUF
	 2YX/vL/K1I0Zt6EkrWA7FjtgS2HYNMaUvyg6GsPPD7sX+ayKMiBmiExh6RjzJAsKgqnYk
	 5Vvp8OxR4Zfl9s3Reyy39LnxrFfRQdSfRkToVBKKnxibTY4nJsP89x0oSOK82pynjvaG8
	 sJOHN1A+9ieHdXLwy7N7AP+g5yaA1lxvts+pYsQ/ZmZMTH+39kWRYqSZfT9IY5boBCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRRkvSMA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8EC606A684;
	Mon, 28 Dec 2026 11:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRRkvSMA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B65551F000DA;
	Mon, 28 Dec 2026 11:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458370;
	bh=3xjtaAD30LHdMbJEGKt0a3n9AyLwdZ2Irb2x8myU/FI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QRRkvSMADPYCA6ye9UChjb44ZgUvFuCnDnwVHdfdytWjA+FMjbZYSQMSRgkggY/N+
	 f/tHDQp1RYnhigUVi6twH7zdKeIsIrrJu91b+XFjIiGdK5CneD756s9US2HuyCPQcd
	 zBmz5W6+Tq3nPfSM+XxMJv+LOmqu0KKRwo0jMpTgx0kS24bawIU7ULh5kx9x0cqPdW
	 MiIwFhTOp5NRs8wODSeLdAA2Ps963fHdZuEXhkqywfHhuPHYItVxEpwecQM9OwYoL9
	 AUUm0/culp8ClcskMwSvrVww5XYa/ShzNyyvbylF5BfFmJJN+qeTOM7MPx/zTgkgmp
	 tVJFfAuHJAvkQ==
Message-ID: <sashiko-outbox-290332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/7] perf: arm_pmuv3: reserve cycle counter for
 kernel hardlockup watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228112309.71726-6-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-6-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 11:46:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] perf: arm_pmuv3: unconditional PMCCNTR_EL0 reservation ignores
  watchdog state
- [Medium] perf: arm_pmuv3: race and cross-PMU TOCTOU on global has_nmi
- [Medium] perf/arm_pmuv3: cycle reservation rejects chained 64-bit
  cycles when N =3D=3D 1
- [Low] perf: arm_pmuv3: armv8pmu_is_watchdog_cycle_event() heuristic
  misclassifies
--

commit 0bb9a4178af0f6bae89282b33c69289ae6065c3a
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog

This commit reserves the dedicated PMCCNTR_EL0 cycle counter on arm64
systems with CONFIG_HARDLOCKUP_DETECTOR_PERF and NMI-capable PMU
interrupts so non-watchdog CPU_CYCLES events use general-purpose counters
instead.  It adds a read-only reserve_cycle_for_watchdog module parameter
and updates counter allocation and event mapping in arm_pmuv3.

> diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
> index 6dff978deca3b..92b42d4368d12 100644
> --- a/drivers/perf/arm_pmuv3.c
> +++ b/drivers/perf/arm_pmuv3.c

[ ... ]

> @@ -983,6 +991,36 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_even=
ts *cpuc,
>  	return -EAGAIN;
>  }
> =20
> +VISIBLE_IF_KUNIT bool
> +armv8pmu_is_watchdog_cycle_event(struct perf_event *event)
> +{
> +	if ((event->attach_state & PERF_ATTACH_TASK) || !event->attr.pinned ||
> +	    !event->overflow_handler || is_default_overflow_handler(event))
> +		return false;
> +
> +	if (event->attr.type =3D=3D PERF_TYPE_HARDWARE &&
> +	    event->attr.config =3D=3D PERF_COUNT_HW_CPU_CYCLES)
> +		return true;
> +
> +	if (event->attr.type =3D=3D PERF_TYPE_RAW &&
> +	    event->attr.config =3D=3D ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
> +		return true;
> +
> +	return false;
> +}
> +EXPORT_SYMBOL_IF_KUNIT(armv8pmu_is_watchdog_cycle_event);

[Severity: Low]
Can armv8pmu_is_watchdog_cycle_event() misclassify other pinned kernel
cycle counters as the hardlockup watchdog?

Any CPU-wide pinned CPU_CYCLES event with a custom overflow handler
matches this heuristic, including rcu_torture_nmi_online() in
kernel/rcu/rcutorture.c.  Such counters can still occupy PMCCNTR_EL0 and
cause the hardlockup watchdog to fail with -EAGAIN when general-purpose
counters are full.

Identifying the watchdog explicitly, for example via a helper or flag
owned by kernel/watchdog_perf.c, would avoid false matches.

> +static bool armv8pmu_cycle_reserved_for_watchdog(struct arm_pmu *armpmu,
> +						 struct perf_event *event)
> +{
> +	return IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) &&
> +	       reserve_cycle_for_watchdog &&
> +	       arm_pmu_irq_is_nmi() &&

[Severity: Medium]
Can calling arm_pmu_irq_is_nmi() on runtime perf paths race on global
has_nmi and break events on non-NMI PMUs?

arm_pmu_irq_is_nmi() reads static bool has_nmi in drivers/perf/arm_pmu.c
without synchronization, while armpmu_request_irq() writes it with a plain
store.  Because arm_pmu_device_probe() registers each PMU immediately, a
second PMU probing asynchronously or via -EPROBE_DEFER can race with perf
operations on an already-registered PMU:

CPU0 (PMU 0, non-NMI)             CPU1 (PMU 1, NMI)
arm_pmu_device_probe()
  armpmu_register(pmu0)
perf_event_open()
  __armv8_pmuv3_map_event()
    arm_pmu_irq_is_nmi() -> false
                                  arm_pmu_device_probe()
                                    armpmu_request_irq()
                                      has_nmi =3D true;  <-- data race
armpmu_add()
  armv8pmu_get_event_idx()
    arm_pmu_irq_is_nmi() -> true  <-- returns -EAGAIN on non-NMI PMU 0

Beyond the KCSAN data race, flipping global has_nmi causes an
already-admitted 64-bit rdpmc CPU_CYCLES event (or N+1 event group) on
non-NMI PMU 0 to permanently fail scheduling with -EAGAIN.  Tracking NMI
capability per struct arm_pmu before armpmu_register() avoids both issues.

> +	       (find_first_bit(armpmu->cntr_mask, ARMV8_PMU_CYCLE_IDX) <
> +		ARMV8_PMU_CYCLE_IDX) &&

[Severity: Medium]
Does checking for a single general-purpose counter break 64-bit CPU_CYCLES
events on pre-FEAT_PMUv3p5 PMUs with PMCR_EL0.N =3D=3D 1?

When only bit 0 is set in cntr_mask, find_first_bit() returns 0 and
activates the reservation.  A non-rdpmc 64-bit CPU_CYCLES event then
declines PMCCNTR_EL0 and falls through to armv8pmu_get_chain_idx(), which
requires an even/odd counter pair and unconditionally returns -EAGAIN,
causing validate_group() to fail with -EINVAL.

Separately, on KVM hosts with reservation active, guest PMCCNTR_EL0
backing events from kvm_pmu_create_perf_event() are redirected onto one or
two host general-purpose counters while kvm_arm_pmu_get_max_counters()
still advertises all host general-purpose counters to guests.

> +	       !armv8pmu_is_watchdog_cycle_event(event);
> +}

[Severity: High]
Should armv8pmu_cycle_reserved_for_watchdog() check whether the hardlockup
watchdog is actually active and using CPU_CYCLES on the target CPU?

As written, PMCCNTR_EL0 stays reserved even when the hardlockup watchdog
is disabled at boot or via /proc/sys/kernel/nmi_watchdog, excluded on
nohz_full CPUs via watchdog_cpumask, or configured to a non-cycle raw
event via nmi_watchdog=3Dr<hex>.  Because reserve_cycle_for_watchdog has
mode 0444, administrators cannot reclaim PMCCNTR_EL0 at runtime after
disabling nmi_watchdog, breaking the standard perf counter-reclamation
workflow.

This permanently strands PMCCNTR_EL0 and regresses perf_event_open() even
without an active cycle watchdog: __armv8_pmuv3_map_event() rejects 64-bit
rdpmc CPU_CYCLES events on pre-ARMv8.5 CPUs with -EOPNOTSUPP, and
validate_group() rejects groups with PMCR.N general-purpose events plus
CPU_CYCLES with -EINVAL (while pre-ARMv8.5 64-bit non-rdpmc cycle events
consume two chained general-purpose counters).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228112309.7172=
6-1-xiehongyu1@kylinos.cn?part=3D5
