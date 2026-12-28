Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458017;
	b=KTdzotaeOjciqNXzRsLPyQOmkFI0lKgSiMlkQB8JKAllldDPTpL7yg01yOKTacsWx1gF
	 UOyLOssanIw/k+It6pQrTzAIRfLW31OKKA8hQYC8vUZmD2PQxhGGfsBSNkfJ2GxEJjziH
	 Qr99tg+DHBWv6w2VsFAUYE6FdthLsKwf7GejkfLjC5STZrOwT2B65PdQU0fgcfJHEo+kB
	 vKA3snrBRAf7mZ8evs281G3MWP633IeRN3hgicutvIqbYHxwbpHUSjS138j5JECWrKaxF
	 J9eIRvxjkXaa9Hhc2jDmZB2R7qBPyo3GXFye9nTe6LvFbBW7v6IO6OOv3KlGxFhxzRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mnR14F9ZMli9MUeBTBRFjJEaoHad2itdNaPLL3xTVaM=;
	b=VQuZw9K/xpIZRBrFf46iBtTbtB1lANSy4o3kw182rcOOq1aGmb+imh9GzXXV0nW3giu2
	 qPAAp0bqpD/b/0tKyfd+NvFy7PytXY9RHRsCF9xWFjV3cq5bDtOv9idN8+ORZxmPHp1fM
	 Kw1vSO7jJmvBnH2HFl/RWE0C9W526IpT3zkyR/fo31lTf69sUQlvpUWL1Ms1LCd3MbSxV
	 uO2uKi2sI+PtMex9CufuFVRcsgr6zzhydvt3ka5xT8zAj9F9YI8q3sKYqefibvPlJoOmr
	 wzh7nffYDmoUtRP46wJrUAY3E+NaDIUR+LDO7JouhI+UvuzASWRNCA+Ljlaq5hiDtdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EX98p1/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289FF606A31F;
	Mon, 28 Dec 2026 11:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EX98p1/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A14E21F000D9;
	Mon, 28 Dec 2026 11:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458017;
	bh=mnR14F9ZMli9MUeBTBRFjJEaoHad2itdNaPLL3xTVaM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EX98p1/MQ9t1EYch24UyxCqKLpDlG4XuCW3ji/CsWMg/1lVGZ6cI+iubQfaG/A4se
	 j+81lKRSssfQLEs8L0OXjZkDlg9lY6CIa+XRMTMP00NwzaH4WDIU/nvC355LJUotN7
	 R1kzVKSeVfrpzxWVyTXAFK+YYyo5+w/iCEM+PiZOSJxRinH8lH6RElWD6f6qrqK+jF
	 YSHmC4zqi0U0XK2nnw2Ft36ehuPUkmUSVSeQ13JEgTxm6WEreMGwtcxkEWZs8bzDZf
	 RrSzAr94OLropRN+NhHLKSwbIamBLBrtjobqitCLoiqUE581UoNqCwpMxPF82074nE
	 X8AQmTph7jNOg==
Message-ID: <sashiko-outbox-290321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/7] watchdog: add WDOG_STOP_ON_PANIC support and
 wire up sbsa_gwdt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228112309.71726-4-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-4-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 11:40:16 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] watchdog: watchdog_start() clears pre-existing
  WDOG_HW_RUNNING on start error
- [Medium] watchdog: early WDOG_HW_RUNNING set in watchdog_start() races
  reboot notifier
- [Medium] watchdog: trace_watchdog_stop() in panic notifier can
  deadlock or send IPI
- [Low] watchdog: duplicated watchdog prefix in pr_warn_once()
- [Low] watchdog: WDOG_ACTIVE not cleared on stop in
  watchdog_handle_panic_device()
--

commit 6f3eb06e24212199c59e2965690f7c7023534122
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt

This commit adds WDOG_STOP_ON_PANIC and WDOG_ATOMIC_PANIC_STOP support to
the watchdog core via a panic notifier and global module parameter, and
wires up opt-in panic stop support in sbsa_gwdt.

[ ... ]

> diff --git a/drivers/watchdog/watchdog_core.c b/drivers/watchdog/watchdog=
_core.c
> index 2948fe52e0936..8ebaa8f931f23 100644
> --- a/drivers/watchdog/watchdog_core.c
> +++ b/drivers/watchdog/watchdog_core.c

[ ... ]

> @@ -176,6 +183,50 @@ static int watchdog_reboot_notifier(struct notifier_=
block *nb,
>  	return NOTIFY_DONE;
>  }
> =20
> +VISIBLE_IF_KUNIT void
> +watchdog_apply_stop_on_panic_policy(struct watchdog_device *wdd,
> +				    int param_override)
> +{
> +	if (param_override =3D=3D 0) {
> +		clear_bit(WDOG_STOP_ON_PANIC, &wdd->status);
> +	} else if (param_override =3D=3D 1) {
> +		if (test_bit(WDOG_ATOMIC_PANIC_STOP, &wdd->status))
> +			set_bit(WDOG_STOP_ON_PANIC, &wdd->status);
> +	} else if (param_override !=3D -1) {
> +		pr_warn_once("watchdog: ignoring invalid stop_on_panic=3D%d\n",
> +			     param_override);
> +	}
> +}

[Severity: Low]
Does this duplicate the "watchdog: " prefix in dmesg?

