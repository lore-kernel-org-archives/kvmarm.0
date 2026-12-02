Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172611;
	b=PKWsGJKWA/iH85ANvm+f/m8blr8OeWBKW4LnQCWRfVhsaFq+Thj1p3POXhpVHUKhZbmx
	 cS1OQAnd+qkUrXyd3IP6iNXcpBMUSWVm5/uUmWZQwHE6DVYARc3mLe2IGcSoQl+bxqx42
	 6jXev2xPF1GralUkJHelE+0Ote61KXALRBwatTOBSl7R2Wb4ak6DO4Dw5PfQqe8+WsRYn
	 0rhl+ZgGNLwORrUCtjZtHstv670R8JobCLRNmVpVVEvwgbV+8IZNBoUuVVAUlTA3pTh7p
	 dTDSVpKzMNUpQ/CrkJIskBO+ZovU1A6eOggD8ySlodXMNezMJLxtu6nYdTKNgJUDh3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172611;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J2UxnGzsHon4L9GLboxJ478UlQu1UXmVkp8ai6i6PVM=;
	b=azuRJ0h0JT7A/ua9D3KVoz421WM4bdn8B0PXBPtzNSCPk+CEfHEwBqsRUf2sp71UAZMg
	 7Shs+uJBOFFR/+AZ7XJ+hhZVd0HBzMiB2208twMcippdzpaT/Tl/w81xsSUIeriTLHxXc
	 R/IkujWxrIn/ffLSsbaILghk8AfvRZlkpqaJoCVrmNWx2WK31IxYsvvSs1MWW9UrvxFIh
	 52FxfFjVVWQ7ew70GNX/d096KhXxGvOSPElXNYIf8LPCnm5tWBRNtqsfbaRH+bsa6BDPC
	 vCNVEWdNoeftAaBEDL1K2df31FzkkbeB2DoIcSMdUSvlcs+OnREhDY15UOKTsLyRhXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYhzrE7a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF991606A31A;
	Wed,  2 Dec 2026 00:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYhzrE7a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1380B1F00893;
	Wed,  2 Dec 2026 00:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796172611;
	bh=J2UxnGzsHon4L9GLboxJ478UlQu1UXmVkp8ai6i6PVM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UYhzrE7abL0mVLbhVx1lfh8Lk2+UACKJGI6cly9y7bvYcf6R31IW75g14padRrqgs
	 QFJrss6/3pBTvBXlCE19fgeRmuRvQsXxftzAF/Y8AAOiIygPsguRiw8lDDXtnc6Vor
	 zBNU1WkpprB8SfxjvSXyUAZQaovj2E+gTu0MdxIdLOrcqmvKYFm0SM0fE0AfAd5ezj
	 RtX563hd3iFK5J/GDC/JBAtSR2ji1BaU3Syg8Ihalo8D6y67iFYnBPc4DI4+hCxuYM
	 p/tVFq5lnOhe3uqY6LNSGBuAERDqZNAMf3SQAr6GiApkRmZnAFputXAllJPryQ70K/
	 izx9aiK5VmhrA==
Date: Tue, 1 Dec 2026 16:50:09 -0800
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
Subject: Re: [PATCH v10 12/33] KVM: arm64: Set up FGT for Partitioned PMU
Message-ID: <aw9rQfH3OEoPPKMg@kernel.org>
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-13-coltonlewis@google.com>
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
In-Reply-To: <20261119185215.632334-13-coltonlewis@google.com>

