Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458386;
	b=0GI2BsoBXLDAVwSVayDLj2Nq9OsPHxRNxlNn5R5iD8aG/W6YTmFooLs90PdNToVCMkD+
	 urd7aWOoyRpg2qRpbyYVHBdnGgeQMQttDWucmedL5F9RFoTNe/6Ww9dw74lSBD1+WBj5H
	 NdNXzdItl4WShjJJGJit+2318io7BWYUqBk5JEH4KZ2Xf+uIbnIjgGDHqkT2wGSR9Rq4s
	 johuUkjlabseObcTmCNMzcySd37RIxXZvS2b4wGkgEw+5W79V1+HkNOIuds9Bet2DqxG9
	 Qgr29XI+qm8MXUKrh22q5JELjBIOJUI0MpMEbuH0iZQFeFYvtKd6m+kNJs2O0gjecaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458386;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eBIb66KVgUGcP+1XSNMvU+1lvvvxwZjjSoCEO9tH6rw=;
	b=vQNwZwi3B2f+yAYyqKijnSzhGzIcmjhQObH8eqDpoD1WfSFKEaIo6U7NTneOwuChIfJt
	 IxcZ5DAezaUp5cOKTKFo/bD3Z+Tm9V7Ev9vsuTOUwviQGNUfq9YGvc1JCk7xLFkJdF8vV
	 naP8ocLJeaIJ+Kii6YqlEHsbfwHevS7jnOSuvsPWbHmO0flZfERLDNoG3FNyK3xnJT86u
	 eUTkIX09w5gwmJU/eL+sBQYPxOmZSaTHi8ujZscsfMqW0EnqizHoQ+3ZkIlpCRO3OiQ5z
	 rAaupqMYuGX+RQ8zvw19CAEjM9derkaLgyrWvdyEL40y41TFuyUOnUZ53B+X1918kLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oed9rYnz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1794A606A684;
	Mon, 28 Dec 2026 11:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oed9rYnz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D0C61F000D9;
	Mon, 28 Dec 2026 11:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458385;
	bh=eBIb66KVgUGcP+1XSNMvU+1lvvvxwZjjSoCEO9tH6rw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oed9rYnzPN/W2M7r6aH2/Oi91v5Zh9aDVL1vERlKl7tvWXAvwG7tvO+l5LGpbc5hQ
	 hkg3Yca8GySLI4xyuD1D0lsByyZEj02uFbe+C4cl+ibP4BSQKXg0TnSQ/PAIV2soO7
	 NV1wmJ+jcO1PTKKmfpNSBejXJJN+cGBcI2y+XUzHye5oQYh6P9ME6m3qZiK26qyrNN
	 B7RqOjpyFMsmJzU+BI3wSMYbsgfeiTcWL3qOCCrnuGQC2VPEV4JukPNkWCR3QDkQ3J
	 auZQcJhSbk085XqdJipytoYv3wn8VNHjR++VpsW4mK/LOPQ4Ek3UXkterQJw9b64Qv
	 liizED99qjEkw==
Message-ID: <sashiko-outbox-290333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/7] cpu/hotplug: add AP state transition stall
 timeout and backtrace diagnostics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228112309.71726-5-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-5-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 11:46:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] cpu/hotplug: wait_for_ap_thread() dumps parked kthread and
  burns bt_count
- [Low] cpu/hotplug: wait_for_ap_thread() elapsed time omits NMI
  backtrace wait
- [Low] cpu/hotplug: wait_for_ap_thread() clamps timeout above
  MAX_JIFFY_OFFSET
--

commit b15ad7011b7c1e9d58d12735b5828075a451d3da
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

cpu/hotplug: add AP state transition stall timeout and backtrace diagnostics

This commit adds a configurable cpuhp_ap_timeout core parameter and
replaces wait_for_completion() in wait_for_ap_thread() with a polling
timeout loop that logs the stalled state and dumps task and CPU
backtraces.

> diff --git a/kernel/cpu.c b/kernel/cpu.c
> index cb08b1784f544..f2aa690411fc7 100644
> --- a/kernel/cpu.c
> +++ b/kernel/cpu.c

