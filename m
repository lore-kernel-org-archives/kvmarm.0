Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913065;
	b=ZjT6Wu4+EZ90NKcwryzhmFbtLWYKjhLpLFZpj+NVigpg0DMqJ2tvZaSMAekPLCn6Qjhz
	 pmscqAY20Lb5O0ooPebRKNQkUtLLG5A9TLGzANwn6JJXX72VC1UmyxEpjbHqp6C9LkG1h
	 Hr+IOsslVjCco0VPaQZfDpvyEJFFokHSJH55QK/QlGq8vr/YWbU59aK3/OiWZHkd93Bwu
	 /G4lYlChGKZXaREDZX0M0RfPyy/BbmglpGSjLruBa2mC/1WPIsBeVKi4U+keebU07JfdP
	 itRadjyrL7EA32tq8UWyCo7MTbDS3ZGr7McKD6iZXANNe3q1tFkrWBguOdP+rUxnwyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LhaJsCwUMmC6zhkkGxgU0yCaTJZa2JlsUvB396rl4Ew=;
	b=yEqt4Ctn7TbNICvH+jMAIi8Tjg59YCf4K1W0pKU7p33ihjFL+MCOPxj+OdjKS0zaboxA
	 O2o4kAyHajvWojtmR9wJWFYqrNxmzLF/1fNZtcQbaW6faCHkApoTp8eg+0qFyDdEjgc/y
	 XSlinT6R7BgmtW0pIKUfqsanfN8qDAnsjHnomm295U0wiPCLRCeck4yDwiP/nw7qXyp2f
	 eJ4aVWGSBUi1513sMk+j2ojx40i2vodqwk4GX8wIBLHeDccUHM+CouXk0c7jILVfwFAPV
	 wHKoqFm5kxOKIBAzXID6EwyT2GXwK69Rhh5U1trjsHoWHmg0dZ4m5MRpSqB5uy2GayQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOjtvvxb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CD1606A31D
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 14:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOjtvvxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 767181F00936;
	Thu, 10 Dec 2026 14:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913065;
	bh=LhaJsCwUMmC6zhkkGxgU0yCaTJZa2JlsUvB396rl4Ew=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SOjtvvxbykBHPxOaXmb4TNugdvZfhd9xb18WVErcUZOs9LOl+nKZbY84sGDLNGdsO
	 CL2atQ7k3WAsc3xFlCR5A8w4Q9Tw6DtJpGT3+F5XTmNrBnTpLhIIqHRf9gOCjs6xU3
	 loACwSTJ+44ihb9EMcMPf4OGDbrFLcYc/0JzsEbZBRVM5n2NgskTuYu6QGQJpxclA+
	 nJtJtogK53wlpX32ITpgjT3BZdxdv6NxLcb8sHmsgwS5fxg+yj7H8OmnWx4whXotTc
	 Oj3l9fZ2ncnxSFzajv1pSnUbwGTMm8bzVG2wQpB/XVRZOzTaV7HFpZpYQawGSsnYJw
	 s6+DpH4CwZKRA==
Message-ID: <sashiko-outbox-261285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] KVM: arm64: timer: Make the cycles to ns conversion
 overflow safe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <aca93ec2b0fcfd0370186fab93da311e45f87076.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
 <aca93ec2b0fcfd0370186fab93da311e45f87076.1796901286.git.haseeb.ashraf@siemens.com>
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
Date: Thu, 10 Dec 2026 14:31:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: missing Fixes trailer for timer overflow fix
--

commit d5cecd6504d8998aaac9658ca1c619bf03ec7983
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

> KVM: arm64: timer: Make the cycles to ns conversion overflow safe
>
> kvm_counter_compute_delta() converts the distance to a guest deadline
> from counter cycles to nanoseconds with cyclecounter_cyc2ns(), whose
> 64bit multiplication wraps for a far away deadline, e.g. a guest that
> programs CVAL to UINT64_MAX. The result can then be anything,
> including 0, which makes an unexpired timer fire early or read back as
> expired. The nanoseconds may also not fit in a ktime_t.
>
> Fall back to a wide multiplication when cyc2ns() would overflow, and
> bound the result: it is never 0 for an unexpired timer, and never too
> large to be added to the current time. Deadlines that cyc2ns() could
> already handle are converted as before, and a far away one is waited
> for with a single soft timer.
>
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>

[Severity: Low]
This fixes a timer conversion overflow bug.  Should this include:

  Fixes: 53e724067a4e ("ARM: KVM: arch_timers: Add guest timer core support=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796901286.gi=
t.haseeb.ashraf@siemens.com?part=3D1
