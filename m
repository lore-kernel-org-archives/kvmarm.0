Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500104;
	b=a1lGrFRk5WDW8tJ0OhSyIX/vG6QTOCtyxVNxBo8sKkBApFfFI237Ttlwo1/xqPdFBiPA
	 Z83+8JsbRjt8wmhTTwFPJ6TY8WVmW2vwxY8lPw/CoyMuoBvTJMO3XRd57jU/1nRwX033w
	 yDfr2iZNueuAWu3fKz7mamqcoCVhWUWPmOFfz6/gnQ+rixIgaiH6e45XNU/lw3kgTDWWY
	 IF2sLnKd+cP+APooOw5ZHEwpoUUe2LYE0XMyBtVocJWHii5G9oCPf/k5DLtCX99dwVG5k
	 O1/iK927H6meiTbZ3t5pRrx9R9g5FqD+SjuUxBPoXfFHYjZqx/dHJYjuLFlDlwAcHVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500104;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9cyGRxcUNSFXevU4ipwnMgVD6khIepmQy4kHvDVU7OM=;
	b=OMFcptVvltd0ujEgmTYbBEs5AZGBEj6YnHSl8SkekMFJ+OjbBgt2VwWYsVaX9mx1uuCC
	 22iDcEf+XtyAahfWldifeTPBE+/aov9FI5Zzbe2sHgYDBS6aL+ybvkAvM65KMrdaYwTXi
	 NsxFACIeDntYy37UzzUwsZWNK2NoBkDvNz8N9YZxN7nYE4GmZ8NDMTwWSugjM7jPCmA7R
	 dzk6z2qI28hD6bCaF1irTQlniyVevMxSaQRumrwHQWYbwTUJtwASour393aE3V+JaXE3L
	 OaFwChQItro6c0xBxHRrn9LKBU6l4RRFOWaDUoa+4OXqNnfLp6xZF8MBaiMFqn7dMjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMEbd4LO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED3B606A31F;
	Mon, 28 Dec 2026 23:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMEbd4LO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEDC11F000D9;
	Mon, 28 Dec 2026 23:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500104;
	bh=9cyGRxcUNSFXevU4ipwnMgVD6khIepmQy4kHvDVU7OM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UMEbd4LO73EQg9udvLw7jh4ilyPiWPc2o1QMhHBJKI0LROQ/mALaUpUEwqqBTD8Mf
	 VqLBAULcq9wX829gVQ4bHIcKTV50dwFMl7nvB1ia/kE/4ejVszCAUi/uvQoHZH90PZ
	 Wa1+hj/tTsYOFzJvti7Sqbg7aIdTWFLgaOicEeZZyyNxLWV1EZ/sEkFOeqFOOc6pVV
	 rtzovv9j+UMOdxSotfdVQ/+LgisspiIc0VHRB0OY87pSYnS8FJXtGfHhBKaGlPyJfE
	 fzCgpBMabx2WW2Hgec8M3YoSRoaDK2/qQUa1wh9WG7W0zJharov5VKfNw/k0E1mGm1
	 YR9sky4GgIpiQ==
Message-ID: <sashiko-outbox-290991@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/7] lkdtm/bugs & watchdog: add KUnit white-box and
 arm64 hardlockup fault-injection tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228225512.92926-8-xiehongyu1@kylinos.cn>
References: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
 <20261228225512.92926-8-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 23:21:43 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] lkdtm: unpinned lkdtm_NOHZ_HB_STALL() kicks wrong CPU
  heartbeat counter
- [Medium] lkdtm: unpinned lkdtm_CPUHP_AP_STALL() can starve timeout or
  miss target
- [Medium] lkdtm: lkdtm_HARDLOCKUP_WFI() wakes immediately on pending
  GIC IRQs
- [Low] lkdtm: lkdtm_NOHZ_HB_STALL() msleep() can exceed hung-task
  timeout
- [Low] watchdog: unpinned p6_s4_nohz_heartbeat_stall_and_api_test()
  kicks wrong CPU
- [Low] lkdtm: missing mutex and TOCTOU registration race in
  lkdtm_NOHZ_HB_STALL()
- [Low] watchdog: unpinned kick/TOCTOU in
  p6_s4_nohz_heartbeat_stall_and_api_test()
