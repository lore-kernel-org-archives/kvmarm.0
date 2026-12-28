Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458152;
	b=uUJGdTmW8NHoBk11lrTWpt6KQ8M4hgZ3c+1pG3VpZrS5l1kl/SmL2dkKTtgHvYV3Ub+t
	 m33o815gSj7ntFSlFUffIxZ2LECNnhwcRmbksH+A1vePoUR9AnGdNlhLuevUwPMseBQEn
	 RUKG6OUdxrSio+D01f/fToOXDDfWkKWImcw4rygkhEkBnhVda+YqTnAgNFEwM9bWcRmAE
	 ps6Ze3XS1cl2mAmtAjm0frlAOU4NBXzD0FWc0pQ1Ki2MlfnUsOnjVGt3YQtC23yRTlC6X
	 InAF1td2ul9sNbQZ4QT6/QUNWDHkaZb3ArJo/9oDFXa8VDbs0KBuTPGPKlkqmz9ROsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P9w5l7xUExz1x6FekQvdi5Qj+Kg9qSk4vBS5jJr/Qi0=;
	b=E96Z1wbIXM75PhbKwTK2vzoc7wj7KalhOzXK/EPxvMrU9RwLBHAFdbMQfcjG+uNzn/C3
	 V49bVQRu6/4vfyliqtPCq7iZOVC6JSroK6+QGrsbuTNGSmyVBeuo3py15UlzntELfZIDf
	 CpToBNeJNzCjMVcAbo/tG7jafa6Xr3qfAsxoXYK0ytFN5+VouVR140B+hJ5Ia7iZ0EXpP
	 M6HlJWJzEbzyiCgC9nczVc0oSy4/pQmd4THHAIKMx9Jh3jBC37T6y4n6xH11+GnPft/kF
	 1Gd2pIhys6wwsRbSaQpBtwUCpD4zR18bgkEvp0DsLb/RVbPZYlOSTN3vHLV6vfqGwqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ffv11SKj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165CF606A31F;
	Mon, 28 Dec 2026 11:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ffv11SKj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F94C1F000DA;
	Mon, 28 Dec 2026 11:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458151;
	bh=P9w5l7xUExz1x6FekQvdi5Qj+Kg9qSk4vBS5jJr/Qi0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ffv11SKj/5Ihw7mpDTmjyPKipvi7RGeHIRjIyrUhzUdvYCyWwTdzDOOFAMq7TfL7L
	 P3XIf4EGcJjaDy9O+G9FPqUZ/aI8+wJaCUJSEVnPWVrSP+cmnQDmhLxW3lGX20q1YX
	 yFur+5IPYrRQpdpqPXZxr1PWg+wuLOLxEtV81sFVYpB4FFUbQ70D9Lp/0TyQVtmnhx
	 ky4U2h94T6pX4FBmj/QHwICjqiywZ5oVZs3ql1WHHRjgSm8YW5KTgbYP4y2rpjN48I
	 wKcODeNj3yB66mkHrhIbsxocRdQveiO6B7dgBbZj7QFOhLQvsmDF/rl3Ue1fF63KPT
	 ZNyjGhx9kF1GQ==
Message-ID: <sashiko-outbox-290327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] arm64: paravirt: implement
 kvm_check_and_clear_guest_paused() via PV_TIME_ST
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228112309.71726-3-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-3-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 11:42:31 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] arm64: uapi: kvm_para.h pulls in kernel asm-generic header
  under LINUXINCLUDE
- [Medium] arm64: paravirt: >80% steal ratio misses pauses on polled,
  unpolled, Xen CPUs
- [Medium] arm64: paravirt: unbounded pv_pause_jiffies_pending
  suppresses genuine stalls
- [Medium] arm64: paravirt: local PV_TIME_ST check mismatches SMP
  watchdogs and resets
- [Medium] arm64: paravirt: hotplug publish-before-init race poisons
  steal baseline
--

commit eaf346049a3ff60af513554ee4b0bd4c8108d376
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST

This commit adds an arm64-specific asm/kvm_para.h (and uapi/asm/kvm_para.h)
and implements kvm_check_and_clear_guest_paused() in
arch/arm64/kernel/paravirt.c using paravirt_steal_clock() to detect host
starvation bursts and reset guest stall watchdogs.

> diff --git a/arch/arm64/include/uapi/asm/kvm_para.h b/arch/arm64/include/=
uapi/asm/kvm_para.h
> new file mode 100644
> index 0000000000000..baacc4996d18e
> --- /dev/null
> +++ b/arch/arm64/include/uapi/asm/kvm_para.h
> @@ -0,0 +1,2 @@
> +/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
> +#include <asm-generic/kvm_para.h>

