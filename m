Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016100;
	b=ecZ1tFjqdsSJKgTINwhb5loKaXzCPaVTP70MgoIHNiJL629Vi57SiwfVElyRLdEqbanv
	 Nn0coCHenS/ZPNf/0GyBh/dk6WyRBwKRPUItLabpSqcc26EqvC3KuXj7185AjOYoiNqKp
	 e0wy4DcQH1+wbFvdRVBKNy4Y6YDSBeUua2XfNYjp2oLpDGszxAQjmxcsewbHjf/Ps+m2V
	 e8ASxC9+baVhWfy5kCXECYtak46N8qoxPr1DMXTZZMkPlN9o+b5cm1dV9CGUmKLZnrkEm
	 eXJfhHlj65SQVm53iYInFlN0OrrZB5xM6zxGA74cqo0ZLr4MxCCzgF9ZTcifjyzCjIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016100;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ewm/6FhYiLgXu589M65lLIhlah6KuE5eFtQmNtMnuLc=;
	b=YOzu6QIVsBXJJb+8NGf8ssFhP8xiHhvWxrKqSsGvZ0FozcLwJieadf/TjExV6tZAvPOv
	 oVT2MN6iGvfEyjPnwCLu3KpxfJWi7aQzFZopxGWy1Y2Ri0PwwG487/lu/QV/45HW4cf8L
	 O41nAaqfe+3YBS+BuS0QF4j4EGV8bj0fMlKXNz4mCqXUC8rMPXIvhg1/XPAYV3cQEtYtt
	 OwpvVYdWu+pKwZ5o+yBwtrXXldDYTlP6SBeR1X8nfMEM5UZEjTaiVTQKpQPiLWJhcoXVR
	 I/gMLQ0SNF9giUJzNabqv0P+7WYBkYPPM0VuAIhkTpyOgFeAYZV8OgIz0/SeFnQc/rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJbSGdP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3421D606A329;
	Fri, 11 Dec 2026 19:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJbSGdP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ABBB1F01565;
	Fri, 11 Dec 2026 19:08:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016099;
	bh=Ewm/6FhYiLgXu589M65lLIhlah6KuE5eFtQmNtMnuLc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HJbSGdP9ZqC51o31ClRXtdjH6KRPS9BNzaI8kJ3qYBmgdP6hIJSh70weY0QunUp3L
	 v74l5n/oZvgJPU01KeacGrOmYAfZEIwPwd9y48IsxXh98FMzPu2hq2kdJeNynF8PsC
	 vwIDJscv3diK/Bp91Yel9nkglr4k1VGkRwsWKPv0nHyq+nwtflNUwxQuMOF2FgoHkI
	 EW1I4k2KQmPmKyIoJYjnMr8FQD+AtwppDPeB+/kV3VdiTcP/w5NZZ1nU6V96vaUJwH
	 +g91jTtRIGYOjfr+1z3AHbWzw5TVc5H5jorinw1HZDvjwTmPVobo738qAhOepdv9Qw
	 +/ZUdme0K8vPg==
Message-ID: <sashiko-outbox-264369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 29/31] KVM: arm64: Add vCPU device attr to partition
 the PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-30-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-30-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 19:08:19 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: arm64: partitioned PMU ignores downgraded guest PMUVer
  in PMCR_EL0 traps
- [Medium] KVM: arm64: PMU partitioning advertised even when no host PMU
  can partition
- [Medium] KVM: arm64: kvm_arm_pmu_v3_set_pmu() skips supported_cpus
  copy after init
- [Low] KVM: arm64: data race copying supported_cpus in
  kvm_arm_pmu_v3_init()
--

commit 78d37ec497e20502c8b28608419d043b20bcfc1a
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Add vCPU device attr to partition the PMU