--

commit 3d0f22e620440a3724141a49781067f8779468a4
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup fault-injec=
tion tests

This commit adds KUnit tests for the hardlockup watchdog extensions in
kernel/watchdog_kunit.c and new hardlockup, cpuhp stall, and nohz_full
heartbeat fault-injection crash types in drivers/misc/lkdtm/bugs.c.

> diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
> index 7c799fef89a89..d6dfec937d9cc 100644
> --- a/drivers/misc/lkdtm/bugs.c
> +++ b/drivers/misc/lkdtm/bugs.c

[ ... ]

> +static void lkdtm_HARDLOCKUP_WFI(void)
> +{
> +#ifdef CONFIG_ARM64
> +	asm volatile("msr daifset, #3" ::: "memory");
> +	for (;;)
> +		asm volatile("wfi" ::: "memory");
> +#else
> +	pr_info("XFAIL: this test is arm64-only\n");
> +#endif
> +}

[Severity: Medium]
Won't pending GIC interrupts keep waking WFI here instead of parking the
core in clock-halted standby?

Setting PSTATE.I and PSTATE.F with msr daifset, #3 leaves SYS_ICC_PMR_EL1
unmasked.  The next timer tick wakes WFI without being acknowledged and
remains pending, turning the loop into a busy spin where PMCCNTR_EL0 keeps
advancing just like HARDLOCKUP_DAIF.

On CONFIG_ARM64_PSEUDO_NMI kernels, raw daifset #3 also blocks pseudo-NMIs
directly instead of masking normal IRQs via PMR while leaving pseudo-NMIs
unmasked.

[ ... ]

> +static void lkdtm_CPUHP_AP_STALL(void)
> +{
> +	unsigned int target;
> +	int state;
> +
> +	mutex_lock(&lkdtm_cpuhp_stall_lock);
> +	cpus_read_lock();
> +	target =3D cpumask_any_but(cpu_online_mask, raw_smp_processor_id());
> +	cpus_read_unlock();
> +	if (target >=3D nr_cpu_ids) {
> +		pr_info("XFAIL: requires at least 2 online CPUs\n");
> +		mutex_unlock(&lkdtm_cpuhp_stall_lock);
> +		return;
> +	}
> +
> +	WRITE_ONCE(lkdtm_cpuhp_stall_target, target);
> +	state =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> +				  "lkdtm/cpuhp_ap_stall:online",
> +				  lkdtm_cpuhp_stall_cb, NULL);
> +	WRITE_ONCE(lkdtm_cpuhp_stall_target, UINT_MAX);

[Severity: Medium]
Can the unpinned caller migrate onto target and starve the 15-second
wait_for_ap_thread() timeout timer?

Because migration is not disabled and cpus_read_lock() is dropped before
cpuhp_setup_state(), waiting for earlier CPUs in
__cpuhp_setup_state_cpuslocked() can wake the caller on target right before
the target iteration:

caller (migrated to target)       cpuhp/target
__cpuhp_kick_ap(target, ...)
  wake_up_process(st->thread)
  wait_for_ap_thread()
    add_timer() on target base
                                  lkdtm_cpuhp_stall_cb(target)
                                    local_irq_save()
                                    mdelay(17000)  <-- starves 15s timer

With target's IRQs disabled for 17 seconds, the 15-second timeout cannot
fire before mdelay() finishes, silently defeating the AP stall diagnostic.
Dropping cpus_read_lock() early also lets target go offline before
cpuhp_setup_state() runs, skipping the stall altogether.

Pinning the caller with migrate_disable() and holding cpus_read_lock()
across cpuhp_setup_state_cpuslocked() would prevent both.

[ ... ]

> +	cpu =3D raw_smp_processor_id();
> +	if (watchdog_nohz_heartbeat_is_registered(cpu)) {
> +		pr_info("XFAIL: CPU%u already has a live nohz heartbeat monitor\n",
> +			cpu);
> +		return;
> +	}
> +
> +	pr_info("registering nohz_full heartbeat on CPU%u (thresh=3D%us)\n",
> +		cpu, thresh);
> +	watchdog_nohz_heartbeat_register(cpu);

[Severity: Low]
Is there a TOCTOU race if two NOHZ_HB_STALL calls or a live registrant
target the same CPU concurrently?

