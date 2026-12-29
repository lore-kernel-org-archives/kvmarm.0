Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527056;
	b=ebietOvkuDEfPLk5+TmCVcb89eYEvXtd1qDCo98PW6OZ6npVCFfLVhDLwaVp1vZXUnCg
	 x4RM04AqGzyVa8j1wFIgeVzhzrXazJV6nGAumFI+S/sCaUyMzTUAobeJs10d7yLNTJoQw
	 HX2TZtmZKlUMLR99my8abT+aFTLyZCYGcUvC8bEK/UiXb7qNwnagpwIyOyUcgrVxv0E/J
	 FOq3n+6izNklXxewwFgEWRD3rpOFXt3Zsgg5icjqd5k/cRxfHGqHHNfAf3RD7pVxnBfQ+
	 xfo4fGfUHm2aJMuqdwJLH/dU6vuND9X1bJihAdWj1V25OcbMtZYu/OvwGCCSdhVXCJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527056;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N07fQl87J9hhD2382vTCgAXTP45akdrcre/tfKB11QE=;
	b=vbD+1nnl8zcDQ0/czeCo8d8m46RCIdZZ9+G0p9JDS0NbvvKiQvThwTyO6gT1keyY6/EA
	 WgsBE4axqIZxoB11DdFTnByC+QdAcnjb0ybkY/DyqPNa9EDxM+4BIYP7bQeds4MzlixBU
	 PZ6hbh6qwGB40gNMlIUOyNwlHKS142JTZqwtJjpqzn9h3NGnzbfrdFMK0x7iuwqp6CMGO
	 i3dlB48crEuAjqkRYMMy0viHibLzuB+zWDWFk09FKlcHeKEbjs3SdS1PDPnLAUVOfL8cX
	 QN3tg0cRB+GQIZze1kJqeYpQ2SrmHLshkBfD0zgody8+I0Z0e7GN5LaQLpl41LyBPGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olt8uI9p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F59606A31F;
	Tue, 29 Dec 2026 06:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=olt8uI9p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4E721F000D9;
	Tue, 29 Dec 2026 06:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798527056;
	bh=N07fQl87J9hhD2382vTCgAXTP45akdrcre/tfKB11QE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=olt8uI9pykLN7KjfqKXEDcvL00U0RFtccABrGraz1Kil2ZTvoNyL2Lk+yyczjFKpf
	 CLVnEQSFPsg4RtPQi5SQlBHubxYLApxQvHdPRK3ny0M8s2qOZoGCTkSpN9zzV+R8wM
	 vA6fhKrUk73jyNCToAtHJhTPLHamIWg0WtvN6xJiprb6yvd3yNbLEWkNXwAENjFzX6
	 ts1PGi3T3MVg7oYRiVjDBMGr2EGaGlxx2+WLNtm2Qj66KxVkDEuwaKk5dDfHswX0l+
	 ETiQc2YqVJpHpGI+CAEZzWM8DhSoVD4Ot1wGpl9KntimaQH56mWC8EyLvs7cAkmIzm
	 m8NrqyR4orsSQ==
Message-ID: <sashiko-outbox-291214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/7] cpu/hotplug: add AP state transition stall
 timeout and backtrace diagnostics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229063607.31193-5-xiehongyu1@kylinos.cn>
References: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
 <20261229063607.31193-5-xiehongyu1@kylinos.cn>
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
Date: Tue, 29 Dec 2026 06:50:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cpu/hotplug: wait_for_ap_thread() timeout loop defeats
  khungtaskd
--

commit 8de6cd1e2b1388d6866275789739722296dbb2cf
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

cpu/hotplug: add AP state transition stall timeout and backtrace diagnostics

This commit adds a cpuhp_ap_timeout core parameter and updates
wait_for_ap_thread() to poll for completion with a timeout, logging the
stuck hotplug state and capturing task and CPU backtraces when an AP
stalls.

> diff --git a/kernel/cpu.c b/kernel/cpu.c
> index cb08b1784f544..0e0da5c4b41a5 100644
> --- a/kernel/cpu.c
> +++ b/kernel/cpu.c

[ ... ]

> +static unsigned int cpuhp_ap_timeout =3D 15;
> +core_param(cpuhp_ap_timeout, cpuhp_ap_timeout, uint, 0644);

[ ... ]

> +static inline void wait_for_ap_thread(unsigned int cpu,
> +				      struct cpuhp_cpu_state *st, bool bringup,
> +				      bool ap_thread)
>  {
>  	struct completion *done =3D bringup ? &st->done_up : &st->done_down;
> -	wait_for_completion(done);
> +	unsigned int bt_count =3D 0, task_dump_count =3D 0;
> +	ktime_t start =3D ktime_get();
> +
> +	for (;;) {
> +		unsigned long timeout_sec =3D READ_ONCE(cpuhp_ap_timeout);
> +		enum cpuhp_state state;
> +		u64 elapsed;
> +
> +		if (!timeout_sec) {
> +			wait_for_completion(done);
> +			return;
> +		}
> +
> +		timeout_sec =3D min_t(unsigned long, timeout_sec,
> +				    MAX_JIFFY_OFFSET / HZ);
> +		if (wait_for_completion_timeout(done,
> +						secs_to_jiffies(timeout_sec)))
> +			return;
> +
> +		elapsed =3D ktime_divns(ktime_sub(ktime_get(), start),
> +				      NSEC_PER_SEC);
> +		state =3D cpuhp_ap_stall_state(READ_ONCE(st->single),
> +					     READ_ONCE(st->active_state),
> +					     READ_ONCE(st->cb_state),
> +					     /* AP updates st->state with plain writes */
> +					     data_race(READ_ONCE(st->state)));
> +
> +		pr_emerg("cpuhp: CPU%u stuck in state %d (%s) during %s for %llus\n",
> +			 cpu, state, cpuhp_ap_stall_step_name(state),
> +			 bringup ? "bringup" : "teardown", elapsed);
> +		if (task_dump_count < 3) {
> +			struct task_struct *task;
> +
> +			task_dump_count++;
> +			if (ap_thread) {
> +				task =3D st->thread;
> +			} else {
> +				task =3D idle_thread_get(cpu);
> +				if (IS_ERR_OR_NULL(task))
> +					task =3D st->thread;
> +			}
> +			if (task)
> +				sched_show_task(task);
> +		}
> +		if (cpu_online(cpu) && bt_count < 3) {
> +			bt_count++;
> +			trigger_single_cpu_backtrace(cpu);
> +		}
> +	}
>  }

[Severity: Medium]
Can this unbounded wait_for_completion_timeout() loop prevent khungtaskd
from detecting a permanently stuck hotplug operation?

With the default 15-second cpuhp_ap_timeout, the control task wakes up,
logs, and sleeps again before hung_task_timeout_secs elapses.  Each wakeup
increments nvcsw, so task_is_hung() in kernel/hung_task.c resets
last_switch_time and never classifies the task as hung.

On systems with kernel.hung_task_panic enabled, this suppresses
panic/kdump recovery when no other task blocks on the held locks, such as
during cpuhp_invoke_ap_callback().

After task_dump_count and bt_count reach their cap of 3, the loop also
keeps waking up and emitting uncapped pr_emerg() messages.  Falling back
to wait_for_completion(done) once those attempts finish would stop the
console flooding and preserve khungtaskd detection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229063607.3119=
3-1-xiehongyu1@kylinos.cn?part=3D4
