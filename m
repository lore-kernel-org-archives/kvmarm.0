Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999662;
	b=oayYplAoprh11DANVRguxZuGrQ3KMwDuffyIgic5f1JMgDEZJQGfLPCAx+oKaojNIcAv
	 8Nw3eJtCloMfMn5oI4lV7Lruqj4uusSeUDa/dMY8qMdhkyIJBk8a6VoTEgynWL7KFzMLQ
	 voVr1nTKN769BPceHjia5mC8zzGiQb3Md80H5eiB+LEzHvO7SD3wY3NVl3i/UQRGoIFyW
	 Q4XRkHEZ85KvMx7k7ReMeXLWpH7Kr6X24ifO+ZdEhbnaD1AdYXJLasydPrdjzI8y0RK7z
	 JHEkfgOn2/BLnocxb3gdaCSsK4zLWzfdZh2xmenMIOJLyTyVLfaHoWwsIDnRnAbYzVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DdLxh97Rv9xSQ73gKbxG2lWiIS3q5bwE5oPWCAdkvDw=;
	b=V+Cj3NghFrUEcb8nziPxMPBzjcEvRw4oIRg6yA52LlpAAVQnqV+ppQXc5n8N869L34Sf
	 8PrQw23wZP76R/n4vO2L3uQv97TRPwh/Wv51vJhzzPzpHCp3doTT3h/RVPVqJ7j41xLPe
	 XChcB9CUf6Ovvb+YIQBubPgU5Ij1ZOZm8OlKygXKMfzhlqIhrEPCiASQW0Ec6uQjcXmcV
	 iTCXfKp1gntNCcW7icA0120JNSVw1XZ4BRugWuw/lcakCggskpeiO4hIlJz/l9x1K9oTo
	 rJ78U+vW/c2oGjeexwbX8CbYEAzijLlVVpgBwuILcU4sLP72JtmEJmmOMY2SoDZX0ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTk5HTBk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CCB606A31A;
	Wed, 23 Dec 2026 04:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTk5HTBk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 899C31F000D9;
	Wed, 23 Dec 2026 04:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999661;
	bh=DdLxh97Rv9xSQ73gKbxG2lWiIS3q5bwE5oPWCAdkvDw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WTk5HTBkB18Hza39JxzDq8K1dLLSE3Nk8rc+zYMbytV3B93ay1ZlQvHN/B6NFneEB
	 PCaOrmwuKiIxFrzabqllTOol1+XjrB9ARGuOZ49ZeS7N8lmRAPbl9PJKToSmqQ9BBr
	 LhqQ7bTc4xnI81CoG6GrY04WnFWG3Iyrcfdt714Xpc6S8RYBPFINoprjO5hQyP5jET
	 d8BP3GYoZyE3DmjYZRRKQyWgENYFsi5tWQqAYT79OZyDGc9pMZyrQ0WY2Zt/ctkaKa
	 huhhsPkp4eyM0287OZybYWenTFgb9RRlfujc/+68D36mdzfisC9/FwluASrnW6bLD5
	 3cc/QDR8eTQeg==
Message-ID: <sashiko-outbox-285475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 36/86] KVM: arm64: pvm: Deliver VGIC interrupts
 without hardware LRs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-37-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-37-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:21:01 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: arm64: pvm: unlocked vgic_vmcr race in
  pvm_vgic_peek_iar1()
- [Medium] KVM: arm64: pvm: full AP-list scan without early break in
  pvm_vgic_peek_iar1()
- [Medium] KVM: arm64: pvm: unconditional ap_list_lock on every PVM
  entry and exit
- [Low] KVM: arm64: pvm: unconditional PSR_I_BIT check in
  pvm_vgic_inject_irq()
--

commit cfcdd0a2ea322808a0ea54a46709889f757a356e
Author: Qinxiong Yang <yangqinxiong@huawei.com>

KVM: arm64: pvm: Deliver VGIC interrupts without hardware LRs

