Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438332;
	b=sAlLqY0SfG0wkYQwanuWtphFQS7dG+3trb1UCvFNgva375M6/JD+bumV1gxyuS6VgswW
	 vsSNO1VijRfWuqSps/dMKjZ2dpxk9SgCZ9hyYP+AbiVHcew/3oBvLIWk4oRQDjNZTwL5W
	 DkCT2lb/4CwobsG4dAAL2jrPl/uuN8qh37tMwKZE1wSEKjzPsB7pfhwN3seyHX2mLufVb
	 9c7PXffe2mZXiaMxgHh+iSMXHIgZRAQsC0eDgBbUBE66srfoiErPqIt7FxLVKgaTJqQwk
	 84k+xMf40YSxXMZ0Jx72i8P6OdzCRkfhxpmp4cLk0M4A5f6Y+3ASAYzKByLjllh0rVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ckKH1yPSBAsGFNDedoUsfi8cs+sAC49gevh/4B0DCBE=;
	b=YxUyeMKOHlR9M0haOCjWBf7s1P6eDJPz3gSeDKdAHb/LRemf1Y/NVK1xVWO934yw4ohE
	 KYYRs4eX5VEaV4aa00q9NKCNBqAJQac4QApLK49GUdfUg4hJ4SZgDgSkXHsuD1jeb72/L
	 KJY7YS2PsSqjsCAMhzjihmapnN3Am/68VYmMI6s3J7QxNlIWpJ/ltzeNp1CUi55se6cz/
	 GcHc8tLpiHv07ikZ9/aGjy0JDr/z4bmraBZ+56/dAsUOtnatBmnT5JWtZyLKqdeKrML9c
	 QyD7L1rESTs0NGt0KhjGX0gJZWf45hdLGhxx+V9FpUGbDuUGtc4CcPCRz9JOS4fpIPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvVTGIwt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4020B606A31F;
	Mon, 28 Dec 2026 06:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvVTGIwt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B90D1F000D9;
	Mon, 28 Dec 2026 06:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438331;
	bh=ckKH1yPSBAsGFNDedoUsfi8cs+sAC49gevh/4B0DCBE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mvVTGIwtjTLCi2BiebuF+wrTsvArfHxK/mJ8jgG8ccqGbgDSgB1ckaffJUXMJAEEb
	 ujy818APMcZkIkvPfCt+UYDqBm06ESOq4ozi6bZm6MJ8fHBigsryS4f20U2LSRNpdq
	 LLe0qEB3arnTD8ggGyrwSQBB5LucfKaAhAQmq3VZD9M5Q8uTihS3UQ7fB7bFnZ6I8r
	 9vdTF5Ri/7q7Jz9DdxrhfdyC3las/9LlxjXoFbP9FXZXUpyU5hUXbctQYCLduXHs5Z
	 56Po1HcRz+qzkR/nJ5JIYcfP8YLXc9Cheg7BbtIaE4VuDn7u8dhq1Orvt2xCk1Gctp
	 nEENWqEfsJcvA==
Message-ID: <sashiko-outbox-290050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] watchdog: add WDOG_STOP_ON_PANIC support and wire
 up sbsa_gwdt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228055646.13626-4-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228055646.13626-4-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 06:12:10 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] watchdog: stop_on_panic=3D1 calls unsafe ops->stop() in atomic
  panic context
- [Medium] watchdog: panic_nb registered at priority 0 behind slow panic
  notifiers
- [Low] watchdog: stop_on_panic accepts out-of-range ints as
  force-enable
- [Low] watchdog: sbsa_gwdt_probe() logs local param instead of
  effective panic flag
- [Low] watchdog: unlocked WDOG_HW_RUNNING check in
  watchdog_handle_panic_device()
- [Low] watchdog: watchdog_handle_panic_device() clobbers driver-set
  WDOG_HW_RUNNING
- [Low] watchdog: document atomic/locking contract for
  watchdog_stop_on_panic()
--

commit d145337bf6adffada0ae2da5669a1cafb882b2e7
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt

This commit adds a WDOG_STOP_ON_PANIC status flag, a
watchdog_stop_on_panic() helper, a global watchdog.stop_on_panic module
parameter, and an atomic panic notifier hook in watchdog_core to stop
running hardware watchdogs on panic.  It also adds a
sbsa_gwdt.stop_on_panic module parameter to opt ARM SBSA GWDT into
stopping on panic and documents both parameters.

