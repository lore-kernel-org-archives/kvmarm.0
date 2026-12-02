Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174007;
	b=jBSKwdrO+FcuA0sLmXl5R9Iqjwb0ylMoWStB8jizcGCI/K/9ZPRurfaBPRTjryKR1FTQ
	 aW7i4DQFxSxIt9Mrf2xxbxhN+GEVWLMwvNcJ6WMJv76FTBD5R6h/UT4vlNcFyLjBenJFa
	 4I6d/4GzArFhDU0XyzjM8bjA9QNEV2CPOlfi/N1i+isXX7epPuQqn8WjYZ67h/a6ErFVt
	 TlM+8JjZxnrBP3l5HGX61SMqz+g0nQ4sK5PMdw0yOYsB/0ae1UXj+guJ82BgumNILljpJ
	 gRnHAmIszSOz+MM0UG+3hDN6VKkKoXqlDROmV1x6CtaHOHHPzyGFaMppWDA45vlfSig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174007;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fOlvshP/YcFsjcW7SJ5A5bn4Yu0bR1Gj+VKTnVrOK5I=;
	b=RYRTd/3s/LTRwVgffbihIJgNx5dVyTb/Iqc79tuSiniAM3WcM9lT1h3wuPRPGQTBK+hO
	 Jw4SrYgVjXteZqf67plHn6Ex6NxLwB+uu7jt9CcWEUT+CosXS08TG84NCUMoWXPODLv62
	 3NGLFVafU1ae2Sb/tYXkrST7t0/Bhf64ta3F4m0N+Z1yLbpjXOIa+KTCqANxDAJufXALE
	 kzVovtHoGnNCOe3Z+AcNG4blmFn4YxL+L9Upel+m4cvPmaO43gKZk80sL0JmqLvjRwp1g
	 8ikfdd68X18Q1yuxNa4OqdmIZYSYWrFRGa4It7X5p/rh3RCzC/xVS3issQIKi4GdgpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLrK0rZO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFB9606A323;
	Wed,  2 Dec 2026 01:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLrK0rZO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5504E1F00893;
	Wed,  2 Dec 2026 01:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796174006;
	bh=fOlvshP/YcFsjcW7SJ5A5bn4Yu0bR1Gj+VKTnVrOK5I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BLrK0rZONvzZ6ckaO6HJrKlaFW8GqdcgzN3qZHbZJQgWs+9YZBb0pHy6ddxUNIDOw
	 0Q33Ultuf7PYcLpUz2dK25cAdse7mGKvbvEYsFm7eTrC5LRsb5ZiV8s2/yjkcfkafO
	 mY6WXyo6PEGcuCR70bBUoPr9dek7hqT3zCI9of1RKbzuSNVJV1mLudRM32WnPh6kSj
	 w4RYkdeRw80ONuKVA92/vRsEtKAV4FUvlnSYFqYTS5VFGuTivb1DF/CkcLzT+FvxX+
	 J2zP6WlwYw8EfRhfHjG2vHblYfSfonxtcB8K3YGI0zFSnGcmaJ1ZEd7Pozk8MgLQSl
	 cmzI8fneb00kA==
Date: Tue, 1 Dec 2026 17:13:25 -0800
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
Subject: Re: [PATCH v10 15/33] KVM: arm64: Construct mdcr_el2 in a local
 variable in kvm_arm_setup_mdcr_el2()
Message-ID: <aw9wtWT-fnfK8UDP@kernel.org>
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-16-coltonlewis@google.com>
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
In-Reply-To: <20261119185215.632334-16-coltonlewis@google.com>

On Thu, Nov 19, 2026 at 06:51:57PM +0000, Colton Lewis wrote:
> Construct the new MDCR_EL2 value in a local variable before writing it
> once to vcpu->arch.mdcr_el2. This avoids exposing intermediate states in
> vcpu->arch.mdcr_el2 to interrupt or NMI handlers that may inspect it,
> and simplifies upcoming Partitioned PMU modifications to MDCR_EL2.
> 
> Signed-off-by: Colton Lewis <coltonlewis@google.com>

Is this actually necessary? The number of PMCs is fixed for the lifetime
of the VM.

Thanks,
Oliver

