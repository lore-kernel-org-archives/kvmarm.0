Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623218;
	b=Tr54d8ZRVBH1fIlWVgtBZRnuRiCgvDKlyq35IXEoKIQFX4faptzjqnMktxA9KXJyaeEo
	 /bXTi69cnGdaNoc69OV/k6ZHGDQ8W2eA2Gg8nqYGyz0JcLNIa3EWiNo3G/k6j2sHkhr9N
	 EmeBG715jCrwGrV53kUXpMNBoQFD/s7iEAPfnWpqz4LTFSn+BKwHdJTUDF7uklPZ+quEz
	 PWKo8dczwvaROK5OQSJrb6fTYWrm10gCFOkGimJ2KfQWwsFIKVW0ZVP4+nrk6Xpcc//xW
	 eJJS040DoqMSqSvijdGCOieR3eMP2UPKR/fyEYVIYzNeXquEJ/QRKQ2Avak36iitseQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+eO8e6oOh+GBAcie/osCUSJ8Hrqlh4+9RNqE3v5K0pA=;
	b=ECQ6607/Py63WhhzmjRdQzMD/UqaYaWqOgxbg03c4mKUBOQbXEg4nNcAcMvmsJNIz2iA
	 uosHfRQ4BBsYI/YCychAROFNq0In9v0AeDju3sqCeLVc6XJ2Qg8m6cJSdOG1+5Y4atAQT
	 0UEtRIG3vgi5P8D/umUOxZXVx8Ksolq7p3nXpym3bz0bB/lp4dh2YtLPhhdGckRQi0p//
	 cyx4Om6fTEF3Av9Se0MqfpSJBrs585GHZdLOzcix5qgrBS1wsTg5PIx2W5rRvf7Bz3t2R
	 JQ3ddUAFzFFuoixvrkZJGi4KpTwYT6ODMJS5ch4Ex7k/dUpvBNmYAlKjg8beEHQdPDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9CYB6VS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69670606A31F;
	Wed, 30 Dec 2026 09:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9CYB6VS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D74C11F000DB;
	Wed, 30 Dec 2026 09:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798623218;
	bh=+eO8e6oOh+GBAcie/osCUSJ8Hrqlh4+9RNqE3v5K0pA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E9CYB6VSe8vsubFudZFInUVcGY8TgAEzan1KQyuYV/8gbTjqOpEy592dU+VSLsSRv
	 qTELAfUF7Q/SQwSqXW/Y9xJ4nCG6TOtYEJq3M4xat/8hMdciHYWVOAJxZhEXJern2J
	 +RmMB9KipSHm15f8D9wHAmdu4P6UDFqGAsETxhsNK++28uguKm0CDpDoBMWQDHq113
	 IUcGZiKGkGC6ah7Pgo91emE459jDN0fXVNCazYyYhCrWzE4gx2N2ANULOaTrGQp10C
	 vQ7R5kpEXiqHhzFVBsW6q1YgyesQfhlPv6IU3rbg6nv+B+8P0Xla3O8wy31ZFGy8n+
	 5ZDplieAG7vhQ==
Message-ID: <sashiko-outbox-292613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] KVM: arm64: Work around AmpereOne timer erratum
 AC04_CPU_14
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261230091347.346701-3-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
 <20261230091347.346701-3-haseebashraf091@gmail.com>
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
Date: Wed, 30 Dec 2026 09:33:37 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Low] KVM: arm64: double timer_get_offset() read races in timer trap
  setup
- [Low] KVM: arm64: 64-bit overflow in timer_apply_offset() under
  AC04_CPU_14
- [Low] KVM: arm64: Does CNTHCTL_EL1TVT trap unhandled AArch32 CNTV_* on
  AC04?
- [Low] KVM: arm64: Does CNTHCTL_EL1TVT trap EL0 vtimer access ahead of
  EL1?
- [Low] KVM: arm64: AC04_CPU_14 timer trap comments contradict
  broken_cntvoff_key
- [Low] KVM: arm64: AC04_CPU_14 sets CNTHCTL_EL1TVT/TVCT without E2H=3D1
  or ECV check
--

commit bbef83c05f2372734f352ef0f09b6f9a7d24310b
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14

This commit adds a KVM workaround for AmpereOne erratum AC04_CPU_14, where
the generic timer can invert its condition when the compare value is 2^63
or more counts from the counter.  It traps guest timer register accesses
and limits the hardware compare value distance in timer_apply_offset().

