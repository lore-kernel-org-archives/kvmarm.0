Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438989;
	b=IB37sHx/wU19z8hrRVnbFOtvEa4f0L4ybpAYEAH+Bjm4uwxzvaimA1GMY4gdCjFhESiw
	 Zup0C+WyvqALfh1OJ2cgCcyecJio03bGStp5tuffvWsO2MX167xRrXkJClf2z0hQhjw+q
	 zWl2SFep/4ip79PV/qXklbw8xyUdEskr9QxbDZA+ZAaTdXlyi5pNHl6esXwND1BLwFZdO
	 Q0yrxRzRQlIXcHAGgQ64+cXCiEFt8VmBcKas8TOZD8fQgmgRnFXpBQQv4GNMMr0SvFh0B
	 qriShkW1ajL9LXN2EBGlLtV5adrzq9wufj18bHD3RCBHq3Kaig5HDv4mqfzPOUueSNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9je34hA1qVJMZaJnG0jOr1EHoi/fF5SdO2q4Lh86BNY=;
	b=I6IUyRwcAjrG1BXy9uyc2NeGhNIkaMVz3W8ylQ5GuxK+AAEff5H2uutzy1bOZyeaucMH
	 AFWO/XLxos0duNzrUacOsjj4k+QYzkqgJMD+1n6hEsiMSLAxXl0icPFaAe2aZ9FX35OEy
	 me2MvKez9jI20HYgYGAzj+tJApTdNI4P2mdPWmRrdSdvoGVCcVpZ5Au+X0FSEtpK8jDFl
	 LM3G0IwKIWgzQbHs6Udop6ZiGpvNhVyc2OLQDPedBztHlDmURkWfQiOOgusz4XEixYiJM
	 jNlgj2GlqEyfuo3Is81Mv5DvutzJWspzeszay26trwZA18owRb+Lg/2JycSCuKPy0jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lze0tOQG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03159606A31F;
	Mon, 28 Dec 2026 06:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lze0tOQG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F6881F000DA;
	Mon, 28 Dec 2026 06:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438988;
	bh=9je34hA1qVJMZaJnG0jOr1EHoi/fF5SdO2q4Lh86BNY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lze0tOQGksrUN1wUgL/uT4cmRhpigGgsLs2N+vPUAcu/DHWPMV81K56dIxiYNwiiz
	 J6g4jZDlYfvH6i+cbZ85YYYsFgVArd/h9rvLhjY+N5Wk/1ieX+iQ1l/ZR4+aVgWNN0
	 5aSB2wyNrbV/8LfLMmdsad8Nnm3lyurD/enVNJtyfzJ1uxTQHeSdoVcNnxsB2zBCxg
	 Nqoe+NLL0v4tanMkW/2CaQTjqBszp+LImR9vZHDVEviNHb9xohvZUpgJCSjQY9Q4Zr
	 KK4T/xbF4WzRAxjVZMTKhD8kIbWIf1BXxbLTIlwOV3nEC3Li4aUcfhiiCyRE1z1bbU
	 ge1/aZVUl3xlQ==
Message-ID: <sashiko-outbox-290060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] lkdtm/bugs & watchdog: add KUnit white-box and
 arm64 hardlockup fault-injection tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228055646.13626-8-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228055646.13626-8-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 06:23:07 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] lkdtm: lkdtm_CPUHP_AP_STALL() stalls 7s (<15s timeout)
  sequentially on all APs
- [Medium] lkdtm: lkdtm_NOHZ_HB_STALL() skips config/sysctl checks and
  clobbers monitor
- [Medium] lkdtm: lkdtm_HARDLOCKUP_DAIF() masks only PSTATE.I without
  PSTATE.F on arm64
- [Medium] lkdtm: lkdtm_HARDLOCKUP_WFI() wakes continuously on pending
  IRQs without PMR mask
- [Medium] watchdog/kunit: sleep-in-atomic KUNIT_EXPECT and live state
  clobber
- [Medium] watchdog/kunit: 0444 debugfs watchdog_bench mutates live
  state on read
- [Low] lkdtm: lkdtm_NOHZ_HB_STALL() disables preemption for 5.5s via
  get_cpu()
- [Low] lkdtm: HARDLOCKUP_DAIF and HARDLOCKUP_WFI hang non-arm64 instead
  of XFAIL
- [Low] lkdtm: new pr_info()/pr_err() calls duplicate pr_fmt lkdtm:
  prefix
- [Low] watchdog/kunit: watchdog_bench_show() runs 800k loops without
  yielding
- [Low] watchdog/kunit: WATCHDOG_KUNIT_TEST builds empty suite on UP/UML
--

