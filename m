Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438465;
	b=X83FmNa0pxIMUu+BgNwmyoDIAL8SdJicjWfgiPVHD3J8x4Tw5CoexhlJSlhJCGdZLofC
	 CW7ikpKC7I5YsYuyl/nej13pQYdWLged8QlPt8d3RLPOum0RfrJ5Fm+6lbvlDqy7aNru4
	 FfvrgW70gsyCb2Pp8SwEzAQtPhcU7YNUzGkiTc7J1xSeCYnnquPSUWdV7f4KvYKIHkk21
	 sZtV14gFiK1ydBzIuLozRUV/LCLcoo45BdHsQ0TIDnHk9NekcxZraVIt3H/Gak7MCz3D5
	 Q6VaBBn691etp1OwCEgEhK6Vdiy1Wxgj1ChfDNX6F/V3D6On9H0dcR/WQtc8+GH8COA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438465;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9XGl47EOMdQVmVi0ytVQL3pXndPfLTraIXsPq3axmSs=;
	b=ZrJyvFHmilTcEk7LIwE4SsZGS2IE/JDp6QalMpdKYNvwNYkyShyCh/boc8Yyj0kBqi69
	 I9Shx2ZLQAcwVYKA3S+hcFLknaY1V1pBpC3kovqpD5UDaTCr/z3x3LGOh5uoV5JEaVyCd
	 G4mz82c1ilDy6sRnUeGOjcURWbIRsV3OWnzRw1lrR7AD/jIRTW54TwBlIG4Utn6fD1oZa
	 MG3jkYZbVhCmOsCnKqpg1PSa2ofv7x29+wEoQFbBFmz08FG4u1C1XjV9+Usf8HrWjkmtv
	 XBT/Y0GRuhHZ5vMcvSg3/cLPmUpagb8NJHpvynBdLRE5tSmighp4IfUkxMeWhHQlUiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGFTdkyd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12CC606A31F;
	Mon, 28 Dec 2026 06:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGFTdkyd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7291F000D9;
	Mon, 28 Dec 2026 06:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438465;
	bh=9XGl47EOMdQVmVi0ytVQL3pXndPfLTraIXsPq3axmSs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DGFTdkydYv7uNDRehoAUjmUxP4+Dnh8F4SC0AQ1RlcwZuwEeTAw0RpuEquqycg9CO
	 PsEoKank+pZSg5VSs5ccZJuB3i7I/VRHXPvkDvRVO6pWfOd98ZcrTiGx4GDTs9nuCu
	 ToHSbq/rh7QFdIxwqeMcODslgLPCN/AwpTEN8wSGxqyLm/8WAs0Vj87O0okx9ddHhs
	 wxnHnRbGySX/3KfX45g0FjybUOwv765DtdPccxzvxyfFEeqLPLGEO2qPZSTLbXezXh
	 iwy1wYhoJBvaPNNboEpghk4dvmiezfO8wmOKHrGCBTmxDuVVK564fdqUNNmhYCnp44
	 oK6dDXfufjwkg==
Message-ID: <sashiko-outbox-290054@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] arm64: paravirt: implement
 kvm_check_and_clear_guest_paused() via PV_TIME_ST
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228055646.13626-3-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228055646.13626-3-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 06:14:23 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] arm64: paravirt: PV_TIME_ST misses QMP stop, SIGSTOP, and
  migration pauses
- [High] arm64: paravirt: sustained >50% steal repeatedly resets all-CPU
  watchdogs
- [Medium] arm64: uapi: generic-y kvm_para.h wrapper breaks reversed
  header include order
- [Medium] arm64: paravirt: wrong CONFIG_PARAVIRT_TIME_ACCOUNTING guard
  disables feature
- [Medium] arm64: paravirt: direct para_steal_clock() call breaks Xen
  arm64 guests
- [Medium] arm64: paravirt: lazy pv_steal_inited misses first host pause
  on unpolled CPUs
- [Medium] arm64: paravirt: wq_watchdog_touch() records stale jiffies
  before tick update
- [Medium] arm64: paravirt: hotplug ordering and IRQ race poison pause
  tracking state
- [Medium] arm64: paravirt: unchecked signed watchdog_thresh breaks 0
  and negative values
- [Medium] arm64: paravirt: redundant all-CPU watchdog loops cause
  O(N^2) resume storm
- [Low] arm64: paravirt: missing linux/types.h include in kvm_para.h and
  paravirt.h
--

commit 56bf184b14ecad8e15aafd3ac237615a26f64d7c
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST

