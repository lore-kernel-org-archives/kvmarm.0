Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703172;
	b=HUyIsWQ6bRgvK97fJIYg9QCnJVT8OpiPwUieDs7420IlJY8TXx3wOAZL2vrE+Qo6C8oC
	 IXpLqGSwTqNDNj04f5XrXFhOUp0nP5FzO2xXxAtss5ZJgVOHUxjQwB3ua66NFcCFzW0tT
	 GEdlTxaXv+2sjskmxMm+hKbJ/PvdKO7nNg+t1RSteMx1HQvEeh64n3UbL8KKd21ZO4oF4
	 eWk2HtHY8fox+t4pQI6Ch20s43hjZuxkeqexUL4DkV/0AD6bLlzGjaI1wueDUn5k0rpez
	 Xv9vdJ7S0TP5tAB1vyNhFwUtPgEiNgZx7CIze4UcKyZWYpaUnaiTpXmKCqly7akQ06g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pd/llFgFsiduE1O3DzotNbGKefZaDpKsXcvLZo0e6ZI=;
	b=LTSW6eKbc+BCK9HdIVEG+/U+O+dwAoiYSgBrEETtCJNwlDzGH61d0Xs4xEzBsBGAphap
	 c68Y/JFztGYOXULSUgsSZ5+U3XljMAgWMX0syOoSNWdlMCMZAsBm3W7dn/aQpg/9dmAQo
	 c1rZRAIgIjY4j/Mvf+RIot/2tXw42uwr4cX3YCXZJNTMU0el1Nq32pfrvjDpsYKh++9Jh
	 O5m6GYDk4C9pZfqOhDdrrzO/TPb1rE5zLOn8wiXNwrs6Q5wrzZ3PZfIdF6s6pxbGnoYqb
	 OZJolaB4qGYTfZlXzsuReWEp6HcZ0JQmef/lOyHFbxijwDwfNRWlOrAgLxTpBbaI58g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cnbs1lif;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E0A606A31F;
	Thu, 31 Dec 2026 07:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cnbs1lif
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7351F000DA;
	Thu, 31 Dec 2026 07:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703172;
	bh=pd/llFgFsiduE1O3DzotNbGKefZaDpKsXcvLZo0e6ZI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cnbs1lifOdcAFGUGA7JWrzp6sSLGU3gZ5PDfqrwYS8Icq/nz/4Rv9kiuZf03yM5kO
	 IqZ5sVn6mCJcCT/Kp2DcQDWH1RTTAAEcdbnsLeQb0nU8bvZgJzRn8nFhhuc9P/ccGv
	 5qCk9RrnjAURe0GF0LHvsPRGs3bYly95sGP7a1lwWTpsmCNbInBuOtKa0NH+O3HLHh
	 0aQAl90vcKlNDRkTvr8DxU8mfSXq2+K1EOnUXVbqe0tixPoZnslpbLcR320YXjw5Ne
	 vLzUWtqJwVIrBrIYFSZj9RVLH/5X0wqUxUj89pt0FgyA2/Dik8PZaqKJp4xvphXl6u
	 XsqtB0nLUvncQ==
Message-ID: <sashiko-outbox-293687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/7] watchdog: add WDOG_STOP_ON_PANIC support and
 wire up sbsa_gwdt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261231073111.22366-4-xiehongyu1@kylinos.cn>
References: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
 <20261231073111.22366-4-xiehongyu1@kylinos.cn>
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
Date: Thu, 31 Dec 2026 07:46:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: pre-setting WDOG_HW_RUNNING races
  watchdog_reboot_notifier()
--

commit aac407275e3486f781717cce39de214e885e63a2
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt

This commit adds WDOG_STOP_ON_PANIC and WDOG_ATOMIC_PANIC_STOP support to t=
he
watchdog core with a panic notifier and global override parameter, and wires
up sbsa_gwdt with a stop_on_panic module parameter.

> diff --git a/drivers/watchdog/watchdog_dev.c b/drivers/watchdog/watchdog_=
dev.c
> index 9b175730fa989..80dadd28b9618 100644
> --- a/drivers/watchdog/watchdog_dev.c
> +++ b/drivers/watchdog/watchdog_dev.c
> @@ -274,15 +274,27 @@ static int watchdog_start(struct watchdog_device *w=
dd)
>  			watchdog_update_worker(wdd);
>  		}
>  	} else {
> +		bool pre_set =3D test_bit(WDOG_STOP_ON_PANIC, &wdd->status);
> +		bool hw_running =3D pre_set &&
> +				  test_and_set_bit(WDOG_HW_RUNNING, &wdd->status);
> +
> +		/*
> +		 * Only pre-publish WDOG_HW_RUNNING for devices opted into
> +		 * atomic panic stop so non-atomic drivers cannot race with
> +		 * lockless watchdog_reboot_notifier() before ops->start().
> +		 */
>  		err =3D wdd->ops->start(wdd);

[Severity: Medium]
Can pre-setting WDOG_HW_RUNNING here race with watchdog_reboot_notifier()
while other CPUs are still online?

watchdog_reboot_notifier() runs from kernel_restart_prepare() while userspa=
ce
is still active, checks watchdog_hw_running(wdd) without holding
wd_data->lock, and invokes wdd->ops->stop(wdd):

CPU0                               CPU1
watchdog_open()
  watchdog_start()
    test_and_set_bit(WDOG_HW_RUNNING)
                                   kernel_restart_prepare()
                                     watchdog_reboot_notifier()
                                       watchdog_hw_running() =3D=3D true
                                       ops->stop()  <-- races start
    ops->start()

watchdog_set_atomic_panic_stop() documents that lockless ops->stop() is only
expected in atomic panic context when other CPUs are halted.  Overloading
WDOG_HW_RUNNING breaks that contract for drivers adopting WDOG_STOP_ON_PANI=
C,
allowing ops->stop() to run concurrently with or ahead of cold ops->start().

That risks register corruption or an error return turned into NOTIFY_BAD th=
at
aborts the reboot notifier chain, and on sbsa_gwdt it can stop before start
and leave the watchdog running across reboot.

Using a dedicated status bit for start-in-progress checked only by
watchdog_handle_panic_device() would avoid exposing an unstarted device to
watchdog_reboot_notifier().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231073111.2236=
6-1-xiehongyu1@kylinos.cn?part=3D3
