Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000013;
	b=u9ztdbpNhu0eWqJ0b1y/YWNjRkHlUrmLODvP8wwi9IdDwI03mrPDLhIM9dA4YE4S66E9
	 /sTe1s8b7HanCw26n5UDTC6wthuIPuO6q8tUeq6kT6EV3Ers/nP8/OfUvkrWd1zMBWX54
	 l3vO4APNECBO1Nu2Rim/O6+hHjF9+oQ0nTQdo8ahQAdmSv1/4RiVzs0vL4lA6x8+FdjvA
	 pQOGHUoVSxCmvYmn3V1JxeIUfiE7rlM6OCFANJCq4Pg6FeoCitoQ3UMqCWCV0eInFm27D
	 AN2vlse6oSbMbpAT/PHyHS2mLt09VnXQsbfwLXPoEUp70LrCP8RVXyAfturN3OFxVjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5BHTu07JkYwpLurBuXB0174SAywlZMtSLaH52phvTpk=;
	b=bk8sxWptGnfrS3cxcV/RAH6/Vd3VGrEs33Csj2qcIzrmzBfxUIQtCvLixkwmvCgtQ6ee
	 K+6zIQYtQA9mEyFwwqj/cNb9AT9IKy2m1Bhk1hiE31gNbcyqHuZfRgSv/p85u4WM4dno0
	 m1fiNtr5pGvGNk1i8kaspRIx2qyCZ6xHmY36BgoEfwP/u6RwAiIgOc6S93KZHtYmmxJsC
	 xAnMCdEJzVUf4+h96Icl5FLXIyf1KZOkdxMzDWYvFN0jfbMsTJ0KigHCyy1xAbSyJ8Isr
	 DbSZKh8AIu2tWudA1RizUxEDh2yhmF6YsuycZ6Ws7O8V/dtZXsmDTD0z1w6h0unYwkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hn5IxuKf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AF6606A31A;
	Wed, 23 Dec 2026 04:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hn5IxuKf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B8D61F000D9;
	Wed, 23 Dec 2026 04:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000013;
	bh=5BHTu07JkYwpLurBuXB0174SAywlZMtSLaH52phvTpk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hn5IxuKfQ/dIfqax2++hk2tCXJEL4JmSFSHhOKM//1aBbeiH8aEc6XAz1EdL8l4bu
	 7gfYKVQ/Dk1/TeOWuctkYVsCMGT4L3fbRezF1+srDvXivlIudI1TUQ6Fy9hU9tFHww
	 bmsdPT44lPAiNobZ09pghZmC/BSG2aiC5ls3724y/B3+lhg9cBuR8qvPEMo4UgTdTj
	 zuVL6kYCfKDC5wIUGtfIlaGK271SKv25p5zkuzqYsdNaYy+6Lg5TZqKFwaUte/alZT
	 +chPmOkbs0aGb76DYrx7Yp2uEyXgv8C5N3/VZl/6/ZvzD751TSq2xUwhLcjyXnWJmD
	 WuE/tr5KUEAEg==
Message-ID: <sashiko-outbox-285485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 34/86] KVM: arm64: pvm: Emulate the GICv3 CPU
 interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-35-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-35-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:26:52 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] KVM: arm64: pvm_vgic_write_eoir1() prunes AP list before ack
  notification
- [Medium] KVM: arm64: redundant AP-list lock and rescan in
  pvm_vgic_write_eoir1()
- [Medium] KVM: arm64: unbounded IRQ-off retry loop in pvm_requeue_spi()
- [Low] KVM: arm64: TOCTOU race between pvm_vgic_pick_irq() and
  pvm_vgic_read_iar1()
- [Low] KVM: arm64: data race on cpu_if->vgic_vmcr in
  vgic_v3_{set,get}_vmcr()
- [Low] KVM: arm64: pvm: verify BPR1 minimum and shift in
  pvm_vgic_group_priority()
--

commit 99c969506dfac30876c856090529224bee11e2b3
Author: Qinxiong Yang <yangqinxiong@huawei.com>

KVM: arm64: pvm: Emulate the GICv3 CPU interface

