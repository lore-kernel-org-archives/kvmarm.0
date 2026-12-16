Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415761;
	b=U+KVhEVIUW0rNyjYrtcUlRExeJVvnRz8N2yO+R3TxIg4egQb0iUYodm83Bt+xEs7KFC6
	 FUbduo4OS3gq7aAig7QhyQPKNb+EWus7pXF0lRbRVgfm5vlaMiM5ScDzNGeguLaFEpcfU
	 e5/9JugzowboofHU2qYIA2rVShP5aX7lx/IwDGt69ogPSMyILwspHQhkT0ZdnU/f6BrzG
	 U1SAZWsiT71xlTBdpshie0y4mntd/oH/kzF5ymtBZSOTmf2Ixvfk275YJujxdTDmFkPlQ
	 BxVlgeNKTWjJ5eJ5msxNv7cHW2KT6S/lBRLNPIKtUbnBFffEyeem0vM1kv4DGKCmZAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415761;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ykxo1Ld3ObrXxOH4/7AppYQLSccgcgprkk/bIk+Indo=;
	b=jHqK3s07jOFIFa73XTa89XZURusnaAyI0r1kQuDuXi3TKA8s1kmXsuBwWFy97Df18SR8
	 6V72p8GyU3LHwWGwnF7axKFNmTpDrLuaSI6ve1jsjl+bw/DuaZ4aa8GNsCNbVQbBW/ckn
	 tSMfyrdQkk4niULtHbdRuTqVLO4MS9MXHCWIbnwzlU44S/DcdJotoz6NzN8iE46tw9GSi
	 uS8LhRHaRrmyB+PhOaZOFaWDaDj8vToXgVXFEG5epA8mSrl4rfEgFpPMa90v01mGMKMI1
	 YHUhOFR6f5zpBl/V9wA3s0Q3bMG6rwNCnigW/PenIkO4USwLHKItD/5jKsyYBiHV4Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fY7xRFC8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF96606A327
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 10:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fY7xRFC8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDB5B1F00936;
	Wed, 16 Dec 2026 10:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415760;
	bh=ykxo1Ld3ObrXxOH4/7AppYQLSccgcgprkk/bIk+Indo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fY7xRFC8sVrmkZC6tpzA2IJH/d/Z2tCr/SeucwtmS0CanBypi2b8F35u77ruKg9sr
	 OzXytGEIBWhr8YZxRWXnlhtDQmamZTQpRC5cGESctkHzUuYs1jw5/8xIRJu0WkgSg7
	 mvypAKwhjCtTRxnVhn1qnjDwn/evK5WxQVKh63dL9EFkkYynPojH3N5bjszbj5Lg6F
	 dRguKA+vy7sNKQptR1ECjLwBBJNVW0KC8V4pmFA+As1rCW33mQE6mq6/eFgwKFGziz
	 CW7rqnV+fNEWoWsnrNIi88xRqLlndDZV1WI2HW9o+P2hRQQn/MJyg/rj0jLsSIQEn9
	 UuHVKrsO29AWA==
Message-ID: <sashiko-outbox-272708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] KVM: arm64: vgic-v2: Fix __is_be() for EL0
 accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dan Carpenter" <dan@pereq.eu>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261216-vgic-v2-proxy-v2-3-2f9b7b54a699@pereq.eu>
References: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
 <20261216-vgic-v2-proxy-v2-3-2f9b7b54a699@pereq.eu>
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
Date: Wed, 16 Dec 2026 10:09:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: wrong Fixes trailer for __is_be() EL0 endianness fix
--

commit 4fe9e4b8674046cf226a4f87d64ab927db88d816
Author: Dan Carpenter <dan@pereq.eu>

> KVM: arm64: vgic-v2: Fix __is_be() for EL0 accesses
>
> This is similar to commit 69adec18e94f ("KVM: arm64: Fix reporting of
> endianess when the access originates at EL0"), where the endianness of
> EL1 and EL0 are different.  The SCTLR_ELx_EE bit is the endianness for
> EL1 and SCTLR_EL1_E0E is the endianness for EL0.  0 means little endian
> and 1 means big.  The __is_be() function assumes that we are in EL1 but
> we could be in EL0.
>
> It is very hard to trigger this bug.  You first have to have a GICv2
> host whose GICV region isn't page aligned which means KVM doesn't map
> GICV into the guest.  Then the guest kernel has to map its GIC CPU
> interface into userspace.  Finally, EL0 and EL1 have to use different
> endianness.
>
> Test SCTLR_EL1_E0E for EL0 accesses in __is_be().
>
> Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>

[Severity: Low]
Should the Fixes tag point to b220244d4179 ("arm64: vgic-v2: Fix proxying of
cpuif access") instead?

Commit bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP") used
vcpu_data_guest_to_host() and vcpu_data_host_to_guest(), which delegated to
kvm_vcpu_is_be().  The standalone __is_be() helper that only checks
SCTLR_ELx_EE was introduced later by:

  Fixes: b220244d4179 ("arm64: vgic-v2: Fix proxying of cpuif access")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-vgic-v2-pr=
oxy-v2-0-2f9b7b54a699@pereq.eu?part=3D3
