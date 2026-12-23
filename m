Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000410;
	b=LyOPj0nIr+G1OHUskQDJuAT/q+nAoTBNY4wNk2LCYx5XMFKKGS0KsPNCc/srTYWBLucN
	 ZsHfD2msUzncqsPz5vJeDkstRWLdqElYPeMHxCw14H/YlIQP/6NKYFHY+nE3ayEXMB2n+
	 jUIrVK0miNUpa7NXsQKxEohRnpT151rqJeXEk/6767hsiO8qFNF7T+dn509VK0mV/gbgH
	 ezraga4wAvGdWXpoAhBu6AOdegSH6OGH/kGMYJqXqEYWkL49BZEnhuxnoc5HObMWIEI/y
	 KWaXMfqwRAqqNnXD86pf41pwDoHlE5BIy5WMFkAIuqV/MCaTXYsLZ3qCJ8Ns0rfqe+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000410;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/3c5vNjdZ7LpNtnpeJ1FeUlREBy9Lw/fqgiEGXv64tk=;
	b=SI1MduKwgjWbNoqnTe2bMhwTGFc8yfqYNm4m7M3PxdiLqKoV4WEMyV6+LNqg0RRYtKsr
	 g1ua41gDTpO5sg+m76rFKGCYA3JQl9V/9G+i2uWvH/SoYnUjUtRCHmPp89bx2gQ/S7fcn
	 ag3OpeiJ5KtApHwDEvX/D94TAnRo1yjzr69zTia6x9Zz7h/Exq3HvtPSHDrbYpG8rEOaT
	 CEXEVGsoWVhLgQwPhrPRzZXAHoODPYVLv1+DiXvxWFR2CO8HGCigLFNQJLhUH2CglHGPr
	 9oMArY7JWIuucK+i4/++hWPlCxQrqRPpYJ9FkqNjGlTL4j/a9jpzIFPGih8t356e8jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0dRJj+Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874B3606A31A;
	Wed, 23 Dec 2026 04:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0dRJj+Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF52C1F000D9;
	Wed, 23 Dec 2026 04:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000410;
	bh=/3c5vNjdZ7LpNtnpeJ1FeUlREBy9Lw/fqgiEGXv64tk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V0dRJj+YSvSKeUBVEkCWNjbODmIegoSeJRomYtEMqvUFMPaeigIChxivaTH3KAdM/
	 eJo5CgMNqXOC+4PxzlbsfHgBLG+2wc+TbF7iE0oMe6foA60dYOeSR3hQs/D+xTvlrD
	 4XGJOMo+EIPYvAzgFaqzC5/HZPZBVBVF30Yp7JAtIHPLN2oYv24qgsQpR4Hb7DtAm2
	 tQ0d33t/NdPxp5guM6d0isy7/euNDeAfd0TzJPk/rvEemfsU5tlJQ+tKkJLgbVTU4L
	 b995lNiobFj1x8Asd+wQoZXezfw1/tlvmXnCbG9xmPIalTcnh+EwWdkSwJHNN+8Mh/
	 rNuioBniCbIzQ==
Message-ID: <sashiko-outbox-285499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 63/86] KVM: Allow architectures to restrict dirty
 logging modes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-64-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-64-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:33:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kvm: KVM_CLEAR_DIRTY_LOG bypasses
  kvm_arch_manual_dirty_log_supported()
--

commit a732dcfe1a68436cc91367f726dd14c954093d3c
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: Allow architectures to restrict dirty logging modes

This commit introduces kvm_arch_dirty_ring_supported() and
kvm_arch_manual_dirty_log_supported() to let architectures opt out of
dirty rings and manual dirty-log protection during capability discovery
and enablement, and opts out of both in arm64 PVM mode.

> diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
> index 8f6fa9aef2c58..7f6774c85f88b 100644
> --- a/virt/kvm/kvm_main.c
> +++ b/virt/kvm/kvm_main.c

[ ... ]

> @@ -5144,6 +5148,9 @@ static int kvm_vm_ioctl_enable_cap_generic(struct k=
vm *kvm,
>  	case KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2: {
>  		u64 allowed_options =3D KVM_DIRTY_LOG_MANUAL_PROTECT_ENABLE;
> =20
> +		if (!kvm_arch_manual_dirty_log_supported())
> +			return -EINVAL;
> +
>  		if (cap->args[0] & KVM_DIRTY_LOG_MANUAL_PROTECT_ENABLE)
>  			allowed_options =3D KVM_DIRTY_LOG_MANUAL_CAPS;

[Severity: Medium]
Can userspace still invoke KVM_CLEAR_DIRTY_LOG when
kvm_arch_manual_dirty_log_supported() returns false?

KVM_CLEAR_DIRTY_LOG does not require enabling
KVM_CAP_MANUAL_DIRTY_LOG_PROTECT2 first. Both native and compat handlers
reach kvm_clear_dirty_log_protect(), which only checks
kvm_use_dirty_bitmap(kvm).

In arm64 PVM mode, userspace can still clear dirty bits and run
kvm_arch_finish_dirty_log() -> pvm_wp_all() while vCPUs are running,
allowing concurrent guest writes to be missed.

Checking kvm_arch_manual_dirty_log_supported() in
kvm_clear_dirty_log_protect() would cover both ioctl paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D63
