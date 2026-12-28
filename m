Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458992;
	b=r+TxJEJ6eP722y3x7ifLmGWK2IXVkoMBjU8Gh2pFH39eKcoA2/0StY9cFdtYPRMinC7s
	 /aSiFUwin/bZy+tFyrCaGH+hdO/lS6p3RiPhKhOwOdj/lhK4MFqEfgeIzlypNxJCbbLcX
	 tAA0Fguv17laNn4VPTI17OFSuYREAloISvNuusI1ZH8djCjnC639HbYaM/LmjCNlxqIvZ
	 p7bEMtTsD1WYAAmEbckmU60xQ40uK+dcjy4WmwX+VXy2cTGbCppJfOdWC/oledtJpbucZ
	 jiLMg96Twswnepn/NFfYvyZikkd7O8ALq0HpYqkzwHJtOTO8bTtJUljpAsomVh9K+5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458992;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I2KYrveOqOGoiEZZdfOW5oj0A5Hdn+YthyRVQtWtJuw=;
	b=1kTsBU9iClPTV9ZCfM03ga4JZa4r3Ko8JM9k1r0tH5baoOqAPPTNinwFaErRvSThN9ez
	 DKBlKKFdaKqhzKTmhSuy2+0jbtFTDqnQD2yyjOKr9zSjLlSMh66a9vicN6Y+tzyIa8fps
	 jD1PwFdlQdIfAM0MJ4tQRKG4lRyDxMdXielV0pVsBkdtyP5+IlFBGMD0cPSSd+JYcfIUf
	 +jpp3UNlAQQeM8QvFH7AplCUdFC+lX6TEvpHfcQDLMAvIw8N6bYOwKyO0FOkuBAZ1ga27
	 xBwnhhzdyZBWI2tMXCkrQoRsCvcjvXHi79hUUv1qs9mqUrOPsPz3Wx4lWIcL0fRLxkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrUv2s34;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BD0606A31F;
	Mon, 28 Dec 2026 11:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrUv2s34
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 037521F000D9;
	Mon, 28 Dec 2026 11:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458992;
	bh=I2KYrveOqOGoiEZZdfOW5oj0A5Hdn+YthyRVQtWtJuw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GrUv2s34XyqFnpe/G4wuBe/G91O5dEd+BqJfezcBE0C0yaqqA3MXGm7qWVMCGuvGm
	 UyFeuXlHVhuQ7vbX0Hdfd2d7Db/McQk1mHIwQKcdubWq01V29viYz05ci6uF15sWiE
	 pw2w0UtVjkm7QXDFBhbdyXsqWPrNxvVbLqxI/sF34QKjIi+Ov9vH3tNfr2svgwF9jn
	 NZtT2EjF+7FdxPAl4U80fk/IvZypbz/NS6+MbcG1q1Q+tcVlWYEngcdGKNO6p5R5Wh
	 Td8tNbkVqP+Wcm4LhGDu7C963ymSHi/eEk1cenlIjLaYueIWSmNBZe4VKSeJRBE8NF
	 enNkLdKf+C3Ig==
Message-ID: <sashiko-outbox-290342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/7] lkdtm/bugs & watchdog: add KUnit white-box and
 arm64 hardlockup fault-injection tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228112309.71726-8-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-8-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 11:56:31 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] lkdtm: lkdtm_CPUHP_AP_STALL() stalls 7s (<15s timeout)
  serially on all APs
- [Medium] lkdtm: lkdtm_CPUHP_AP_STALL() starves wait_for_ap_thread()
  timer on self CPU
- [Medium] lkdtm: lkdtm_NOHZ_HB_STALL() lacks config/sysctl checks and
  clobbers monitor
- [Medium] lkdtm: lkdtm_NOHZ_HB_STALL() holds get_cpu() for 5.5s,
  starving local kworker
- [Medium] lkdtm: lkdtm_HARDLOCKUP_DAIF() masks only PSTATE.I without
  PSTATE.F
- [Medium] lkdtm: lkdtm_HARDLOCKUP_WFI() wakes on pending IRQs without
  PMR masking
- [Medium] watchdog/kunit: sleep-in-atomic KUNIT_EXPECT_* inside
  get_cpu()
- [Medium] watchdog/kunit: 0444 debugfs watchdog_bench mutates live
  state on read
- [Low] lkdtm: HARDLOCKUP_DAIF and HARDLOCKUP_WFI hang non-arm64 instead
  of XFAIL
- [Low] lkdtm: new pr_info() and pr_err() calls duplicate pr_fmt lkdtm
  prefix
- [Low] watchdog/kunit: test unconditionally unregisters live nohz
  heartbeat
- [Low] watchdog/kunit: data race in watchdog_bench_show() via heartbeat
  kick
- [Low] watchdog/kunit: WATCHDOG_KUNIT_TEST can build an empty zero-case
  suite
--

commit 18ffd7924f627acd51e90994f6e0cdbeb1725213
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup fault-injec=
tion tests