On Thu, Nov 19, 2026 at 06:51:54PM +0000, Colton Lewis wrote:
> +static void __compute_hdfgrtr(struct kvm_vcpu *vcpu)
> +{
> +	__compute_fgt(vcpu, HDFGRTR_EL2);
> +
> +	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
> +		u64 set = HDFGRTR_EL2_PMOVS |
> +			  HDFGRTR_EL2_PMCCFILTR_EL0 |
> +			  HDFGRTR_EL2_PMEVTYPERn_EL0 |
> +			  HDFGRTR_EL2_PMCEIDn_EL0 |
> +			  HDFGRTR_EL2_PMMIR_EL1;
> +
> +		if (is_hyp_ctxt(vcpu) &&
> +		    (__vcpu_sys_reg(vcpu, MDCR_EL2) & MDCR_EL2_TPM))
> +			set |= HDFGRTR_EL2_PMUSERENR_EL0;
> +
> +		*vcpu_fgt(vcpu, HDFGRTR_EL2) |= set & ~hdfgrtr_masks.res0;

There's no reason to use the RES0 mask. If one of the FGT bits you set
depends on a feature that's not present in hardware then it's up to
*hardware* to ignore the value.

Thanks,
Oliver

> +	}
> +}
> +
>  static void __compute_hdfgwtr(struct kvm_vcpu *vcpu)
>  {
>  	__compute_fgt(vcpu, HDFGWTR_EL2);
>  
>  	if (is_hyp_ctxt(vcpu))
>  		*vcpu_fgt(vcpu, HDFGWTR_EL2) |= HDFGWTR_EL2_MDSCR_EL1;
> +
> +	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
> +		u64 set = HDFGWTR_EL2_PMOVS |
> +			  HDFGWTR_EL2_PMCCFILTR_EL0 |
> +			  HDFGWTR_EL2_PMEVTYPERn_EL0;
> +
> +		if (is_hyp_ctxt(vcpu))
> +			set |= HDFGWTR_EL2_PMUSERENR_EL0;
> +
> +		*vcpu_fgt(vcpu, HDFGWTR_EL2) |= set & ~hdfgwtr_masks.res0;
> +	}
> +}
> +
> +static void __compute_hdfgrtr2(struct kvm_vcpu *vcpu)
> +{
> +	__compute_fgt(vcpu, HDFGRTR2_EL2);
> +
> +	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
> +		*vcpu_fgt(vcpu, HDFGRTR2_EL2) &=
> +			~(HDFGRTR2_EL2_nPMICFILTR_EL0 |
> +			  HDFGRTR2_EL2_nPMICNTR_EL0) | hdfgrtr2_masks.res1;
> +	}
> +}
> +
> +static void __compute_hdfgwtr2(struct kvm_vcpu *vcpu)
> +{
> +	__compute_fgt(vcpu, HDFGWTR2_EL2);
> +
> +	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
> +		*vcpu_fgt(vcpu, HDFGWTR2_EL2) &=
> +			~(HDFGWTR2_EL2_nPMICFILTR_EL0 |
> +			  HDFGWTR2_EL2_nPMICNTR_EL0) | hdfgwtr2_masks.res1;
> +	}
>  }
>  
>  static void __compute_ich_hfgrtr(struct kvm_vcpu *vcpu)
> @@ -1828,7 +1880,7 @@ void kvm_vcpu_load_fgt(struct kvm_vcpu *vcpu)
>  	__compute_fgt(vcpu, HFGRTR_EL2);
>  	__compute_hfgwtr(vcpu);
>  	__compute_fgt(vcpu, HFGITR_EL2);
> -	__compute_fgt(vcpu, HDFGRTR_EL2);
> +	__compute_hdfgrtr(vcpu);
>  	__compute_hdfgwtr(vcpu);
>  	__compute_fgt(vcpu, HAFGRTR_EL2);
>  
> @@ -1836,8 +1888,8 @@ void kvm_vcpu_load_fgt(struct kvm_vcpu *vcpu)
>  		__compute_fgt(vcpu, HFGRTR2_EL2);
>  		__compute_fgt(vcpu, HFGWTR2_EL2);
>  		__compute_fgt(vcpu, HFGITR2_EL2);
> -		__compute_fgt(vcpu, HDFGRTR2_EL2);
> -		__compute_fgt(vcpu, HDFGWTR2_EL2);
> +		__compute_hdfgrtr2(vcpu);
> +		__compute_hdfgwtr2(vcpu);
>  	}
>  
>  	if (cpus_have_final_cap(ARM64_HAS_GICV5_CPUIF)) {
> -- 
> 2.56.1.708.g77570a6a1d-goog
> 
