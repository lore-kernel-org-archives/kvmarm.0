Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015635;
	b=f1igWimicsMEKu5J7QgFB/66Zn7qzyehDk4ykAsKYaENbl9r+9QBv+1xhIFpbSy/j0/y
	 8elHvF8jJ1nSswiTh0Zr7pe2gbefa6pXH9Y19oMpBLsmPb2+rCHfOCNS/xGCKB8SrU6FD
	 yBeO3lhqApishbsaTll2gnZMA6tzgNWkHOq3xI87w8POFqPWW57J5zOjpky5qt+gxAbxZ
	 hvVqMIuPhXWJPuSPIuUzt2M7vjHmcxmV/8n0ELShsLsb+YIF0YW208bbDZhyuYoWj1agF
	 Eh7BdFQEgf2MnJGOKvCvh4pETcs4pBVSBo1YtAkORBs6El3/WmB0/qyc3Xvh9RcBR0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WXHap6QbuR7sVs9n6lCBVK1BCNcCHvppbJjYeASyWFg=;
	b=iX54qjrA2yDBPxym/Z7+939VoSplLkwJrAI+H61uSDQa1FLXLEhT2NeiTwuTXpyTjiO1
	 hv8ItIz0wdEAw8g36R9DM2UHBeRa98ZHVVL/8gyDO6Wn0LIb0xh/cPyxCnIA+cUEIZlrN
	 hlEJ1Si/7WvNMVGhSXZUwyCUpVpjB0W5N0YkGCEdOTGu/ns5LxmYNxfbPC4Xtq8RytDaB
	 aae+aRnRUer2XZcAmsgdXK1o+GsxddYphfzYTuPwALkwQ4U35wTjpGuQ1xLuABMKOT109
	 aoeyVa2OLP+dd+e2i4qzTAWYpXvATpZZhhK60wF9erCuxhjemN48P+1iWmcbpYdQ9OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KN7yDTTI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0F8606A31A;
	Fri, 11 Dec 2026 19:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KN7yDTTI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1805E1F01569;
	Fri, 11 Dec 2026 19:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015635;
	bh=WXHap6QbuR7sVs9n6lCBVK1BCNcCHvppbJjYeASyWFg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KN7yDTTIP5AA3LMfK9MTCoDGSGUgcVKDJR0TXbfgGcxhf8zgec8VrmoPfRjCNgTQt
	 Lek9mUuTbZd4DixhM1JW/8UAgMj6Ce6S5Ipnb3AUL1pxFP6iL+q8uzxLsAB0Rslqog
	 8CjsEPsbgt1/wQCmRpe+15xsUn5N6Ja4MH4smOI0w6OmC0aefP28GQugBuszOieuqJ
	 3132CXcyS9nB8fn+8FU8S3yF43SN9jqg73UYuoAyQYlAKspZKt2nJ8lSVG4dx+iygU
	 DvIb6EP+W5o35lPEx/+4If+yZnSJViQwM1rhTXztUMxN51oFSMf5a/u61TVta+pan4
	 NdvnR8iX4sxuQ==
Message-ID: <sashiko-outbox-264353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 23/31] KVM: arm64: Detect overflows for the
 Partitioned PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-24-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-24-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 19:00:34 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: arm64: lockless PMU overflow reads race with two-step
  PMCR_EL0 RMW
- [Medium] KVM: arm64: draining masked PMU overflows breaks untrapped
  PMINTEN/PMCR writes
- [Medium] KVM: arm64: hot-path IRQ masking and sysreg reads on every VM
  entry/exit
- [Low] KVM: arm64: clearing PMOVSCLR_EL0 before IRQ unmask may cause
  PMU SPI IRQ_NONE
--

commit 834c189f033e3a9d15983d698ef5e000dcfa7d34
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Detect overflows for the Partitioned PMU

This commit adds kvm_pmu_part_overflow_status() to detect overflowed
guest counters for the Partitioned PMU, wires it into
kvm_pmu_overflow_status(), and triggers vCPU kicks from
kvm_pmu_handle_guest_irq().

> diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
> index d7d54dccb9cb5..c3d70fb477d4b 100644
> --- a/arch/arm64/kvm/pmu-direct.c
> +++ b/arch/arm64/kvm/pmu-direct.c
> @@ -841,6 +841,105 @@ void kvm_pmu_handle_guest_irq(u64 pmovsr)
>  	write_pmovsclr(govf);
>  	isb();
>  	atomic64_or(govf, &vcpu->arch.pmu.pmovs_pending);

[ ... ]