commit d0db0d416d4fdaeb64926a764dad33878d552660
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup fault-injec=
tion tests

This commit adds a KUnit test suite and debugfs microbenchmark for the
arm64 hardlockup watchdog extensions, along with six new LKDTM crash
types for hardlockup, cpuhp AP stall, and nohz_full heartbeat testing.

> diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
> index 7c799fef89a89..985423d631022 100644
> --- a/drivers/misc/lkdtm/bugs.c
> +++ b/drivers/misc/lkdtm/bugs.c

[ ... ]

> +static void lkdtm_HARDLOCKUP_DAIF(void)
> +{
> +#ifdef CONFIG_ARM64
> +	asm volatile("msr daifset, #2" ::: "memory");
> +#else
> +	local_irq_disable();
> +#endif
> +	for (;;)
> +		cpu_relax();
> +}

[Severity: Medium]
Should this use "msr daifset, #3" instead of #2 on arm64?

Arm64 requires IRQ and FIQ (PSTATE.I and PSTATE.F) to be masked together,
as __daif_local_irq_disable() does.  Leaving PSTATE.F unmasked on
FIQ-based platforms such as Apple Silicon (irq-apple-aic) allows timer
and IPI FIQs to keep firing; with CONFIG_ARM64_PSEUDO_NMI enabled,
el1_interrupt() sees regs_irqs_disabled(regs) true and misroutes normal
FIQs into __el1_pnmi() NMI context.

> +
> +static void lkdtm_HARDLOCKUP_WFI(void)
> +{
> +	local_irq_disable();
> +	for (;;) {
> +#ifdef CONFIG_ARM64
> +		asm volatile("wfi" ::: "memory");
> +#else
> +		cpu_relax();
> +#endif
> +	}
> +}

[Severity: Medium]
Does lkdtm_HARDLOCKUP_WFI() actually keep the core halted in WFI when
GICv3 priority masking is not active?

When system_uses_irq_prio_masking() is false (the default without
irqchip.gicv3_pseudo_nmi=3D1), local_irq_disable() only masks DAIF.IF and
leaves interrupts unmasked at the interrupt controller.  Once the next
timer IRQ asserts at the GIC, it stays pending because PSTATE.I is set,
waking every WFI immediately so the loop busy-spins and PMCCNTR_EL0 keeps
counting instead of simulating a halted-clock WFI lockup.

[Severity: Low]
Should lkdtm_HARDLOCKUP_DAIF() and lkdtm_HARDLOCKUP_WFI() print XFAIL and
return on non-arm64 builds instead of hanging the CPU?

Other arch-specific tests in this file (such as lkdtm_CORRUPT_PAC())
report "XFAIL: this test is arm64-only\n" and return cleanly rather than
triggering an infinite IRQ-disabled loop on unsupported architectures.

[ ... ]

> +static int lkdtm_cpuhp_stall_cb(unsigned int cpu)
> +{
> +	unsigned long flags;
> +
> +	if (cpu =3D=3D 0)
> +		return 0;
> +
> +	local_irq_save(flags);
> +	pr_info("lkdtm: CPU%u stalling inside cpuhp AP callback for 7s\n", cpu);
> +	mdelay(7000);
> +	local_irq_restore(flags);
> +	return 0;
> +}
> +
> +static void lkdtm_CPUHP_AP_STALL(void)
> +{
> +	int state;
> +
> +	state =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> +				  "lkdtm/cpuhp_ap_stall:online",
> +				  lkdtm_cpuhp_stall_cb, NULL);
> +	if (state < 0) {
> +		pr_err("lkdtm: failed to register cpuhp stall state (%d)\n",
> +		       state);
> +		return;
> +	}
> +	cpuhp_remove_state_nocalls(state);
> +}

[Severity: Medium]
Can lkdtm_CPUHP_AP_STALL() actually trigger the AP stall timeout under
default kernel settings?

cpuhp_ap_timeout in kernel/cpu.c defaults to 15 seconds, so a hardcoded
7-second mdelay() finishes before wait_for_ap_thread() ever logs a stall.
In addition, cpuhp_setup_state() invokes lkdtm_cpuhp_stall_cb()
sequentially on every non-zero online CPU while holding cpus_read_lock
and cpuhp_state_mutex, scaling the lock hold time to 7 * (nr_online - 1)
seconds on large SMP machines instead of targeting a single AP.  On UP
systems where only CPU 0 is online, it also returns silently without
logging FAIL or XFAIL.

[Severity: Low]
This isn't a bug, but drivers/misc/lkdtm/lkdtm.h already defines pr_fmt
with "lkdtm: ", so the new pr_info() and pr_err() calls in
lkdtm_cpuhp_stall_cb(), lkdtm_CPUHP_AP_STALL(), and lkdtm_NOHZ_HB_STALL()
will emit doubled "lkdtm: lkdtm: " prefixes.

