Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408630;
	b=wjQde8pqnsWEFh997EKa5JG+wzVMtyxyVuZ+jWhu9M/lpo3xOpP1h1qnPRpo/b/Hg3RH
	 SV5XrUF9xklKkrRR8TTfU0tC2syb7L2m4Vbo7Lq/J096eYo7C/c6+UO553W4eH1J2K37k
	 DeJSwjuYE23m7WmGQ695TcFN6GfXC1HWi5rZDCgxKaD3twrXfvARd7CbBmSIe2DRtYIhg
	 xDWDzbdWxkDZm7TE+1uUIB8pU2dFKDEeMZaPqsxY7Y4tt+eenwxEFH6E3FVkgrNZWVK1t
	 pMd5cCaR/VZ7A4tE/f297mkiYhuHIGMINRb+9BzbIgbNtaPsn5gMmb41gqBBgxRjEBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=16dS5XtYPzESY7AnbpjUWU3ms0dy5N+B8Jrr7cIagt4=;
	b=Ngsu1nxr1g6xBPJd5GHFleZhAfL96vpwTssveqNnUx1BnxdL8/1oAgtr7+eKeeLMHmr9
	 eAiEM2aZpZT/eBgkJdyB0QQrrA5TJXynyuYcjM9rB6wqbOth5cmAd+GsWSj4cAJRptiIb
	 WlaYBho8Ub8O/9RbR1hhRomSQOf7+sDsW6fmifEAZTJFr1pZSYn+vDLEMh5HDCpPa2hSz
	 5ZkmXAjf6m9KXpdMnB0UoEJLVYRooops4KV14JaELfbyGpncf+idyK1edZJoq2vnVWYiy
	 mnPgXXAaCAsIoegr7kHYUvO5RQKnb58y1zJZVRLgrbFzue1REzKpDjZ69VuG7HRV7rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSRKwn+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B9E606A322;
	Fri,  4 Dec 2026 18:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSRKwn+q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF9D51F0093B;
	Fri,  4 Dec 2026 18:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408630;
	bh=16dS5XtYPzESY7AnbpjUWU3ms0dy5N+B8Jrr7cIagt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TSRKwn+qYliC8YGJNGvzqF45fv+c/M6doOzcAac5V2ngSjfdah4LBaeuft1tHASM1
	 IU7bXqemMiC+fAeR8spyYI1bak07OBm0MbcQPSujNC7+fdv1cC82QFFb7NpRZzM+iF
	 bRuFIkjasq0ihoCxM89s3L1ijepqGmGe3YyALtH9fdaXC5isp6/B6Bc2MDc7I2v/hY
	 BEjWD7EP6W2CnKT5YYf10w88Zp/oJLP5hs86Rw6gNz/ouGnVZkjDr8TjlUgMYR5P8a
	 mY/pNQayPFoN9xi9RTe1R8iqWb/hs2VWv2Dl7pHt2j6rhIW3l3bi6tWnrz4BgMltXD
	 7urY3/V+iXFzg==
Message-ID: <sashiko-outbox-250414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] KVM: arm64: vgic-its: Add signal checks in
 scan_its_table()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paolo Bonzini" <pbonzini@redhat.com>, kvm@vger.kernel.org
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261204175740.2153746-4-pbonzini@redhat.com>
References: <20261204175740.2153746-1-pbonzini@redhat.com>
 <20261204175740.2153746-4-pbonzini@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:23:49 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: scan_its_table() returns raw -EINTR on
  signal_pending()
- [Low] KVM: arm64: vgic-its: document -EINTR for
  KVM_DEV_ARM_ITS_RESTORE_TABLES
--

commit c47af74ba02a050024193468999b27c29d77d85d
Author: Raghavendra Rao Ananta <rananta@google.com>

KVM: arm64: vgic-its: Add signal checks in scan_its_table()

This commit adds a signal_pending() check to the scan_its_table() loop so
KVM_DEV_ARM_ITS_RESTORE_TABLES returns -EINTR when a signal is pending.

> diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-it=
s.c
> index 82f7d052efcb3..9c81a8656e943 100644
> --- a/arch/arm64/kvm/vgic/vgic-its.c
> +++ b/arch/arm64/kvm/vgic/vgic-its.c
> @@ -2171,6 +2171,9 @@ static int scan_its_table(struct vgic_its *its, gpa=
_t base, int size, u32 esz,
>  		int next_offset;
>  		size_t byte_offset;
> =20
> +		if (signal_pending(current))
> +			return -EINTR;
> +
>  		ret =3D kvm_read_guest_lock(kvm, gpa, entry, esz);
>  		if (ret)
>  			return ret;

[Severity: Medium]
Can returning raw -EINTR on signal_pending(current) cause spurious
KVM_DEV_ARM_ITS_RESTORE_TABLES failures?

signal_pending() also triggers on TIF_NOTIFY_SIGNAL task_work (such as
io_uring) and SA_RESTART signals.  Because arch_do_signal_or_restart() only
restarts -ERESTART* codes, raw -EINTR reaches userspace and aborts restore
in VMMs that do not expect or retry -EINTR on this one-shot ioctl.

Switching to -ERESTARTSYS or retrying in userspace is also not idempotent:
vgic_v3_lpi_sync_pending_status() clears pending bits in guest GICR_PENDBAS=
ER
RAM during restore, and rollback via its_free_ite() -> vgic_put_irq() frees
unqueued disabled LPIs, silently losing those pending interrupts on retry.

Checking fatal_signal_pending(current) instead avoids both spurious
interruptions and non-idempotent retries.

[Severity: Low]
Should Documentation/virt/kvm/devices/arm-vgic-its.rst be updated to list
-EINTR in the KVM_DEV_ARM_VGIC_GRP_CTRL Errors table if this ioctl can now
return -EINTR to userspace?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204175740.2153=
746-1-pbonzini@redhat.com?part=3D3
