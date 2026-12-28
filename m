Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438218;
	b=V45f4UvjC1TfsZ3Yu6phRZfNOuvtLnPL+V8cpeVCbJIy9CAJsz6glRt1r2AdfX8t4q67
	 uyP9ViHgtrlRJxe7axeshTYo5Rz5Rz8G8sH91hx7ec7c2+Pr8HMdtLpGLyxjAgh5esN5l
	 SVQJvnSr+2xjgugXSH97Ew2BT1oW6OlSLJ/VHm3607EQ0CPz8als2W+M8cNthk5Tz6EZ6
	 RRp0BrMRhXFAm4yDELOIVZknWb8b7oahOkXnJIVlGIUKNiPxDk/Y0MdO3M5RMIAocFeeu
	 R50uEVjsYxqexkgiRgeTEmT6HM9vIqhG/MUn78wbmzP/NiUAdnvFNENElkVTmgfxMsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pr8R41u6pMUxHHSSHJRmgFQu8TAR3OuukIkYQu3aM1s=;
	b=nAOifCJ+J+CiS6t2+cBZie1D1HCu8HWoMToKDG3MlXSgkjs/E4O8D73Oyto0jHHbQSac
	 8X9sD08oHvD/3tMbxuv1VSB/XLX5csx3bQ0/9m86/KBWite64Chw3A0Qq75Dolk6U5BVh
	 WY1j5O/Oyiy/mKBpraqrwlfXNXLemTYN63Bv+TMdxmD4wcahi/NoVWjlbmaYSltilvagC
	 dMbfWIBOUUdWN26rXSrr9TU88K1W4og204tVv0SfpmrXCkhrXT6Z+ZaIvOKYJQ4qRGlFz
	 AQPTuRUibWQ0M3nAOi2XXnijQmYa9zi7J6GRR8s+3ehZ1eYt+eYta1JfH7JAmV7uPWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNLD0pJT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946C9606A31F;
	Mon, 28 Dec 2026 06:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNLD0pJT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1205B1F000D9;
	Mon, 28 Dec 2026 06:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438218;
	bh=Pr8R41u6pMUxHHSSHJRmgFQu8TAR3OuukIkYQu3aM1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TNLD0pJTgSXzEzBRGvnn7LuRqjSEbY6J5i2Gc5qaAPtp4RZ0i1PT6OYJOjxCVGxKQ
	 SM1fqObzdZsuKgXEJi+2w6ppQojUpduFlVqNKrJl3/4d1z1bL71asBlw3wOkQYKs4B
	 6KKw1eFsqmBCOkTVICMO9SnXur9ZgQN5coyRiiKyWuABAtc9zwFlMOdyZKJmUgTY3I
	 /hlMxnjXbNWWKvSYxKsw+hF0dqIVhvBEqgO6E7xqCcpDXYTNu5AtOyUhFthOalkDez
	 KIBiP55Qb0bUSQeMe2X1pmOXKACK0Ab2HpDMXpWLGgQOg0EuaxNAqV7R9ar7CX/NZJ
	 Fo8C1kbtfmLeA==
Message-ID: <sashiko-outbox-290048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] cpu/hotplug: add AP state transition stall timeout
 and backtrace diagnostics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228055646.13626-5-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228055646.13626-5-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 06:10:17 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] cpu/hotplug: wait_for_ap_thread() omits task backtrace for
  cpuhp thread
- [Medium] cpu/hotplug: cpuhp_ap_timeout overflows secs_to_jiffies() and
  elapsed
- [Medium] cpu/hotplug: wait_for_ap_thread() backtraces offline or
  uninitialized AP
- [Medium] cpu/hotplug: unbounded timeout loop stalls control CPU in
  wait_for_ap_thread()
- [Low] cpu/hotplug: wait_for_ap_thread() ignores runtime
  cpuhp_ap_timeout updates
- [Low] cpu/hotplug: data race between wait_for_ap_thread() and AP
  st->state writes
--

commit 0833887c231f2ff6459e9d003b10335d7e405de1
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

cpu/hotplug: add AP state transition stall timeout and backtrace diagnostics

This commit adds a cpuhp_ap_timeout core parameter and updates
wait_for_ap_thread() to poll completion with wait_for_completion_timeout(),
logging the stuck hotplug step and triggering a single-CPU backtrace on
timeout.

> diff --git a/kernel/cpu.c b/kernel/cpu.c
> index cb08b1784f544..22aa3bd8cefba 100644
> --- a/kernel/cpu.c
> +++ b/kernel/cpu.c

[ ... ]

> @@ -266,10 +291,55 @@ static bool cpuhp_is_ap_state(enum cpuhp_state stat=
e)
>  	return state > CPUHP_BRINGUP_CPU && state !=3D CPUHP_TEARDOWN_CPU;
>  }
> =20
> -static inline void wait_for_ap_thread(struct cpuhp_cpu_state *st, bool b=
ringup)
> +static unsigned int cpuhp_ap_timeout =3D 15;
> +core_param(cpuhp_ap_timeout, cpuhp_ap_timeout, uint, 0644);

[ ... ]