This commit adds the KVM_ARM_VCPU_PMU_V3_ENABLE_PARTITION vCPU device
attribute to enable hardware PMU partitioning, validates the guest counter
count against the host PMU's available counters, and allows matching
SET_PMU, SET_NR_COUNTERS, and ENABLE_PARTITION calls after another vCPU has
already initialized its PMU.

> diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
> index 18c1bffe5917f..42ca498066ea5 100644
> --- a/arch/arm64/kvm/pmu.c
> +++ b/arch/arm64/kvm/pmu.c

[ ... ]

> @@ -513,6 +523,10 @@ static int kvm_arm_pmu_v3_init(struct kvm_vcpu *vcpu)
>  	init_irq_work(&vcpu->arch.pmu.overflow_work,
>  		      kvm_pmu_perf_overflow_notify_vcpu);
> =20
> +	if (kvm_pmu_is_partitioned(vcpu->kvm))
> +		cpumask_copy(vcpu->kvm->arch.supported_cpus,
> +			     &vcpu->kvm->arch.arm_pmu->supported_cpus);
> +
>  	vcpu->arch.pmu.created =3D true;
>  	return 0;
>  }

[Severity: Low]
Can this cpumask_copy() race with lockless readers of supported_cpus on
another vCPU?

Once vCPU 0 finishes kvm_arm_pmu_v3_init(), it can enter KVM_RUN while
vCPU 1 is still initializing its PMU:

CPU0 (vCPU 0)                     CPU1 (vCPU 1)
kvm_arm_pmu_v3_init()
  vcpu->arch.pmu.created =3D true
kvm_arch_vcpu_ioctl_run()
  kvm_arch_vcpu_load()            kvm_arm_pmu_v3_init()
    cpumask_test_cpu(...,           cpumask_copy(
      supported_cpus)                 supported_cpus, ...)  <-- data race

kvm_arch_vcpu_load() and kvm_arm_setup_mdcr_el2() read supported_cpus
without kvm->arch.config_lock, so the plain memcpy in cpumask_copy()
causes a data race even though the mask value does not change.  Guarding
the copy with !kvm_arm_pmu_any_vcpu_created(vcpu->kvm) restricts it to
the first vCPU before any vCPU can run.

[ ... ]

> @@ -647,6 +675,11 @@ static int kvm_arm_pmu_v3_set_pmu(struct kvm_vcpu *v=
cpu, int pmu_id)
>  				break;
>  			}
> =20
> +			if (kvm_arm_pmu_any_vcpu_created(kvm)) {
> +				ret =3D (kvm->arch.arm_pmu =3D=3D arm_pmu) ? 0 : -EBUSY;
> +				break;
> +			}
> +
>  			kvm_arm_set_pmu(kvm, arm_pmu);
>  			cpumask_copy(kvm->arch.supported_cpus, &arm_pmu->supported_cpus);

[Severity: Medium]
Can this break out with ret =3D 0 without restricting supported_cpus when
the VM is still using the default PMU?

kvm_arm_set_default_pmu() populates kvm->arch.arm_pmu without narrowing
kvm->arch.supported_cpus from cpu_possible_mask.  If vCPU 0 calls
KVM_ARM_VCPU_PMU_V3_INIT without SET_PMU and vCPU 1 then calls SET_PMU
with the default PMU's ID, this returns 0 and skips the cpumask_copy(),
allowing vCPUs on a heterogeneous system to run on CPUs unsupported by
the selected PMU.

Tracking whether a PMU was explicitly selected, like
pmu_nr_counters_specified in kvm_arm_pmu_v3_set_nr_counters(), would let
this return -EBUSY instead.

[ ... ]