[Severity: Medium]
Does this UAPI header pull in the kernel-private include/asm-generic/kvm_pa=
ra.h
during kernel builds?

In Makefile, LINUXINCLUDE places -I$(srctree)/include ahead of $(USERINCLUD=
E),
so #include <asm-generic/kvm_para.h> resolves to include/asm-generic/kvm_pa=
ra.h
rather than include/uapi/asm-generic/kvm_para.h.  Defining
_ASM_GENERIC_KVM_PARA_H in arch/arm64/include/asm/kvm_para.h only hides this
when asm/kvm_para.h is included first; if a translation unit includes
uapi/asm/kvm_para.h before asm/kvm_para.h or linux/kvm_para.h, compilation
fails with conflicting linkage and duplicate definitions for
kvm_check_and_clear_guest_paused() and the other helpers.

Because include/uapi/asm-generic/kvm_para.h contains only a comment, making
arch/arm64/include/uapi/asm/kvm_para.h a standalone UAPI header (like s390)
would avoid the collision and let asm/kvm_para.h include it cleanly without
defining _ASM_GENERIC_KVM_PARA_H.

> diff --git a/arch/arm64/kernel/paravirt.c b/arch/arm64/kernel/paravirt.c
> index ef77fcab7f61a..3a55191f1273c 100644
> --- a/arch/arm64/kernel/paravirt.c
> +++ b/arch/arm64/kernel/paravirt.c

[ ... ]

