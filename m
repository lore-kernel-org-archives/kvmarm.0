Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184673;
	b=fPUJcVt3s/4yIICmfSSBXtnGpgIfXI8S3iZt8FDOdHIBFSv/4WiUEDFtg7Z+nV/jC8ob
	 iNZ2bM/ilDEjnKlfTIs3qUUZ4o8YybR6yazJe2PMlAs3SBJfTsoj7FfMRVv36ws4DuVNV
	 Th+wo9465DdQd84gbSneIX37kxFTPmp/6LS5iF3Da5KaHMghmY3PKoCZC5J8L/xGcb1LZ
	 hzl98EB7v1f3NXRckyD7drmuMiqfGV0sznZtAh7l5kklIDLdzxwM5g6UiPQQ9ufVCUuHM
	 TX443fjfFPkdobm+v8IJdQSkx85xS63g3vnLtL4Un2tvEAEKdZIj7jBW5BGJvvIye/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184673;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PVXxp8IQ58k6y4+nlwVsYfTXtItdkNQ/r8Jl0h0VwO0=;
	b=NyKcNzve3enm6LHdkoFy8aJ3/nnINYiZ/SBWkBiNX5PKlkU8Q6C5rXdLfFkeZ640N0A6
	 Q63sATZiQKgBp/4M6AjsoNOJpq3hFlfOWW6HoxAv++4SPAOEhHbYfoDOyAWwcSixHWl9L
	 pRmIMrOEjnk7TofRDkRTvAzWrllymdOueH/ezG81p7noqIgdWLuiyLQZAIT89dbUIGq5J
	 wbeIEHhYmV0DunshhnfeBGBNI1FHuOn61YQGf7DbpA0hFRJ+LKPHtjPX/24tfKBsuWb7y
	 rSG0JurAQS9UxOks4wTq2SYaAfW9yiigah1cTJ0fdBtC6SWBdKersxNOLRloaGY/p+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQP3VuqP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A830606A31A;
	Wed,  2 Dec 2026 04:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQP3VuqP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50E351F000C1;
	Wed,  2 Dec 2026 04:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796184672;
	bh=PVXxp8IQ58k6y4+nlwVsYfTXtItdkNQ/r8Jl0h0VwO0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eQP3VuqPuTjUN5XRfTnF4YsGZB7jPcPCxqBZ9cgq0+eeKvWCcTyhNHu8mvZdA3qbv
	 hpmTJVyyE4XYJo72oIUgQnMtMpzbk2R60WiDKzVFC2mkpkafoz5KmEKYr4y9Sg0t/D
	 ly8C5Zt+8lW0CJx3jLgBghaSPz6THJ0BgYdiQbBh/6k9mzHJL5iqLB0d3rVvddaZXx
	 YN8AwHDNk22XnZeNyueB647IhnbcILUFANEHSGCRZRio5wHLgd6CqW0QhGOmMNqZPl
	 VcpLUDj05Db18MOuVoytu2NMSfZnJsvnj62zP762fTxhyiH5jwwaAFlEPzsKyIWFTg
	 p5IWVKLl/vpAA==
Date: Tue, 1 Dec 2026 20:11:11 -0800
From: Oliver Upton <oupton@kernel.org>
To: Colton Lewis <coltonlewis@google.com>
Cc: Marc Zyngier <maz@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	James Clark <james.clark@linaro.org>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Mingwei Zhang <mizhang@google.com>,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org, linux-perf-users@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 18/33] KVM: arm64: Enforce PMU event filter at
 vcpu_load()
Message-ID: <aw-aXyxQlurQrbuM@kernel.org>
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-19-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119185215.632334-19-coltonlewis@google.com>

On Thu, Nov 19, 2026 at 06:52:00PM +0000, Colton Lewis wrote:
> The KVM PMU event filter uAPI requires disallowed events not to count.
> Because userspace can install or update the event filter independently
> of guest register writes, re-apply the filter on every vCPU load as well
> as on trapped PMEVTYPER<n>_EL0 and PMCCFILTR_EL0 writes, excluding all
> exception levels in hardware whenever the selected event is blocked.
> 
> When running in a nested hypervisor context (is_hyp_ctxt(vcpu)), L1
> vEL2 executes at physical NS-EL1: remap guest ARMV8_PMU_INCLUDE_EL2 onto
> physical EL1 (clearing ARMV8_PMU_EXCLUDE_NS_EL1 so P == NSK) and honor
> guest MDCR_EL2.HPMD for event counters 0..HPMN-1 and MDCR_EL2.HCCD for
> PMCCNTR_EL0.
> 
> Signed-off-by: Colton Lewis <coltonlewis@google.com>
> ---
>  arch/arm64/kvm/pmu-direct.c | 78 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 78 insertions(+)
> 
> diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
> index 5c8a8c42e353d..ace3e8e781538 100644
> --- a/arch/arm64/kvm/pmu-direct.c
> +++ b/arch/arm64/kvm/pmu-direct.c
> @@ -242,6 +242,67 @@ u64 kvm_pmu_direct_reg_read(struct kvm_vcpu *vcpu, unsigned int reg)
>  	}
>  }
>  
> +static void kvm_pmu_apply_single_event_filter(struct kvm_vcpu *vcpu, u8 idx)
> +{
> +	u64 guest_counters;
> +	u64 evtyper_set = ARMV8_PMU_EXCLUDE_EL0 |
> +		ARMV8_PMU_EXCLUDE_EL1;
> +	u64 evtyper_clr = ARMV8_PMU_INCLUDE_EL2;
> +	bool guest_include_el2;
> +	u64 val;
> +	u64 evsel;
> +
> +	guard(preempt)();
> +
> +	if (!kvm_pmu_part_on_cpu(vcpu))
> +		return;
> +
> +	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
> +	if (!test_bit(idx, (unsigned long *)&guest_counters))
> +		return;

That's a KVM bug.

> +	if (idx == ARMV8_PMU_CYCLE_IDX) {
> +		val = __vcpu_sys_reg(vcpu, PMCCFILTR_EL0);
> +		val &= kvm_pmu_evtyper_mask(vcpu->kvm) &
> +		       ~kvm_pmu_event_mask(vcpu->kvm);
> +		evsel = ARMV8_PMUV3_PERFCTR_CPU_CYCLES;
> +	} else {
> +		val = __vcpu_sys_reg(vcpu, PMEVTYPER0_EL0 + idx);
> +		val &= kvm_pmu_evtyper_mask(vcpu->kvm);
> +		evsel = val & kvm_pmu_event_mask(vcpu->kvm);
> +	}
> +
> +	guest_include_el2 = (val & ARMV8_PMU_INCLUDE_EL2);

We have the "kvm_pmc_counts_at_elX()" helpers, those seem like they'd be
useful here.

> +	val &= ~evtyper_clr;
> +
> +	if (unlikely(is_hyp_ctxt(vcpu))) {

We can do without the unlikely() here.

Thanks,
Oliver