[ ... ]

> diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
> index f18c0f1b4c71b..67afbccf8fbd5 100644
> --- a/arch/arm64/kvm/arch_timer.c
> +++ b/arch/arm64/kvm/arch_timer.c

[ ... ]

> @@ -840,16 +841,23 @@ static void timer_set_traps(struct kvm_vcpu *vcpu, =
struct timer_map *map)
>  	 * - or neither of these condition apply:
>  	 *   we trap accesses to the HW, but still use it
>  	 *   after correcting the physical offset
> +	 *
> +	 * AC04_CPU_14 also traps the registers, with a zero offset too.
>  	 */
> +	if (ptimer_cval_translated(timer_get_offset(map->direct_ptimer)))
> +		tpt =3D true;
>  	if (!has_cntpoff() && timer_get_offset(map->direct_ptimer))
> -		tpt =3D tpc =3D true;
> +		tpc =3D true;

[Severity: Low]
Can calling timer_get_offset() twice here race with a concurrent offset
update and leave timer and counter traps mismatched?

When KVM_ARCH_FLAG_VM_COUNTER_OFFSET is not set, another vCPU running
KVM_SET_ONE_REG on SYS_CNTPCT_EL0 or SYS_CNTVCT_EL0 calls
arch_timer_set_user() -> timer_set_offset(), which updates the shared VM
offset with WRITE_ONCE() while holding only its own vcpu->mutex.  At the
same time, a running vCPU reads that offset in timer_get_offset() without
READ_ONCE():

CPU0 (KVM_RUN)                      CPU1 (KVM_SET_ONE_REG)
timer_set_traps()
  timer_get_offset() -> 0
    (tpt stays false)
                                    arch_timer_set_user()
                                      timer_set_offset(..., non-zero)
  timer_get_offset() -> non-zero
    tpc =3D true                      <-- counter trapped, timer not

On a host where has_broken_timer_cval() is false (such as one without
CNTPOFF_EL2 or with broken CNTVOFF_EL2), this programs CNTHCTL_EL2 with
inconsistent timer and counter trap bits.  The same split lookup appears
for direct_vtimer below and in __timer_enable_traps().  Caching
timer_get_offset() in a local variable and using READ_ONCE() inside
timer_get_offset() avoids the mismatch.

>  	/*
>  	 * For the poor sods that could not correctly subtract one value
>  	 * from another, trap the full virtual timer and counter.
> +	 * AC04_CPU_14 traps the timer registers only, with any offset.
>  	 */
> +	if (vtimer_cval_translated(timer_get_offset(map->direct_vtimer)))
> +		tvt =3D true;

[Severity: Low]
This rests on architecture and hardware details I could not confirm from
the kernel source: does CNTHCTL_EL2.EL1TVT trap AArch32 CP15 accesses to
CNTV_TVAL, CNTV_CTL, and CNTV_CVAL, and does AmpereOne AC04 / AC04_1 r0p0
implement AArch32 at EL0 or EL1?

If both are true, enabling CNTHCTL_EL1TVT unconditionally here and in
__timer_enable_traps() will inject an undefined instruction exception into
AArch32 guests or compat EL0 tasks accessing those registers, because
cp15_regs[], cp15_64_regs[], and access_arch_timer() in
arch/arm64/kvm/sys_regs.c have no handlers for AArch32 CNTV_* timer
registers.

[Severity: Low]
This also rests on an architecture detail I could not confirm from the
kernel source: when CNTHCTL_EL2.EL1TVT is 1 and guest CNTKCTL_EL1.EL0VTEN
is 0, can an EL0 MRS or MSR access to CNTV_TVAL_EL0, CNTV_CTL_EL0, or
CNTV_CVAL_EL0 trap to EL2 ahead of trapping to guest EL1?

If so, enabling CNTHCTL_EL1TVT here and in __timer_enable_traps() lets
unprivileged guest EL0 userspace read, reprogram, or disable the guest
kernel's virtual timer, because access_arch_timer() in
arch/arm64/kvm/sys_regs.c emulates the access without checking
vcpu_mode_priv(vcpu) or guest CNTKCTL_EL1.EL0VTEN.

>  	if (has_broken_cntvoff() && timer_get_offset(map->direct_vtimer))
> -		tvt =3D tvc =3D true;
> +		tvc =3D true;