This commit adds PVM VGIC interrupt delivery by peeking for a deliverable
Group 1 interrupt before guest entry and queuing an EL1 IRQ exception when
unmasked, and by pruning the AP list on guest exit without hardware list
registers.

> diff --git a/arch/arm64/kvm/pvm/vgic.c b/arch/arm64/kvm/pvm/vgic.c
> index 7a2e8930c9931..dd04fd4286fce 100644
> --- a/arch/arm64/kvm/pvm/vgic.c
> +++ b/arch/arm64/kvm/pvm/vgic.c
> @@ -151,6 +151,25 @@ static u32 pvm_vgic_peek_hppir1(struct kvm_vcpu *vcp=
u)
>  	return best ? best_intid : ICC_IAR1_EL1_SPURIOUS;
>  }
> =20
> +static u32 pvm_vgic_peek_iar1(struct kvm_vcpu *vcpu)
> +{
> +	struct vgic_cpu *vgic_cpu =3D &vcpu->arch.vgic_cpu;
> +	struct vgic_irq *irq;
> +	struct vgic_vmcr vmcr;
> +	unsigned long flags;
> +	u32 intid =3D ICC_IAR1_EL1_SPURIOUS;
> +
> +	vgic_v3_get_vmcr(vcpu, &vmcr);
> +	raw_spin_lock_irqsave(&vgic_cpu->ap_list_lock, flags);
> +	irq =3D pvm_vgic_pick_irq(vcpu, &vmcr,
> +				pvm_vgic_running_priority(vcpu));
> +	if (irq)
> +		intid =3D irq->intid;
> +	raw_spin_unlock_irqrestore(&vgic_cpu->ap_list_lock, flags);
> +
> +	return intid;
> +}

[Severity: Medium]
Does reading cpu_if->vgic_vmcr here outside ap_list_lock race with
cross-vCPU callers and allow a missed kick on ARM64?

vgic_kick_vcpus() and kvm_arch_dy_runnable() call
kvm_pvm_vgic_vcpu_pending_irq() on another vCPU without holding its
vcpu->mutex, while that vCPU writes cpu_if->vgic_vmcr via vgic_v3_set_vmcr()
in kvm_pvm_vgic_cpuif_access() for ICC_IGRPEN1_EL1, ICC_PMR_EL1, and
ICC_BPR1_EL1 without ap_list_lock or WRITE_ONCE().

Because PVM keeps pending IRQs on ap_list_head while dist->enabled is 0, the
lack of a barrier between storing dist->enabled and reading vgic_vmcr also
permits a store-buffering missed kick:

CPU0 (vcpu0)                      CPU1 (vcpu1)
vgic_mmio_write_v3_misc()         kvm_pvm_vgic_cpuif_access()
  WRITE_ONCE(dist->enabled, 1)      vgic_v3_set_vmcr() (grpen1 =3D 1)
  vgic_kick_vcpus()               kvm_arch_vcpu_ioctl_run()
    pvm_vgic_peek_iar1(vcpu1)       smp_store_mb(vcpu->mode, ...)
      vgic_v3_get_vmcr()            kvm_pvm_vgic_flush_hwstate()
      (sees stale grpen1 =3D=3D 0)        READ_ONCE(dist->enabled)
      <-- skips kick                  (sees stale 0, skips inject)

If CPU0 observes stale grpen1 =3D=3D 0 while CPU1 observes stale
dist->enabled =3D=3D 0, the deliverable IRQ stays stranded on vcpu1's AP li=
st
until an unrelated guest exit.  Synchronizing cpu_if->vgic_vmcr accesses
(under ap_list_lock or with READ_ONCE()/WRITE_ONCE()) and ordering the
dist->enabled store with smp_mb() before vgic_kick_vcpus() would close both
races.

[Severity: Medium]
Can pvm_vgic_peek_iar1() break on the first deliverable interrupt and
short-circuit on !vmcr.grpen1 before taking ap_list_lock?

