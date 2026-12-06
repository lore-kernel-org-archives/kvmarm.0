Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566635;
	b=QFNJq0e6opH9STj30+H2A8/g+VxbvkmP0I767Au9HbTrXDihWXQAqgpcLBoUvQbbms28
	 4BZcRfRyKDYd11Nr+ZnmfAfln98ggAbcG5X3tm/POU0W0ObnFm03Dla8PGaKgbt7uoF0w
	 YyAP6w4x6CsHWULz3jwNljtVKLUs1d5CzTHeUNqx11nBQck+GfxOvXCxPphl93Boryjag
	 gnlVJ0Emtvp3bZsEWW8eNzxwBZR89MHm8tSoihYqlkHM2/7oYjwVHSRoNr9j5oFp2dK6A
	 vUFyNQNvdk6Wbuj0wLQL1uDUwCW0qNfoQdJm3/qKUxWKVNfi/HL2Z0Q7R88Yi3MmMAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=j+CvaIjuIo5KNQRSpcMXGtFYAkVy05n7b1awvFNXEyc=;
	b=ojFXr5r/ee5UpHXx+VAUY6k3M9xb2cZIbNgS17xfTDruw+/jN9YAmuVz3rXqJYdWPZXP
	 W4aHFePeV+53ojPZs7sTAkkJ4nbfIVueD90QHypX7sZ0ezS903SKDElde2Yqcd66y0UK/
	 ZvCtM+BZRsrQbTy8csrFEruBGdBPgDITmvlGlyT8IBEkb8BYJ34K8G7lqLPHB2DMrnxwH
	 MyiMPHVGqPt/qb3GtgsBU5YSDg+P0425HDmJR/l+NVorsuov+pEf2yFoHqrX74SsKWjdJ
	 ea+I0gTDcOgyTAtW3JwxVvvA+eB1RDrGnShZNzJV7NgC2y2tUPSjqJGpbyqjumrWMaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mvz7YxSC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4655E606A31F;
	Sun,  6 Dec 2026 14:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mvz7YxSC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE6DD1F0092B;
	Sun,  6 Dec 2026 14:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796566635;
	bh=j+CvaIjuIo5KNQRSpcMXGtFYAkVy05n7b1awvFNXEyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mvz7YxSCPK8PnkSSOUKb77EqQdKfzVbvaweURXvK+bgcZYh2VMunifbpdFJdsJMPw
	 OTgBTuuO5YCRHgTlO5Z5VJCkdH32sha3U4HG/jTpVwU5HvKu+X9EW2XFXmYEP/d2ch
	 B/UOmDu6zTosV0yCfI8ZzC+0ey2YXY8hm1lH/xRXl0Zd/MCaQqHDDvVwbHwOtX6rGv
	 X8t0jMILJ/LfrOkz/Kf2ssqq02se3x9s5zY/DYP5ltbF7Xf3bC3CcE6+NH1rZimxMV
	 7rXSw8NlmlgwspRHii0g/zPEyOBlUjlQMWN0TaRBWSzdqt9wxNPHjIXWosF0Hlpx7m
	 laTAAldxlL5Vg==
Message-ID: <sashiko-outbox-252477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/10] KVM: arm64: Synchronize vSGI state when restoring
 GICD_CTLR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia He" <justin.he@arm.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261206135354.1519499-8-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
 <20261206135354.1519499-8-justin.he@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:17:14 +0000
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
- [Medium] KVM: arm64: eager vgic_v4_configure_vsgis() amplifies ITS
  restore commands
- [Medium] KVM: arm64: vgic_v3_map_resources() ignores
  vgic_v4_configure_vsgis() error
--

commit daa800de3d86d8c43f48f1209071a9a59ac9ec3b
Author: Jia He <justin.he@arm.com>

KVM: arm64: Synchronize vSGI state when restoring GICD_CTLR

This commit moves the GICD_CTLR nASSGIreq switch and distributor-enable
queueing into a shared helper called by both guest and userspace writes,
queues pending SGIs when switching back to SW, and returns -EIO from
vgic_v4_configure_vsgis() on failure.

> diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v3.c b/arch/arm64/kvm/vgic/vgi=
c-mmio-v3.c
> index f97bf8fc3a79d..66d7dc71d7c75 100644
> --- a/arch/arm64/kvm/vgic/vgic-mmio-v3.c
> +++ b/arch/arm64/kvm/vgic/vgic-mmio-v3.c

[ ... ]