[Severity: Low]
Does the new comment above contradict the code here?

Because kvm_timer_handle_errata() enables broken_cntvoff_key on
AC04_CPU_14, has_broken_cntvoff() is true and tvc is also set whenever the
virtual offset is non-zero (the default for non-protected VMs).  AC04_CPU_14
traps only the timer registers strictly when the offset is zero, not with
any offset; the same comment appears in __timer_enable_traps(), and the
AMPERE_ERRATUM_AC04_CPU_14 Kconfig help text similarly omits that counter
reads also trap on non-zero offsets.

[ ... ]

> @@ -1454,6 +1462,19 @@ static void kvm_timer_handle_errata(void)
>  		static_branch_enable(&broken_cntvoff_key);
>  		kvm_info("Broken CNTVOFF_EL2, trapping virtual timer\n");
>  	}
> +
> +	/*
> +	 * AC04_CPU_14 is mitigated with the same emulation, even though
> +	 * CNTVOFF_EL2 works on these CPUs. The capability only matches where L0
> +	 * has to mitigate it, so there is nothing else to check here.
> +	 */
> +	if (has_broken_timer_cval()) {
> +		static_branch_enable(&broken_cntvoff_key);
> +		kvm_info("AmpereOne AC04_CPU_14, trapping the timers\n");

[Severity: Low]
This rests on architecture details I could not confirm from the kernel
source: are CNTHCTL_EL1TVT and CNTHCTL_EL1TVCT RES0 or inactive when
HCR_EL2.E2H is 0 or when ID_AA64MMFR0_EL1.ECV is 0?

Unlike the Oryon check directly above, has_ampere_ac04_cpu_14() reads raw
SYS_ID_AA64MMFR1_EL1 without checking ECV, and kvm_timer_handle_errata()
enables broken_cntvoff_key without checking (has_vhe() || has_hvhe()) or
ID_AA64MMFR0_EL1.ECV.  Booting an affected host with kvm_arm.mode=3Dnvhe
runs EL2 with HCR_EL2.E2H =3D=3D 0 while raw ID_AA64MMFR1_EL1.VH remains
non-zero, so __timer_enable_traps() sets CNTHCTL_EL1TVT and CNTHCTL_EL1TVCT
while timer_restore_state() zeroes CNTVOFF_EL2 and timer_save_state() skips
reading back SYS_CNTV_CVAL.  If those bits do not trap under E2H =3D=3D 0 or
ECV =3D=3D 0, guest virtual CVAL writes are silently lost across save/resto=
re
and CNTVCT_EL0 reads observe offset 0.

[ ... ]

> diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
> index 80f96ea59f1ae..97f776835768b 100644
> --- a/include/kvm/arm_arch_timer.h
> +++ b/include/kvm/arm_arch_timer.h

[ ... ]

> @@ -199,14 +230,36 @@ static inline void timer_set_offset(struct arch_tim=
er_context *ctxt, u64 offset)

[ ... ]

>  static inline u64 timer_apply_offset(u64 cval, u64 offset, u64 now)
>  {
> -	u64 hw =3D cval + offset;
> +	bool expired =3D now - offset >=3D cval;
> +	u64 hw;
> =20
> -	if (now - offset >=3D cval)
> +	if (has_broken_timer_cval()) {
> +		if (expired)
> +			return now;
> +
> +		return now + min_t(u64, cval - (now - offset), S64_MAX);
> +	}
> +
> +	if (expired)
>  		return 0;
> =20
> +	hw =3D cval + offset;
> +
>  	return hw > now ? hw : U64_MAX;
>  }

[Severity: Low]
Can the addition in the has_broken_timer_cval() branch overflow 64 bits?

If firmware initializes the physical counter with bit 63 set (now >=3D
2^63 + 1) and the guest programs a deadline more than U64_MAX - now counts
ahead (such as CNTV_CVAL_EL0 =3D U64_MAX with a non-zero offset), now +
min_t(u64, cval - (now - offset), S64_MAX) wraps below now at a distance
of at least 2^63 counts.  That violates the contract that a deadline past
wrap never fires and re-enters the AC04_CPU_14 condition-inversion window.
Saturating to U64_MAX on wrap (hw > now ? hw : U64_MAX), as in the
non-AC04 path right below, keeps the hardware compare value within 2^63 - 1
counts ahead of now.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230091347.3467=
01-1-haseebashraf091@gmail.com?part=3D2