[ ... ]

> @@ -266,10 +292,70 @@ static bool cpuhp_is_ap_state(enum cpuhp_state stat=
e)
>  	return state > CPUHP_BRINGUP_CPU && state !=3D CPUHP_TEARDOWN_CPU;
>  }

[ ... ]

> +static inline void wait_for_ap_thread(unsigned int cpu,
> +				      struct cpuhp_cpu_state *st, bool bringup)
>  {
>  	struct completion *done =3D bringup ? &st->done_up : &st->done_down;
> -	wait_for_completion(done);
> +	unsigned int bt_count =3D 0;
> +	u64 elapsed =3D 0;
> +
> +	for (;;) {
> +		unsigned int timeout_sec =3D READ_ONCE(cpuhp_ap_timeout);
> +		enum cpuhp_state state;
> +
> +		if (!timeout_sec) {
> +			wait_for_completion(done);
> +			return;
> +		}
> +
> +		timeout_sec =3D min_t(unsigned int, timeout_sec,
> +				    INT_MAX / HZ - 1);
> +		if (wait_for_completion_timeout(done,
> +						secs_to_jiffies(timeout_sec)))
> +			return;

[Severity: Low]
Can clamping timeout_sec to INT_MAX / HZ - 1 exceed MAX_JIFFY_OFFSET on
32-bit architectures?

On 32-bit systems where LONG_MAX equals INT_MAX, secs_to_jiffies()
approaches LONG_MAX with under two seconds of headroom.  If base->clk lags
jiffies due to an overdue timer, calc_wheel_index() sees a negative delta
and expires the timer immediately.

do_wait_for_common() then wakes and re-arms the timer repeatedly until
base->clk catches up.  Clamping timeout_sec to MAX_JIFFY_OFFSET / HZ
avoids this.

> +
> +		elapsed +=3D timeout_sec;
> +		state =3D cpuhp_ap_stall_state(READ_ONCE(st->single),
> +					     READ_ONCE(st->active_state),
> +					     READ_ONCE(st->cb_state),
> +					     /* AP updates st->state with plain writes */
> +					     data_race(READ_ONCE(st->state)));
> +
> +		pr_emerg("cpuhp: CPU%u stuck in state %d (%s) during %s for %llus\n",
> +			 cpu, state, cpuhp_ap_stall_step_name(state),
> +			 bringup ? "bringup" : "teardown", elapsed);

[Severity: Low]
Does accumulating elapsed +=3D timeout_sec under-report the stall duration
when trigger_single_cpu_backtrace() blocks?

If an online AP ignores NMIs, nmi_trigger_cpumask_backtrace() busy-waits
up to NMI_BT_TIMEOUT_SEC (10s) per attempt, omitting up to 30s from later
messages.  Measuring elapsed time with ktime_get(), as
cpuhp_wait_for_sync_state() does, would keep the duration accurate.

> +		if (bt_count < 3) {
> +			bt_count++;
> +			if (st->thread)
> +				sched_show_task(st->thread);
> +			if (cpu_online(cpu))
> +				trigger_single_cpu_backtrace(cpu);
> +		}
> +	}
>  }

[Severity: Medium]
Will this capture the stalled AP's stack during bringup_wait_for_ap_online()
or takedown_cpu()?

In bringup_wait_for_ap_online(), kthread_unpark(st->thread) runs only after
wait_for_ap_thread() returns, and architectures such as x86 and arm64 set
cpu_online(cpu) only after notify_cpu_starting() finishes.  In
takedown_cpu(), st->thread is already parked and cpu_online(cpu) is false.

On timeout in either path, the AP is running on its idle task
(idle_thread_get(cpu)), so sched_show_task(st->thread) dumps a parked
kthread instead of the active task and trigger_single_cpu_backtrace(cpu)
is skipped, leaving the stalled AP's stack uncaptured.

Separately, bt_count is incremented even when !cpu_online(cpu) skips
trigger_single_cpu_backtrace(cpu), so a slow early bringup can exhaust all
3 attempts before an NMI backtrace is ever tried.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228112309.7172=
6-1-xiehongyu1@kylinos.cn?part=3D4