> +
> +static void lkdtm_NOHZ_HB_STALL(void)
> +{
> +	unsigned int cpu =3D get_cpu();
> +	int i;
> +
> +	pr_info("lkdtm: registering nohz_full heartbeat on CPU%u\n", cpu);
> +	watchdog_nohz_heartbeat_register(cpu);
> +	for (i =3D 0; i < 20; i++) {
> +		watchdog_nohz_heartbeat_kick();
> +		mdelay(50);
> +	}
> +	pr_info("lkdtm: stopping nohz_full heartbeat kicks on CPU%u for 4500ms\=
n",
> +		cpu);
> +	mdelay(4500);
> +	watchdog_nohz_heartbeat_kick();
> +	watchdog_nohz_heartbeat_unregister(cpu);
> +	pr_info("lkdtm: unregistered nohz_full heartbeat on CPU%u cleanly\n",
> +		cpu);
> +	put_cpu();
> +}

[Severity: Medium]
What happens if lkdtm_NOHZ_HB_STALL() runs without
CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER, with default sysctls, or on a
CPU that already has a live heartbeat monitor?

When CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER is disabled, the
watchdog_nohz_heartbeat_*() helpers are empty inline stubs, so this test
spins for 5.5 seconds and logs success instead of reporting XFAIL.  Even
when enabled, sysctl_watchdog_nohz_thresh defaults to 0 so
watchdog_nohz_check_stalls() returns immediately without detecting the
4500ms stall.  Finally, watchdog_nohz_heartbeat_register() and
unregister() have no refcounting, so this unconditionally overwrites and
tears down any active monitor already registered on cpu.

[Severity: Low]
Can holding preemption disabled via get_cpu() across 5.5 seconds of
mdelay() trigger an unintended softlockup?

On watchdog test kernels configured with watchdog_thresh <=3D 2 (a 4-second
softlockup threshold), starving the per-CPU softlockup kthread for 5.5
seconds can fire a softlockup (or panic before unregistering if
softlockup_panic is set).  Using migrate_disable()/migrate_enable()
instead would keep the task pinned to cpu without blocking preemption.

> diff --git a/kernel/watchdog_kunit.c b/kernel/watchdog_kunit.c
> new file mode 100644
> index 0000000000000..b6419a59259e4
> --- /dev/null
> +++ b/kernel/watchdog_kunit.c

[ ... ]

> +	cpu =3D get_cpu();
> +	b0 =3D watchdog_nohz_heartbeat_read_beats(cpu);
> +	watchdog_nohz_heartbeat_register(cpu);
> +	KUNIT_EXPECT_TRUE(test, watchdog_nohz_heartbeat_is_registered(cpu));
> +	watchdog_nohz_heartbeat_kick();
> +	b1 =3D watchdog_nohz_heartbeat_read_beats(cpu);
> +	KUNIT_EXPECT_EQ(test, b1, b0 + 1);
> +	watchdog_nohz_heartbeat_unregister(cpu);
> +	KUNIT_EXPECT_FALSE(test, watchdog_nohz_heartbeat_is_registered(cpu));
> +	put_cpu();

[Severity: Medium]
Can calling KUNIT_EXPECT_*() inside get_cpu()/put_cpu() sleep in atomic
context?

On any failed expectation, KUNIT_EXPECT_*() calls kunit_fail() ->
kunit_alloc_string_stream(test, GFP_KERNEL) -> kzalloc_obj(...,
GFP_KERNEL), which may sleep while preemption is disabled.  As in
lkdtm_NOHZ_HB_STALL(), this also unconditionally registers and
unregisters the live per-CPU nohz_full heartbeat state without preserving
an existing monitor.  Snapshotting the values inside get_cpu()/put_cpu()
and running KUNIT_EXPECT_*() after put_cpu() avoids the sleep-in-atomic
bug.

[ ... ]