Its only caller, kvm_pvm_vgic_vcpu_pending_irq(), discards the returned
INTID, yet pvm_vgic_pick_irq() walks the entire ap_list_head and acquires
every irq->irq_lock even when vmcr.grpen1 is 0.  Unlike non-PVM
kvm_vgic_vcpu_pending_irq(), which breaks on the first pending IRQ, this
runs on every VM entry and kvm_vcpu_halt() halt-polling iteration, turning
a burst of N queued interrupts into O(N^2) lock acquisitions and increasing
contention with host IRQ injectors.

[ ... ]

> +static void pvm_vgic_inject_irq(struct kvm_vcpu *vcpu)
> +{
> +	__kvm_adjust_pc(vcpu);
> +	if (*vcpu_cpsr(vcpu) & PSR_I_BIT)
> +		return;
> +
> +	kvm_pend_exception(vcpu, EXCEPT_AA64_EL1_IRQ);
> +}

[Severity: Low]
This rests on an ARM64 architectural detail that could not be confirmed from
the kernel source: when the PE is executing at EL0, are EL1-targeted IRQs
unmasked regardless of PSTATE.I?

In PVM mode, a guest running at virtual EL0 can have PSR_I_BIT set in
*vcpu_cpsr(vcpu) via kvm_pvm_emulate_eret() or MSR DAIFSet when
SCTLR_EL1.UMA is enabled.  If EL1-targeted IRQs are unmasked at EL0
regardless of PSTATE.I, testing PSR_I_BIT unconditionally without checking
vcpu_mode_priv(vcpu) suppresses delivery of deliverable EL1 IRQs while the
guest executes at virtual EL0 with PSTATE.I set.

> +void kvm_pvm_vgic_flush_hwstate(struct kvm_vcpu *vcpu)
> +{
> +	if (!irqchip_in_kernel(vcpu->kvm) || !vgic_initialized(vcpu->kvm))
> +		return;
> +
> +	if (kvm_pvm_vgic_vcpu_pending_irq(vcpu))
> +		pvm_vgic_inject_irq(vcpu);
> +}

> diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
> index e627ff51f54f8..16d91580b8774 100644
> --- a/arch/arm64/kvm/vgic/vgic.c
> +++ b/arch/arm64/kvm/vgic/vgic.c

[ ... ]

> @@ -1093,6 +1094,11 @@ static inline void vgic_save_state(struct kvm_vcpu=
 *vcpu)
>  /* Sync back the hardware VGIC state into our emulation after a guest's =
run. */
>  void kvm_vgic_sync_hwstate(struct kvm_vcpu *vcpu)
>  {
> +	if (is_pvm_mode()) {
> +		vgic_prune_ap_list(vcpu);
> +		return;
> +	}
> +

[Severity: Medium]
Do kvm_pvm_vgic_flush_hwstate() and kvm_vgic_sync_hwstate() need to take
ap_list_lock unconditionally on every PVM entry and exit?

On entry, kvm_pvm_vgic_flush_hwstate() calls kvm_pvm_vgic_vcpu_pending_irq()
(which takes ap_list_lock with a redundant irqsave while local IRQs are
already disabled and walks ap_list_head) before checking whether an IRQ can
be injected.  Whenever PENDING_EXCEPTION or PSR_I_BIT is already set, such
as on every trap inside a guest IRQ handler, pvm_vgic_inject_irq() discards
the scan result.

On both entry and exit, ap_list_lock is also acquired when ap_list_head is
empty (and on exit even when the vGIC is uninitialized), even though PVM
never populates last_lr_irq and pvm_vcpu_irq_queued() already relies on a
lockless list_empty() check after smp_store_mb(vcpu->mode, IN_GUEST_MODE).
Given PVM's high VM-exit rate, these extra spinlock cycles and masked-IRQ
scans add avoidable exit latency and lock contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D36
