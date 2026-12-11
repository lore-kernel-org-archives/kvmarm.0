Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015663;
	b=zOadxJgKAJNhrxImgyo8WHInwE3pxTbGaG8s3NLHm74g6jMkrOiOUZArdYh/IwkjVGhr
	 O3tAqC01uNN+2FIqHp6nyS/TOjcYizp8KCn7fPd0UTCpCBbJvBFrwEUAWJSzdtZEly+/D
	 NytFlX+xwlaI9YbpEcmTUEwAeJ4SZvzT9y9H34dcDz+UPAl4yXjMyHEV+71sCkwkpkrq/
	 n3KUQECV8qg40XJr8yuHpi7Xp3Sln6sa/w241HdkwjnzaD7LeRIRdechTHNBvQ7dh1NH5
	 fzoOP7Wg7MEW1klSh/eTG4xWb/KdyAM3pmI87EX/549Y+cEipoac5cqed2dnlI/BdYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vuVjRFMcBllhBa/mBSkOAdxm6M4GdoZuQqPCjaCnWWY=;
	b=an1HXGM7c2lpfl6Qf64D9QuKcMyhR4Du4g1R+qZ6cTxb+iXBe6zfgSJ/ApEdwENBmW2m
	 axr+Mbm4YwOXbtl78IiwDhFkL+U/TpVg7pAyTfhOVE/dX+OEh1NKDcg1pyYIyUvHwQdm2
	 dcDuISc44EvKQvRJcPEwod008ZtBZVvd/ZLpAreUDfCZft9xWQ3kT02lDvHNiJLuKhKQN
	 artJAkbWl+P47TFoPVc8whyQpZtlbbMo3ewnvNzy9/Rp0Z2augVqRloMUaGw+CcYZYCIU
	 qUUDRJ6EWdTEcFK0J3gOb69cu0vPIHfdZ2WyFKFfgs4O5mjaTUXBYPS0KAJFTLi22uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlah82tK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1378606A31A;
	Fri, 11 Dec 2026 19:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlah82tK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3143B1F01562;
	Fri, 11 Dec 2026 19:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015662;
	bh=vuVjRFMcBllhBa/mBSkOAdxm6M4GdoZuQqPCjaCnWWY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jlah82tKIISE2dFr/QMxj8BZnPry4CJum9MsJjT7NEQGbfPe6335T31ttwNc5vXdn
	 OgzdLoo1nebNOPnBWv2nYR91colvoJriAfP4lDmtk8YvlpOEa1es5HjM7Cy7CDN/0P
	 wCbchRXHbNUMoBJuSzNaqp0MwpUuMgQK1PLPFf4Vehr3nCCoYMjdEa974WjJO7aDDp
	 ZyxTz1kTtzCFbFXMq9+T/d1QpoMiqp7ll6rBgHTXM0QyWFcPgbVTKNhROXeO745inJ
	 UD53PxX5GCmrpepjeQQWeQvotrzZ2HPOB3Rfk5SwAx4kRtgCwxA8lsO8xHv4LQtsWV
	 2dGrmOmOAMcmA==
Message-ID: <sashiko-outbox-264355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 21/31] KVM: arm64: Implement lazy PMU context swaps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-22-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-22-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 19:01:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: kvm_pmu_load() loads counters unreserved on
  nested exception
- [Medium] KVM: arm64: excessive PMU reloads on NV PMUSERENR_EL0 and
  MDCR_EL2 writes
- [Low] KVM: arm64: Missing isb() before MDCR_EL2 write in
  __kvm_pmu_put()
--

commit e0b8000d8ce807ea456f126a3215d2dbc57d1728
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Implement lazy PMU context swaps

This commit defers reserving hardware PMU counters and swapping PMU state
for partitioned VMs until the guest enables counting or overflow
interrupts, and adds kvm_pmu_reload_part() to service KVM_REQ_RELOAD_PMU.

> diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
> index 082e0e1d05c3c..80105a40e690a 100644
> --- a/arch/arm64/kvm/pmu-direct.c
> +++ b/arch/arm64/kvm/pmu-direct.c

[ ... ]

> @@ -460,13 +464,18 @@ void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu=
, unsigned int reg,
>  			WRITE_ONCE(ctxt_sys_reg(&vcpu->arch.ctxt, PMOVSSET_EL0),
>  				   __vcpu_sys_reg(vcpu, PMOVSSET_EL0) & ~val);
>  		break;
> -	case PMUSERENR_EL0:
> +	case PMUSERENR_EL0: {
> +		u64 old =3D __vcpu_sys_reg(vcpu, reg);
> +
>  		val &=3D ARMV8_PMU_USERENR_MASK;
>  		if (kvm_pmu_part_on_cpu(vcpu) &&
>  		    !(vcpu->arch.mdcr_el2 & MDCR_EL2_TPM))
>  			write_sysreg(val, pmuserenr_el0);
>  		__vcpu_assign_sys_reg(vcpu, reg, val);
> +		if (vcpu_has_nv(vcpu) && ((old ^ val) & ARMV8_PMU_USERENR_MASK))
> +			kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
>  		break;
> +	}
>  	default:
>  		WARN_ON(1);
>  		break;

