Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508339;
	b=Pi5D8/ExFmOn5RGm5YiKbqpv+EFD8h7+0E+YJ8XXiOB2dpG5hmhRJw+oMzHkR5UQouig
	 wJasUxtuNWUt10fxcn1LThm681VgOa8jkEPpYgNC2tFVlXjXXSqRjfNzWHDcqb9mcZxkD
	 fVRx0KFJf9EnaG5gEYXasDGeL+wZh9bI1xhPYyopcLoULkfaOnH8Eda73+4dtoLR2cXxs
	 GsrwFGRQHjZEHxxBdEnVT8GWBsLfEzcIx4k0VKi7amleAkQbuu+C/GOBHBKgRqaRgRc0A
	 vvGcLz3URVXK7CmdzHH8gwRZ6FnU0KNz9FFKl14q4FkZSDWyw8LTtHmV/WRrx4mESXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508339;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7Z0xaBQ9fZ2lG7Imio8lIIWj0QAzPrdKz1jn86vpZ6Q=;
	b=fawC+VORn7wLVhjopS2gl8Lz300DSibqs20LuJubYXBerDRz1Pxif0zzKgf4tmf68RRk
	 s4dYMpFaGWWoEKParQ6vRxD9TePWWnEn0SQxTJEqoU2AiYAQthFL9yzR78ccM5HNAhz6p
	 D+JP9QyblyAiFMiMURhdQnwIPZQLEQkO7KtZRBBc54xNxRFlXlfajOnSmb+QxhiPO4XcY
	 UiRLW77lvQ5W0DlFNlqNZj8wDfks692O/KkUmRUO7y2fPDd5FvD3q/uWllSjpQOylTIQl
	 VrozO8aYiP2x1t0RFRiTGtK+16W4dC1honjyrLm8WYtHPYshc3pWfop4ggKlx0cFFTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STCRwa0P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5676E606A33F;
	Thu, 17 Dec 2026 11:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STCRwa0P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03FB31F00936;
	Thu, 17 Dec 2026 11:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508339;
	bh=7Z0xaBQ9fZ2lG7Imio8lIIWj0QAzPrdKz1jn86vpZ6Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=STCRwa0Pv5Ht2QBri4yxgI4eVbthau6mn3jZ1Giob+Jnhqdu9u2DMxIx8WxI/1Sr6
	 GslQlUurEupbLd2pnLV5TpcAkvrDPOufPW5+r97PhQaANXKbo+mTMzwlgOw4lMwnKA
	 jVmQDyDjVfVurMUH1Ac/xGnAaqshlL5Dfd4T+CFmL+HikgvQBwS+om6YhrZkXZiIIl
	 3zMdFEdCtT0+oUrp9x1Z9VQMwlnudaGU2qndoROlZ/j2C4ZGcJhbPLwpPjVliVexuo
	 NpGlYlrF9ja3Ej4j5GexKm0WPe1X8lXBFzRr2b5oE8GZBjkSzehOBj4YD8BV2hXClr
	 yIm3zDYtML9Xg==
Message-ID: <sashiko-outbox-275166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/10] KVM: arm64: vgic-v5: Report irqfd resampling as
 unsupported
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sascha Bischoff" <sascha.bischoff@arm.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261217-kvm-vgicv5-fixes-v1-9-4e187e919e8f@arm.com>
References: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
 <20261217-kvm-vgicv5-fixes-v1-9-4e187e919e8f@arm.com>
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
Date: Thu, 17 Dec 2026 11:52:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: KVM_IRQFD still allows KVM_IRQFD_FLAG_RESAMPLE on
  VGICv5 VMs
- [Medium] KVM: arm64: KVM_CAP_IRQFD_RESAMPLE advertised on GICv5-only
  and no-VGIC hosts
- [Low] KVM: arm64: data race on no_irqfd_resample in
  kvm_vm_ioctl_check_extension()
--

commit d36217b4fefaa911db8d7b06c9412f9bbce8936f
Author: Sascha Bischoff <sascha.bischoff@arm.com>

KVM: arm64: vgic-v5: Report irqfd resampling as unsupported

This commit adds a no_irqfd_resample flag to struct vgic_dist, sets it
during VGICv5 creation, and uses it to report KVM_CAP_IRQFD_RESAMPLE as
unsupported on VGICv5 VMs.

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 6db64bf201feb..5aee0280561a1 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -410,6 +410,9 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, lon=
g ext)
>  	case KVM_CAP_IRQCHIP:
>  		r =3D vgic_present;
>  		break;
> +	case KVM_CAP_IRQFD_RESAMPLE:
> +		r =3D !kvm || !kvm->arch.vgic.no_irqfd_resample;
> +		break;

[Severity: Medium]
Should arm64 also override kvm_arch_irqfd_allowed() to reject
KVM_IRQFD_FLAG_RESAMPLE when kvm->arch.vgic.no_irqfd_resample is set?

Without an arm64 override, kvm_irqfd_assign() falls back to the weak
default in virt/kvm/eventfd.c and still accepts KVM_IRQFD_FLAG_RESAMPLE on
a VGICv5 VM when userspace probes KVM_IRQFD directly.

Because VGICv5 never calls kvm_notify_acked_irq(), a level-triggered SPI
asserted through that irqfd stays permanently asserted and resamplefd is
never signaled.

[Severity: Medium]
Can this still advertise KVM_CAP_IRQFD_RESAMPLE on a GICv5-only host or a
host without an in-kernel VGIC?

When userspace queries /dev/kvm (kvm =3D=3D NULL) or queries a VM fd before
KVM_CREATE_DEVICE, this returns 1 even if vgic_present is false or
vgic_v5_probe() only registered KVM_DEV_TYPE_ARM_VGIC_V5 because
ARM64_HAS_GICV5_LEGACY is absent.

Userspace then assumes irqfd resampling is available even though no VM on
the host can support it.  Gating this on vgic_present &&
(kvm_vgic_global_state.type =3D=3D VGIC_V2 || vgic_host_has_gicv3()) in
addition to the per-VM check would report 0 on those hosts.

[ ... ]

> diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-i=
nit.c
> index 7050e274b7420..0ae1ed7cd210f 100644
> --- a/arch/arm64/kvm/vgic/vgic-init.c
> +++ b/arch/arm64/kvm/vgic/vgic-init.c
> @@ -217,6 +217,9 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
>  		 * time they will be correct.
>  		 */
>  		kvm_timer_init_vm(kvm);
> +
> +		/* VGICv5 doesn't notify KVM when an interrupt is deactivated. */
> +		kvm->arch.vgic.no_irqfd_resample =3D true;
>  	}

[Severity: Low]
Is there a data race between this plain write to
kvm->arch.vgic.no_irqfd_resample and the lockless read in
kvm_vm_ioctl_check_extension()?

CPU0                                 CPU1
KVM_CREATE_DEVICE                    KVM_CHECK_EXTENSION
  ...                                  kvm_vm_ioctl_check_extension()
  kvm_vgic_create()
    no_irqfd_resample =3D true             !kvm->arch.vgic.no_irqfd_resample
                                           <-- data race (no locks held)

kvm_vgic_create() runs under kvm->lock and kvm->arch.config_lock, while
kvm_vm_ioctl() dispatches KVM_CHECK_EXTENSION with no locks held, so
concurrent calls on the same VM fd trigger a KCSAN data race.

Pairing WRITE_ONCE() here with READ_ONCE() in
kvm_vm_ioctl_check_extension() eliminates the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-kvm-vgicv5=
-fixes-v1-0-4e187e919e8f@arm.com?part=3D9