watchdog_core.c already defines pr_fmt(fmt) as KBUILD_MODNAME ": " fmt,
so this emits "watchdog: watchdog: ignoring invalid stop_on_panic=3D...".

> +EXPORT_SYMBOL_IF_KUNIT(watchdog_apply_stop_on_panic_policy);
> +
> +VISIBLE_IF_KUNIT int watchdog_handle_panic_device(struct watchdog_device=
 *wdd)
> +{
> +	if ((watchdog_hw_running(wdd) || watchdog_active(wdd)) &&
> +	    wdd->ops && wdd->ops->stop) {
> +		int ret;
> +
> +		clear_bit(WDOG_HW_RUNNING, &wdd->status);
> +		ret =3D wdd->ops->stop(wdd);
> +		if (ret < 0)
> +			set_bit(WDOG_HW_RUNNING, &wdd->status);

[Severity: Low]
Should WDOG_ACTIVE also be cleared when ops->stop() succeeds?

Because the guard checks watchdog_active(wdd), a nested panic on the
panicking CPU re-runs panic_notifier_list in vpanic() and calls
wdd->ops->stop() again on an already-stopped device.  If that second
stop returns an error, WDOG_HW_RUNNING would even be re-set.

> +		trace_watchdog_stop(wdd, ret);

[Severity: Medium]
Can calling trace_watchdog_stop() from the panic notifier deadlock the
panicking CPU?

watchdog_panic_notifier() runs at priority INT_MAX (before
trace_panic_notifier) after panic_other_cpus_shutdown() has halted all
other CPUs.  With tp_printk enabled, a halted CPU can still hold
tracepoint_iter_lock:

CPU0                              CPU1
----                              ----
                                  output_printk()
                                    raw_spin_lock_irqsave(
                                      &tracepoint_iter_lock)
vpanic()
  panic_other_cpus_shutdown()     <-- CPU1 halted holding lock
  atomic_notifier_call_chain(...)
    watchdog_handle_panic_device()
      wdd->ops->stop(wdd)
      trace_watchdog_stop(...)
        output_printk()
          raw_spin_lock_irqsave(
            &tracepoint_iter_lock)  <-- spins forever

With the hardware watchdog already stopped, the machine hangs before
kmsg_dump or post-notifier kdump can run.  On nohz_full systems with
trace_pipe waiters, rb_irq_work_queue() can also call irq_work_queue_on()
for a stopped housekeeping CPU, triggering WARN_ON_ONCE(cpu_is_offline()).

[ ... ]

> diff --git a/drivers/watchdog/watchdog_dev.c b/drivers/watchdog/watchdog_=
dev.c
> index 9b175730fa989..605f5c2a2d706 100644
> --- a/drivers/watchdog/watchdog_dev.c
> +++ b/drivers/watchdog/watchdog_dev.c
> @@ -274,15 +274,17 @@ static int watchdog_start(struct watchdog_device *w=
dd)
>  			watchdog_update_worker(wdd);
>  		}
>  	} else {
> +		set_bit(WDOG_HW_RUNNING, &wdd->status);
>  		err =3D wdd->ops->start(wdd);

[Severity: Medium]
Can setting WDOG_HW_RUNNING before ops->start() race with
watchdog_reboot_notifier()?

watchdog_reboot_notifier() runs during kernel_restart_prepare() while
other CPUs are still active, and checks watchdog_hw_running(wdd) without
holding wd_data->lock.  For drivers whose ops->start() sleeps on clocks
or runtime PM (such as msc313e_wdt or starfive-wdt):

CPU0                              CPU1
----                              ----
watchdog_start()
  set_bit(WDOG_HW_RUNNING, ...)
  msc313e_wdt_start()
    clk_prepare_enable(...)       kernel_restart_prepare()
                                    watchdog_reboot_notifier()
                                      watchdog_hw_running(wdd) =3D=3D true
                                      msc313e_wdt_stop()
                                        writel(...)  <-- unclocked MMIO
                                        clk_disable_unprepare(...)

This can access unclocked or suspended MMIO registers and underflow
clock or runtime PM counts, or leave the watchdog armed across reboot if
ops->stop() runs before ops->start() enables the hardware.

>  		trace_watchdog_start(wdd, err);
>  		if (err =3D=3D 0) {
>  			set_bit(WDOG_ACTIVE, &wdd->status);
> -			set_bit(WDOG_HW_RUNNING, &wdd->status);
>  			wd_data->last_keepalive =3D started_at;
>  			wd_data->last_hw_keepalive =3D started_at;
>  			watchdog_update_worker(wdd);
>  			watchdog_hrtimer_pretimeout_start(wdd);
> +		} else {
> +			clear_bit(WDOG_HW_RUNNING, &wdd->status);
>  		}
>  	}

[Severity: Medium]
Can this clear a pre-existing WDOG_HW_RUNNING bit when ops->start()
fails?

Drivers without ops->ping (such as it87_wdt) enter this else branch even
when the watchdog is already running from boot.  If ops->start() fails,
clearing WDOG_HW_RUNNING stops kernel keepalives while hardware is still
armed and leaks module and wd_data->dev refs on unregister.

Preserving the prior state with test_and_set_bit() and only clearing
WDOG_HW_RUNNING if it was previously clear would avoid this.  Also, this
change to watchdog_start() is not mentioned in the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228112309.7172=
6-1-xiehongyu1@kylinos.cn?part=3D3