This commit adds an arm64 asm/kvm_para.h and implements
kvm_check_and_clear_guest_paused() using the SMCCC PV_TIME_ST stolen-time
clock to reset guest stall detectors after host pauses.

> diff --git a/arch/arm64/include/asm/kvm_para.h b/arch/arm64/include/asm/k=
vm_para.h
> new file mode 100644
> index 0000000000000..68c6c2ec341ae
> --- /dev/null
> +++ b/arch/arm64/include/asm/kvm_para.h
> @@ -0,0 +1,32 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _ASM_ARM64_KVM_PARA_H
> +#define _ASM_ARM64_KVM_PARA_H
> +#define _ASM_GENERIC_KVM_PARA_H
> +
> +#include <uapi/asm-generic/kvm_para.h>

[Severity: Medium]
Does defining _ASM_GENERIC_KVM_PARA_H break compilation when a file includes
uapi/asm/kvm_para.h before asm/kvm_para.h or linux/kvm_para.h?

arch/arm64/include/uapi/asm/Kbuild still has generic-y +=3D kvm_para.h, whi=
ch
generates a wrapper containing #include <asm-generic/kvm_para.h>.  Because
-I$(srctree)/include precedes $(USERINCLUDE) in LINUXINCLUDE, including
uapi/asm/kvm_para.h first pulls in kernel-private include/asm-generic/kvm_p=
ara.h
and defines the four static inline stubs, causing redefinition errors when
arch/arm64/include/asm/kvm_para.h is included afterward.  Providing
arch/arm64/include/uapi/asm/kvm_para.h instead of generic-y +=3D kvm_para.h
(as x86, powerpc, s390, and loongarch do) avoids this.

> +
> +#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
> +bool kvm_check_and_clear_guest_paused(void);
> +#else
> +static inline bool kvm_check_and_clear_guest_paused(void)
> +{
> +	return false;
> +}
> +#endif

[Severity: Medium]
Should this (and the matching guards in arch/arm64/include/asm/paravirt.h
and arch/arm64/kernel/paravirt.c) check CONFIG_PARAVIRT instead of
CONFIG_PARAVIRT_TIME_ACCOUNTING?

paravirt.c, pv_time_init(), and para_steal_clock() are all compiled and
active under CONFIG_PARAVIRT alone.  arch/arm64/configs/defconfig selects
CONFIG_PARAVIRT via CONFIG_XEN=3Dy without enabling
CONFIG_PARAVIRT_TIME_ACCOUNTING, so default arm64 kernels silently compile
kvm_check_and_clear_guest_paused() out to the false stub even while
PV_TIME_ST is active.

> diff --git a/arch/arm64/include/asm/paravirt.h b/arch/arm64/include/asm/p=
aravirt.h
> index cb037e742372a..331dc61f8214b 100644
> --- a/arch/arm64/include/asm/paravirt.h
> +++ b/arch/arm64/include/asm/paravirt.h
> @@ -6,6 +6,13 @@
> =20
>  int __init pv_time_init(void);
> =20
> +#if IS_ENABLED(CONFIG_KUNIT) && defined(CONFIG_PARAVIRT_TIME_ACCOUNTING)
> +u64 arm64_pv_steal_thresh_ns(unsigned int thresh_sec);
> +bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
> +				u64 *last_steal, u64 *last_mono,
> +				u64 *accum_ns, bool *inited, u64 thresh_ns);
> +#endif

[Severity: Low]
Should arch/arm64/include/asm/paravirt.h and
arch/arm64/include/asm/kvm_para.h include linux/types.h?

Both headers now use bool (and paravirt.h uses u64), while kvm_para.h only
includes uapi/asm-generic/kvm_para.h, so a translation unit that includes
either header before linux/types.h will fail to compile.

> diff --git a/arch/arm64/kernel/paravirt.c b/arch/arm64/kernel/paravirt.c
> index ef77fcab7f61a..7fec876b9c37a 100644
> --- a/arch/arm64/kernel/paravirt.c
> +++ b/arch/arm64/kernel/paravirt.c

[ ... ]

> @@ -78,6 +93,10 @@ static int stolen_time_cpu_down_prepare(unsigned int c=
pu)
>  	kaddr =3D rcu_replace_pointer(reg->kaddr, NULL, true);
>  	synchronize_rcu();
>  	memunmap(kaddr);
> +#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
> +	this_cpu_write(pv_pause_accum_ns, 0);
> +	this_cpu_write(pv_steal_inited, false);
> +#endif
> =20
>  	return 0;
>  }

