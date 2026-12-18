Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609465;
	b=DNOmqOyIgrQYtLRGTiic7b2NBKF3Yj/JM6Ad7SO9uhj6XesNWD30ZFTrNkWMdx7op0Ki
	 4A49KZKD9HA3EGhg9fPZE8PGD5UPyYKMYi3vFvP/6JUH4ArxDEuOxcr5dG19db4tEDBkj
	 m7Vqxj1ItgDXVDrh4B3HXVOebbWuLaXyYVsGsSGQLqcAS7nYXu1jANTFVxfpk1UYdwFBE
	 VTLg0Ei5H6hPdyDckRbVFj3KjBNmIrssX7YNJuGBX8qrjMy6eWMOmaRyggAvzFiX/0pCx
	 uAOTi2ctn8C9EMaqAA9rYx12SCKs3QnBEcn9NPKbv2adGhZru+ju9IFn39XUTOWq7Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609465;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OKO/yvo+yqRnViHMahyXrnFavDCMWFtmGuEYXmU0Gm4=;
	b=cwuet5hJfBfIS0A6QNdmfOoMny8rdI9GgFooJ8aPLNPVWWuiqjoJ/yIH1kK6f8toFh3R
	 v1jpKhHkDMWrHXCBx2YUZjMluyBGeC6nVyIT9lMMYv8j2wWnpT6HagR9mdyByZgPcdyIk
	 AOO3e8HvXJWxP0HGg4xW2FAKaEHswxeCDTpV4Y5EnlTK5CmfEkmK5WVa9notmHa9ie6Gh
	 UxDdmTgsjUi3S+ToeP1ucex/MyYQucreD3iNwNCJ3bUSYujid5nBdNDE/R3vsFO+BZcL5
	 tuIg29MSiq2wziGZvMJwS5VVtADPBCsPSOQvy+4N3rnO9nga7Cd06HpxAiW8rDx+7lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIoMaUuQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE58606A32D;
	Fri, 18 Dec 2026 15:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIoMaUuQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302501F000DB;
	Fri, 18 Dec 2026 15:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609465;
	bh=OKO/yvo+yqRnViHMahyXrnFavDCMWFtmGuEYXmU0Gm4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NIoMaUuQgW6FWKRBhiBQblWD+V7YRc395ncQ+TrfkEW5o1JMzwv3UIhcxW2uirkGB
	 Uz+qFJkhB16gsHiQupD/2888v7SxtMm3REJd9AbxRRkNtADjcXk6KIJc3zJNuN6dZv
	 m4s623ASLqhi5gKcQuo08mvCVRN/jikQjGMpdWY+63KYpp1xWdVgiXMu0m9k4hFLgP
	 agdL+Wo6foL4+J0PvI7eIFLGfQolL3KtAJMYqG4mLFTId0e6i0XSmHw10uxp0vWFvf
	 Kc2qfBv1ot3247LFGVKTH8WIUaVbzq2/c5BztiLkZHPRe4skHGQCdakZcMKn3CEA6H
	 xlfT3BATeK7KA==
Message-ID: <sashiko-outbox-278117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/10] KVM: arm64: vgic-v5: Report irqfd resampling
 as unsupported
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sascha Bischoff" <sascha.bischoff@arm.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261218-kvm-vgicv5-fixes-v2-9-99358ca7fa6b@arm.com>
References: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
 <20261218-kvm-vgicv5-fixes-v2-9-99358ca7fa6b@arm.com>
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
Date: Fri, 18 Dec 2026 15:57:44 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: arm64: KVM_CAP_IRQFD_RESAMPLE advertised on GICv5-only
  and no-VGIC hosts
- [Low] KVM: arm64: missing read ordering in kvm_arch_irqfd_allowed()
- [Low] KVM: arm64: data race on no_irqfd_resample in
  kvm_vm_ioctl_check_extension()
- [Low] KVM: arm64: missing load ordering in kvm_arch_irqfd_allowed()
--

commit 4e746b820e056bce49d6fc8f7316c3cecf811725
Author: Sascha Bischoff <sascha.bischoff@arm.com>

KVM: arm64: vgic-v5: Report irqfd resampling as unsupported

This commit records no_irqfd_resample on VGICv5 creation, uses it to report
KVM_CAP_IRQFD_RESAMPLE per VM, and rejects resampling irqfds in
kvm_arch_irqfd_allowed().

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 6db64bf201feb..1c748492a4bbd 100644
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
Should KVM_CAP_IRQFD_RESAMPLE return 1 on hosts that cannot create a
resampling-capable VGIC?

