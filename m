Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499433;
	b=oeRGA4402a3GUkUbpSFtxQb+ynuxpw8kehEUuBBQq/EDoLbICm4a31ZSdkDzqJTrj6ef
	 a8YeZFTbD3eoIlCX5gEjbxzRmUFGVSB/8XMruJOasxl+BCUQmM0OPdme4ztGVkp5+42D3
	 24fRKE/+kyeZbtiCrS0eW0IHZw7TQbTJzUTy9ARFowS+QVuM9IY6nBgSv9DiZBizTe6oe
	 TUYIiQrBAIpVu5xgP6Fl97hMMWx1JiATNOF8QCJ3WatISGbOcedjFZU8DjUtWd4lO4U9m
	 6xLPm0rkZuExuXeQX8tKFplMLm+oCydmLB7zyk0fUw7VmxB+ugn4mM9T0rtiUD/d/Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499433;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+osTK1svjYRmdKXR/yxiDmm2NRdZ94j003PkFuZ2Q6A=;
	b=aZfnCvzYAQDFfV8qpAfVQGGEwZH5Je112NN92FCrNGUBb5o/Rkeq/T029f3vvFL1O63R
	 TjkScQEu3KiDFFYPZO5OMKBdr4d40HSZrg+yGw2lHjImVYt0jYzD1G8Yh6BBJ8ipAJ92r
	 YxX0QuAtzrC/68YaQFRmoMkDtz5c2kdaCuhTD5yvnk6ycbl1W7Qa70RtKYMjOPxvfieh8
	 kQTq1ArwprL1N6vuAnk3UwPxsfZctoboQ0RSThIDLmcZSNkIslUzfMbtv1m0C3lYOF3aD
	 7NNhzhv5wexmn/DRU5IlbhK4XCEwXWAka1FE6HQTs19YIeQgB/wc0z79r1SvhPu8u/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2aECm57;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B365606A31F;
	Mon, 28 Dec 2026 23:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2aECm57
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9AE1F000D9;
	Mon, 28 Dec 2026 23:10:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798499433;
	bh=+osTK1svjYRmdKXR/yxiDmm2NRdZ94j003PkFuZ2Q6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W2aECm57aykLW5OgCt58WnIzxCBFz2FDucWHKZI8W5NS+Bp1mUSml6RBnvqkC6bMG
	 rFsunRcCeeI47qQfwFDw88NC+7a56eNvLghjLwRjMZ3f2WPJOe1af3AZbW19Lk0Lqg
	 9xjoTopaEykBxuvJAv3bqICjEYRY9ePookOBysoOnGQBDGiV0p7swFQkMz0gu+VlpJ
	 5Ty4Bs5hLWUbkaPOWUaLxWZfBFPr4RKdpuf8WQ69a+CLJex4aIXLnZR3gl4CuVtGYG
	 Eu6rUcZIAo8x7RhB7NA/I0X9TltiwSqTbwz8Q8mGeY35kDJMvLL1bP2IdkQe7QydYV
	 2r0JzgprOp9MQ==
Message-ID: <sashiko-outbox-290981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/7] watchdog: add WDOG_STOP_ON_PANIC support and
 wire up sbsa_gwdt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261228225512.92926-4-xiehongyu1@kylinos.cn>
References: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
 <20261228225512.92926-4-xiehongyu1@kylinos.cn>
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
Date: Mon, 28 Dec 2026 23:10:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: watchdog_handle_panic_device() races with
  watchdog_start()
--

commit 4a3761965e04472bc7e9a4f7e6b776b94e1f3acd
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt

This commit adds WDOG_STOP_ON_PANIC and WDOG_ATOMIC_PANIC_STOP flags with a
high-priority panic notifier in watchdog_core to stop opted-in atomic-safe
watchdogs on panic, and wires up the sbsa_gwdt driver.

> diff --git a/drivers/watchdog/watchdog_core.c b/drivers/watchdog/watchdog=
_core.c
> index 2948fe52e0936..e9ead5922a449 100644
> --- a/drivers/watchdog/watchdog_core.c
> +++ b/drivers/watchdog/watchdog_core.c

[ ... ]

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
> +		else
> +			clear_bit(WDOG_ACTIVE, &wdd->status);
> +		return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can watchdog_handle_panic_device() miss a running watchdog that is being
cold-started in watchdog_start()?

In drivers/watchdog/watchdog_dev.c, watchdog_start() runs in preemptible,
IRQ-enabled context and calls wdd->ops->start(wdd) and trace_watchdog_start=
()
before setting WDOG_ACTIVE and WDOG_HW_RUNNING.  Because
watchdog_handle_panic_device() runs in atomic panic context without
wd_data->lock, a panic in that window sees both status bits clear and skips
wdd->ops->stop():

CPU0                              CPU1
watchdog_start()
  wdd->ops->start(wdd)
  /* hardware watchdog armed */
  trace_watchdog_start(wdd, 0)
                                  panic()
                                    panic_other_cpus_shutdown()
                                    /* halts CPU0 */
                                    watchdog_handle_panic_device()
                                      watchdog_hw_running() =3D=3D false
                                      watchdog_active() =3D=3D false
                                      return 0;  <-- still running

This leaves the armed hardware watchdog running during panic, allowing it to
reset the machine before console output, pstore flushing, or kdump complete=
s.
Setting WDOG_HW_RUNNING before wdd->ops->start() (and clearing it on error),
or calling wdd->ops->stop() unconditionally on panic, would close the windo=
w.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228225512.9292=
6-1-xiehongyu1@kylinos.cn?part=3D3