[Severity: Medium]
Can CPU hotplug ordering and the unlocked reset here poison the per-CPU
pause tracking state with a synthetic zero baseline?

pv_time_init_stolen_time() registers at CPUHP_AP_ONLINE_DYN, which comes
online after CPUHP_AP_WATCHDOG_ONLINE, CPUHP_AP_WORKQUEUE_ONLINE, and
CPUHP_AP_RCUTREE_ONLINE (and tears down before them).  During secondary CPU
bringup or CPU offline, reg->kaddr is NULL while stall detectors are already
active on that CPU:

  CPU bringup / offline (reg->kaddr =3D=3D NULL)
    <hardirq: watchdog_timer_fn()>
      kvm_check_and_clear_guest_paused()
        para_steal_clock() -> 0
        arm64_pv_steal_check_pause()  <-- sets pv_last_steal_ns =3D 0,
                                          pv_steal_inited =3D true
  stolen_time_cpu_online()
    rcu_assign_pointer(reg->kaddr, kaddr)
    <hardirq: watchdog_timer_fn()>
      para_steal_clock() -> cumulative stolen_time
      arm64_pv_steal_check_pause()  <-- dt_steal =3D cumulative stolen_time

Because stolen_time_cpu_online() does not reset pv_steal_inited, the first
check after reg->kaddr is mapped treats the vCPU's full cumulative stolen
time since boot as a single delta and triggers a spurious system-wide
watchdog reset.

In addition, stolen_time_cpu_down_prepare() writes pv_pause_accum_ns and
pv_steal_inited with IRQs enabled, so an interrupt between the two writes
sees torn state, and the early return when !reg->kaddr skips resetting them.

[ ... ]

