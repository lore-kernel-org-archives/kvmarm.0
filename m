Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015082;
	b=fsCrw9o4L/VK9y1RSuk/W1m5NSwFqIxvVh9QIBghq4Vc5DwQ7YqeSqkE3TugdFfvTTsz
	 06hbERANwBlyOioMJTuUs/86HyJUVAu1tfy/2nS9B9vQs+sej1OkUcVzDDkLyy6ELj0LK
	 cQSu9rPIiBosAeWxC3OcQseA8gK5GrLOy+jcROqcjaHmEj+LN7Y7Hr2V7oXAWYcdjNZyc
	 B7dpKvRbv8gjXsg8YyB7FWCVmOVHcBgR7bvcqSicEMr1cXn7AVgmutFCPQF0DFyCi+rbf
	 RhYT9LAcr6N7GDIa+pZhgC7CYTDQz6m0CZvikQJtjpxvhbUbHX4z94q3EAWtLQ51ZLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rew76pL2xwjMtA04in2IbKs4S9r9TxRnXg2e8JzJQYU=;
	b=4j3y9RD/++G8stCUa9YveWpa0Yo8R/D8AGgB7t7l5l6sXvqvDcBKzlddBzxm4PWuVmYO
	 arDV8Q9asp1yHasaGXpcPCPibmFGLWQALJVmKpcXk0gRUGvQGkoczP4xPuWfR9LsjPrMr
	 JJ1C0AAtPqPK16a+36rJb47BnhykpUXalqQgpbxNwwGVCgGzDVW20jpFXqno6+WA/GZln
	 YIi6MW2HchaJpfkgt2EZwFru6CjbOEZDvYIfuG5SNmwtKCVgqHtXHx/Qbfct82Zhtet1+
	 +49uyR9Eq+GJHUSq1XEHzzVIOB+1Ok8d9neqOkmdojaegoO9rQ34PuZEUu/svC+G8/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXZIvt0p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E512606A31A;
	Fri, 11 Dec 2026 18:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXZIvt0p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1401F01562;
	Fri, 11 Dec 2026 18:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015082;
	bh=Rew76pL2xwjMtA04in2IbKs4S9r9TxRnXg2e8JzJQYU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fXZIvt0p6KbAlQuujdKyn/NT5ZC0ytF4ScOIDVmXJk+0eVpJW0ItapVkeCRcvY2Ae
	 dH4PIfPaMGrc7gem/fMoPsuEm0Q0fAVpbtmTcxsVReZL1AuOsJ/bM2m9wm/tn7Zxma
	 b6KSfIplyM2pbUS9xfByLHr/POAufkb0geQdEA4QPd2uQwyhvzGItpMzABTRxTJ/im
	 8HieI7Az4yYlIcmYK5QPONikecjMh+PXK0+ICcRHte27YaDCOTLCfj13ATo6q6UOOS
	 OUQs3b+s1OgpJRV64UfJvDDxpfznOQ3WfznLQPskUFjIp02viWeCnJrkS5X1kPuUUR
	 bO65KbB0DYZRQ==
Message-ID: <sashiko-outbox-264334@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 13/31] KVM: arm64: Add Partitioned PMU register trap
 handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-14-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-14-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 18:51:21 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] KVM: arm64: missing 32-bit counter mask in
  kvm_pmu_direct_cntr_read()
- [Low] KVM: arm64: check_pmu_access_disabled() reads PMUSERENR_EL0
  unconditionally
- [Low] KVM: arm64: unmarked PMINTENSET_EL1 write in
  kvm_pmu_direct_reg_write()
- [Low] KVM: arm64: Unsynchronized pmcr_el0 write in
  kvm_pmu_direct_pmcr_write()
--

commit 90835d9f5ea9acc0ec9c91a188587fb9a4ac52bb
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Add Partitioned PMU register trap handlers

This commit adds direct PMU register read/write trap handlers for
Partitioned PMU VMs in arch/arm64/kvm/pmu-direct.c and dispatches
partitioned accesses to them from arch/arm64/kvm/sys_regs.c and
arch/arm64/kvm/emulate-nested.c.

> diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
> index b1c180ae79d9d..2c747a750e2b8 100644
> --- a/arch/arm64/kvm/pmu-direct.c
> +++ b/arch/arm64/kvm/pmu-direct.c

[ ... ]

> @@ -79,6 +92,264 @@ static u64 kvm_vcpu_pmu_guest_counter_mask(struct kvm=
_vcpu *vcpu)
>  	return 0;
>  }
> =20
> +static void kvm_pmu_direct_pmcr_write(struct kvm_vcpu *vcpu, u64 val)
> +{

[ ... ]

> +	if (reset_c)
> +		write_pmccntr(0);
> +
> +	if (reset_p) {
> +		for_each_set_bit(i, &mask, ARMV8_PMU_MAX_GENERAL_COUNTERS)
> +			write_pmevcntrn(i, 0);
> +	}
> +
> +	write_sysreg(val & pmcr_mask, pmcr_el0);
> +}

[Severity: Low]
Does the ARM64 architecture require an isb() between zeroing PMCCNTR_EL0 /
PMEVCNTR<n>_EL0 and writing PMCR_EL0 here (or before subsequent EL2 PMU rea=
ds
prior to ERET)?

This rests on an architecture detail that could not be confirmed from the
kernel source.  By contrast, armv8pmu_pmcr_write() in
drivers/perf/arm_pmuv3.c emits isb() before writing PMCR_EL0.  If an isb() =
is
required here even with MDCR_EL2.HPMD set and EL2 counting excluded, the
counter resets and PMCR_EL0 update will not be synchronized with each other=
 or