> +static inline void wait_for_ap_thread(unsigned int cpu,
> +				      struct cpuhp_cpu_state *st, bool bringup)
>  {
>  	struct completion *done =3D bringup ? &st->done_up : &st->done_down;
> -	wait_for_completion(done);
> +	unsigned int timeout_sec =3D READ_ONCE(cpuhp_ap_timeout);
> +	unsigned int elapsed =3D 0;
> +
> +	if (!timeout_sec) {
> +		wait_for_completion(done);
> +		return;
> +	}

[Severity: Low]
Should wait_for_ap_thread() re-read cpuhp_ap_timeout inside the loop?

Because cpuhp_ap_timeout is writable at runtime (mode 0644), caching
timeout_sec once on entry prevents an administrator from writing 0 or a
longer interval to /sys/module/kernel/parameters/cpuhp_ap_timeout to quiet
an already-stalled wait loop.

> +
> +	while (!wait_for_completion_timeout(done, secs_to_jiffies(timeout_sec))=
) {

[Severity: Medium]
Can large cpuhp_ap_timeout values overflow secs_to_jiffies() and spin
without sleeping?

core_param(..., uint, 0644) accepts values up to UINT_MAX, and
secs_to_jiffies() evaluates (_secs) * HZ in 32-bit unsigned arithmetic
before casting to unsigned long.  On 32-bit kernels, a value such as
2147484 at HZ=3D1000 becomes a negative signed long in schedule_timeout(),
which calls dump_stack() and returns 0 immediately without sleeping,
turning this loop into a busy-spin while holding hotplug locks.

On both 32-bit and 64-bit kernels, nonzero values whose 32-bit product
with HZ wraps to 0 (such as 536870912 at HZ=3D1000) also pass 0 jiffies and
expire immediately.  Additionally, elapsed is a 32-bit unsigned int and
wraps modulo 2^32 for large timeout_sec.

> +		enum cpuhp_state state =3D
> +			cpuhp_ap_stall_state(READ_ONCE(st->single),
> +					     READ_ONCE(st->active_state),
> +					     READ_ONCE(st->cb_state),
> +					     READ_ONCE(st->state));

[Severity: Low]
Is there a data race between READ_ONCE(st->state) here and plain writes to
st->state on the target AP?

CPU0 (control)                    CPU1 (AP)
wait_for_ap_thread()              cpuhp_next_state()
  READ_ONCE(st->state)              ++st->state  <-- data race

While st->active_state uses WRITE_ONCE(), the AP updates st->state with
plain writes in cpuhp_next_state(), cpuhp_report_idle_dead(), and
cpuhp_online_idle().  This will trigger KCSAN reports on timeout and can
briefly log an intermediate skipped empty state when active_state is
CPUHP_INVALID.

> +
> +		elapsed +=3D timeout_sec;
> +		pr_emerg("cpuhp: CPU%u stuck in state %d (%s) during %s for %us\n",
> +			 cpu, state, cpuhp_ap_stall_step_name(state),
> +			 bringup ? "bringup" : "teardown", elapsed);
> +		trigger_single_cpu_backtrace(cpu);

[Severity: Medium]
Is it safe to call trigger_single_cpu_backtrace(cpu) when the target AP is
offline or not yet initialized?

takedown_cpu() calls wait_for_ap_thread() after __cpu_disable() and
BUG_ON(cpu_online(cpu)), and bringup_wait_for_ap_online() enters it before
the booting AP sets itself online or completes local APIC/NMI setup.  On
LoongArch and MIPS, raise_backtrace() ignores -ENXIO from
smp_call_function_single_async() for an offline CPU, permanently leaking
that CPU's bit in backtrace_csd_busy and blocking future backtraces to it.

On x86_32 logical APIC delivery, default_send_IPI_mask_logical() also hits
WARN_ON() for offline targets, and on arm64 takedown_cpu() runs after
ipi_teardown() has disabled IPI_CPU_BACKTRACE.  Gating the call on
cpu_online(cpu), as show_one_worker_pool() does, would avoid this.

[Severity: Medium]
Does trigger_single_cpu_backtrace(cpu) miss the stuck cpuhp thread when
an online-section callback sleeps?

Online-section AP callbacks run in sleepable context inside st->thread.
When one blocks, the target CPU either goes idle (where nmi_cpu_backtrace()
skips output because backtrace_idle defaults to false) or runs another
task, so the stalled cpuhp thread stack is never dumped.

Similarly, when cpuhp_invoke_ap_callback() targets smp_processor_id(),
nmi_trigger_cpumask_backtrace() dumps the waiting control thread instead
of st->thread, and architectures without arch_trigger_cpumask_backtrace
return false with no trace at all.  Calling sched_show_task(st->thread)
when st->thread is present would cover these cases.

> +	}

[Severity: Medium]
Will this unbounded loop repeatedly stall the control CPU if the wedged AP
cannot acknowledge the backtrace IPI?

When the target AP cannot service the backtrace (for example, in an
IRQ-disabled callback on arm64 without pseudo-NMI or SDEI),
nmi_trigger_cpumask_backtrace() disables preemption via get_cpu(), holds
the global backtrace_flag, and spins in mdelay(1) for 10 seconds on every
timeout expiration.  With no retry cap or backoff, this pins the control
CPU for 10 non-preemptible seconds every interval while holding hotplug
locks, risking RCU stall warnings and dropping other backtraces.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228055646.1362=
6-1-xiehongyu1@kylinos.cn?part=3D4