This commit adds a KUnit test suite and debugfs microbenchmark in
kernel/watchdog_kunit.c for the arm64 hardlockup detection extensions,
along with six new LKDTM fault-injection crash types in
drivers/misc/lkdtm/bugs.c.

> diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
> index 7c799fef89a89..985423d631022 100644
> --- a/drivers/misc/lkdtm/bugs.c
> +++ b/drivers/misc/lkdtm/bugs.c

[ ... ]

> @@ -338,6 +341,100 @@ static void lkdtm_HARDLOCKUP(void)
>  		cpu_relax();
>  }
> =20
> +static void lkdtm_HARDLOCKUP_TOUCH(void)
> +{
> +	local_irq_disable();
> +	for (;;) {
> +		touch_nmi_watchdog();
> +		mdelay(100);
> +	}
> +}
> +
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
Does msr daifset, #2 violate the arm64 invariant that PSTATE.I and
PSTATE.F are always masked together?

Immediate #2 masks only PSTATE.I and leaves PSTATE.F clear, unlike
__daif_local_irq_disable() which uses msr daifset, #3.  On FIQ-based
arm64 platforms such as Apple Silicon (irq-apple-aic), arch timers and
IPIs remain unmasked; with CONFIG_ARM64_PSEUDO_NMI enabled,
el1_interrupt() sees PSR_I_BIT set via regs_irqs_disabled() and misroutes
regular FIQs into __el1_pnmi(), while without it the timer FIQ keeps
advancing the watchdog hrtimer and prevents the lockup.  Using msr
daifset, #3 (or local_daif_mask()) would preserve the DAIF invariant.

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
Can lkdtm_HARDLOCKUP_WFI() keep the CPU halted in WFI when GICv3 priority
masking is not active?

When system_uses_irq_prio_masking() is false, local_irq_disable() only
masks PSTATE.I and PSTATE.F while leaving interrupts unmasked at the
interrupt controller.  Once the next timer or device interrupt asserts at
the GIC, it cannot be taken or acknowledged, so every wfi instruction
wakes immediately and the loop busy-spins with PMCCNTR_EL0 still counting
instead of simulating a halted WFI lockup.

[Severity: Low]
Should lkdtm_HARDLOCKUP_DAIF() and lkdtm_HARDLOCKUP_WFI() log XFAIL and
return on non-arm64 builds instead of hanging?

In their #else branches, both functions fall back to an infinite
IRQ-disabled cpu_relax() loop identical to lkdtm_HARDLOCKUP().  Other
architecture-specific tests in drivers/misc/lkdtm/bugs.c (such as
lkdtm_CORRUPT_PAC()) print "XFAIL: this test is arm64-only" and return
cleanly.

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
Will lkdtm_CPUHP_AP_STALL() actually trigger the AP stall timeout under
default kernel settings?

cpuhp_ap_timeout in kernel/cpu.c defaults to 15 seconds, so the hardcoded
7-second mdelay(7000) returns before wait_for_ap_thread() ever times out.

On UP systems with only CPU0 online, skipping cpu =3D=3D 0 makes the test
silently return instead of logging FAIL or XFAIL like
lkdtm_SMP_CALL_LOCKUP().  On SMP systems, cpuhp_setup_state() invokes the
callback serially across all present CPUs while holding cpus_read_lock()
and cpuhp_state_mutex, so stalling every non-zero CPU holds global
hotplug locks for 7 * (N - 1) seconds and exceeds the 120-second
hung-task timeout at 19 or more CPUs.

[Severity: Medium]
Can lkdtm_cpuhp_stall_cb() starve wait_for_ap_thread()'s timeout timer
when the caller runs on a non-zero CPU?

When lkdtm_CPUHP_AP_STALL() executes on any CPU c !=3D 0,
wait_for_ap_thread() queues its schedule_timeout() timer onto CPU c's
local timer base and sleeps, and cpuhp/c immediately disables local IRQs
for 7 seconds in mdelay(7000).  While CPU c is busy-spinning with IRQs
off, its timer base cannot fire until local_irq_restore() runs and
cpuhp/c completes done_up, so the AP stall diagnostic is missed on CPU c
even when cpuhp_ap_timeout is lowered below 7 seconds.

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
What happens if lkdtm_NOHZ_HB_STALL() runs with CONFIG_LOCKUP_DETECTOR
disabled, with the default sysctl_watchdog_nohz_thresh of 0, or on a CPU
that already has a live heartbeat monitor?

Without CONFIG_LOCKUP_DETECTOR, the heartbeat helpers are empty inline
stubs, so the test busy-waits 5.5 seconds and logs a clean run instead of
reporting XFAIL.  Under the default sysctl_watchdog_nohz_thresh =3D=3D 0,
watchdog_nohz_heartbeat_register() never schedules watchdog_nohz_mon_work,
so no stall detection runs.  Finally, because
watchdog_nohz_heartbeat_register() and unregister() are not
reference-counted, calling them unconditionally overwrites and tears down
any pre-existing live heartbeat monitor on that CPU.

[Severity: Medium]
Does holding get_cpu() across the entire 5.5-second mdelay() window
prevent watchdog_nohz_mon_workfn() from running?