On a native-only GICv5 host without ARM64_HAS_GICV5_LEGACY, vgic_v5_probe()
registers only KVM_DEV_TYPE_ARM_VGIC_V5, and on hosts with !vgic_present no
in-kernel VGIC can be created at all.  In both cases, querying
KVM_CAP_IRQFD_RESAMPLE on /dev/kvm (where kvm is NULL) or on a VM fd before
KVM_CREATE_DEVICE returns 1 even though KVM_IRQFD with
KVM_IRQFD_FLAG_RESAMPLE statically fails for every VM.

Gating the capability on host support for a resampling-capable VGIC (such as
vgic_present and VGIC_V2 or vgic_host_has_gicv3()) in addition to
(!kvm || !kvm->arch.vgic.no_irqfd_resample) would avoid advertising a
statically unsupported mode.  Commit "KVM: selftests: Check irqfd resampling
capability on VGICv5" also asserts that the /dev/kvm and pre-VGIC VM queries
return 1 and would need adjusting for GICv5-only hosts.

[Severity: Low]
Can this unlocked read of kvm->arch.vgic.no_irqfd_resample race with
kvm_vgic_create()?

kvm_vm_ioctl() handles KVM_CHECK_EXTENSION without holding kvm->lock or
kvm->arch.config_lock, while another thread running
KVM_CREATE_DEVICE(KVM_DEV_TYPE_ARM_VGIC_V5) writes no_irqfd_resample =3D tr=
ue
in kvm_vgic_create().  Under CONFIG_KCSAN, these concurrent unmarked access=
es
trigger a data race report.

Pairing WRITE_ONCE() in kvm_vgic_create() with READ_ONCE() here avoids the
data race.

[ ... ]

> @@ -1131,6 +1133,19 @@ bool kvm_arch_intc_initialized(struct kvm *kvm)
>  	return vgic_initialized(kvm);
>  }
> =20
> +bool kvm_arch_irqfd_allowed(struct kvm *kvm, struct kvm_irqfd *args)
> +{
> +	/*
> +	 * Plain irqfds work with all VGIC models. Resampling needs an
> +	 * interrupt deactivation notification, which VGICv5 cannot
> +	 * readily provide.
> +	 */
> +	if (!(args->flags & KVM_IRQFD_FLAG_RESAMPLE))
> +		return true;
> +
> +	return !kvm->arch.vgic.no_irqfd_resample;
> +}

[Severity: Low]
Does kvm_arch_irqfd_allowed() need read ordering against
kvm_arch_intc_initialized()?

kvm_irqfd_assign() calls kvm_arch_intc_initialized() and then
kvm_arch_irqfd_allowed() with no locks held and before entering irq_srcu:

CPU0                            CPU1
kvm_vgic_create()
  no_irqfd_resample =3D true
vgic_init()
  dist->initialized =3D true
                                kvm_irqfd_assign()
                                  kvm_arch_intc_initialized()
                                    reads initialized =3D=3D true
                                  kvm_arch_irqfd_allowed()
                                    reads no_irqfd_resample =3D=3D false
                                    <-- bypasses -EINVAL

On arm64, the conditional branch between reading initialized and reading
no_irqfd_resample does not enforce load-load ordering, and LTO can also
reorder plain loads.  A racing thread can therefore register a resampling
irqfd on a VGICv5 VM whose resamplefd will never be signaled.

Pairing smp_store_release(&dist->initialized, true) in vgic_init() with
smp_load_acquire() in vgic_initialized() (along with WRITE_ONCE()/READ_ONCE=
()
on no_irqfd_resample) closes this ordering gap.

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
Is this plain store to no_irqfd_resample, together with the plain store
dist->initialized =3D true in vgic_init(), properly ordered for lockless
KVM_IRQFD callers?

synchronize_srcu_expedited(&kvm->irq_srcu) during VGIC initialization does
not order kvm_irqfd_assign() because the irqfd path does not enter irq_srcu
until after kvm_arch_intc_initialized() and kvm_arch_irqfd_allowed().  As a
result, a concurrent KVM_IRQFD(KVM_IRQFD_FLAG_RESAMPLE) call can observe
initialized =3D=3D true with a stale no_irqfd_resample =3D=3D false on arm6=
4,
allowing a resampling irqfd to attach to a VGICv5 VM, and the unmarked
accesses also trigger KCSAN data races.

Publishing dist->initialized with smp_store_release() (similar to
dist->ready) paired with smp_load_acquire() on readers, and using
WRITE_ONCE()/READ_ONCE() on no_irqfd_resample, would ensure ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-kvm-vgicv5=
-fixes-v2-0-99358ca7fa6b@arm.com?part=3D9
