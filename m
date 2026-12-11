Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014734;
	b=bS1q1tYPTegWupPL+t4QgvitOjf51UjP+vvKMk++uCr/R7JDUTAaSplDSJ9aWgHC2Ld0
	 SSIUa0093bvc8fzCCzEk19OLoQdLELAoaqLlHvnoVwAyj3fzIeUn+Dwzm1qfjjobMqFjd
	 zXCkPijIMu1Juk8jXSRzVh3tTU+4/JXMMwtWjGJfpROiSukg+QLXYI++AfgIIW6d0JvnZ
	 2om2XBDRU5UO6rpERM6fz+dCBdx55euCRDzspn6lMKA40QlqmzuzgUx+kQIwNurulJ/mW
	 TZrVudAaaHMFZf5Es/FZTyQ8Hb0efqL8rP3SLNJLjaqB5rzSklQwzRDUlVXSaFIX/Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014734;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2tlKy7dL3A221Yy/CdqFlqoOJ4tG1yyJTmYTs6T57m8=;
	b=eOVmJmQ/QM+hv9tikA9knlbqYObC+cusnwuLi92hBbSbaHz48gLFdXCppEXptfJcVlsc
	 DWGwCdOEFll6wmNeZVvmWso2xzvLvVOUq4wz0RQ3h2Rz4AqhU94WOSqB4aVlC9KIxeO2L
	 Nv+vSQyDmIvktsRHApju3mKapVOXtkZBbfq2iiXGL7UKuEIzO9RToORdnytwBFrOR6d+T
	 J3XcWlnaakunHSYADMcoEwXMtRwBc7of+cUgjzFoTBY0CbsKrXjMXnOFLy8ZOgwWrW5Dc
	 0sX/SIHW2KaJt/lzTdiPl17FuNyyEGgquUoTcXW+Kg66J13kh/zFlysMxB78Ht2TEfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ex06/yL4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BAA606A31A;
	Fri, 11 Dec 2026 18:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ex06/yL4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22BFF1F01562;
	Fri, 11 Dec 2026 18:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014734;
	bh=2tlKy7dL3A221Yy/CdqFlqoOJ4tG1yyJTmYTs6T57m8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ex06/yL42PkEJonlZKkulkwzFcAxVPFtDyaLiJA081waX0Yc+oecS47wDu3ux5doO
	 qAr0gfOpGmFy+Jd88JhTtcirtDoWsMpCIK8pobH2uI9SnwyVHjcLnfVZDJ4LFFJQwo
	 SpEMdJFqcVtOAzIbXUyo65ZrnwcLwFjXXeohaIYg9wmLjPYG5bnqjOoZybXKHY5/fB
	 naxp6rYq2fmR6MOnj+M6emWHg+Dmuh/N41selE1+e9JJdWWsfKJOs1qcJIS3u63cTz
	 w1wyEqvX5qaaiq1su7FaEkqhAATyAszbndW+ER97UKGQIDotDfaIJ4NHbBnKQRPIiw
	 /H6A4aTJYmiDA==
Message-ID: <sashiko-outbox-264313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 17/31] perf: Add perf_pmu_resched_update()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-18-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-18-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 18:45:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: perf_pmu_resched_update() omits ctx_time_freeze()
  before __ctx_resched()
- [Low] perf: perf_pmu_resched_update() duplicates perf_pmu_resched()
--

commit b7aff5b86b319d3280dca014bacd072bc10be5c5
Author: Colton Lewis <coltonlewis@google.com>

perf: Add perf_pmu_resched_update()

This commit refactors ctx_resched() into __ctx_resched() to accept an
optional callback and adds perf_pmu_resched_update() to run that callback on
the current CPU while events for a PMU are scheduled out.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 4ab3919ac78e9..c8d78cc64e697 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -3065,6 +3069,41 @@ static void ctx_resched(struct perf_cpu_context *c=
puctx,

[ ... ]

> +void perf_pmu_resched_update(struct pmu *pmu, void (*update)(struct pmu =
*, void *), void *data)
> +{
> +	struct perf_cpu_context *cpuctx;
> +	struct perf_event_context *task_ctx;
> +	unsigned long flags;
> +
> +	local_irq_save(flags);
> +	cpuctx =3D this_cpu_ptr(&perf_cpu_context);
> +	task_ctx =3D cpuctx->task_ctx;
> +	perf_ctx_lock(cpuctx, task_ctx);
> +	__ctx_resched(cpuctx, task_ctx, pmu, EVENT_ALL | EVENT_CPU, update, dat=
a);
> +	perf_ctx_unlock(cpuctx, task_ctx);
> +	local_irq_restore(flags);
> +}

[Severity: Medium]
Should perf_pmu_resched_update() call ctx_time_freeze() on &cpuctx->ctx and
task_ctx before __ctx_resched()?

Without EVENT_FROZEN set, ctx_sched_out() clears EVENT_TIME and cgroup
info->active even though unrelated PMUs remain active.  When
perf_event_sched_in() later runs ctx_sched_in(), it sees EVENT_TIME cleared
and restarts timestamps without advancing them, permanently dropping elapsed
time across ctx_sched_out(), update(), and ctx_sched_in() for all events in
both contexts.

During that same window, a lockless NMI reader in perf_event_time_now() on =
an
unrelated still-active PMU sees EVENT_TIME cleared and reads stale stopped
time.

Calling ctx_time_freeze() on &cpuctx->ctx and (when non-NULL) task_ctx right
after perf_ctx_lock(), as introduced by 5d95a2af973d ("perf: Add context ti=
me
freeze"), preserves EVENT_TIME across __ctx_resched(), and perf_ctx_unlock()
clears EVENT_FROZEN on exit.

> +EXPORT_SYMBOL_GPL(perf_pmu_resched_update);
> +
>  void perf_pmu_resched(struct pmu *pmu)
>  {
>  	struct perf_cpu_context *cpuctx =3D this_cpu_ptr(&perf_cpu_context);

[Severity: Low]
Can perf_pmu_resched() delegate to perf_pmu_resched_update(pmu, NULL, NULL)?
Both perform the same cpuctx/task_ctx lock and EVENT_ALL | EVENT_CPU
reschedule, and delegating removes the duplication while unifying their
IRQ-handling contract (the sole caller of perf_pmu_resched(),
update_tfa_sched(), already runs with IRQs disabled via on_each_cpu()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D17