> ---
>  arch/arm64/include/asm/kvm_nested.h |  2 +-
>  arch/arm64/kvm/debug.c              | 27 +++++++++++++++------------
>  arch/arm64/kvm/nested.c             |  6 +++---
>  3 files changed, 19 insertions(+), 16 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_nested.h b/arch/arm64/include/asm/kvm_nested.h
> index 0f899addafa8b..a1ad046428a2d 100644
> --- a/arch/arm64/include/asm/kvm_nested.h
> +++ b/arch/arm64/include/asm/kvm_nested.h
> @@ -90,7 +90,7 @@ extern void check_nested_vcpu_requests(struct kvm_vcpu *vcpu);
>  extern void kvm_nested_flush_hwstate(struct kvm_vcpu *vcpu);
>  extern void kvm_nested_sync_hwstate(struct kvm_vcpu *vcpu);
>  
> -extern void kvm_nested_setup_mdcr_el2(struct kvm_vcpu *vcpu);
> +void kvm_nested_setup_mdcr_el2(struct kvm_vcpu *vcpu, u64 *mdcr);
>  
>  struct kvm_s2_trans {
>  	phys_addr_t output;
> diff --git a/arch/arm64/kvm/debug.c b/arch/arm64/kvm/debug.c
> index f4d7b12045e8f..89c9fb0cfeee2 100644
> --- a/arch/arm64/kvm/debug.c
> +++ b/arch/arm64/kvm/debug.c
> @@ -37,38 +37,41 @@ static int cpu_has_spe(u64 dfr0)
>   */
>  static void kvm_arm_setup_mdcr_el2(struct kvm_vcpu *vcpu)
>  {
> +	u64 mdcr;
> +
>  	preempt_disable();
>  
>  	/*
>  	 * This also clears MDCR_EL2_E2PB_MASK and MDCR_EL2_E2TB_MASK
>  	 * to disable guest access to the profiling and trace buffers
>  	 */
> -	vcpu->arch.mdcr_el2 = FIELD_PREP(MDCR_EL2_HPMN,
> -					 *host_data_ptr(nr_event_counters));
> -	vcpu->arch.mdcr_el2 |= (MDCR_EL2_TPM |
> -				MDCR_EL2_TPMS |
> -				MDCR_EL2_TTRF |
> -				MDCR_EL2_TPMCR |
> -				MDCR_EL2_TDRA |
> -				MDCR_EL2_TDOSA);
> +	mdcr = FIELD_PREP(MDCR_EL2_HPMN, *host_data_ptr(nr_event_counters));
> +	mdcr |= (MDCR_EL2_TPM |
> +		 MDCR_EL2_TPMS |
> +		 MDCR_EL2_TTRF |
> +		 MDCR_EL2_TPMCR |
> +		 MDCR_EL2_TDRA |
> +		 MDCR_EL2_TDOSA);
>  
>  	/* Is the VM being debugged by userspace? */
>  	if (vcpu->guest_debug)
>  		/* Route all software debug exceptions to EL2 */
> -		vcpu->arch.mdcr_el2 |= MDCR_EL2_TDE;
> +		mdcr |= MDCR_EL2_TDE;
>  
>  	/*
>  	 * Trap debug registers if the guest doesn't have ownership of them.
>  	 */
>  	if (!kvm_guest_owns_debug_regs(vcpu))
> -		vcpu->arch.mdcr_el2 |= MDCR_EL2_TDA;
> +		mdcr |= MDCR_EL2_TDA;
>  
>  	if (vcpu_has_nv(vcpu))
> -		kvm_nested_setup_mdcr_el2(vcpu);
> +		kvm_nested_setup_mdcr_el2(vcpu, &mdcr);
> +
> +	WRITE_ONCE(vcpu->arch.mdcr_el2, mdcr);
>  
>  	/* Write MDCR_EL2 directly if we're already at EL2 */
>  	if (has_vhe())
> -		write_sysreg(vcpu->arch.mdcr_el2, mdcr_el2);
> +		write_sysreg(mdcr, mdcr_el2);
>  
>  	preempt_enable();
>  }
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 4d83281a7a28b..b80d90ede9004 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -2237,12 +2237,12 @@ void kvm_nested_sync_hwstate(struct kvm_vcpu *vcpu)
>  				 MDCR_EL2_TDCC	|	\
>  				 MDCR_EL2_TDOSA)
>  
> -void kvm_nested_setup_mdcr_el2(struct kvm_vcpu *vcpu)
> +void kvm_nested_setup_mdcr_el2(struct kvm_vcpu *vcpu, u64 *mdcr)
>  {
>  	u64 guest_mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
>  
>  	if (is_nested_ctxt(vcpu))
> -		vcpu->arch.mdcr_el2 |= (guest_mdcr & NV_MDCR_GUEST_INCLUDE);
> +		*mdcr |= (guest_mdcr & NV_MDCR_GUEST_INCLUDE);
>  	/*
>  	 * In yet another example where FEAT_NV2 is fscking broken, accesses
>  	 * to MDSCR_EL1 are redirected to the VNCR despite having an effect
> @@ -2252,5 +2252,5 @@ void kvm_nested_setup_mdcr_el2(struct kvm_vcpu *vcpu)
>  	 * trap MDSCR_EL1.
>  	 */
>  	else if (!cpus_have_final_cap(ARM64_HAS_FGT))
> -		vcpu->arch.mdcr_el2 |= MDCR_EL2_TDA;
> +		*mdcr |= MDCR_EL2_TDA;
>  }
> -- 
> 2.56.1.708.g77570a6a1d-goog
> 
