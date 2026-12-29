Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527621;
	b=TAKa6ZpIOPmtFfF7lxZscfsxo5SKlYsgKaceZpZGv6Aj4+uLJBTv1kRvfZTM3wm6a4KW
	 vMpwGprQRyWJsXgM62IN6hPEZEhlljlC84EUIEm919FWFkIcMLLYZv+dJ9C3B/29ch9Zq
	 h41dv4hQnaM4QKcL1gwUE0gZ3E3gJ3CWzYtBgRldQtlYHMo0tAkxdhtfzs8E7rdvbNh4v
	 51AIf/lHRobljJtgq3blIpLX534+99CBTQomcs/+9UQA15p7eiMb34MmzRoa8PCGpuNnc
	 kOcoLLGAGvbRwFKo2EPzP8Kx1Ply8VRF3TzGinfHHNJN9ERvWKM+PEEYFCfNfzluPUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527621;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tCLufYAcRudunu71iUjzC9kPC6QEaGv0OfZJj66vRXQ=;
	b=yEs2QZBBB7xb8wLfBMDaGb1CxdJCPvM799Puul1sH7n/xR1hvcHcVo98N134hG5Trnnp
	 e3rFPVhti1hglEK2T7FpEE17og6ihSUJajMWY/4hKoyvxZ7QqO0KqY0NfZPiMOq8g6HK3
	 zDD3o2PaHcUBaBOhLkfH/yqOUNv654dhC47Twj2XJfZQWw9uF+CPKxvwPtJ60g7tQ16nu
	 6oDQz/zkoCNoDlHMvG1cHS1dzGvx4jRvKJB2R0pedFa3/9MsrUANglOkLAuqvC/02FGRw
	 xkE9r1BmsKg9zodZriO/3hnaetGSJC86cDvIKY2M46lgbuT8azQZ4VecgMqomQjpLnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCbZ0ycg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC8B606A31F;
	Tue, 29 Dec 2026 07:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCbZ0ycg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E0AF1F000D9;
	Tue, 29 Dec 2026 07:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798527620;
	bh=tCLufYAcRudunu71iUjzC9kPC6QEaGv0OfZJj66vRXQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GCbZ0ycgow8EPB45ABmWsa8FBRL0XrLwe+l46K6aX861xn8piCJ5GQQEyMyro1oqp
	 r+/GCVNJY4VDdObe6lfpOVZQKQHm/Fq7eiAJecjX8Iqq7NGVulGoKzI6HcYp3JmO8X
	 jdnZr9fbpl3mco1LJaXhxpKi5+iJT3XLUaCZxQ7JoaEKyD0XArmEVdsN5S3lPguByM
	 FXfbkMgS2jaX2rDj9Ib1cFI9r+ybuz0dT1/JFXOj4GbvWsglmuSHfzpm9oRHGV9E+a
	 kcfZtQYn5WlE4NCnigrLTh9xZe2FXQ5WaGFMAZcizkNMbbVhz8rCZv4T2g47gc2h/7
	 97EBM0j+O9osQ==
Message-ID: <sashiko-outbox-291228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] lkdtm/bugs & watchdog: add KUnit white-box and
 arm64 hardlockup fault-injection tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229063607.31193-8-xiehongyu1@kylinos.cn>
References: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
 <20261229063607.31193-8-xiehongyu1@kylinos.cn>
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
Date: Tue, 29 Dec 2026 07:00:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] lkdtm: pending GIC IRQs wake WFI in lkdtm_HARDLOCKUP_WFI()
  without PMR masking
- [Low] lkdtm: hotplug race and unchecked IPI return in
  lkdtm_NOHZ_HB_STALL()
- [Low] watchdog/kunit: hotplug race in
  p6_s4_nohz_heartbeat_stall_and_api_test()
--

commit 5a6032c52d62e1b3cecd47cc0eff14b03ca6d2f5
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup fault-injec=
tion tests

This commit adds KUnit unit and white-box tests in kernel/watchdog_kunit.c
for the hardlockup debuggability extensions, along with six new LKDTM crash
types in drivers/misc/lkdtm/bugs.c.

> diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
> index 7c799fef89a89..7dc80ae8eee3a 100644
> --- a/drivers/misc/lkdtm/bugs.c
> +++ b/drivers/misc/lkdtm/bugs.c

[ ... ]

> @@ -338,6 +342,162 @@ static void lkdtm_HARDLOCKUP(void)
>  		cpu_relax();
>  }

[ ... ]

> +static void lkdtm_HARDLOCKUP_WFI(void)
> +{
> +#ifdef CONFIG_ARM64
> +	/*
> +	 * Use local_irq_disable() rather than raw DAIF masking so that on
> +	 * CONFIG_ARM64_PSEUDO_NMI kernels normal IRQs are masked via
> +	 * ICC_PMR_EL1 (preventing pending timer ticks from waking WFI into a
> +	 * busy spin while leaving pseudo-NMIs unmasked).
> +	 */
> +	local_irq_disable();
> +	for (;;) {
> +		dsb(sy);
> +		wfi();
> +	}
> +#else
> +	pr_info("XFAIL: this test is arm64-only\n");
> +#endif
> +}

[ ... ]

