Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016141;
	b=tjUF+zuDNqaah8EPLnQX0sQ6aCANdfrtE0BP2m0xLb0yk9DQ9E4/JMKWgsFFVv088Fdc
	 +TC70jP4cVpbfx7lMLGZBirGWeHdY//JFIsJuWbKNI6VFoO6EAIBIe4gRAVVqiSNOwH/H
	 gYetgkkteRLVOtUQSXFEU9i9w9b1A8X41vONmVjBPXBl4n5OuIrYCQMZaBd6rhbQMKWGR
	 SRN5R0BAs7yPZ6SUDTdgs/gDJXXpvXGPk2bE3Ww7vmM7ltmHPP3klai4SsAVaMrZ5lGC2
	 BsS/sfBR0hn5bb4AzNLElQe/9pfeMfOAUPbbXlBReczUYRHjgG9LjuO1q/LUpJS+qUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z06fLAQdr1UL3rjSW6xRjGDKt/A8K4J3l2YRc6dA7ww=;
	b=vmyrO+RuhvR1orY1tbW1o8KWOp3iOruW+SV8gBZ6XjX6+4P7MaH64uJTk8gsAZ0gsYIG
	 w8CgnFoxy2uy9i9QxP276K5tSdsr2+VUknMN6uNEbuc8P+dvlfAbeW6hNTbeHQ03oVH+w
	 lGk1e+s48b1dPTcZSlzudBjVfWSFTaZslUbX++5pUaJ6lli9uWlNTMdZDVyJ2JqxT/R1a
	 YZOEfTldSyY2iw9Y/4qV5SbCAhY9fgoBBHm4UhH3QkycGDLLojshW8ZDafOUfR23yxLyK
	 KoIUJecotgFXrNpL8nlRBm/DT2KRDnoCRxa/Rr3zV/3ThCQFPJe8SOXnRdEtJ5C4m6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZ8POCfn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E00606A31D;
	Fri, 11 Dec 2026 19:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZ8POCfn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F6F01F01562;
	Fri, 11 Dec 2026 19:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016140;
	bh=z06fLAQdr1UL3rjSW6xRjGDKt/A8K4J3l2YRc6dA7ww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bZ8POCfnvdodGIAQDU+uJJL3rIHhTbYjxJ6959f3pYXmK7xfPZaKReMV4dvIu2t9w
	 H28kNbkORLAkbO42hkFbr/fhQ+AWl1NjDifefn/f2l1YjiGwXg6VMb/nKH67rJqHcX
	 5PEyDd+jxuKsp7Jx8dIZc0VeIdX5yvUVPd7Qz/l3XQM9kNxbVaHBLLacusD7RrpsMK
	 JBGa8IHsz/7czmhDzrgDX7WH6sEFj/Fvl08Tyi1P6L7aWMNuhrNRJgSmNrXv2kqSDa
	 uFgBHdMuIjvZoeDUWuKwpLyuujz1m4c67nJqXF698AIHS4SEEy84adoCl32HbYac6M
	 KsfGUhyH51CVw==
Message-ID: <sashiko-outbox-264372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 22/31] perf: arm_pmuv3: Handle IRQs for Partitioned
 PMU guest counters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-23-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-23-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 19:08:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: kvm_pmu_handle_guest_irq() clears masked guest
  PMOVS bits
- [Low] perf: arm_pmuv3: armv8pmu_handle_irq() ignores PMINTENSET for
  host pmovsr
- [Low] perf: arm_pmuv3: redundant KVM vCPU lookup in
  armv8pmu_handle_irq()
--

commit 9528a0cf6203050e72fe2cf5302c2207a7471f47
Author: Colton Lewis <coltonlewis@google.com>

perf: arm_pmuv3: Handle IRQs for Partitioned PMU guest counters

This commit updates armv8pmu_handle_irq() to pass guest-reserved counter
overflow flags to KVM via kvm_pmu_handle_guest_irq() and mask them out
before clearing and processing host perf overflows.

> diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
> index 80105a40e690a..d7d54dccb9cb5 100644
> --- a/arch/arm64/kvm/pmu-direct.c
> +++ b/arch/arm64/kvm/pmu-direct.c
> @@ -818,6 +818,31 @@ static void kvm_pmu_set_guest_owned(struct kvm_vcpu =
*vcpu)

[ ... ]

> +void kvm_pmu_handle_guest_irq(u64 pmovsr)
> +{
> +	struct kvm_vcpu *vcpu =3D kvm_get_running_vcpu();
> +	u64 govf;
> +
> +	if (!vcpu || !vcpu->arch.pmu.loaded_on_cpu)
> +		return;
> +
> +	govf =3D pmovsr & kvm_vcpu_pmu_guest_counter_mask(vcpu);
> +	if (!govf)
> +		return;
> +
> +	write_pmovsclr(govf);
> +	isb();
> +	atomic64_or(govf, &vcpu->arch.pmu.pmovs_pending);
> +}