> +bool kvm_pmu_part_overflow_status(struct kvm_vcpu *vcpu)
> +{

[ ... ]

> +	if (!in_irq) {
> +		preempt_disable();
> +		running =3D vcpu =3D=3D kvm_get_running_vcpu();
> +		if (kvm_pmu_part_on_cpu(vcpu)) {
> +			local_irq_save(flags);
> +			irqs_saved =3D true;
> +			kvm_pmu_drain_pending_ovf(vcpu);
> +		} else if (running) {
> +			kvm_pmu_drain_pending_ovf(vcpu);
> +		}

[Severity: Low]
This question rests on an ARM64/GIC architecture detail that could not be
confirmed from the kernel source: when a guest counter overflow asserts a
level-sensitive physical PMU SPI and causes ARM_EXCEPTION_IRQ, can the GIC
still deliver it after PMOVSCLR_EL0 is cleared before local_irq_enable()?

kvm_arch_vcpu_ioctl_run() calls kvm_pmu_sync_hwstate() while local IRQs
are still masked, before unmasking them to take the physical interrupt.
If the SPI is still delivered after kvm_pmu_drain_pending_ovf() clears
PMOVSCLR_EL0, armv8pmu_handle_irq() returns IRQ_NONE.

Because armpmu_request_irq() requests SPI PMU interrupts via request_irq()
without IRQF_NO_DEBUG, repeated IRQ_NONE returns can cause
note_interrupt() to disable that CPU's physical PMU IRQ line.

> +	} else if (kvm_pmu_part_on_cpu(vcpu)) {
> +		u64 hw_ovf =3D read_sysreg(pmovsset_el0) & mask;
> +
> +		if (hw_ovf) {
> +			write_sysreg(hw_ovf, pmovsclr_el0);
> +			isb();
> +			atomic64_or(hw_ovf, &vcpu->arch.pmu.pmovs_pending);
> +		}
> +	}

[Severity: Medium]
Does unconditionally clearing all guest overflow bits in PMOVSCLR_EL0
break virtual PMU interrupt delivery when PMINTEN and PMCR_EL0 writes are
untrapped?

On FEAT_FGT hosts, kvm_arm_setup_mdcr_el2() clears MDCR_EL2_TPM and
MDCR_EL2_TPMCR, and __compute_hdfgwtr() does not trap PMINTEN or PMCR_EL0
for normal partitioned guests.

Draining a masked or disabled counter's overflow bit clears hardware
pmovsset_el0, so a later untrapped guest write unmasking it or setting
PMCR_EL0.E neither fires a physical PMU IRQ nor traps, delaying virtual
IRQ injection until an unrelated VM exit.

Conversely, if a virtual PMU IRQ is already asserted while guest PSTATE.I
is set and the guest clears PMINTENCLR_EL1 or PMCR_EL0.E without trapping,
KVM does not re-evaluate overflow status to deassert the vGIC line,
delivering a spurious interrupt when the guest unmasks IRQs.

[ ... ]

> +	if (kvm_pmu_part_on_cpu(vcpu)) {
> +		pmint =3D read_pmintenset();
> +		pmcr =3D read_pmcr();

[Severity: Medium]
Is the hot-path overhead of local_irq_save()/local_irq_restore() and
hardware PMU sysreg reads necessary on every VM exit and entry?

kvm_arch_vcpu_ioctl_run() calls kvm_pmu_overflow_status() on both VM entry
and exit.  On VM exit IRQs are already disabled, yet on GICv3 pseudo-NMI
hosts local_irq_restore() unconditionally writes SYS_ICC_PMR_EL1 and runs
pmr_sync() (dsb sy).

Masking IRQs here looks unnecessary because kvm_pmu_drain_pending_ovf() is
already lockless and IRQ/NMI-safe, host perf does not touch guest
PMINTENSET_EL1 or PMCR_EL0 while loaded_on_cpu is set, and
local_irq_save() does not mask PMU pseudo-NMIs anyway.

In addition, kvm_pmu_drain_pending_ovf() reads pmovsset_el0 on both exit
and entry even though guest counters do not count in EL2, and once any
masked counter leaves a bit latched in shadow PMOVSSET_EL0, every exit and
entry also executes read_pmintenset() and read_pmcr().

> +	} else {
> +		pmint =3D READ_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt,
> +					       PMINTENSET_EL1));
> +		pmcr =3D READ_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt, PMCR_EL0));
> +	}

[ ... ]

> +	if (hyp_mask && !(__vcpu_sys_reg(vcpu, MDCR_EL2) & MDCR_EL2_HPME))
> +		reg &=3D ~hyp_mask;
> +
> +	overflow =3D !!reg;
> +
> +	if (overflow && !in_irq &&
> +	    kvm_pmu_get_access(vcpu) =3D=3D VCPU_PMU_ACCESS_FREE) {
> +		scoped_guard(preempt)
> +			kvm_pmu_set_guest_owned(vcpu);
> +	}

[Severity: Medium]
Can the lockless !running path observe a torn PMCR_EL0 value with
ARMV8_PMU_PMCR_E transiently cleared during __kvm_pmu_put()?

With a userspace irqchip, another vCPU can reach
kvm_pmu_part_overflow_status() without vcpu->mutex via kvm_vcpu_on_spin()
-> kvm_arch_dy_runnable() -> kvm_pmu_should_notify_user() while the target
vCPU is being scheduled out after publishing vcpu->ready:

CPU0                                 CPU1
kvm_sched_out()
  WRITE_ONCE(vcpu->ready, true)
  kvm_arch_vcpu_put()
    ...
    __kvm_pmu_put()
      PMCR_EL0 &=3D ~PMCR_MASK
                                     kvm_vcpu_on_spin()
                                       ...
                                       kvm_pmu_part_overflow_status()
                                         pmcr =3D READ_ONCE(PMCR_EL0)
                                           <-- sees PMCR_E =3D=3D 0
      PMCR_EL0 |=3D val & pmcr_mask

Because __kvm_pmu_put() updates PMCR_EL0 with two plain RMWs, CPU1 can see
PMCR_E =3D=3D 0 and spuriously return false for the directed-yield runnabil=
ity
check.

On the same path, __kvm_pmu_put(), kvm_pmu_direct_reg_write(), and
kvm_pmu_reload_part() perform plain writes to PMCR_EL0, PMINTENSET_EL1,
and PMOVSSET_EL0, while kvm_pmu_part_overflow_status() reads MDCR_EL2 and
vcpu->arch.pmu.access without READ_ONCE() or a running check.

Combining __kvm_pmu_put()'s PMCR_EL0 update into a single WRITE_ONCE(),
using WRITE_ONCE()/READ_ONCE() consistently for these shadow registers,
and gating the pmu.access check on running would avoid both the torn read
and the data races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D23