[Severity: Medium]
Does lkdtm_HARDLOCKUP_WFI() actually stay in WFI when GICv3 IRQ priority
masking is not active?

On arm64, arch_local_irq_disable() only writes ICC_PMR_EL1 when
system_uses_irq_prio_masking() is true, which defaults to false unless
irqchip.gicv3_pseudo_nmi=3D1 is passed.  Otherwise it falls back to DAIF
masking while leaving ICC_PMR_EL1 unmasked, so a pending timer interrupt
wakes wfi() on the next tick without being acknowledged and turns this
into a busy spin identical to HARDLOCKUP_DAIF.

Checking system_uses_irq_prio_masking() and reporting XFAIL when it is
false would avoid silently testing the wrong path.

[ ... ]

> +	cpu =3D task_cpu(current);
> +	ret =3D watchdog_nohz_heartbeat_register(cpu);
> +	if (ret) {
> +		if (ret =3D=3D -EBUSY)
> +			pr_info("XFAIL: CPU%u already has a live nohz heartbeat monitor\n",
> +				cpu);
> +		else
> +			pr_err("failed to register nohz_full heartbeat on CPU%u (%d)\n",
> +			       cpu, ret);
> +		mutex_unlock(&lkdtm_nohz_hb_stall_lock);
> +		return;
> +	}
> +
> +	pr_info("registering nohz_full heartbeat on CPU%u (thresh=3D%us)\n",
> +		cpu, thresh);
> +	for (i =3D 0; i < 20; i++) {
> +		smp_call_function_single(cpu, lkdtm_nohz_hb_kick_fn, NULL, 1);
> +		msleep(50);
> +	}
> +
> +	pr_info("stopping nohz_full heartbeat kicks on CPU%u for %us\n",
> +		cpu, thresh + 2);
> +	msleep_interruptible((thresh + 2) * 1000);
> +	watchdog_nohz_heartbeat_unregister(cpu);
> +	pr_info("unregistered nohz_full heartbeat on CPU%u cleanly\n", cpu);

[Severity: Low]
What happens here if cpu is offlined concurrently?

cpu is sampled from task_cpu(current) without CPU hotplug protection, and
watchdog_nohz_heartbeat_register() still returns 0 for an offline CPU
without adding it to watchdog_nohz_hb_mask.  Because the return value of
smp_call_function_single() is discarded, -ENXIO from an offline target is
silently ignored and the test sleeps through thresh + 2 seconds without
ever arming or kicking the monitor before reporting clean unregistration.

Checking the return value of smp_call_function_single() and bailing out
on -ENXIO would catch this.

[ ... ]

> diff --git a/kernel/watchdog_kunit.c b/kernel/watchdog_kunit.c
> new file mode 100644
> index 0000000000000..df162418c1cbe
> --- /dev/null
> +++ b/kernel/watchdog_kunit.c

[ ... ]

> +	/*
> +	 * Register with migration enabled (watchdog_nohz_heartbeat_register()
> +	 * takes cpus_read_lock()) and run the kick on the exact target CPU via
> +	 * smp_call_function_single() to avoid ABBA deadlock with CPU hotplug.
> +	 */
> +	cpu =3D raw_smp_processor_id();
> +	ret =3D watchdog_nohz_heartbeat_register(cpu);
> +	if (ret) {
> +		if (ret =3D=3D -EBUSY)
> +			kunit_skip(test,
> +				   "CPU%u already has a live heartbeat monitor",
> +				   cpu);
> +		KUNIT_FAIL(test,
> +			   "watchdog_nohz_heartbeat_register(%u) failed: %d",
> +			   cpu, ret);
> +		return;
> +	}
> +	KUNIT_EXPECT_TRUE(test, watchdog_nohz_heartbeat_is_registered(cpu));
> +	KUNIT_EXPECT_EQ(test, watchdog_nohz_heartbeat_register(cpu), -EBUSY);
> +
> +	ret =3D smp_call_function_single(cpu, p6_nohz_hb_kick_ipi, &kick_ctx, 1=
);
> +	KUNIT_EXPECT_EQ(test, ret, 0);
> +	KUNIT_EXPECT_EQ(test, kick_ctx.kcpu, cpu);
> +	KUNIT_EXPECT_EQ(test, kick_ctx.b1, kick_ctx.b0 + 1);
> +
> +	watchdog_nohz_heartbeat_unregister(cpu);
> +	KUNIT_EXPECT_FALSE(test, watchdog_nohz_heartbeat_is_registered(cpu));

[Severity: Low]
Can concurrent CPU offlining cause spurious KUnit failures here?

cpu is sampled via raw_smp_processor_id() without hotplug protection, and
watchdog_nohz_heartbeat_register() returns 0 even if cpu is offline.  If
cpu goes offline before smp_call_function_single(), the IPI returns -ENXIO
without running p6_nohz_hb_kick_ipi(), failing the expectations on ret and
kick_ctx.

Handling -ENXIO (or checking cpu_online(cpu) under cpus_read_lock() around
smp_call_function_single()) and unregistering before skipping would avoid
false failures under hotplug stress.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229063607.3119=
3-1-xiehongyu1@kylinos.cn?part=3D7
