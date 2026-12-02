Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170323;
	b=u0vXKfAvqCayO9KLvA7eWrmwix5/ZpiHivgCGz1rcKpss8Ct9uptxJv3UXfchOKtdel0
	 g82m4JJr9AwgeidXf6PN2/OEOvnslfsMV+TTvcO+juNgWKBrJtE8VS41ZwFHF/CEUP2wW
	 /17PvQ6zkCje+iSKvyGqaPyV9doqu+3QAxm/PVYR9lGiosQo/Esy5vgVNtl49BTcVOZtr
	 HgzkL1JYoRGjmVwYhe1/UDDOmXyrCmkDFVK5FKvevrar+GtPYZvR4gPW6UpImKisGXnE6
	 oCa6fG5hdQT3QurDj0N3VJe7AcMspYjx4E8LPfn5KO0H0KzvY+fg4e4p6WJrdrYIZMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170323;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=akLFcGgGWNqTjizj/J1w9UY3KA3+jv7PmERtebTwBoM=;
	b=5tu/tVA6LVKkkphKAQgu++nsmqsi6qlyYpnrwOVm7P2EyGg5Uarcrq2StmR7+q8R55+0
	 8Z/v/KieB4u6Tq3ZeLXZS/80i3qLWDK39Z/yjkhhWJ2+L5mo9Q3nmhforMeI2qaFkwcs+
	 IozBWjxWuAS/VafRquDlB28eznt/3z2fU1jQrRRS01HzYCgqzicxVVLo/MyWQngt9DdSn
	 k/vjBmmbv9by1xqByVv7WGzqqNK0161DbPCxxa0RXoZrTd857P7M+K+sKo37UgHy8sPt3
	 kMAxixnbmlJAzpfA0dk/28N2yz10UDmUZBaLJohNsNuDLlXUG0GD6OJrk1P7lxvyGvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ytmus4DL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71931606A31A;
	Wed,  2 Dec 2026 00:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ytmus4DL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A998A1F00896;
	Wed,  2 Dec 2026 00:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796170323;
	bh=akLFcGgGWNqTjizj/J1w9UY3KA3+jv7PmERtebTwBoM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ytmus4DL+LvxzpyYXPfPLaU3us6fOLTx6EOjQBzrwIuQzNoitGXAhc34gnwIrvhIV
	 1q3pyYbQPPiwZt36GXAxzVHWySikLZLBslDqSFdkzv99ro1Yfn/X4B/bFKjZczoLVf
	 hjbuj52CAacLNERdXRovVvtzFJZQopQKisuyZXaxf4ve1QmZ4D35i9oi17RVSGlimX
	 Bt8wNU5LkFam0EeUcJ3OXyHCinSUlxI6KUtV53686bvPbexwfqXNNL2y7s52WaO63o
	 WxNLl5XMj0Jdr+wz0QEuPY7amZFlDVC5jNQJWyBRS8VjrEwhlgQibF1qPMnERPcM0H
	 HcMZLm/scHGYw==
Date: Tue, 1 Dec 2026 16:12:01 -0800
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
Subject: Re: [PATCH v10 04/33] KVM: arm64: Use nr_pmu_counters in
 kvm_pmu_implemented_counter_mask()
Message-ID: <aw9iUehGO1w7zQ1J@kernel.org>
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-5-coltonlewis@google.com>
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
In-Reply-To: <20261119185215.632334-5-coltonlewis@google.com>

Hi Colton,

