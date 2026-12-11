Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015084;
	b=W5dTvFjCOle/gmMsgqAs15BP3UoSJMANppHpuLdOdEGsKY8RnPWYrc3yn1QmCfwZeuLA
	 tooXyD9RL+gHp9pDASW8XFUa5El/Kc+JjexCGcTWmipz7i0orEVIZfBoKbG5Y4HFp48jD
	 Js8/cr5vacwghO3tUCCabUEtW2zmoWJntfU7xKh6RAEkIBF8Sa0DKlSYQ37vJQTWDBCKf
	 MFH2X29m/VHIObbdFdMtw2dEY9rMZ2gUGF5OYzieuP1I6B3a/aN89BKKApqqeUw+Se109
	 cqjezjno0RfFzRPYvDJp2uHnk4KAaW15kqaDt9ZGjwi21cKw7ScYvzrnczolZQQM+cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r1jt+Wu6mF9vFl0pGfQljzAFvq4mFbJoIUQmggJyXAE=;
	b=oF4N3xvsed/LgW8J0WVT+WtZGcRKMiPR5zJ9J8Sj+hCJAoq5ZdTHlJJm/Czw9+Ng9dV6
	 ZetmBSl7WhgT5fR4XVFJ8mytqWG3s/JpsfHHobxgGZ19m7uoAqmE6eEOg0LOF3cBB4rCh
	 jpOI+mLBwDuJN71Te62h4Prm1uhaqZxoYIraeJuhSpVIHoU4C2ei7dHgsNT3Kh1yra6zT
	 LD43PBz3n8QtEBfqpaU1EPjwThBmjOWzTUG4JF7Z0TLZHLHgD3eDDuWSW0sMBXMmKEeqi
	 khMgJUTS1+qPG4DW7yAhdzkyJJivgKV+5cyVAptu60rA+cWM1ljzK/08zz2+Btv9POg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdMBfkaq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302A4606A330;
	Fri, 11 Dec 2026 18:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdMBfkaq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949271F01568;
	Fri, 11 Dec 2026 18:51:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015083;
	bh=r1jt+Wu6mF9vFl0pGfQljzAFvq4mFbJoIUQmggJyXAE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WdMBfkaqy3Ta4ZzdBBZUA8L9LJibejgf4qhMOevJFEHprIZyoF3cFA2zIsQa7W1bo
	 x6q7dkoU7sbooQIY358gdo/2F/hNecb7z4/dOYq4GmzSHU+X2ZJrc576ib5ZRTo2FN
	 RYGBM9l7D+gJsNp/anOBII0I/qe5xlGpekduqY9gyes0WBdsSGWRCHB3PbqVTxoqeE
	 RJhdglYNcxRgjUNs9P2Oim5PjQSQZEkN1juvDig8oc3DKc+HEFGXjUBqdJxg9mcXR9
	 8Gb5OglRt0TyDWqfo71uH/Fjfw6yGrZ36AXx7QsMLG704VADE5H4On+jnni9cAgVk6
	 hrQB6Ip1kVzIg==
Message-ID: <sashiko-outbox-264335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 15/31] KVM: arm64: Context swap Partitioned PMU
 guest registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-16-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-16-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 18:51:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: kvm_pmu_load() uses pmu->supported_cpus instead
  of kvm cpumask
--

commit 659cf49d6e2f69f766931149a2bff9aee309cc95
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Context swap Partitioned PMU guest registers

This commit adds kvm_pmu_load() and kvm_pmu_put() to save and restore
untrapped guest PMU registers on VHE vCPU load and put when the PMU is
partitioned.

> diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
> index 6b4119c1b15cb..30aa8c628b811 100644
> --- a/arch/arm64/kvm/pmu-direct.c
> +++ b/arch/arm64/kvm/pmu-direct.c
> @@ -365,6 +365,179 @@ u64 kvm_pmu_guest_counter_mask(void)
>  	return kvm_vcpu_pmu_guest_counter_mask(kvm_get_running_vcpu());
>  }
> =20
> +/**
> + * kvm_pmu_load() - Load untrapped PMU registers
> + * @vcpu: Pointer to struct kvm_vcpu
> + *
> + * Load all untrapped PMU registers from the VCPU into the PCPU. Mask
> + * to only bits belonging to guest-reserved counters and leave
> + * host-reserved counters alone in bitmask registers.
> + */
> +void kvm_pmu_load(struct kvm_vcpu *vcpu)
> +{
> +	struct arm_pmu *pmu =3D vcpu->kvm->arch.arm_pmu;
> +	unsigned long guest_counters;
> +	unsigned long flags;
> +	u64 mask;
> +	u8 i;
> +	u64 val;
> +
> +	/*
> +	 * If we aren't guest-owned then we know the guest isn't using
> +	 * the PMU anyway, so no need to bother with the swap.
> +	 */
> +	if (!kvm_pmu_is_partitioned(vcpu->kvm) || !vcpu->wants_to_run || !pmu)
> +		return;
> +
> +	local_irq_save(flags);
> +	if (!cpumask_test_cpu(smp_processor_id(), &pmu->supported_cpus)) {
> +		local_irq_restore(flags);
> +		return;
> +	}

[Severity: Medium]
Should kvm_pmu_load() and kvm_pmu_put() test vcpu->kvm->arch.supported_cpus
instead of &pmu->supported_cpus?

kvm_arm_setup_mdcr_el2() checks vcpu->kvm->arch.supported_cpus, which is a
snapshot of pmu->supported_cpus taken at VM PMU initialization.  On an ACPI
system, onlining an offline CPU later adds it to pmu->supported_cpus via
arm_pmu_acpi_associate_pmu_cpu() without updating kvm->arch.supported_cpus.

When a vCPU with wants_to_run set is loaded on that CPU, kvm_arch_vcpu_load=
()
runs vhe_vcpu_load() -> kvm_pmu_load() before checking supported_cpus and
setting ON_UNSUPPORTED_CPU.

Because kvm_arm_setup_mdcr_el2() skips partitioning MDCR_EL2 on that CPU,
physical PMCR_EL0 still governs all host counters.  Overwriting PMCR_EL0 wi=
th
the guest value disrupts active host perf counters (stopping them when guest
PMCR_EL0.E is 0) until kvm_pmu_put() runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D15
