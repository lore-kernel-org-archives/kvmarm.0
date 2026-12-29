Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526968;
	b=EMuqTFOHBv4vcU7g846DJU+MWZ6GTlhZ/YUfbntH4gBe616LmuXPueZ5vWj0DHiRvFZl
	 iMDnq3g1soVHjHYqOOgDEcrVmIxhr0M2Qwv2M6OSKBDSsXFH/n8DVJVEBcSsduZ9PvB2f
	 a/gk/+RGWpetfnYfaI/b662UZAATTysvbGmhQcnCvWs+r6+eLsGOMGR2Mlu7naAuU49g2
	 PTdsi8EK6UA4BAkdtAG+6tT60cPun+OAoFY1l8VafK3/xWUKnUQ2QjrVKQCirKOqWX+4w
	 Ioa2t48vKlyobBnAGOQU3Q061bsoTJKJ/yoojDtL8JUVBOSr39+yqAuC4CIYpXShUdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526968;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j9V8GaLeZwe3jESGsSsa0YwlABcbEOs9PZ3iHvhVxfw=;
	b=O31wZe7ZDgMW10TjcUAY1MoKunnia9Uz2Pd3Uy/O3N/jnqbIKFRlHC03XI9jWKRcVMFl
	 YcIQU+qTX7N8OMapqiSFDmXhLQ+MGjVjjT/hB+Ah2z/Oi21TJGEf3AmdPyUHJp/aLyLaL
	 yvIMhwKSmW6Ir/G/20WHMVHr3G0SA0rfeNSmSDoFpemAIfbK+ojQ5V+8f0utK0tLuB5K4
	 sYxlS/llSXCH2hXE6x8RCpEHwm9ilf/cUMLBiyr6CoJ5xtcnFNXFvjHHNs19jaimskWv/
	 D1SFxJ5n4/c/Wy9N8EeDkjX70FJGDfH6xOmy+3ccWoFQF/3dyBv8qlH5uU4ytigOW8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joXG6FJG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC51A606A31F;
	Tue, 29 Dec 2026 06:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joXG6FJG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03F3E1F000DA;
	Tue, 29 Dec 2026 06:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798526968;
	bh=j9V8GaLeZwe3jESGsSsa0YwlABcbEOs9PZ3iHvhVxfw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=joXG6FJGrVGnESVgNL9f0u8Th+SxfO+cWvE0Srayq9NDXEGH5xl7yPGMo+7hgPcTJ
	 WrgbFXgm6AZfpLYUAkdo+b9IlG+zhYyuMYvuI9dVBKbOlyPwFPgz18xi/hpmt/yVqK
	 bf5UddpM9vzZ+D4FJz2o1wERr8juFWmmj3F6Q6aWlQzvZQe9SFU3CVzN2cvkQnlDhT
	 uru1BYJMyd0jXA8zB+gcShwCDwME4Eyj9XdxL+wJMZcGKbRG26aeDVTJJBYkf+t8tI
	 LEOwV14/8NcUmPxjH89obyf3zYmymGoTY+qTPSz2G9hZ5MfZ76/0qrjfNyoqrz9WK0
	 7wnDshwaX0pHA==
Message-ID: <sashiko-outbox-291213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/7] watchdog: add WDOG_STOP_ON_PANIC support and
 wire up sbsa_gwdt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229063607.31193-4-xiehongyu1@kylinos.cn>
References: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
 <20261229063607.31193-4-xiehongyu1@kylinos.cn>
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
Date: Tue, 29 Dec 2026 06:49:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: pre-start WDOG_HW_RUNNING races with
  watchdog_reboot_notifier()
--

commit 2b24bb0ff35aba7c49eb7a3aeb94b1d8f0a8d9b1
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt

This commit adds WDOG_STOP_ON_PANIC and WDOG_ATOMIC_PANIC_STOP support to
the watchdog core along with a panic notifier to stop opted-in watchdogs
on panic, and enables it for sbsa_gwdt.  It also sets WDOG_HW_RUNNING
before calling ops->start() in watchdog_start().

> diff --git a/drivers/watchdog/watchdog_dev.c b/drivers/watchdog/watchdog_=
dev.c
> index 9b175730fa989..28abcc635ffb7 100644
> --- a/drivers/watchdog/watchdog_dev.c
> +++ b/drivers/watchdog/watchdog_dev.c
> @@ -274,15 +274,23 @@ static int watchdog_start(struct watchdog_device *w=
dd)
>  			watchdog_update_worker(wdd);
>  		}
>  	} else {
> +		bool hw_running =3D test_and_set_bit(WDOG_HW_RUNNING, &wdd->status);
> +
> +		/*
> +		 * Advertise WDOG_HW_RUNNING before arming the hardware so an
> +		 * atomic panic notifier cannot miss a cold-starting watchdog
> +		 * between ops->start() and bit publication.
> +		 */
>  		err =3D wdd->ops->start(wdd);
>  		trace_watchdog_start(wdd, err);
>  		if (err =3D=3D 0) {
>  			set_bit(WDOG_ACTIVE, &wdd->status);
> -			set_bit(WDOG_HW_RUNNING, &wdd->status);
>  			wd_data->last_keepalive =3D started_at;
>  			wd_data->last_hw_keepalive =3D started_at;
>  			watchdog_update_worker(wdd);
>  			watchdog_hrtimer_pretimeout_start(wdd);
> +		} else if (!hw_running) {
> +			clear_bit(WDOG_HW_RUNNING, &wdd->status);
>  		}
>  	}

[Severity: Medium]
Can publishing WDOG_HW_RUNNING before ops->start() completes race with
watchdog_reboot_notifier()?

watchdog_reboot_notifier() does not hold wd_data->lock; it checks
watchdog_hw_running() and calls ops->stop() directly.  Because
WDOG_HW_RUNNING is now set unconditionally before ops->start(),
non-atomic drivers using watchdog_stop_on_reboot() can be stopped early:

CPU0                            CPU1
watchdog_open()
  watchdog_start()
    set WDOG_HW_RUNNING
    msc313e_wdt_start()
      clk_prepare_enable()
        [sleeps]
                                kernel_restart_prepare()
                                  watchdog_reboot_notifier()
                                    if (watchdog_hw_running(wdd))
                                      msc313e_wdt_stop() <-- unclocked regs
                                        clk_disable_unprepare()
                                          <-- refcount underflow

Before clk_prepare_enable() finishes, ops->stop() accesses unclocked
registers and underflows the clock enable count.  ops->start() can then
complete and leave the watchdog armed during reboot.

Restricting pre-start WDOG_HW_RUNNING publication to devices with
WDOG_STOP_ON_PANIC set would avoid exposing non-atomic drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229063607.3119=
3-1-xiehongyu1@kylinos.cn?part=3D3
