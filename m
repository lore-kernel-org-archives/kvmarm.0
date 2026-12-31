Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702959;
	b=dXM+lSU7IAYEpMnplFTKwHn+pGp7B7PpW2XYAdypKM3NHxNZ15VtjLeHlSapa9hA/9LG
	 L8aYdYbG1E4aGD2PP1QZruli8oUZ1bwjsL/j+I3wgeUw9UZTWIB5q9DR6wFZcIYdFqcHf
	 hkzWO2bvXQpdeeG+k+UjOp/1gRmpwrQHT6Yzmr24T93VCjMW3JB5T7em67v0bUkgpAuVx
	 v4CZ/YCgGDdO4YR60mOSpHjyJuYlfsQHwqeuHvb2sbQ7w2fONbnEXbU/g8xDP/fI3lLjM
	 /ZKGscUmAsc0DtNUJclMC//qBiwMUhjr3BvKYbqXMTRXggTQZkq4hmhH2C5xzzhOKAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702959;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=booWpEG2r2uZfQ+55Cxf0OcjF7IgAjdIJSW6HwL9/vY=;
	b=j34XWuHOagV8IUM3EPPpweSbf+gEW76QHE1poBsPdxysExhroIdPvVa0fFp0uoLf0FLj
	 hox733nTmCaneeXEWp86eeoIWgKwT2p4MpQtckC86KDzibuyhznlmxcVdJMVFAEF7JDvG
	 DZguNyKQxopfiau4vXuCg1dLN2EniaRI69QGlwOxHBLstvmfdsRX7n6Gnql6Qdli6OuGY
	 b4GUGfwizNC6RwZuIAr7ZJ/YMCT026a2pKvBUz1poZ7NspOb4xvP8BHOmSYUZ0Uu1xsmf
	 xWNTFPkUuXTkUiUBetKxE197OMSMM23PVJ4ZOxZliICsWojLLehOG/njyQehzuBD35A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQJJY6+9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FE7606A31F;
	Thu, 31 Dec 2026 07:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQJJY6+9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 142E51F000DB;
	Thu, 31 Dec 2026 07:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798702958;
	bh=booWpEG2r2uZfQ+55Cxf0OcjF7IgAjdIJSW6HwL9/vY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EQJJY6+9Il2DRlwiI5UuhpSoDaJpSnZmgA3+SjR75i/kLvUzuOhDlFqqAnOphdboP
	 3KDv+BzPSZWBzSPiKAgXfxWo13nm/jXShF+NNu1jDZZdF29/arTAXEuJAGGX7OtKQK
	 v3C984kRt0T7ZhvFWWo42YLVnQMp2P7jZ2sxDUdnjvT/syD/FSf24FWTECjShLhlcM
	 yCMp9+Or+S6E543SRmSffFahoDrZOcI9OfVrZk0xOG6mSoypgbZmBbOSf2Eds7I3nS
	 z/zXakYeg7ObJ0iuvDs1pGNuBRWzc9fNVOlioi+7I4cfv3Xjl6GQ3RRb7Bc1ZNQ1NI
	 /wZt/IllosoqQ==
Message-ID: <sashiko-outbox-293681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/7] watchdog: add touch budget limit to detect
 touch_nmi_watchdog() livelocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongyu Xie" <xiehongyu1@kylinos.cn>
Cc: linux-watchdog@vger.kernel.org, kvmarm@lists.linux.dev, virtualization@lists.linux.dev, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261231073111.22366-2-xiehongyu1@kylinos.cn>
References: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
 <20261231073111.22366-2-xiehongyu1@kylinos.cn>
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
Date: Thu, 31 Dec 2026 07:42:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: watchdog_hardlockup_consume_touch() resets warned
  without progress
--

commit efe4dbf1f133ccae96d5b817d641645164ab9777
Author: Hongyu Xie <xiehongyu1@kylinos.cn>

watchdog: add touch budget limit to detect touch_nmi_watchdog() livelocks

This commit adds a per-CPU touch budget limit (watchdog_touch_budget) to
bound consecutive touch_nmi_watchdog() exemptions without hrtimer
interrupt progress, along with buddy-mode locking and hotplug teardown
gating.

> diff --git a/kernel/watchdog.c b/kernel/watchdog.c
> index b755642605624..130083ae0ba40 100644
> --- a/kernel/watchdog.c
> +++ b/kernel/watchdog.c

[ ... ]

> @@ -164,60 +223,215 @@ EXPORT_SYMBOL(arch_touch_nmi_watchdog);

[ ... ]

> +static bool watchdog_hardlockup_consume_touch(unsigned int cpu)
> +{
> +	int hrint =3D atomic_read(&per_cpu(hrtimer_interrupts, cpu));
> +	unsigned int budget =3D READ_ONCE(sysctl_watchdog_touch_budget);
> +	unsigned int mthresh =3D READ_ONCE(watchdog_hardlockup_miss_thresh);
> +	unsigned int consec =3D READ_ONCE(per_cpu(watchdog_hardlockup_touch_con=
sec, cpu));
> +	int missed =3D READ_ONCE(per_cpu(hrtimer_interrupts_missed, cpu));
> +	bool advanced =3D (READ_ONCE(per_cpu(hrtimer_interrupts_saved, cpu)) !=
=3D hrint);
> +	bool in_debugger =3D watchdog_kgdb_active();
> +
> +	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
> +
> +	if (watchdog_touch_budget_allow(advanced, &consec, &missed, mthresh,
> +					budget, in_debugger)) {
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu),
> +			   consec);
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_budget_exhausted, cpu),
> +			   false);
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_exhaustion_reported,
> +				   cpu), false);
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_exhausted_budget, cpu),
> +			   0);
> +		WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), false);
> +		watchdog_hardlockup_update_reset_hrint(cpu, hrint);
> +		return true;
> +	}

[Severity: Medium]
Should watchdog_hardlockup_warned and watchdog_hardlockup_exhaustion_report=
ed
only be cleared here when advanced is true?

watchdog_touch_budget_allow() returns true with advanced =3D=3D false under=
 the
default watchdog_touch_budget=3D0, during a kgdb session, or while touch bu=
dget
remains.  The old watchdog_hardlockup_touched path never cleared
watchdog_hardlockup_warned.

When hardlockup_panic=3D0, the reporting path can call touch_nmi_watchdog()
(for example wait_for_lsr() during 8250 serial console output).  Clearing
watchdog_hardlockup_warned without hrtimer progress lets is_hardlockup()
re-emit the warning and stack dump in a loop, regressing default budget 0.

Guarding the clears of watchdog_hardlockup_warned and
watchdog_hardlockup_exhaustion_reported with if (advanced), as done in the
watchdog_hardlockup_buddy_grace path in watchdog_hardlockup_check(), would
keep reporting once per stall episode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231073111.2236=
6-1-xiehongyu1@kylinos.cn?part=3D1
