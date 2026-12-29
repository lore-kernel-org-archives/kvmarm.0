Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527191;
	b=J4eJzflC9gJs0QRYnKFZA5iagrUX5yTBXNZ+BTSA5BebpaGW6s5wWYi5Lw1fq4J2FRY7
	 hL+jciXg35kUdVVWhSmkvYr57bOP+6VlibJJQQU5N0CFKM6EIPZsWz8ahAKmn5w9Ix4dH
	 rUMMbUR1DB4LnKczbQksFq4YQwrujpLfLQe7UFlQqxQ2dB+7NeaI+vMJwy9qJighabqPg
	 cJGj5aHOl823QdBC18A0ON4qrr5tid4Rw0Z29Q57Ri+uYC+tcDK8BO31GbLQpJOewxKoV
	 tpMRXXoJk7XzWsE1xsBSqqSNC7epe5NXN3TD1av3Z6SYSr9M0m8UAM3lFyoG5bem4mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=srgU1NSsdVSoj/r7pfl1D5z8jdVj7mpjWKZMnjQYk3k=;
	b=uEDm03tAfldgykWYBcViUvXzAQHCZJQLqcEG0Ng4GTT4SFiQ0plO9tY+1TplE0lEeqWO
	 zcZ9304Z9CeZOq8A24fcogVkD4vo3MWE5n6aPNciSHz5DtAEN8H4aSNHQebN1Mjnslbud
	 0Mj1pVp22KodtOs5PEZdk4Duipoh8YujtRQZ9tgzDditpzZ+N8EEJaBnulJdZXTU48zpJ
	 YUvsrjujCaZwK7/x0dJzQ0YSdGB2PDBmUDqGk2rPIGoQcHSR6fKnJKGAUs8I3QnRW7vy+
	 0nFa7kzzFMPhUNbkTZiMFUTcyymWJ7NtD9jzDyqsH68DkvG05OTpFbJSXOk9UVebnWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxgWMZoc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A69606A682;
	Tue, 29 Dec 2026 06:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxgWMZoc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1904E1F000D9;
	Tue, 29 Dec 2026 06:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798527190;
	bh=srgU1NSsdVSoj/r7pfl1D5z8jdVj7mpjWKZMnjQYk3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RxgWMZocpGrn/2u+7nSleX3JK/WEAHy5FEJWNAEvLT/NNN0JjWz5NlLht0WNMAJZF
	 Er5Waztpq1iiieApbn3RLhhvbSm42PLr6QMAHKaweU/AaMqdE0w/6SNcLfK2mvQxkz
	 jC79yuKcgXKv3BrdZ3du4Jqp39+ghaVu/iHnoiNftQ2RHG0wNR0FAtZDzWbFFBPC3q
	 5LqJ5ZFUuCWM3Y1Y6Ck1WzREaDjfUXngyBgZeICBEN6mYYaW36RzvhtG2PmMaDm4fs
	 yJnjksSP7yK21pluo9zBYQCykwifJ+yr5OQtzJzDPhX4ImqXrQ697QpO1ZtTDC95Kx
	 5QJWZZOSkrSHQ==
Message-ID: <sashiko-outbox-291216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/7] watchdog: add touch budget limit to detect
 touch_nmi_watchdog() livelocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229063607.31193-2-xiehongyu1@kylinos.cn>
References: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
 <20261229063607.31193-2-xiehongyu1@kylinos.cn>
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
Date: Tue, 29 Dec 2026 06:53:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] watchdog: double-counted misses collapse touch budget in
  buddy mode
- [Low] watchdog: stack-local budget_exhausted lost across buddy check
  ticks
--

commit 6479acc61d5f7df222e55a2eb00e216289d16e53
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add touch budget limit to detect touch_nmi_watchdog() livelocks

This commit adds a configurable per-CPU touch_nmi_watchdog() exemption budg=
et
via the watchdog_touch_budget sysctl and boot parameter so loops that
repeatedly pet the watchdog with interrupts disabled cannot suppress
hardlockup detection indefinitely.