On a housekeeping CPU or when nohz_full timer isolation is inactive,
schedule_delayed_work(&watchdog_nohz_mon_work, HZ) queues the timer and
system_percpu_wq work onto the current CPU.  Because get_cpu() keeps
preemption disabled until after watchdog_nohz_heartbeat_unregister(),
neither the local kworker nor the per-CPU softlockup watchdog kthread can
run during the stall window, preventing stall detection and risking an
unintended softlockup when watchdog_thresh <=3D 2.

[Severity: Low]
drivers/misc/lkdtm/lkdtm.h already defines pr_fmt(fmt) as "lkdtm: " fmt,
so the five new pr_info() and pr_err() calls in lkdtm_cpuhp_stall_cb(),
lkdtm_CPUHP_AP_STALL(), and lkdtm_NOHZ_HB_STALL() emit doubled
"lkdtm: lkdtm: " prefixes in dmesg.

[ ... ]

> diff --git a/kernel/watchdog_kunit.c b/kernel/watchdog_kunit.c
> new file mode 100644
> index 0000000000000..1078e525ae66a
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
Can the KUNIT_EXPECT_* calls inside get_cpu() / put_cpu() sleep in atomic
context?

If any of these three expectations fails, kunit_fail() calls
kunit_alloc_string_stream(test, GFP_KERNEL) and kunit_add_action(),
performing GFP_KERNEL slab allocations and acquiring a non-raw spinlock_t
with preemption disabled.  Capturing the results into local variables and
evaluating the KUNIT_EXPECT_* macros after put_cpu() avoids this.

[Severity: Low]
Can p6_s4_nohz_heartbeat_stall_and_api_test() tear down a live nohz_full
heartbeat monitor on the current CPU?

watchdog_nohz_heartbeat_unregister() unconditionally clears
mon->registered and removes cpu from watchdog_nohz_hb_mask without
reference counting, so running the test on a CPU that is already
registered overwrites its tracking state and disables monitoring.
Checking watchdog_nohz_heartbeat_is_registered(cpu) first and skipping or
restoring the prior registration would avoid clobbering live state.

[ ... ]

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

[Severity: Low]
Is calling watchdog_nohz_heartbeat_kick() from watchdog_bench_show() a
data race?

watchdog_nohz_heartbeat_kick() performs a non-atomic read-modify-write
(WRITE_ONCE(*beats, *beats + 1)) via raw_cpu_ptr() under a single-writer,
pinned-CPU contract.  Because watchdog_bench_show() runs preemptible and
unpinned without serialization across concurrent readers, two concurrent
reads (or a reader racing with a live heartbeat user or KUnit test) race
on the per-CPU counter and inject synthetic heartbeats into live stall
monitoring.

[ ... ]

> +static int __init watchdog_bench_debugfs_init(void)
> +{
> +	watchdog_bench_dentry =3D debugfs_create_file("watchdog_bench", 0444,
> +						    NULL, NULL,
> +						    &watchdog_bench_fops);
> +	return 0;
> +}
> +late_initcall(watchdog_bench_debugfs_init);

[Severity: Medium]
Should a KUNIT_ALL_TESTS module unconditionally register a permanent
top-level 0444 debugfs file that mutates live kernel state on read?

watchdog_bench_debugfs_init() runs as a late_initcall() regardless of
kunit.enable, and mode 0444 with DEFINE_SHOW_ATTRIBUTE() bypasses
security_locked_down(LOCKDOWN_DEBUGFS) in debugfs_locked_down().  Reading
/sys/kernel/debug/watchdog_bench then calls
kvm_check_and_clear_guest_paused() 200,000 times on arm64 (disabling
IRQs, mutating live per-CPU steal-time state, and resetting all kernel
stall watchdogs when triggered) and watchdog_nohz_heartbeat_kick()
200,000 times, with no cond_resched() or signal checks across 800,000
iterations.  Moving the microbenchmark to a separate opt-in Kconfig with
isolated local state and non-0444 permissions would avoid this.

> diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
> index ad803ac4bd3a2..7dd480b99c8e9 100644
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
Can CONFIG_WATCHDOG_KUNIT_TEST build an empty zero-case KUnit suite?

Because WATCHDOG_KUNIT_TEST defaults to KUNIT_ALL_TESTS without depending
on any of the tested subsystems, default ARCH=3Dum and UP builds without
those options compile watchdog_kunit_cases[] with only the terminating {}
sentinel.  Modular loads then emit no KTAP output, targeted kunit.py runs
fail with NO_TESTS, and combining glob filtering with an attribute filter
(such as kunit.filter=3Dspeed=3Dnormal) causes kunit_filter_glob_tests() to
return NULL and kunit_filter_suites() to pass it directly to
kunit_filter_attr_tests(), triggering a NULL pointer dereference in
kmemdup().  Adding a dependency on LOCKUP_DETECTOR || WATCHDOG_CORE ||
SMP || ARM_PMUV3 || (ARM64 && PARAVIRT) ensures the suite is only built
when at least one test case is compiled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228112309.7172=
6-1-xiehongyu1@kylinos.cn?part=3D7