> diff --git a/drivers/watchdog/sbsa_gwdt.c b/drivers/watchdog/sbsa_gwdt.c
> index b91f4c3727831..c0a9ac8c29f2e 100644
> --- a/drivers/watchdog/sbsa_gwdt.c
> +++ b/drivers/watchdog/sbsa_gwdt.c
[ ... ]
> @@ -415,8 +422,9 @@ static int sbsa_gwdt_probe(struct platform_device *pd=
ev)
>  		return ret;
>  	}
> =20
> -	dev_info(dev, "Initialized with %ds timeout @ %u Hz, action=3D%d.%s\n",
> +	dev_info(dev, "Initialized with %ds timeout @ %u Hz, action=3D%d%s.%s\n=
",
>  		 wdd->timeout, gwdt->clk, action,
> +		 stop_on_panic ? ", stop_on_panic=3D1" : "",
>  		 watchdog_hw_running(wdd) ? " [enabled]" : "");

[Severity: Low]
Should this log test_bit(WDOG_STOP_ON_PANIC, &wdd->status) instead of the
local stop_on_panic module parameter?

devm_watchdog_register_device() applies the global watchdog.stop_on_panic
override to wdd->status, so booting with sbsa_gwdt.stop_on_panic=3D1 and
watchdog.stop_on_panic=3D0 logs stop_on_panic=3D1 even though no panic noti=
fier
was registered (and the reverse omits it when active).

> diff --git a/drivers/watchdog/watchdog_core.c b/drivers/watchdog/watchdog=
_core.c
> index 2948fe52e0936..26b067e1f7ce7 100644
> --- a/drivers/watchdog/watchdog_core.c
> +++ b/drivers/watchdog/watchdog_core.c
[ ... ]
> @@ -48,6 +50,11 @@ static int stop_on_reboot =3D -1;
>  module_param(stop_on_reboot, int, 0444);
>  MODULE_PARM_DESC(stop_on_reboot, "Stop watchdogs on reboot (0=3Dkeep wat=
ching, 1=3Dstop)");
> =20
> +static int stop_on_panic =3D -1;
> +module_param(stop_on_panic, int, 0444);
> +MODULE_PARM_DESC(stop_on_panic,
> +		 "Stop watchdogs on panic (-1=3Ddriver default, 0=3Dkeep watching, 1=
=3Dstop atomic-safe watchdogs)");
[ ... ]
> @@ -176,6 +183,40 @@ static int watchdog_reboot_notifier(struct notifier_=
block *nb,
>  	return NOTIFY_DONE;
>  }
> =20
> +VISIBLE_IF_KUNIT void
> +watchdog_apply_stop_on_panic_policy(struct watchdog_device *wdd,
> +				    int param_override)
> +{
> +	if (param_override !=3D -1)
> +		assign_bit(WDOG_STOP_ON_PANIC, &wdd->status, param_override);
> +}
> +EXPORT_SYMBOL_IF_KUNIT(watchdog_apply_stop_on_panic_policy);

[Severity: Low]
Should watchdog_apply_stop_on_panic_policy() reject values outside -1, 0,
and 1?

assign_bit() treats any non-zero value as true, so an out-of-range value
such as watchdog.stop_on_panic=3D-2 silently forces WDOG_STOP_ON_PANIC on
every watchdog instead of keeping the -1 default as documented.  Also,
MODULE_PARM_DESC() describes 1 as stopping atomic-safe watchdogs, which
does not match the code because no atomic-safety check is performed.

> +VISIBLE_IF_KUNIT int watchdog_handle_panic_device(struct watchdog_device=
 *wdd)
> +{
> +	if (watchdog_hw_running(wdd) && wdd->ops && wdd->ops->stop) {
> +		int ret =3D wdd->ops->stop(wdd);

[Severity: Low]
Can watchdog_handle_panic_device() skip stopping a running watchdog if a
panic hits during watchdog_start() or watchdog_stop()?

Normal start and stop transitions run under wd_data->lock without disabling
IRQs, and watchdog_start() enables the hardware before setting
WDOG_HW_RUNNING:

CPU0                              CPU1
watchdog_start()
  wdd->ops->start(wdd)
                                  vpanic()
                                    panic_other_cpus_shutdown()
                                    watchdog_panic_notifier()
                                      watchdog_hw_running(wdd) =3D=3D false
                                        <-- skips ops->stop()

A similar window exists in watchdog_stop(), which clears WDOG_HW_RUNNING
before calling wdd->ops->stop().  In either case, the hardware watchdog is
left running and can reset the system during crash logging or kdump.

> +		if (!ret)
> +			clear_bit(WDOG_HW_RUNNING, &wdd->status);
> +		trace_watchdog_stop(wdd, ret);
> +		return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Does clearing WDOG_HW_RUNNING after wdd->ops->stop() clobber drivers that
re-set WDOG_HW_RUNNING inside ops->stop()?

watchdog_stop() clears WDOG_HW_RUNNING before calling wdd->ops->stop() and
restores it on a negative error.  Drivers whose hardware cannot be stopped
in some configurations, such as dw_wdt_stop() when !dw_wdt->rst or
gpio_wdt_stop() when always_running is set, rely on that ordering by
calling set_bit(WDOG_HW_RUNNING, &wdd->status) and returning 0.  Clearing
the bit afterward leaves wdd->status out of sync with the still-running
hardware.

[ ... ]
> @@ -352,6 +393,23 @@ static int ___watchdog_register_device(struct watchd=
og_device *wdd)
>  				wdd->id, ret);
>  	}
> =20
> +	/* Module parameter to force watchdog policy on panic. */
> +	watchdog_apply_stop_on_panic_policy(wdd, stop_on_panic);
> +
> +	if (test_bit(WDOG_STOP_ON_PANIC, &wdd->status)) {
> +		if (!wdd->ops->stop) {
> +			pr_warn("watchdog%d: stop_on_panic not supported\n", wdd->id);
> +		} else {

[Severity: High]
Can watchdog.stop_on_panic=3D1 invoke sleeping or lock-acquiring ops->stop()
callbacks in atomic panic context?

watchdog_apply_stop_on_panic_policy() sets WDOG_STOP_ON_PANIC on every
registered watchdog without checking whether ops->stop() is safe in panic
context, where vpanic() has already disabled local IRQs, disabled
preemption, and stopped other CPUs.  In-tree drivers do things that cannot
run there:

- Sleeping mutexes, runtime PM, or bus transfers, such as omap_wdt_stop()
  (mutex_lock() and pm_runtime_put_sync()) and da9062_wdt_stop() (I2C
  regmap_update_bits()).
- Spinlocks and clock calls even in MMIO drivers, such as wdt_disable() in
  sp805_wdt.c, which acquires spin_lock(&wdt->lock) and calls clk_disable()
  (taking global enable_lock); a halted or interrupted lock holder causes a
  permanent deadlock, and spinlock_t in atomic context violates PREEMPT_RT
  wait-context rules.
- Timer cancellation such as hrtimer_cancel() in softdog_stop(), which
  spins forever if a halted CPU was running the timer callback.

Any of these hangs or crashes vpanic() before pstore, console flushing, or
post-notifier kdump can run.  Tracking atomic panic-stop capability
separately from the global policy parameter would prevent registering
unsafe drivers when watchdog.stop_on_panic=3D1 is set.

> +			wdd->panic_nb.notifier_call =3D watchdog_panic_notifier;
> +
> +			ret =3D atomic_notifier_chain_register(&panic_notifier_list,
> +							     &wdd->panic_nb);

[Severity: Medium]
Should wdd->panic_nb.priority be set to a high priority instead of leaving
it at 0?

notifier_chain_register() orders entries by descending priority and appends
equal-priority entries at the tail, so late-probing platform drivers like
sbsa_gwdt end up near the back of panic_notifier_list.  Higher-priority
notifiers such as trace_panic_notifier (INT_MAX - 1, running ftrace_dump())
or IPMI panic_block (priority 200) will execute first and can exhaust a
short watchdog timeout before watchdog_panic_notifier() runs, allowing the
watchdog to reset the system and abort crash output or kdump.

> diff --git a/include/linux/watchdog.h b/include/linux/watchdog.h
> index 5a3c35968cc8e..d5f0247aefb24 100644
> --- a/include/linux/watchdog.h
> +++ b/include/linux/watchdog.h
[ ... ]
> @@ -172,6 +175,12 @@ static inline void watchdog_stop_ping_on_suspend(str=
uct watchdog_device *wdd)
>  	set_bit(WDOG_NO_PING_ON_SUSPEND, &wdd->status);
>  }
> =20
> +/* Use the following function to stop the watchdog on kernel panic */
> +static inline void watchdog_stop_on_panic(struct watchdog_device *wdd)
> +{
> +	set_bit(WDOG_STOP_ON_PANIC, &wdd->status);
> +}

[Severity: Low]
Should watchdog_stop_on_panic() document the atomic-context and locking
contract required of ops->stop()?

Normal ops->stop() calls from watchdog_stop() run in sleepable process
context under wd_data->lock, whereas watchdog_panic_notifier() calls
ops->stop() from atomic panic context with IRQs disabled and without
holding wd_data->lock.  Neither this comment nor
Documentation/watchdog/watchdog-kernel-api.rst (which documents panic_nb's
sibling notifiers and helpers) mentions that opting-in drivers must provide
a lockless, non-sleeping ops->stop(), making it easy for a driver author to
opt in an unsafe callback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228055646.1362=
6-1-xiehongyu1@kylinos.cn?part=3D3