> diff --git a/kernel/watchdog.c b/kernel/watchdog.c
> index b755642605624..8c668024235bf 100644
> --- a/kernel/watchdog.c
> +++ b/kernel/watchdog.c

[ ... ]

> +static bool watchdog_hardlockup_consume_touch(unsigned int cpu,
> +					      bool *budget_exhausted,
> +					      unsigned int *exhausted_budget)
> +{

[ ... ]

> +	if (!advanced && limit && !in_debugger && missed) {
> +		if (effective_consec > UINT_MAX - missed)
> +			effective_consec =3D UINT_MAX;
> +		else
> +			effective_consec +=3D missed;
> +	}
> +
> +	if (watchdog_touch_budget_allow(advanced, &effective_consec, limit,
> +					in_debugger)) {
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu),
> +			   effective_consec);
> +		if (advanced)
> +			WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu),
> +				   false);
> +		watchdog_hardlockup_update_reset_hrint(cpu, hrint);
> +		return true;
> +	}
> +
> +	/*
> +	 * Report budget exhaustion only if at least one touch exemption was
> +	 * granted prior to rejection, and let is_hardlockup() advance
> +	 * hrtimer_interrupts_missed at its normal cadence so buddy mode stays
> +	 * monotonic and preserves full watchdog_thresh intervals.
> +	 */
> +	if (consec > 0) {
> +		*budget_exhausted =3D true;
> +		*exhausted_budget =3D budget;
> +	}
> +	return false;
> +}

[Severity: Medium]
Can adding missed to effective_consec while leaving hrtimer_interrupts_miss=
ed
untouched on rejection double-count the same missed checks in buddy mode?

With watchdog_hardlockup_miss_thresh =3D 3 and budget =3D 1 (limit =3D 3), =
touching
on check 1, skipping checks 2 and 3 (missed =3D 2), and touching on check 4
gives effective_consec =3D 3 and rejects the touch.  is_hardlockup() then
increments missed to 3 and declares a hardlockup on check 4 instead of 6.

Checks 2 and 3 are counted both to exhaust the touch budget and to satisfy
is_hardlockup(), shortening the configured budget by up to
watchdog_hardlockup_miss_thresh - 1 sample periods and triggering premature
hardlockup reports or panics when hardlockup_panic is set.

[ ... ]

>  void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
>  {
>  	int hardlockup_all_cpu_backtrace;
> +	bool budget_exhausted =3D false;
> +	unsigned int exhausted_budget =3D 0;
>  	unsigned int this_cpu;
> +	unsigned long check_flags;
>  	unsigned long flags;

[ ... ]

> @@ -225,10 +407,16 @@ void watchdog_hardlockup_check(unsigned int cpu, st=
ruct pt_regs *regs)
>  	 * then this is a good indication the cpu is stuck
>  	 */
>  	if (!is_hardlockup(cpu)) {
> -		per_cpu(watchdog_hardlockup_warned, cpu) =3D false;
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), false);
> +		watchdog_hardlockup_check_unlock_irqrestore(cpu, check_flags);
>  		return;
>  	}

[ ... ]

> @@ -267,6 +455,9 @@ void watchdog_hardlockup_check(unsigned int cpu, stru=
ct pt_regs *regs)
>  	 * get the message about the lockup out.
>  	 */
>  	this_cpu =3D smp_processor_id();
> +	if (budget_exhausted)
> +		pr_emerg("CPU%u: Watchdog touch budget (%u) exhausted on cpu %u\n",
> +			 this_cpu, exhausted_budget, cpu);
>  	pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n", this_cpu, =
cpu);

[Severity: Low]
Can budget_exhausted be lost across intermediate buddy checks before
is_hardlockup() returns true?

budget_exhausted and exhausted_budget are local to
watchdog_hardlockup_check().  In buddy mode, if a touch is rejected while
hrtimer_interrupts_missed % watchdog_hardlockup_miss_thresh is non-zero,
is_hardlockup() returns false and the early return discards the flag.

If no new touch arrives before the check where is_hardlockup() fires, the
budget exhaustion pr_emerg() message is silently omitted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229063607.3119=
3-1-xiehongyu1@kylinos.cn?part=3D1
