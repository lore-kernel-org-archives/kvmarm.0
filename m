Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183418;
	b=iZZzD/FCP2rHrSX6WeTX6DOSIog5RH4W9VCesEDWqPzpm97iQ+E1hjg8h7xrUZdbCmoz
	 rlAxPrc9wtA9pkLAVsk+rolPpXiZLuEnqr1Ct9v1VcVvzyMLi2NIjqu6dnb8nhi4ipL/H
	 k+g5el4LA4xZh6Q1vsmyUPbOugGPW1uD4J46PVehsw3HZqdeRnGLs2t2Hib7DpUrQAqWV
	 6PCio2BFeFZ4EEuZyXOqpsYTQoP9GvLeBeRWFHAyVFj0jWUTWmgUt38QKiBRDQIAlvtPs
	 rV6Yu2iZ4rxuvFN9LpiA6SnM426sqEjgVo4r3247g/QW/raZd8FSHFLTroCI1k0Tobw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183418;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HUulmf2joHlZuynAeSDDYRAyCIrtoU3eBFvUOd8Bc+w=;
	b=IEcjN9kmvdTnVR46CfN0mHxhmNbob2PNXgHBr+L/BAMfS5sebei4dVYhWppNWnMBE3wW
	 95QSaCM/3oaDyodKejn5A3DR+P/GDZXyhQAC31MFP5I5/czU+vqdqMhpNfYbd+EljPpYx
	 XQ+sse72GjsId7xog0IMuVaBBGDA6PnAyMz8+D3us9hfpsd4eRyRqI2N006m9tQGay2bb
	 7N5goTcDg8mTlkIhMExmuTp2iQ8eZLmZJmllXeLRJC/5YphpOKFejVSJ9H4aioZt+aKzp
	 cWs/gFYEF1x38U+qcWBTZWikVhLT416g0OTH2QlPqInm1ZH6GCNN9imfu2443FSjE1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOsDFjmF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E049606A31A;
	Wed,  2 Dec 2026 03:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOsDFjmF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304141F00893;
	Wed,  2 Dec 2026 03:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796183418;
	bh=HUulmf2joHlZuynAeSDDYRAyCIrtoU3eBFvUOd8Bc+w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XOsDFjmFOawHRDCl52hsFa8yX2/oe62t1OqwzbuxllrP0Ksb8KFxFxnxXFBCJ3seH
	 OpT886Bt+Af9vclpY0acqdOrJpxL/zXTMIRaaJb0SChGdw9hKBMtymEnfCpe11/CR3
	 xZ/4e+x+sEdT2Ha/xMfaVxBGbWBDsgzAaIF4DEz/9DU3EtLGVclo+hnFe41bQazug/
	 /a0HSpnYoMlTaMoc5EHqUYUprWXAK3g/4QzSnHZaNkBR/bMDCIYussl5E9Vq0cHvg4
	 j1hJJMm/qrrmPJsQevp9HhfaaksU/7lclrEz5jZdc6bH5WIxsygWJEIdhtSXbJZGsK
	 MyN0bMk7qdtzw==
Date: Tue, 1 Dec 2026 19:50:17 -0800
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
Subject: Re: [PATCH v10 16/33] KVM: arm64: Set up MDCR_EL2 to handle a
 Partitioned PMU
Message-ID: <aw-VeT2KvcuBsjHG@kernel.org>
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-17-coltonlewis@google.com>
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
In-Reply-To: <20261119185215.632334-17-coltonlewis@google.com>

