Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566173;
	b=26fSKsjAoBySlAYB+u/CoNjFqcBhxFq4lZ+3podfBO/YNAMnzvseQ6atwjgmMJTjutQf
	 t8IMKXbH8GytFNXwf5ANNY5Mqvg2+N47XSpa/Nh4k7zKpRf8HVtAWjYdVRpAYBwiCcUKn
	 8DXJwQCvB1d6VkBdSHymaGj9YU9LCD9Iq6rBcD1GGUE4N1fuPXDBsFBFjz63DN43pj/w4
	 ji3tXfu102WXlXJR4DAJeU4BWpOTARZ29z0qDOrBivYv7P8+gUuwG/x3Vu+kIod/8T5yP
	 vHkxsv7eLI9mOhtHNB6s0HQDKcKi8Ug/efTLOvK41b0J3mXFkcuQMrw2cxsPUUglB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5u9h5MFu6QoiikqiaW9EgHwmn8Bnh3VBmVo1315I4RU=;
	b=Lm/NIpezKv0kAAvVmH/aMyicwlvCpT1U2v1h+UFwH/vc6dd/+BnSm/FjbgdRg7gUk0O8
	 /4fDvCB1493QzmOSHeURpckmoNyfWNCW29HaennEYAkZt0XstFnNXcaeWhEW9SrjV99SQ
	 2IWCt6ggaEdqn1CmQB42D9V9ve1+ZmB3GII2A95+OhzvVQRTJIicZdhZ4QE70tmUgqpuG
	 rec7IRh2K43/DQogzdgFCvavEjuU6fPjLaScb7VKLkmUF9bOV+ILoCDiFk2KtsouFJCiC
	 a1UE/kpwGusJfYnH1LfD3bKS0Goutsgw5cHuO95FcXExwg1Uc0j1+N90NWPYaahtUyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTRj8WPk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851E2606A31F;
	Sun,  6 Dec 2026 14:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTRj8WPk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 018BB1F0092B;
	Sun,  6 Dec 2026 14:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796566173;
	bh=5u9h5MFu6QoiikqiaW9EgHwmn8Bnh3VBmVo1315I4RU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KTRj8WPku+LKn+xz3H7JcOvlLQoOt/Qr9fKVFqXUKRnbq3lDXW/2gTHfxKTq79VE6
	 hpARxY5wvi3cih6WKiH5t2B6VpCDiNzcH+ZWotMzP5OuMKb9U6+nzdThqcghRHhoz0
	 1pM6PuI0k4PgCzlcE8WZUIy9u0hT/N3P7gXkh9NfKkm0yirHwuAjmC8wyzrnXKoq9C
	 o8rYSiy8UJ7ANfq8vLNx9aBO+iCheQ1eQrtE18ckNF6qv7/10fm3SoOXW2ygECFd62
	 PcfcOKea6j7gj9+czpeMunVjp7VVDnLd2BYDCKVHRPp/bKdQ4UgBB03KNv9SBn/tqb
	 YUNpmA92Or9HQ==
Message-ID: <sashiko-outbox-252468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/10] KVM: arm64: Preserve vSGI state when pending
 queries fail
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia He" <justin.he@arm.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261206135354.1519499-2-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
 <20261206135354.1519499-2-justin.he@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:09:32 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: missing Fixes trailers for vgic_v4_disable_vsgis()
  bug fix
--

commit 45209fcf68e41b27c48a1207d778b5a0ae2fa9d6
Author: Jia He <justin.he@arm.com>

> KVM: arm64: Preserve vSGI state when pending queries fail
>
> vgic_v4_disable_vsgis() clears irq->hw before reading the pending state
> from the GIC. On failure, an uninitialised 'pending' is copied into
> pending_latch and the SGI is deactivated anyway.
>
> Switch the SGI to SW only after reading its pending state. On failure,
> leave the SGI in HW, drop the lock and reference, and abort the switch.
> Because rolling back already-switched SGIs would rely on the same
> failing ITS/redistributor operations, mark the VM dead before resuming
> the guest.
>
> Signed-off-by: Jia He <justin.he@arm.com>

[Severity: Low]
This looks like a bug fix for the premature irq->hw clear and SGI
deactivation in vgic_v4_disable_vsgis(), and for copying an uninitialised
pending variable into irq->pending_latch on failure.  Should this include:

  Fixes: bacf2c60548b ("KVM: arm64: GICv4.1: Allow SGIs to switch between H=
W and SW interrupts")
  Fixes: a4413a7c31cf ("KVM: arm64: Repack struct vgic_irq fields")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206135354.1519=
499-1-justin.he@arm.com?part=3D1