> +VISIBLE_IF_KUNIT bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_=
mono,
> +						 u64 *last_steal,
> +						 u64 *last_mono,
> +						 u64 *accum_ns,
> +						 bool *inited, u64 thresh_ns)
> +{
> +	u64 dt_steal, dt_mono, dt_run, accum;
> +
> +	if (!*inited || now_steal < *last_steal || now_mono < *last_mono) {
> +		*last_steal =3D now_steal;
> +		*last_mono =3D now_mono;
> +		*accum_ns =3D 0;
> +		*inited =3D true;
> +		return false;
> +	}

[Severity: Medium]
Does lazy initialization of pv_steal_inited miss the first host pause on
CPUs that are not polled by the softlockup watchdog?

stolen_time_cpu_online() does not capture an initial baseline, so on
nohz_full CPUs (excluded from watchdog_cpumask) or kernels with softlockup
detection disabled, the first call to kvm_check_and_clear_guest_paused()
comes from check_cpu_stall() or wq_watchdog_timer_fn() after a pause has
already exceeded the stall timeout.  Because !*inited unconditionally retur=
ns
false, that first false-positive stall warning still fires.

> +
> +	dt_steal =3D now_steal - *last_steal;
> +	dt_mono =3D now_mono - *last_mono;
> +	dt_run =3D (dt_mono > dt_steal) ? (dt_mono - dt_steal) : 0;
> +	*last_steal =3D now_steal;
> +	*last_mono =3D now_mono;
> +
> +	accum =3D (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
> +	accum +=3D dt_steal;
> +	if (accum >=3D thresh_ns) {
> +		*accum_ns =3D 0;
> +		return true;
> +	}

[Severity: High]
Can sustained steal above 50% on a single vCPU repeatedly trip
accum >=3D thresh_ns and mask genuine stalls across the entire guest?

Whenever steal exceeds 50% of wall time (for example under 2.5x host
overcommit), dt_steal > dt_run on every watchdog polling interval, so accum
grows monotonically and crosses thresh_ns repeatedly even though the guest
is continuously running.  Each trigger calls touch_all_softlockup_watchdogs=
(),
wq_watchdog_touch() for every online CPU, rcu_cpu_stall_reset(),
reset_hung_task_detector(), and clocksource_touch_watchdog(), permanently
suppressing real softlockup, workqueue, RCU, and hung-task warnings even on
healthy vCPUs.

[ ... ]

> +bool kvm_check_and_clear_guest_paused(void)
> +{
> +	u64 now_steal, now_mono, thresh_ns;
> +	unsigned int thresh_sec =3D 10;
> +	unsigned long flags;
> +	bool paused;
> +	int cpu;
> +
> +	if (!static_branch_unlikely(&paravirt_steal_enabled))
> +		return false;
> +
> +#ifdef CONFIG_LOCKUP_DETECTOR
> +	thresh_sec =3D READ_ONCE(watchdog_thresh);
> +#endif
> +	thresh_ns =3D arm64_pv_steal_thresh_ns(thresh_sec);

[Severity: Medium]
Does assigning signed watchdog_thresh directly to unsigned int thresh_sec
misbehave when watchdog_thresh is 0 or negative?

Setting kernel.watchdog_thresh to 0 via sysctl (the supported way to suspend
lockup detectors while RCU and workqueue stall detectors stay active) drops
the pause threshold from 4s to the 1s floor.  A negative watchdog_thresh=3D
boot parameter, which watchdog_thresh_setup() accepts without clamping,
wraps to near UINT_MAX (~54 years) and disables pause detection.  Reading
watchdog_thresh into a signed int and only overriding thresh_sec when it is
greater than 0 avoids both.

> +
> +	local_irq_save(flags);
> +	cpu =3D smp_processor_id();
> +	now_mono =3D ktime_get_mono_fast_ns();
> +	now_steal =3D para_steal_clock(cpu);

[Severity: Medium]
Should this call paravirt_steal_clock(cpu) instead of para_steal_clock(cpu)?

On Xen arm64 guests, xen_time_setup_guest() enables paravirt_steal_enabled
and wires pv_steal_clock to xen_steal_clock() without mapping
stolen_time_region.  Calling the SMCCC-specific para_steal_clock() directly
always reads 0 from the unmapped region, so Xen guests take the slow path on
every stall check and never detect pauses.

> +	paused =3D arm64_pv_steal_check_pause(now_steal, now_mono,
> +					    this_cpu_ptr(&pv_last_steal_ns),
> +					    this_cpu_ptr(&pv_last_mono_ns),
> +					    this_cpu_ptr(&pv_pause_accum_ns),
> +					    this_cpu_ptr(&pv_steal_inited),
> +					    thresh_ns);

[Severity: High]
Can PV_TIME_ST detect QMP stop, SIGSTOP, or live migration pauses?

KVM/arm64 populates PV_TIME_ST exclusively from deltas of the host vCPU
thread's current->sched_info.run_delay in kvm_update_stolen_time().  Because
sched_info_depart() only accounts run_delay while task_is_running(t) is
true, stolen_time does not advance while host vCPU threads are stopped
(SIGSTOP, cgroup freeze) or blocked in userspace (QMP stop, live migration).
On resume, dt_steal is near zero while dt_mono jumps by the pause duration,
so arm64_pv_steal_check_pause() decays accum to 0 and returns false, leaving
false-positive stall warnings unmitigated.

> +	if (paused) {
> +		int c;
> +
> +		touch_softlockup_watchdog_sync();
> +		touch_all_softlockup_watchdogs();
> +		for_each_online_cpu(c)
> +			wq_watchdog_touch(c);

[Severity: Medium]
Can wq_watchdog_touch() record stale pre-pause jiffies on resume and still
let a false-positive workqueue lockup fire?

After a pause longer than wq_watchdog_thresh (default 30s),
ktime_get_mono_fast_ns() and para_steal_clock() reflect the jump
immediately, whereas jiffies keeps its pre-pause value until
tick_do_update_jiffies64() runs on tick_do_timer_cpu.  If watchdog_timer_fn=
()
runs first, it consumes the steal delta while wq_watchdog_touch() writes the
stale jiffies directly into wq_watchdog_touched_cpu; once jiffies advances,
wq_watchdog_timer_fn() sees no steal delta left and reports a workqueue
lockup.

> +		clocksource_touch_watchdog();
> +		rcu_cpu_stall_reset();
> +		reset_hung_task_detector();
> +		touch_nmi_watchdog();
> +	}

[Severity: Medium]
Do the all-CPU loops inside if (paused) cause O(N^2) remote per-CPU
cacheline writes under local_irq_save() when a multi-vCPU guest resumes?

watchdog_timer_fn() calls kvm_check_and_clear_guest_paused() independently
on every online vCPU, so all N vCPUs enter this block concurrently on resume
or overcommit.  Each vCPU calls touch_all_softlockup_watchdogs(), which
already iterates watchdog_allowed_mask and calls wq_watchdog_touch(cpu), and
then runs a second for_each_online_cpu() loop calling wq_watchdog_touch()
again, dirtying every other CPU's watchdog_report_ts and
wq_watchdog_touched_cpu cachelines while IRQs are disabled.  By comparison,
x86 pvclock_touch_watchdogs() only touches local softlockup state via
touch_softlockup_watchdog_sync().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228055646.1362=
6-1-xiehongyu1@kylinos.cn?part=3D2