This commit adds software emulation of the Group 1 GICv3 CPU interface
system registers for PVM guests, selecting and acknowledging interrupts
directly from the VGIC AP list.  It also updates GICD_IROUTER handling,
VMCR sanitisation, and VGIC target oracle behaviour for PVM mode.

> diff --git a/arch/arm64/kvm/pvm/vgic.c b/arch/arm64/kvm/pvm/vgic.c
> new file mode 100644
> index 0000000000000..7a2e8930c9931
> --- /dev/null
> +++ b/arch/arm64/kvm/pvm/vgic.c
> @@ -0,0 +1,351 @@

[ ... ]

> +static u8 pvm_vgic_group_priority(u8 priority, const struct vgic_vmcr *v=
mcr)
> +{
> +	return priority & (u8)(0xffU << vmcr->abpr);
> +}

[Severity: Low]
This question rests on an ARM GICv3 architecture detail that could not be
confirmed from non-KVM kernel source: when GICD_CTLR.DS is 1 (as exposed by
vgic_mmio_read_v3_misc()) and 5 priority bits are implemented
(VGIC_PRI_BITS =3D=3D 5), does ICC_BPR1_EL1 require a minimum binary point =
of
7 - PRIbits (2) and a group-priority mask of 0xff << (bpr1 + 1), rather
than PVM_VGIC_BPR_MIN (3) and 0xff << vmcr->abpr?

If the answer is yes, pvm_vgic_sanitise_vmcr() clamps guest and userspace
writes to ICC_BPR1_EL1 below 3 up to 3 instead of 2, and
pvm_vgic_group_priority() shifts one bit too few.  For vmcr->abpr =3D=3D 7,
(u8)(0xffU << 7) evaluates to 0x80 instead of 0x00, leaving bit 7 as a
group-priority bit so an interrupt with priority below 0x80 can still
preempt an active interrupt with priority 0x80 or higher when preemption
should be disabled.

[ ... ]