> @@ -791,6 +841,32 @@ int kvm_arm_pmu_v3_set_attr(struct kvm_vcpu *vcpu, s=
truct kvm_device_attr *attr)
> =20
>  		return kvm_arm_pmu_v3_set_nr_counters(vcpu, n);
>  	}
> +	case KVM_ARM_VCPU_PMU_V3_ENABLE_PARTITION: {
> +		unsigned int __user *uaddr =3D (unsigned int __user *)(long)attr->addr;
> +		u32 val;
> +
> +		if (get_user(val, uaddr))
> +			return -EFAULT;
> +
> +		if (!has_kvm_pmu_partition_support())
> +			return -EPERM;
> +
> +		if (kvm_vm_has_ran_once(kvm))
> +			return -EBUSY;
> +
> +		if (kvm_arm_pmu_any_vcpu_created(kvm))
> +			return kvm_pmu_is_partitioned(kvm) =3D=3D !!val ? 0 : -EBUSY;
> +
> +		if (!kvm->arch.arm_pmu)
> +			return -EINVAL;
> +
> +		if (val && kvm->arch.pmu_nr_counters_specified &&
> +		    !kvm_arm_pmu_part_nr_valid(kvm, kvm->arch.nr_pmu_counters))
> +			return -EINVAL;
> +
> +		kvm_pmu_partition_enable(kvm, val);
> +		return 0;
> +	}

[Severity: Medium]
Does enabling PMU partitioning leave PMCR_EL0 traps inconsistent when
userspace downgrades ID_AA64DFR0_EL1.PMUVer on a FEAT_FGT host?

arch/arm64/kvm/debug.c:kvm_arm_setup_mdcr_el2() {
    ...
			if (cpus_have_final_cap(ARM64_HAS_FGT)) {
				vcpu->arch.mdcr_el2 &=3D ~MDCR_EL2_TPM;
				if (!kvm_pmu_hyp_counter_mask(vcpu) &&
				    guest_hpmn =3D=3D nr_guest_cntr)
					vcpu->arch.mdcr_el2 &=3D ~MDCR_EL2_TPMCR;
			}
    ...
}

When userspace downgrades PMUVer below V3P5 on a PMUv3p5 host,
__compute_hdfgwtr() does not set HDFGWTR_EL2_PMCR_EL0, so guest MSR
PMCR_EL0 writes execute untrapped and can set PMCR_EL0.LP in hardware,
only for __kvm_pmu_put() to silently mask LP out on context switch.

Similarly, if userspace sets PMCR_EL0.E and then downgrades PMUVer to 0,
kvm_pmu_reload_part() still loads the partitioned PMU and clears
MDCR_EL2_TPMCR; because HDFGRTR_EL2 has no read trap for PMCR_EL0, guest
MRS PMCR_EL0 reads hardware instead of trapping as UNDEFINED.

[ ... ]

> @@ -832,6 +908,11 @@ int kvm_arm_pmu_v3_has_attr(struct kvm_vcpu *vcpu, s=
truct kvm_device_attr *attr)
>  	case KVM_ARM_VCPU_PMU_V3_SET_NR_COUNTERS:
>  		if (kvm_vcpu_has_pmu(vcpu))
>  			return 0;
> +		break;
> +	case KVM_ARM_VCPU_PMU_V3_ENABLE_PARTITION:
> +		if (kvm_vcpu_has_pmu(vcpu) && has_kvm_pmu_partition_support())
> +			return 0;
> +		break;
>  	}

[Severity: Medium]
Can KVM_HAS_DEVICE_ATTR advertise KVM_ARM_VCPU_PMU_V3_ENABLE_PARTITION on
hosts where no PMU has enough counters to partition?

has_kvm_pmu_partition_support() only checks VHE, PMUv3, and a non-empty
arm_pmus list.  On a host where every registered PMU has 0 general-purpose
counters (or 1 without FEAT_HPMN0, such as a nested L1 VM),
KVM_HAS_DEVICE_ATTR returns 0 and ENABLE_PARTITION succeeds before
SET_NR_COUNTERS, but every later SET_NR_COUNTERS and INIT call statically
fails with -EINVAL because kvm_arm_pmu_part_nr_valid() is false for all
counter counts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D29