> +static int watchdog_bench_show(struct seq_file *m, void *v)
> +{
> +	const int iters =3D 200000;
> +	unsigned int consec =3D 0;
> +	u64 saved =3D 0, t0, dt;
> +	unsigned long last_j =3D jiffies;
> +	bool warned =3D false, acc =3D false;
> +	int i;
> +
> +	t0 =3D ktime_get_ns();
> +	for (i =3D 0; i < iters; i++)
> +		acc ^=3D watchdog_touch_budget_allow((i & 1) !=3D 0, &consec,
> +						   3, false);
> +	dt =3D ktime_get_ns() - t0;
> +	seq_printf(m, "KBENCH touch_budget_allow_ns_x100=3D%llu iters=3D%d acc=
=3D%d\n",
> +		   div_u64(dt * 100ULL, iters), iters, (int)acc);
> +
> +#ifdef CONFIG_ARM64
> +	t0 =3D ktime_get_ns();
> +	for (i =3D 0; i < iters; i++)
> +		acc ^=3D kvm_check_and_clear_guest_paused();
> +	dt =3D ktime_get_ns() - t0;
> +	seq_printf(m, "KBENCH kvm_guest_paused_ns_x100=3D%llu iters=3D%d acc=3D=
%d\n",
> +		   div_u64(dt * 100ULL, iters), iters, (int)acc);
> +#endif
> +
> +	t0 =3D ktime_get_ns();
> +	for (i =3D 0; i < iters; i++)
> +		watchdog_nohz_heartbeat_kick();
> +	dt =3D ktime_get_ns() - t0;
> +	seq_printf(m, "KBENCH nohz_hb_kick_ns_x100=3D%llu iters=3D%d\n",
> +		   div_u64(dt * 100ULL, iters), iters);
> +
> +	t0 =3D ktime_get_ns();
> +	for (i =3D 0; i < iters; i++)
> +		acc ^=3D watchdog_nohz_hb_check_one((u64)i, &saved, &last_j,
> +						  &warned, last_j + 1, 5 * HZ);
> +	dt =3D ktime_get_ns() - t0;
> +	seq_printf(m, "KBENCH nohz_hb_check_one_ns_x100=3D%llu iters=3D%d acc=
=3D%d\n",
> +		   div_u64(dt * 100ULL, iters), iters, (int)acc);
> +
> +	return 0;
> +}
> +DEFINE_SHOW_ATTRIBUTE(watchdog_bench);

[Severity: Low]
Should watchdog_bench_show() yield between benchmark phases and serialize
concurrent readers?

Running up to 800,000 back-to-back iterations (including 200,000
local_irq_save/restore + RCU cycles on arm64 and 200,000 atomic64_inc()
calls) without cond_resched() can cause scheduling and IRQ latency spikes
on non-preemptible kernels, especially with debug instrumentation such as
KASAN or LOCKDEP enabled.

> +
> +static struct dentry *watchdog_bench_dentry;
> +
> +static int __init watchdog_bench_debugfs_init(void)
> +{
> +	watchdog_bench_dentry =3D debugfs_create_file("watchdog_bench", 0444,
> +						    NULL, NULL,
> +						    &watchdog_bench_fops);
> +	return 0;
> +}
> +late_initcall(watchdog_bench_debugfs_init);

[Severity: Medium]
Should a KUnit module enabled by CONFIG_KUNIT_ALL_TESTS unconditionally
create a permanent 0444 debugfs file that mutates live watchdog state on
read?

debugfs_locked_down() skips security_locked_down(LOCKDOWN_DEBUGFS) for
0444 read-only seq_file entries on the assumption that reading them does
not mutate kernel state.  Here, reading /sys/kernel/debug/watchdog_bench
calls kvm_check_and_clear_guest_paused() 200,000 times on arm64, which
mutates live per-CPU steal-time state and can consume real host-pause
deltas or reset system watchdogs, and calls
watchdog_nohz_heartbeat_kick() 200,000 times, which masks genuine
nohz_full heartbeat stalls.

> diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
> index ad803ac4bd3a2..72bad89bef405 100644
> --- a/lib/Kconfig.debug
> +++ b/lib/Kconfig.debug
> @@ -2860,6 +2860,20 @@ config SYSCTL_KUNIT_TEST
> =20
>  	  If unsure, say N.
> =20
> +config WATCHDOG_KUNIT_TEST
> +	tristate "KUnit test for hardlockup watchdog debuggability extensions" =
if !KUNIT_ALL_TESTS
> +	depends on KUNIT
> +	depends on WATCHDOG_CORE || !WATCHDOG_CORE
> +	default KUNIT_ALL_TESTS

[Severity: Low]
Does WATCHDOG_KUNIT_TEST build an empty KUnit suite on UP/UML configs
with KUNIT_ALL_TESTS=3Dy?

Every entry in watchdog_kunit_cases[] is behind feature ifdefs, so under
default ARCH=3Dum all_tests.config (where SMP, WATCHDOG_CORE,
HARDLOCKUP_DETECTOR_COUNTS_HRTIMER, ARM64, and ARM_PMUV3 are all off)
the suite compiles with zero test cases and causes filtered kunit.py runs
to report NO_TESTS.  Adding a dependency on at least one of those five
options would prevent enabling an empty suite.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228055646.1362=
6-1-xiehongyu1@kylinos.cn?part=3D7