[Severity: Medium]
Can clearing masked guest counter bits in PMOVSCLR_EL0 here cause a
Partitioned PMU guest to miss or delay its virtual PMU interrupt?

Under FEAT_FGT, __compute_hdfgwtr() leaves PMINTENSET_EL1 writes
untrapped for partitioned guests.  If guest counter n overflows while
PMINTENSET_EL1[n] is 0, a subsequent host perf IRQ clears hardware
PMOVSCLR_EL0[n] here and records the bit only in pmovs_pending.

When the guest later unmasks counter n via PMINTENSET_EL1, no trap
occurs and hardware sees PMOVSSET_EL0[n] as 0.  Virtual PMU IRQ delivery
is then delayed until an unrelated VM exit, or lost if the guest clears
PMINTENCLR_EL1[n] before exiting.

[ ... ]

> diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
> index ff86dcf48c1cc..0550ccdd5081d 100644
> --- a/drivers/perf/arm_pmuv3.c
> +++ b/drivers/perf/arm_pmuv3.c

[ ... ]

> @@ -923,6 +914,18 @@ static irqreturn_t armv8pmu_handle_irq(struct arm_pm=
u *cpu_pmu)
>  	if (!armv8pmu_has_overflowed(pmovsr))
>  		return IRQ_NONE;
> =20
> +	kvm_pmu_handle_guest_irq(pmovsr);
> +
> +	pmovsr &=3D ~kvm_pmu_guest_counter_mask();

[Severity: Low]
Could kvm_pmu_handle_guest_irq() return the handled guest overflow mask
so armv8pmu_handle_irq() does not repeat the vCPU lookup?

kvm_pmu_handle_guest_irq() and kvm_pmu_guest_counter_mask() both call
out-of-line kvm_get_running_vcpu() (with preempt_disable()/enable()),
check loaded_on_cpu, and compute kvm_vcpu_pmu_guest_counter_mask(vcpu).

This runs twice on every PMU overflow IRQ inside the sched_clock()-timed
armpmu_dispatch_irq() window when CONFIG_KVM=3Dy, even with no guests
running.  Returning the mask from kvm_pmu_handle_guest_irq() avoids the
duplicate lookup and lets kvm_pmu_guest_counter_mask() be dropped.

> +	if (!pmovsr)
> +		return IRQ_HANDLED;
> +
> +	write_pmovsclr(pmovsr);
> +	isb();
> +
> +	if (bitmap_empty(cpuc->used_mask, ARMPMU_MAX_HWEVENTS))
> +		return IRQ_HANDLED;

[Severity: Low]
This question rests on an ARM64 architecture detail that could not be
confirmed from the kernel source: does ARMv8 PMUv3 hardware latch
PMOVSCLR_EL0[idx - 1] when the lower 32-bit counter of a chained counter
pair overflows while PMINTENSET_EL1[idx - 1] is clear?

If so, on VHE hosts without FEAT_PMUv3p5, 64-bit host events use chained
pairs (idx - 1, idx) where cpuc->used_mask has both bits set,
cpuc->events[idx - 1] is NULL, and armv8pmu_enable_event_irq() and
armv8pmu_disable_event_irq() only touch BIT(idx).

Because pmovsr is not masked against read_pmintenset(), a latched
BIT(idx - 1) bypasses both early returns on a guest-only IRQ and runs
armv8pmu_stop() and armv8pmu_start() with no host events to service.

Under GICv3 pseudo-NMI delivery, a guest PMU overflow can preempt
perf_pmu_disable() -> armpmu_del() before clear_event_idx() runs:

perf_pmu_disable()
  armpmu_disable() -> armv8pmu_stop() -> kvm_pmu_host_stop()
  armpmu_del()
    armpmu_stop()  /* leaves PMOVSCLR_EL0[idx - 1] & used_mask set */
    <pseudo-NMI: guest PMU overflow>
      armv8pmu_handle_irq()
        armv8pmu_start() -> kvm_pmu_host_start()  <-- re-enables host
    armpmu->clear_event_idx()
perf_pmu_enable()
  armpmu_enable()  /* used_mask empty, host PMU stays enabled */

If that was the last host event, HOST_PMU_ENABLED and MDCR_EL2.HPME are
left stuck enabled.  Masking host pmovsr bits with read_pmintenset()
would keep non-interrupting chained lower-counter overflows out of the
host path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D22