> @@ -70,6 +86,13 @@ static int stolen_time_cpu_down_prepare(unsigned int c=
pu)
>  {
>  	struct pvclock_vcpu_stolen_time *kaddr =3D NULL;
>  	struct pv_time_stolen_time_region *reg;
> +	unsigned long flags;
> +
> +	local_irq_save(flags);
> +	this_cpu_write(pv_pause_accum_ns, 0);
> +	this_cpu_write(pv_pause_jiffies_pending, false);
> +	this_cpu_write(pv_steal_inited, false);
> +	local_irq_restore(flags);
> =20
>  	reg =3D this_cpu_ptr(&stolen_time_region);
>  	if (!reg->kaddr)
> @@ -112,6 +135,19 @@ static int stolen_time_cpu_online(unsigned int cpu)
>  		return -ENXIO;
>  	}
> =20
> +	{
> +		unsigned long flags;
> +
> +		local_irq_save(flags);
> +		this_cpu_write(pv_last_steal_ns,
> +			       le64_to_cpu(READ_ONCE(kaddr->stolen_time)));
> +		this_cpu_write(pv_last_mono_ns, ktime_get_mono_fast_ns());
> +		this_cpu_write(pv_pause_accum_ns, 0);
> +		this_cpu_write(pv_pause_jiffies_pending, false);
> +		this_cpu_write(pv_steal_inited, true);
> +		local_irq_restore(flags);
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Can an IRQ during CPU hotplug poison pv_last_steal_ns with 0 and trigger a
spurious pause burst when stolen_time_cpu_online() publishes reg->kaddr?

Because CPUHP_AP_ONLINE_DYN runs after CPUHP_AP_WATCHDOG_ONLINE,
CPUHP_AP_WORKQUEUE_ONLINE, and CPUHP_AP_RCUTREE_ONLINE, stall callers are
active on the CPU during both callbacks:

stolen_time_cpu_down_prepare()
  this_cpu_write(pv_steal_inited, false)
  rcu_replace_pointer(reg->kaddr, NULL, true)
  synchronize_rcu()
  <hardirq>
    kvm_check_and_clear_guest_paused()
      paravirt_steal_clock() -> 0 (reg->kaddr is NULL)
      pv_last_steal_ns =3D 0; pv_steal_inited =3D true
...
stolen_time_cpu_online()
  rcu_assign_pointer(reg->kaddr, kaddr)
  <hardirq>
    kvm_check_and_clear_guest_paused()
      paravirt_steal_clock() -> lifetime stolen_time  <-- false pause burst
  local_irq_save(flags)
  this_cpu_write(pv_last_steal_ns, ...)

Comparing the vCPU's cumulative lifetime stolen_time against pv_last_steal_=
ns
of 0 over a short interval trips the >80% check, resets all watchdogs, and
latches pv_pause_jiffies_pending.  Validating and publishing reg->kaddr ins=
ide
the local_irq_save() block in stolen_time_cpu_online(), clearing reg->kaddr
before resetting the per-CPU state in stolen_time_cpu_down_prepare(), and
returning early in kvm_check_and_clear_guest_paused() when reg->kaddr is NU=
LL
would close this window.

[ ... ]

> +	/*
> +	 * Only treat near-total starvation (>80% steal in the interval) as a
> +	 * host pause burst so sustained ~50% host overcommit does not
> +	 * accumulate indefinitely and mask genuine stalls. Use subtraction
> +	 * rather than multiplication to avoid u64 overflow on large deltas.
> +	 */
> +	if (dt_steal > dt_mono - dt_mono / 5) {
> +		accum =3D (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
> +		accum +=3D dt_steal;
> +	} else {
> +		accum =3D (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
> +	}

[Severity: Medium]
Can requiring >80% steal over the whole interval since the previous call mi=
ss
genuine multi-second host freezes?

dt_steal > dt_mono - dt_mono / 5 requires dt_steal > 4 * dt_run across the
entire elapsed dt_mono.  With the default 4s watchdog sample_period and
thresh_ns, a vCPU that runs or idles in WFI for 1s and then freezes for 4s
sees at most 80% steal (and after 3.9s of running, even a 15.5s total freeze
is 79.9%), so the freeze is discarded, pv_last_steal_ns and pv_last_mono_ns
advance past it, and false lockup warnings can still fire.

On CPUs where watchdog_timer_fn() does not poll (such as nohz_full CPUs or
when CONFIG_SOFTLOCKUP_DETECTOR=3Dn), the baseline stays at CPU-online time=
, so
any freeze shorter than four times the prior uptime fails the >80% check and
misses RCU or workqueue stalls.

Also, on Xen arm64 guests, xen_time_setup_guest() enables
paravirt_steal_enabled while pv_time_init() returns early without registeri=
ng
the hotplug callbacks, leaving pv_steal_inited false until the first stall
check (which unconditionally returns false) and never resetting state across
CPU hotplug.

[ ... ]

> +	if (paused) {
> +		this_cpu_write(pv_pause_jiffies, READ_ONCE(jiffies));
> +		this_cpu_write(pv_pause_jiffies_pending, true);
> +	} else if (this_cpu_read(pv_pause_jiffies_pending) &&
> +		   READ_ONCE(jiffies) !=3D this_cpu_read(pv_pause_jiffies)) {
> +		/*
> +		 * On resume from a long pause, jiffies may still hold its
> +		 * pre-pause value during the first check. Re-touch once after
> +		 * tick_do_update_jiffies64() advances jiffies so jiffies-based
> +		 * detectors such as wq_watchdog_touch() see the updated value.
> +		 */
> +		this_cpu_write(pv_pause_jiffies_pending, false);
> +		paused =3D true;
> +	}

[Severity: Medium]
Can leaving pv_pause_jiffies_pending armed with no expiration window suppre=
ss
genuine future stalls?

Whenever arm64_pv_steal_check_pause() returns true, pv_pause_jiffies_pending
is set unconditionally, and any later call with zero stolen time after jiff=
ies
advances clears it, resets all six watchdogs again, and returns true.  On
unpolled CPUs (such as nohz_full or with softlockup detection disabled), a
single host pause leaves pv_pause_jiffies_pending armed indefinitely so a
genuine RCU stall minutes or hours later causes check_cpu_stall() to return
early and silently drop the stall report.

Even with softlockup polling active, the next watchdog_timer_fn() tick sees
jiffies !=3D pv_pause_jiffies, forces paused =3D true with zero steal, skips
softlockup detection for an extra cycle, and re-resets the global watchdogs.

> +
> +	if (paused) {
> +		touch_softlockup_watchdog_sync();
> +		wq_watchdog_touch(cpu);
> +		clocksource_touch_watchdog();
> +		rcu_cpu_stall_reset();
> +		reset_hung_task_detector();
> +		touch_nmi_watchdog();
> +	}

[Severity: Medium]
Does checking only the local CPU's steal clock mismatch SMP stall detectors
and global watchdog resets?

Unlike x86's VM-wide PVCLOCK_GUEST_STOPPED, arm64 PV_TIME_ST tracks per-vCPU
host scheduler run_delay, so individual vCPUs can be starved independently.
Because kvm_check_and_clear_guest_paused() only reads the local CPU's steal
clock and only calls wq_watchdog_touch(cpu) for the local CPU,
wq_watchdog_timer_fn() running on a healthy CPU still observes stale
wq_watchdog_touched_cpu for a starved remote CPU's worker pool (and
check_cpu_stall() still emits print_other_cpu_stall() for a starved remote
CPU), allowing false-positive SMP stall warnings.

Conversely, whenever a single starved vCPU trips the local threshold, this
unconditionally resets system-wide RCU, hung-task, and clocksource watchdog=
s,
which can mask genuine stalls on healthy vCPUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228112309.7172=
6-1-xiehongyu1@kylinos.cn?part=3D2