Unlike lkdtm_CPUHP_AP_STALL(), lkdtm_NOHZ_HB_STALL() holds no mutex, and
watchdog_nohz_heartbeat_register() unconditionally overwrites active
per-CPU monitor state.  When the first caller finishes, its
watchdog_nohz_heartbeat_unregister(cpu) tears down the other registration.

> +	for (i =3D 0; i < 20; i++) {
> +		get_cpu();
> +		watchdog_nohz_heartbeat_kick();
> +		put_cpu();
> +		msleep(50);
> +	}

[Severity: Medium]
Can task migration across watchdog_nohz_heartbeat_register() or msleep(50)
cause watchdog_nohz_heartbeat_kick() to increment the wrong CPU's counter?

watchdog_nohz_heartbeat_kick() updates the current CPU's per-CPU beats
counter non-atomically under a single-writer contract.  If the task
migrates off cpu, the registered CPU goes unkicked while an unchecked CPU
receives spurious non-atomic beat increments.

Holding migrate_disable()/migrate_enable() across the check, registration,
and kick loop would keep the caller pinned to cpu.

> +	pr_info("stopping nohz_full heartbeat kicks on CPU%u for %us\n",
> +		cpu, thresh + 2);
> +	msleep((thresh + 2) * 1000);
> +	watchdog_nohz_heartbeat_unregister(cpu);

[Severity: Low]
Can this msleep() trip the hung-task detector when watchdog_nohz_thresh is
set to 118 seconds or higher?

kernel.watchdog_nohz_thresh allows up to 600 seconds, so msleep() can keep
the task in TASK_UNINTERRUPTIBLE for 602 seconds, exceeding the default
120s hung-task timeout and blocking signals.  Using msleep_interruptible()
while still unregistering cpu on wakeup avoids false hung-task reports.

[ ... ]

> diff --git a/kernel/watchdog_kunit.c b/kernel/watchdog_kunit.c
> new file mode 100644
> index 0000000000000..13bef4a243eba
> --- /dev/null
> +++ b/kernel/watchdog_kunit.c

[ ... ]

> +	/* Do not clobber an active live nohz heartbeat monitor */
> +	cpu =3D raw_smp_processor_id();
> +	if (watchdog_nohz_heartbeat_is_registered(cpu))
> +		kunit_skip(test, "CPU%u already has a live heartbeat monitor",
> +			   cpu);
> +
> +	watchdog_nohz_heartbeat_register(cpu);
> +	KUNIT_EXPECT_TRUE(test, watchdog_nohz_heartbeat_is_registered(cpu));
> +
> +	/* Capture beats inside get_cpu()/put_cpu(), assert outside atomic ctx =
*/
> +	kcpu =3D get_cpu();
> +	b0 =3D watchdog_nohz_heartbeat_read_beats(kcpu);
> +	watchdog_nohz_heartbeat_kick();
> +	b1 =3D watchdog_nohz_heartbeat_read_beats(kcpu);
> +	put_cpu();

[Severity: Low]
Could the KUnit thread migrate between raw_smp_processor_id() and
get_cpu(), kicking an unchecked CPU?

watchdog_nohz_heartbeat_register() sleeps on cpus_read_lock(), so kcpu can
differ from cpu, letting watchdog_nohz_heartbeat_kick() issue a non-atomic
increment on an unchecked CPU with a live monitor.  Wrapping this section
in migrate_disable()/migrate_enable() ensures kcpu =3D=3D cpu.

> +	KUNIT_EXPECT_EQ(test, b1, b0 + 1);
> +
> +	watchdog_nohz_heartbeat_unregister(cpu);

[Severity: Low]
Can the unlocked check-then-register sequence overwrite and silently tear
down a concurrent nohz_full heartbeat monitor on cpu?

Because watchdog_nohz_heartbeat_register() and
watchdog_nohz_heartbeat_unregister() unconditionally set and clear
mon->registered, a concurrent registrant entering after
watchdog_nohz_heartbeat_is_registered(cpu) is overwritten and torn down.

Without migrate_disable() across registration and kick, the thread can
also migrate to a different CPU kcpu and perturb an unchecked monitor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228225512.9292=
6-1-xiehongyu1@kylinos.cn?part=3D7