> @@ -205,6 +224,7 @@ static int vgic_mmio_uaccess_write_v3_misc(struct kvm=
_vcpu *vcpu,
>  		}
>  	case GICD_CTLR: {
>  		bool was_enabled =3D dist->enabled;
> +		bool was_hwsgi =3D dist->nassgireq;
> =20
>  		/* Not a GICv4.1? No HW SGIs */
>  		if (!vgic_supports_direct_sgis(vcpu->kvm))
> @@ -212,10 +232,7 @@ static int vgic_mmio_uaccess_write_v3_misc(struct kv=
m_vcpu *vcpu,
> =20
>  		dist->enabled =3D val & GICD_CTLR_ENABLE_SS_G1;
>  		dist->nassgireq =3D val & GICD_CTLR_nASSGIreq;
> -
> -		if (!was_enabled && dist->enabled)
> -			vgic_queue_pending_irqs(vcpu->kvm);
> -		return 0;
> +		return vgic_v3_ctlr_updated(vcpu->kvm, was_enabled, was_hwsgi);
>  	}
>  	}

[Severity: Medium]
Does calling vgic_v4_configure_vsgis() immediately on a fresh VM
(!dist->ready) multiply the synchronous ITS commands needed during
live-migration restore?

When userspace restores GICD_CTLR with GICD_CTLR_nASSGIreq set before the
redistributor registers, vgic_v4_enable_vsgis() now runs against
reset-default SGI state (up to 32*N its_send_single_vcommand() round-trips)
and sets irq->hw =3D true.  Each subsequent redistributor write then hits t=
he
HW SGI path in vgic_mmio_write_group(), vgic_mmio_write_priority(),
vgic_v3_uaccess_write_pending(), and the enable handlers, issuing synchrono=
us
VSGI + VSYNC commands under its->lock and busy-waiting with IRQs disabled
under irq->irq_lock.

For a fresh N-vCPU restore, this expands synchronous ITS round-trips from at
most 32*N to 80*N-112*N, inflating live-migration downtime and host ITS
contention, while vgic_v3_map_resources() still runs
vgic_v4_configure_vsgis() on first KVM_RUN.

Deferring vgic_v4_configure_vsgis() while !dist->ready keeps fresh restores
to a single batched pass on first KVM_RUN while still synchronizing
immediately on reset or in-place restore.

> diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
> index b2fd23366aff9..d9b3ea783bbd7 100644
> --- a/arch/arm64/kvm/vgic/vgic-v4.c
> +++ b/arch/arm64/kvm/vgic/vgic-v4.c

[ ... ]

> @@ -206,12 +211,12 @@ static int vgic_v4_disable_vsgis(struct kvm_vcpu *v=
cpu)
>  	return 0;
>  }
> =20
> -void vgic_v4_configure_vsgis(struct kvm *kvm)
> +int vgic_v4_configure_vsgis(struct kvm *kvm)
>  {
>  	struct vgic_dist *dist =3D &kvm->arch.vgic;
>  	struct kvm_vcpu *vcpu;
>  	unsigned long i;
> -	int ret;
> +	int ret =3D 0;
> =20
>  	lockdep_assert_held(&kvm->arch.config_lock);
> =20
> @@ -225,11 +230,14 @@ void vgic_v4_configure_vsgis(struct kvm *kvm)
>  		if (ret) {
>  			/* There is no way back from a partial switch */
>  			kvm_vm_dead(kvm);
> +			ret =3D -EIO;
>  			break;
>  		}
>  	}
> =20
>  	kvm_arm_resume_guest(kvm);
> +
> +	return ret;
>  }

[Severity: Medium]
Should vgic_v3_map_resources() drop its call to vgic_v4_configure_vsgis(),
or at least check and propagate its return value?

vgic_v3_map_resources() in arch/arm64/kvm/vgic/vgic-v3.c still calls
vgic_v4_configure_vsgis(kvm) and ignores the new -EIO return.  Because
kvm_vcpu_ioctl() checks vm_dead before taking vcpu->mutex, a first KVM_RUN
racing with a failing userspace GICD_CTLR restore can proceed into
vgic_v3_map_resources() on the dead, partially switched VM:

CPU0                              CPU1
vgic_v3_attr_regs_access()
  lock(&vcpu->mutex)
  vgic_v4_configure_vsgis()       kvm_vcpu_ioctl(KVM_RUN)
                                    if (kvm->vm_dead) /* false */
                                    mutex_lock_killable(&vcpu->mutex)
    kvm_vm_dead(kvm)
    return -EIO
  unlock(&vcpu->mutex)
                                  kvm_arch_vcpu_run_pid_change()
                                    kvm_vgic_map_resources()
                                      vgic_v3_map_resources()
                                        vgic_v4_configure_vsgis()
                                          <-- ignores -EIO, returns 0

vgic_v3_map_resources() then re-issues failing ITS commands on the dead VM
and returns 0, letting kvm_vgic_map_resources() register dist_iodev and set
dist->ready =3D true before check_vcpu_requests() catches KVM_REQ_VM_DEAD. =
 If
userspace GICD_CTLR writes synchronize eagerly, the call in
vgic_v3_map_resources() is also redundant on healthy VMs (unless deferred
while !dist->ready, in which case its return value should be propagated).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206135354.1519=
499-1-justin.he@arm.com?part=3D7