On Thu, Nov 19, 2026 at 06:51:46PM +0000, Colton Lewis wrote:
> kvm_pmu_implemented_counter_mask() returns the bitmask of all counters
> implemented by the VM (0..N-1 and PMCCNTR_EL0). Previously it extracted
> N from kvm_vcpu_read_pmcr(vcpu), which commit 600f6fa5c90c ("KVM: arm64:
> Let kvm_vcpu_read_pmcr() return an EL-dependent value for PMCR_EL0.N")
> changed to substitute MDCR_EL2.HPMN for PMCR_EL0.N whenever
> vcpu_has_nv(vcpu) && !vcpu_is_el2(vcpu).
> 
> As a result, when kvm_vcpu_reload_pmu() services KVM_REQ_RELOAD_PMU
> while the vCPU is at vEL1 or vEL0 (for example, when entering a nested

vEL1 and vEL0 aren't real things. The only virtual EL that we have is
vEL2, i.e. running software at EL1 under the impression that it actually
EL2.

The patch otherwise looks fine.

Thanks,
Oliver

> guest after an L1 MDCR_EL2 update), kvm_pmu_implemented_counter_mask()
> omits HPMN..N-1 and kvm_vcpu_reload_pmu() wipes L1's hypervisor counter
> bits in PMOVSSET_EL0, PMINTENSET_EL1, and PMCNTENSET_EL0.
> 
> Fix this in three parts:
> - Read vcpu->kvm->arch.nr_pmu_counters directly in
>   kvm_pmu_implemented_counter_mask() so the VM-wide implemented mask is
>   independent of the vCPU's current exception level.
> - Use kvm_pmu_accessible_counter_mask(vcpu) & ~BIT(ARMV8_PMU_CYCLE_IDX)
>   for PMCR_EL0.P event counter resets instead of open-coding the
>   subtraction of kvm_pmu_hyp_counter_mask(vcpu) below EL2.
> - Mask trapped reads in access_pmcnten(), access_pminten(), and
>   access_pmovs() with kvm_pmu_accessible_counter_mask(vcpu) (matching
>   existing write masking) so retained hypervisor counter bits in
>   HPMN..N-1 read as zero at EL1 and EL0.
> 
> Fixes: 600f6fa5c90c ("KVM: arm64: Let kvm_vcpu_read_pmcr() return an EL-dependent value for PMCR_EL0.N")
> Fixes: 9a1c58cfefb0 ("KVM: arm64: nv: Adjust range of accessible PMCs according to HPMN")
> Signed-off-by: Colton Lewis <coltonlewis@google.com>
> ---
>  arch/arm64/kvm/pmu-emul.c | 5 +----
>  arch/arm64/kvm/pmu.c      | 2 +-
>  arch/arm64/kvm/sys_regs.c | 6 +++---
>  3 files changed, 5 insertions(+), 8 deletions(-)
> 
> diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
> index ea5908df42890..9eff208547746 100644
> --- a/arch/arm64/kvm/pmu-emul.c
> +++ b/arch/arm64/kvm/pmu-emul.c
> @@ -446,12 +446,9 @@ void kvm_pmu_handle_pmcr(struct kvm_vcpu *vcpu, u64 val)
>  		kvm_pmu_set_counter_value(vcpu, ARMV8_PMU_CYCLE_IDX, 0);
>  
>  	if (val & ARMV8_PMU_PMCR_P) {
> -		unsigned long mask = kvm_pmu_implemented_counter_mask(vcpu) &
> +		unsigned long mask = kvm_pmu_accessible_counter_mask(vcpu) &
>  				     ~BIT(ARMV8_PMU_CYCLE_IDX);
>  
> -		if (!vcpu_is_el2(vcpu))
> -			mask &= ~kvm_pmu_hyp_counter_mask(vcpu);
> -
>  		for_each_set_bit(i, &mask, 32)
>  			kvm_pmu_set_pmc_value(kvm_vcpu_idx_to_pmc(vcpu, i), 0, true);
>  	}
> diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
> index 567de460205a0..dbbe219ac874f 100644
> --- a/arch/arm64/kvm/pmu.c
> +++ b/arch/arm64/kvm/pmu.c
> @@ -852,7 +852,7 @@ u8 kvm_arm_pmu_get_pmuver_limit(void)
>  
>  u64 kvm_pmu_implemented_counter_mask(struct kvm_vcpu *vcpu)
>  {
> -	u64 val = FIELD_GET(ARMV8_PMU_PMCR_N, kvm_vcpu_read_pmcr(vcpu));
> +	u64 val = vcpu->kvm->arch.nr_pmu_counters;
>  
>  	if (val == 0)
>  		return BIT(ARMV8_PMU_CYCLE_IDX);
> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index 04947bfbd0ee5..6e8bc4618870d 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c
> @@ -1359,7 +1359,7 @@ static bool access_pmcnten(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
>  
>  		kvm_pmu_reprogram_counter_mask(vcpu, val);
>  	} else {
> -		p->regval = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0);
> +		p->regval = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0) & mask;
>  	}
>  
>  	return true;
> @@ -1383,7 +1383,7 @@ static bool access_pminten(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
>  			/* accessing PMINTENCLR_EL1 */
>  			__vcpu_rmw_sys_reg(vcpu, PMINTENSET_EL1, &=, ~val);
>  	} else {
> -		p->regval = __vcpu_sys_reg(vcpu, PMINTENSET_EL1);
> +		p->regval = __vcpu_sys_reg(vcpu, PMINTENSET_EL1) & mask;
>  	}
>  
>  	return true;
> @@ -1463,7 +1463,7 @@ static bool access_pmovs(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
>  			/* accessing PMOVSCLR_EL0 */
>  			__vcpu_rmw_sys_reg(vcpu, PMOVSSET_EL0, &=, ~(p->regval & mask));
>  	} else {
> -		p->regval = __vcpu_sys_reg(vcpu, PMOVSSET_EL0);
> +		p->regval = __vcpu_sys_reg(vcpu, PMOVSSET_EL0) & mask;
>  	}
>  
>  	return true;
> -- 
> 2.56.1.708.g77570a6a1d-goog
> 
> 