with subsequent EL2 PMU reads before ERET, and zeroing counters before
clearing PMCR_EL0.E could race with any unsuppressed counting.

[ ... ]

> +static u64 kvm_pmu_direct_cntr_read(struct kvm_vcpu *vcpu, u8 idx)
> +{
> +	lockdep_assert_preemption_disabled();
> +
> +	if (!kvm_pmu_part_on_cpu(vcpu))
> +		return __vcpu_sys_reg(vcpu, PMEVCNTR0_EL0 + idx);
> +
> +	if (idx =3D=3D ARMV8_PMU_CYCLE_IDX)
> +		return read_pmccntr();
> +
> +	return read_pmevcntrn(idx);
> +}
> +
> +static void kvm_pmu_direct_cntr_write(struct kvm_vcpu *vcpu, u8 idx, u64=
 val)
> +{
> +	lockdep_assert_preemption_disabled();
> +
> +	__vcpu_assign_sys_reg(vcpu, PMEVCNTR0_EL0 + idx, val);
> +	if (!kvm_pmu_part_on_cpu(vcpu))
> +		return;
> +
> +	if (idx =3D=3D ARMV8_PMU_CYCLE_IDX)
> +		write_pmccntr(val);
> +	else
> +		write_pmevcntrn(idx, val);
> +}

[Severity: Low]
Should kvm_pmu_direct_cntr_read() truncate general-purpose event counters to
32 bits when the VM lacks FEAT_PMUv3p5?

kvm_pmu_direct_pmcr_read() and kvm_pmu_direct_pmcr_write() handle VMs witho=
ut
ID_AA64DFR0_EL1.PMUVer >=3D V3P5, and the emulated path in
kvm_pmu_get_pmc_value() applies lower_32_bits() for non-cycle counters in
that configuration.  Here, both kvm_pmu_direct_cntr_write() and
kvm_pmu_direct_cntr_read() pass all 64 bits through, so a 64-bit guest with=
out
FEAT_PMUv3p5 can observe non-zero bits [63:32] on trapped counter reads (for
example on the shadow fallback path when !kvm_pmu_part_on_cpu(vcpu)).

[ ... ]

> +void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, unsigned int reg,
> +			      u64 val, bool set)
> +{

[ ... ]

> +	case PMINTENSET_EL1:
> +		val &=3D kvm_vcpu_pmu_guest_counter_mask(vcpu);
> +		if (set) {
> +			__vcpu_rmw_sys_reg(vcpu, PMINTENSET_EL1, |=3D, val);
> +			if (kvm_pmu_part_on_cpu(vcpu))
> +				write_sysreg(val, pmintenset_el1);
> +		} else {
> +			__vcpu_rmw_sys_reg(vcpu, PMINTENSET_EL1, &=3D, ~val);
> +			if (kvm_pmu_part_on_cpu(vcpu))
> +				write_sysreg(val, pmintenclr_el1);
> +		}
> +		break;

[Severity: Low]
Should the shadow PMINTENSET_EL1 updates here use WRITE_ONCE(), matching
PMCR_EL0 and PMOVSSET_EL0?

In follow-up commit "KVM: arm64: Detect overflows for the Partitioned PMU",
kvm_pmu_part_overflow_status() reads shadow PMINTENSET_EL1 locklessly with
READ_ONCE() when !kvm_pmu_part_on_cpu(vcpu).  On a multi-vCPU VM with a
userspace irqchip, kvm_vcpu_on_spin() can reach that read from another CPU
without holding any lock on the target vCPU while it handles a trapped
PMINTENSET_EL1 or PMINTENCLR_EL1 write:

CPU0 (vCPU 0)                     CPU1 (vCPU 1)
kvm_vcpu_block() (woken)
                                  kvm_vcpu_on_spin()
                                    vcpu_dy_runnable(vcpu0)
                                      ... -> kvm_pmu_part_overflow_status()
access_pminten()
  kvm_pmu_direct_reg_write()
    __vcpu_rmw_sys_reg(...)
                                        READ_ONCE(ctxt_sys_reg(...,
                                                  PMINTENSET_EL1))
                                          <-- data race

This is a KCSAN data race and could allow a torn store to be observed during
directed-yield checks.

[ ... ]

> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index 6058641310715..6ac8a6b2c61be 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c

[ ... ]

>  static bool check_pmu_access_disabled(struct kvm_vcpu *vcpu, u64 flags)
>  {
> -	u64 reg =3D __vcpu_sys_reg(vcpu, PMUSERENR_EL0);
> +	u64 reg =3D pmu_reg_read(vcpu, PMUSERENR_EL0);
>  	bool enabled =3D (reg & flags) || vcpu_mode_priv(vcpu);

[Severity: Low]
Can check_pmu_access_disabled() check vcpu_mode_priv(vcpu) and flags before
calling pmu_reg_read(vcpu, PMUSERENR_EL0)?

With a Partitioned PMU, pmu_reg_read() calls out-of-line into
kvm_pmu_direct_reg_read(), disables preemption, and reads the hardware
PMUSERENR_EL0 sysreg when loaded on the CPU.  Because the result is ignored
whenever vcpu_mode_priv(vcpu) is true or flags is 0 (as in access_pminten()=
),
every privileged PMU trap pays for a dead hardware read, and trapped counter
writes in access_pmu_evcntr() pay for it twice.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D13