On Thu, Nov 19, 2026 at 06:51:58PM +0000, Colton Lewis wrote:
> Configure MDCR_EL2 for a Partitioned PMU in kvm_arm_setup_mdcr_el2():
> set HPME, HPMD, and HCCD (plus HLP on FEAT_PMUv3p5 so host counters
> retain 64-bit overflow width), program HPMN to the guest's general
> purpose counter count, and clear coarse-grained TPM and TPMCR traps when
> FEAT_FGT is available. Protect MDCR_EL2 updates with local_daif_save()
> so GICv3 pseudo-NMI PMU handlers toggling MDCR_EL2.HPME cannot race with
> kvm_arm_setup_mdcr_el2().
> 
> Update kvm_nested_setup_mdcr_el2() for the two nested execution contexts:
> - Nested guest context (is_nested_ctxt(vcpu), L2 at vEL1/vEL0):
>   NV_MDCR_GUEST_INCLUDE already propagates L1's virtual TPM and TPMCR.
>   When L1 sub-partitions its counters (vHPMN < nr_pmu_counters, so
>   kvm_pmu_hyp_counter_mask(vcpu) is non-zero), physical MDCR_EL2.HPMN
>   still equals nr_pmu_counters, so hardware alone cannot stop L2 from
>   accessing L1's hypervisor counters (vHPMN..nr_pmu_counters-1) or
>   reading nr_pmu_counters from PMCR_EL0.N. Force TPM and TPMCR so L0
>   emulates 0..vHPMN-1 locally and forwards hypervisor counter traps to
>   L1.
> - Nested hypervisor context (else branch, L1): under VHE, both L1 vEL2
>   (physical EL1) and VHE host EL0 (physical EL0) run in this context
>   without exiting to L0 across ERET and SVC. When L1's PMUSERENR_EL0 is
>   0, hardware traps EL0 PMU accesses directly to L1 vEL2, allowing TPM
>   and TPMCR to stay clear for untrapped L1 vEL2 access. When L1 enables
>   EL0 access in PMUSERENR_EL0, propagate L1's virtual TPM/TPMCR (and set
>   TPM/TPMCR if L1 sub-partitions counters) so VHE host EL0 cannot bypass
>   L1's traps or vHPMN boundary.
> 
> Signed-off-by: Colton Lewis <coltonlewis@google.com>
> ---
>  arch/arm64/kvm/debug.c  | 41 +++++++++++++++++++++++++++++++++++++++--
>  arch/arm64/kvm/nested.c | 35 ++++++++++++++++++++++++-----------
>  2 files changed, 63 insertions(+), 13 deletions(-)
> 
> diff --git a/arch/arm64/kvm/debug.c b/arch/arm64/kvm/debug.c
> index 89c9fb0cfeee2..a1cb4c076bdb4 100644
> --- a/arch/arm64/kvm/debug.c
> +++ b/arch/arm64/kvm/debug.c
> @@ -11,6 +11,7 @@
>  #include <linux/hw_breakpoint.h>
>  
>  #include <asm/arm_pmuv3.h>
> +#include <asm/daifflags.h>
>  #include <asm/debug-monitors.h>
>  #include <asm/kvm_asm.h>
>  #include <asm/kvm_arm.h>
> @@ -37,9 +38,10 @@ static int cpu_has_spe(u64 dfr0)
>   */
>  static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
>  {
> +	unsigned long daif;
>  	u64 mdcr;
>  
> -	preempt_disable();
> +	daif = local_daif_save();
>  
>  	/*
>  	 * This also clears MDCR_EL2_E2PB_MASK and MDCR_EL2_E2TB_MASK
> @@ -53,6 +55,41 @@ static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
>  		 MDCR_EL2_TDRA |
>  		 MDCR_EL2_TDOSA);
>  
> +	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
> +		u8 nr_host_cntr = *host_data_ptr(nr_event_counters);
> +		u8 nr_guest_cntr = vcpu->kvm->arch.nr_pmu_counters;
> +
> +		if (cpumask_test_cpu(smp_processor_id(),
> +				     vcpu->kvm->arch.supported_cpus) &&
> +		    nr_guest_cntr < nr_host_cntr &&
> +		    (cpus_have_final_cap(ARM64_HAS_HPMN0) || nr_guest_cntr > 0)) {

nr_pmu_counters <= *host_data_ptr(nr_event_counters) should be a
precondition of running on a supported CPU... IOW, the number of guest
counters must already be supported by the selected PMU implementation.

> +			u64 hpmn = FIELD_GET(MDCR_EL2_HPMN, read_sysreg(mdcr_el2));
> +			bool hpme;
> +
> +			if (hpmn < nr_host_cntr)
> +				hpme = !!(read_sysreg(mdcr_el2) & MDCR_EL2_HPME);
> +			else
> +				hpme = !!(read_sysreg(pmcr_el0) & ARMV8_PMU_PMCR_E);

This bit is extremely confusing. MDCR_EL2.HPME needs to always follow
the host enable/disable of the PMU. We already have the PMU driver
publish information into KVM for percpu state, this might be another
example of where that makes sense.

It shouldn't ever be the case that on vcpu_load() the canonical bit for
the host PMU is MDCR_EL2.HPME.

> +			mdcr |= (MDCR_EL2_HPMD | MDCR_EL2_HCCD);
> +			if (is_pmuv3p5(read_pmuver()))

read_pmuver() reads the ID register for every invocation which will be a
trap to the L0 hypervisor every time under nested. If you need this sort
of percpu state, set it up in kvm_init_host_debug_data().

> +				mdcr |= MDCR_EL2_HLP;
> +			if (hpme)
> +				mdcr |= MDCR_EL2_HPME;
> +
> +			/*
> +			 * Take out the coarse grain traps if we are using
> +			 * fine grain traps and enforce counter access with
> +			 * HPMN.
> +			 */
> +			mdcr &= ~MDCR_EL2_HPMN;
> +			mdcr |= FIELD_PREP(MDCR_EL2_HPMN, nr_guest_cntr);
> +
> +			if (cpus_have_final_cap(ARM64_HAS_FGT))
> +				mdcr &= ~(MDCR_EL2_TPM | MDCR_EL2_TPMCR);
> +		}
> +	}
> +
>  	/* Is the VM being debugged by userspace? */
>  	if (vcpu->guest_debug)
>  		/* Route all software debug exceptions to EL2 */
> @@ -73,7 +110,7 @@ static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
>  	if (has_vhe())
>  		write_sysreg(mdcr, mdcr_el2);
>  
> -	preempt_enable();
> +	local_daif_restore(daif);
>  }
>  
>  void kvm_init_host_debug_data(void)
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index b80d90ede9004..06a535c54b708 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -2241,16 +2241,29 @@ void kvm_nested_setup_mdcr_el2(struct kvm_vcpu *vcpu, u64 *mdcr)
>  {
>  	u64 guest_mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
>  
> -	if (is_nested_ctxt(vcpu))
> +	if (is_nested_ctxt(vcpu)) {
>  		*mdcr |= (guest_mdcr & NV_MDCR_GUEST_INCLUDE);
> -	/*
> -	 * In yet another example where FEAT_NV2 is fscking broken, accesses
> -	 * to MDSCR_EL1 are redirected to the VNCR despite having an effect
> -	 * at EL2. Use a big hammer to apply sanity.
> -	 *
> -	 * Unless of course we have FEAT_FGT, in which case we can precisely
> -	 * trap MDSCR_EL1.
> -	 */
> -	else if (!cpus_have_final_cap(ARM64_HAS_FGT))
> -		*mdcr |= MDCR_EL2_TDA;
> +		if (kvm_pmu_is_partitioned(vcpu->kvm) &&
> +		    kvm_pmu_hyp_counter_mask(vcpu))
> +			*mdcr |= MDCR_EL2_TPM | MDCR_EL2_TPMCR;

This could use a comment, because there's a rather load bearing detail
here: you're emulating the effects of HPMN because the architecture
doesn't nest.

> +	} else {
> +		/*
> +		 * In yet another example where FEAT_NV2 is fscking broken,
> +		 * accesses to MDSCR_EL1 are redirected to the VNCR despite
> +		 * having an effect at EL2. Use a big hammer to apply sanity.
> +		 *
> +		 * Unless of course we have FEAT_FGT, in which case we can
> +		 * precisely trap MDSCR_EL1.
> +		 */
> +		if (!cpus_have_final_cap(ARM64_HAS_FGT))
> +			*mdcr |= MDCR_EL2_TDA;
> +
> +		if (kvm_pmu_is_partitioned(vcpu->kvm) &&
> +		    (__vcpu_sys_reg(vcpu, PMUSERENR_EL0) &
> +		     ARMV8_PMU_USERENR_MASK)) {
> +			*mdcr |= guest_mdcr & (MDCR_EL2_TPM | MDCR_EL2_TPMCR);
> +			if (kvm_pmu_hyp_counter_mask(vcpu))
> +				*mdcr |= MDCR_EL2_TPM | MDCR_EL2_TPMCR;

Why do we need to do this in a hyp context?

Thanks,
Oliver