> +static u32 pvm_vgic_read_iar1(struct kvm_vcpu *vcpu)
> +{
> +	struct vgic_cpu *vgic_cpu =3D &vcpu->arch.vgic_cpu;
> +	struct vgic_irq *irq;
> +	struct vgic_vmcr vmcr;
> +	unsigned long flags;
> +	u32 intid =3D ICC_IAR1_EL1_SPURIOUS;
> +
> +	vgic_v3_get_vmcr(vcpu, &vmcr);
> +	raw_spin_lock_irqsave(&vgic_cpu->ap_list_lock, flags);
> +
> +	/*
> +	 * An injector can change pending state while we scan.  Revalidate the
> +	 * selected interrupt under its lock before performing the acknowledge.
> +	 */
> +	irq =3D pvm_vgic_pick_irq(vcpu, &vmcr,
> +				pvm_vgic_running_priority(vcpu));
> +	if (irq) {
> +		raw_spin_lock(&irq->irq_lock);
> +		if (!pvm_vgic_irq_deliverable(vcpu, irq, &vmcr,
> +					      pvm_vgic_running_priority(vcpu)))
> +			goto unlock_irq;

[Severity: Low]
Can pvm_vgic_read_iar1() return ICC_IAR1_EL1_SPURIOUS when another
deliverable interrupt is pending on ap_list_head?

pvm_vgic_pick_irq() releases irq->irq_lock before returning best, leaving a
window where a writer holding only irq->irq_lock can change its state:

CPU0                              CPU1
pvm_vgic_read_iar1()
  lock(ap_list_lock)
  pvm_vgic_pick_irq()
    lock(irq->irq_lock)
    /* picks best */
    unlock(irq->irq_lock)
                                  vgic_mmio_write_cpending()
                                    lock(irq->irq_lock)
                                    irq->pending_latch =3D false
                                    unlock(irq->irq_lock)
  lock(irq->irq_lock)
  !pvm_vgic_irq_deliverable()
    goto unlock_irq               <-- returns SPURIOUS

Similarly, if vgic_mmio_write_priority() raises irq->priority numerically
above another pending IRQ in that window, pvm_vgic_read_iar1() acknowledges
the lower-priority IRQ and records that priority in AP1R0.  Retrying the
scan under ap_list_lock when revalidation fails or irq->priority increased
avoids both outcomes.

[ ... ]

> +	list_for_each_entry(irq, &vgic_cpu->ap_list_head, ap_list) {
> +		if (irq->intid !=3D intid)
> +			continue;
> +
> +		raw_spin_lock(&irq->irq_lock);
> +		if (!irq->active) {
> +			raw_spin_unlock(&irq->irq_lock);
> +			break;
> +		}
> +
> +		/* Preserve software pending state set after the acknowledge. */
> +		irq->active =3D false;
> +
> +		/* No LR.HW is available to deactivate the physical interrupt. */
> +		if (irq->hw && !vgic_irq_needs_resampling(irq))
> +			vgic_irq_set_phys_active(irq, false);
> +
> +		vgic_irq_handle_resampling(irq, true, irq_is_pending(irq));
> +		notify =3D irq->config =3D=3D VGIC_CONFIG_LEVEL &&
> +			 vgic_valid_spi(vcpu->kvm, intid);
> +
> +		/* A masked pending IRQ can lose its current owner too. */
> +		prune =3D vgic_target_oracle(irq) !=3D vcpu;
> +		raw_spin_unlock(&irq->irq_lock);
> +		break;
> +	}
> +unlock:
> +	raw_spin_unlock_irqrestore(&vgic_cpu->ap_list_lock, flags);
> +
> +	if (prune)
> +		kvm_vgic_process_async_update(vcpu);
> +
> +	if (notify)
> +		kvm_notify_acked_irq(vcpu->kvm, 0, intid - VGIC_NR_PRIVATE_IRQS);
> +}

[Severity: Medium]
Does calling kvm_vgic_process_async_update() before kvm_notify_acked_irq()
migrate or leave behind stale level-triggered SPIs backed by an irqfd
resampler?

For a resampled level-triggered SPI, irq->line_level stays true until
kvm_notify_acked_irq() -> irqfd_resampler_ack() lowers it.  If GICD_IROUTER
retargeted the SPI to another vCPU while it was active, vgic_target_oracle()
observes the stale line_level and vgic_prune_ap_list() migrates and kicks
the new target vCPU before irqfd_resampler_ack() clears line_level,
allowing a spurious acknowledgement.  When the target did not change, prune
evaluates to false and the completed SPI remains stranded on ap_list_head
after kvm_notify_acked_irq() clears line_level.

Calling kvm_notify_acked_irq() before pruning and running
kvm_vgic_process_async_update(vcpu) when prune || notify matches
kvm_vgic_sync_hwstate().

[Severity: Medium]
Can pvm_vgic_write_eoir1() avoid the linear AP-list lookup and second full
AP-list scan on every completed non-LPI EOI?

For non-LPIs (intid <=3D VGIC_MAX_SPI), this function scans ap_list_head
linearly instead of using vgic_get_vcpu_irq(vcpu, intid), and in the common
case where vgic_target_oracle(irq) is NULL after clearing irq->active, it
drops both locks and calls kvm_vgic_process_async_update(vcpu) ->
vgic_prune_ap_list(), which disables IRQs, reacquires ap_list_lock, and
locks every entry on ap_list_head.  This adds interrupt latency and
ap_list_lock contention on every SGI, timer PPI, and edge SPI EOI trap.

Since LPIs are already excluded above, unlinking irq directly under the
held ap_list_lock and irq->irq_lock when vgic_target_oracle(irq) =3D=3D NULL
would reserve kvm_vgic_process_async_update() for cross-vCPU migration and
post-notify resampling.

> diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v3.c b/arch/arm64/kvm/vgic/vgi=
c-mmio-v3.c
> index f9ff553bbbf16..4eef09936f8ac 100644
> --- a/arch/arm64/kvm/vgic/vgic-mmio-v3.c
> +++ b/arch/arm64/kvm/vgic/vgic-mmio-v3.c

[ ... ]

> @@ -232,6 +233,35 @@ static unsigned long vgic_mmio_read_irouter(struct k=
vm_vcpu *vcpu,
>  	return ret;
>  }
> =20
> +/*
> + * An SPI can already be queued on a vCPU that will not run again.
> + * Update its AP list here so the new target can acknowledge it.
> + */
> +static void pvm_requeue_spi(struct kvm *kvm, struct vgic_irq *irq,
> +			   unsigned long flags) __releases(&irq->irq_lock)
> +{
> +	while (irq->vcpu) {
> +		struct kvm_vcpu *owner =3D irq->vcpu;
> +
> +		if (owner =3D=3D vgic_target_oracle(irq)) {
> +			raw_spin_unlock_irqrestore(&irq->irq_lock, flags);
> +			return;
> +		}
> +
> +		/* Take the AP list lock first, then recheck ownership and routing. */
> +		raw_spin_unlock(&irq->irq_lock);
> +		raw_spin_lock(&owner->arch.vgic_cpu.ap_list_lock);
> +		raw_spin_lock(&irq->irq_lock);
> +		if (irq->vcpu =3D=3D owner && owner !=3D vgic_target_oracle(irq)) {
> +			list_del(&irq->ap_list);
> +			irq->vcpu =3D NULL;
> +		}
> +		raw_spin_unlock(&owner->arch.vgic_cpu.ap_list_lock);
> +	}
> +
> +	vgic_queue_irq_unlock(kvm, irq, flags);
> +}

[Severity: Medium]
Can a multi-vCPU guest keep host local IRQs disabled indefinitely in this
retry loop?

vgic_mmio_write_irouter() enters pvm_requeue_spi() with local IRQs disabled
and irq->irq_lock held, and each retry drops irq->irq_lock with
raw_spin_unlock() rather than raw_spin_unlock_irqrestore().  If other guest
vCPUs repeatedly write GICD_IROUTER for the same pending SPI so irq->vcpu
changes before owner->arch.vgic_cpu.ap_list_lock is acquired, the while
(irq->vcpu) loop keeps spinning without ever re-enabling host interrupts,
risking a hardlockup.

Using raw_spin_unlock_irqrestore() and raw_spin_lock_irqsave() around the
lock-order retry, as vgic_queue_irq_unlock() does, allows host interrupts
to be serviced between attempts.

> diff --git a/arch/arm64/kvm/vgic/vgic-v3.c b/arch/arm64/kvm/vgic/vgic-v3.c
> index 7ce26e500299b..ed3430ba18fa8 100644
> --- a/arch/arm64/kvm/vgic/vgic-v3.c
> +++ b/arch/arm64/kvm/vgic/vgic-v3.c

[ ... ]

> @@ -435,6 +445,8 @@ void vgic_v3_set_vmcr(struct kvm_vcpu *vcpu, struct v=
gic_vmcr *vmcrp)
>  	vmcr |=3D FIELD_PREP(ICH_VMCR_EL2_VENG0, vmcrp->grpen0);
>  	vmcr |=3D FIELD_PREP(ICH_VMCR_EL2_VENG1, vmcrp->grpen1);
> =20
> +	if (is_pvm_mode())
> +		vmcr =3D pvm_vgic_sanitise_vmcr(vmcr);
>  	cpu_if->vgic_vmcr =3D vmcr;
>  }
> =20
> @@ -445,6 +457,9 @@ void vgic_v3_get_vmcr(struct kvm_vcpu *vcpu, struct v=
gic_vmcr *vmcrp)
>  	u32 vmcr;
> =20
>  	vmcr =3D cpu_if->vgic_vmcr;
> +	/* The zeroed reset state also has to expose the implemented BPR1. */
> +	if (is_pvm_mode())
> +		vmcr =3D pvm_vgic_sanitise_vmcr(vmcr);

[Severity: Low]
Does calling vgic_v3_set_vmcr() on live guest sysreg writes introduce a
data race on cpu_if->vgic_vmcr?

In PVM mode, kvm_pvm_vgic_cpuif_access() calls vgic_v3_set_vmcr() while
holding only the running vcpu->mutex (for ICC_PMR_EL1, ICC_BPR1_EL1, and
ICC_IGRPEN1_EL1), while another CPU can concurrently read cpu_if->vgic_vmcr
through kvm_vgic_vcpu_pending_irq() (for example from vgic_kick_vcpus() or
kvm_arch_dy_runnable()) without holding vcpu->mutex.  Annotating these
accesses with WRITE_ONCE() and READ_ONCE(), matching dist->enabled in this
patch, would prevent the unmarked data race and KCSAN warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D34
