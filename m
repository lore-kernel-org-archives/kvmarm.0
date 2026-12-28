Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499310;
	b=V8X2I5L+8x541flWZ04IUnAF5ur7GtFLi35G76qgKf+rDKRvok2xKX+UB7fEuryJgYFU
	 3twDl6srFQXoaVH6s7u//fmjRr9AvGW0IOX+ZEEHEdwJXljyGCVdW58JZ/f4BFMC5hPWK
	 N+QkMXfjbhdvloU3jx72N/V+SGDHp8z9i+9xFdbkoJdkZTao8nSRoCqZrshIWx1vw2X0U
	 K1uGtKd3oPI21jDQxX3Z2nBsaN7HlLZlQ7g3e+nJ3zXL64RQBGu2zzmMYTnrwhzD+q1O2
	 G5kIKfSCVg9w7t+8iiH8pnQZb6HiceEUPn3vu5XqoWa4CO/a+HfXauR0TSGNMZgjWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j7oocua5HoK0LeKnQrm313RE2uvLvA0BAc5Tj7uCObE=;
	b=DpLzoo7Qjt4eJAY5rVjGIB8nC3mjgprkp0HX4YgyinWocrN+/U5lntVsw/qrbjCbCCkM
	 hOsuxK2o8AaGraoSKlBVDNYPHOQt4Ab+9aArZMP0sEEqxlcPCwrkRBC/CTx5EVvoVOzaL
	 N8/MVid5Ym5JDsmPgS9+wqUuE5ug+qpfFFQ1DL27JVOc4KAYlneBEKiezL3zw5CAXeskg
	 LA9JOwl0L8Pei8P3GL8N/Ww2Q8W7NwZEkpv6Jtx0Bzf+i/d2CPjbMdtPQEYzeH+mQqoxM
	 UoNl4N0210YyE/AmnX8su9yEGWtZpJg73/dvNHanp+Z+5Rfhds2nv3PEaeXdxTbJSIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i3CQ1QY/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B19D606A31F;
	Mon, 28 Dec 2026 23:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3CQ1QY/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BD951F000D9;
	Mon, 28 Dec 2026 23:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499310;
	bh=j7oocua5HoK0LeKnQrm313RE2uvLvA0BAc5Tj7uCObE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i3CQ1QY/Qr/3GwEdurBx6SwYbFAmdCqkogt/JGCPPiivmCCAbYiJQKHuofWInpCaP
	 8h6SMhzVnh6MrfTd6wnzii1NlbQtcHTgzjFumZLiKjzrvllhYmjfmY8NZfFydRcplU
	 eTt3vyM5ZocQtylArmkvc3C9Uk+44uNkpnDn+1IVk2PNOt52wuX+igpE01y+QJjhVQ
	 YIG8c8Gqw7/GILfi/91OShGcyuWRXYgYQo7XxEYx33/et3d8M0m4yj35nGosSXdrNa
	 Udq5Ivn4dDYT45lUTmMiIOw1+u3lm27gdCdYEMKn/uGNwFExrAPW/09RReRGJ3UQCN
	 4Ou5e97DeHoEw==
Message-ID: <sashiko-outbox-290979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/7] cpu/hotplug: add AP state transition stall
 timeout and backtrace diagnostics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228225512.92926-5-xiehongyu1@kylinos.cn>
References: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
 <20261228225512.92926-5-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 23:08:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cpu/hotplug: wait_for_ap_thread() dumps parked thread instead of
  AP idle task
--

commit fa0e9de5e75e152dade85dfd53fb9f9699b0a702
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

cpu/hotplug: add AP state transition stall timeout and backtrace diagnostics

This commit adds a cpuhp_ap_timeout parameter and updates
wait_for_ap_thread() to periodically log the stuck cpuhp state and dump
task stacks or trigger a single-CPU backtrace when an AP stalls during
hotplug bringup or teardown.

> diff --git a/kernel/cpu.c b/kernel/cpu.c
> index cb08b1784f544..4a62856decc3d 100644
> --- a/kernel/cpu.c
> +++ b/kernel/cpu.c

[ ... ]

> @@ -266,10 +292,81 @@ static bool cpuhp_is_ap_state(enum cpuhp_state stat=
e)

[ ... ]

> +static inline void wait_for_ap_thread(unsigned int cpu,
> +				      struct cpuhp_cpu_state *st, bool bringup)

[ ... ]

> +		if (cpu_online(cpu)) {
> +			if (bt_count < 3) {
> +				bt_count++;
> +				if (st->thread)
> +					sched_show_task(st->thread);
> +				trigger_single_cpu_backtrace(cpu);
> +			}
> +		} else if (task_dump_count < 3) {
> +			struct task_struct *idle =3D idle_thread_get(cpu);
> +
> +			task_dump_count++;
> +			if (idle && !IS_ERR(idle))
> +				sched_show_task(idle);
> +			else if (st->thread)
> +				sched_show_task(st->thread);
> +		}

[Severity: Low]
Can this dump the parked cpuhp thread instead of the stalled AP idle task?

During bringup_wait_for_ap_online(), st->thread stays parked until after
wait_for_ap_thread() returns, while the AP runs on its idle task.  Startup
code such as arm64 secondary_start_kernel() calls set_cpu_online(cpu, true)
before unmasking interrupts and reaching cpuhp_online_idle().

If the AP stalls in that window, cpu_online(cpu) is already true, so this
dumps the parked st->thread rather than idle_thread_get(cpu).  Without
NMI backtrace support, trigger_single_cpu_backtrace(cpu) also fails to
capture the AP stack, leaving the stuck idle task undumped.

Choosing between st->thread and idle_thread_get(cpu) based on
st->state < CPUHP_AP_ONLINE_IDLE (or a caller flag) instead of
cpu_online(cpu) would dump the active task.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228225512.9292=
6-1-xiehongyu1@kylinos.cn?part=3D4