[Severity: Medium]
Can this trigger unnecessary full PMU teardown and reload cycles on nested
virtualization and guest perf paths?

PMUSERENR_EL0 only affects physical MDCR_EL2 in kvm_nested_setup_mdcr_el2()
when !is_nested_ctxt(vcpu), PMUSERENR_EL0 & ARMV8_PMU_USERENR_MASK toggles
between zero and non-zero, and either guest MDCR_EL2.{TPM,TPMCR} or
kvm_pmu_hyp_counter_mask(vcpu) is non-zero.

Because access_mdcr() also requests KVM_REQ_RELOAD_PMU on
MDCR_EL2.{TPM,TPMCR,HPMD,HCCD,HPMN} writes and kvm_pmu_reload_part() runs a
full __kvm_pmu_put()/__kvm_pmu_load() when loaded_on_cpu is true, an L1 VHE
KVM guest incurs four full PMU reloads per L2 vCPU load/put.

Each cycle pauses active guest counters and runs two DAIF-masked sections.
Gating the PMUSERENR_EL0 request on the exact conditions that affect
MDCR_EL2, and avoiding a full put/load when only trap/FGT bits change,
would avoid this hot-path overhead.

[ ... ]

> @@ -598,6 +634,9 @@ void kvm_pmu_load(struct kvm_vcpu *vcpu)
>  	bool reserve =3D !vcpu_get_flag(vcpu, IN_NESTED_ERET) &&
>  		       !vcpu_get_flag(vcpu, IN_NESTED_EXCEPTION);
> =20
> +	if (reserve && kvm_test_request(KVM_REQ_RELOAD_PMU, vcpu))
> +		return;
> +
>  	__kvm_pmu_load(vcpu, reserve);
>  }

[Severity: Medium]
Can kvm_pmu_load() program guest PMU counters without reserving them from
host perf when a nested exception runs while KVM_REQ_RELOAD_PMU is pending?

When KVM_REQ_RELOAD_PMU is set (for example by KVM_SET_ONE_REG) on a
GUEST_OWNED vCPU, vcpu_load() returns early here because reserve is true,
leaving loaded_on_cpu false and host counters unreserved.  If KVM_RUN then
exits early with a pending signal, kvm_xfer_to_guest_mode_handle_work()
returns -EINTR and skips check_vcpu_requests().

kvm_arch_vcpu_ioctl_run() still calls kvm_nested_flush_hwstate().  If
NESTED_SERROR_PENDING is set and now targets vEL2, it calls
kvm_inject_nested(), which sets IN_NESTED_EXCEPTION around
kvm_arch_vcpu_put() and kvm_arch_vcpu_load().

Because IN_NESTED_EXCEPTION makes reserve false, kvm_pmu_load() bypasses
the deferral and calls __kvm_pmu_load(vcpu, false), overwriting hardware
counters still owned by host perf.  The subsequent vcpu_put() then zeroes
and stops them without triggering a host perf reschedule.

Deferring whenever KVM_REQ_RELOAD_PMU is pending (or tracking whether host
counters are actually reserved) would prevent loading unreserved counters.

[ ... ]

> @@ -680,6 +724,12 @@ static void __kvm_pmu_put(struct kvm_vcpu *vcpu, boo=
l release_counters)
>  	/* Save pending guest hardware and IRQ/NMI-latched overflows. */
>  	kvm_pmu_drain_pending_ovf(vcpu);
> =20
> +	vcpu->arch.pmu.loaded_on_cpu =3D false;
> +	kvm_arm_setup_mdcr_el2(vcpu);
> +	isb();
> +
> +	local_daif_restore(daif);
> +
>  	if (release_counters)
>  		kvm_pmu_set_guest_counters(pmu, 0);
>  	local_irq_restore(flags);

[Severity: Low]
Does __kvm_pmu_put() need an isb() between restoring PMCR_EL0 and calling
kvm_arm_setup_mdcr_el2()?

This rests on an ARM64 architectural ordering detail that could not be
confirmed here: without an isb(), can the MDCR_EL2 write (raising HPMN and
clearing HPME/HLP) take effect before write_sysreg(val, pmcr_el0) restores
host PMCR_EL0.{E,LP}?

kvm_pmu_drain_pending_ovf() only executes isb() when hardware guest
overflow bits are non-zero, and kvm_arm_setup_mdcr_el2() writes MDCR_EL2
directly on VHE without a preceding isb().  If the MDCR_EL2 write can take
effect first, active host counters could briefly pause or wrap at 32-bit
width when the guest had PMCR_EL0.E or PMCR_EL0.LP cleared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D21
