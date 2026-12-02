Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244167;
	b=rEpsDZiSGcjsFplA5ck+z0+m03J4oVMr8bHqxr9VOY6GT+791gbI2BdCGyT0ImgTJTub
	 HTatCBpwX5ZiG6kAI6EFJfM0BCUxFMqeTap0Po/c9Ahva3qtR+CTVXtk8g6Jt2rYgmh62
	 wwK5Gu+RbBGKAK0EVTp+5FxHWvKdrzgFigIQnvzlsHhx6hjnVvhH3MwcG49Ca4wlXmYFW
	 xI13B1kPeeyThnC4nbsZ7/By/GuGxumUdAkx44GLvGjmmLdgibRCJvpHF7ZhrLRkF7JCi
	 5FhId7Z2XXtHEl3xtRrms02pxZ9Ipg2k4HzDEYpxuqiwJN7leJQLyysrvwInTFvr3sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JxWXUUPofOnwQrv//LTxTWDmOcXHROG3qppRmxaIe7o=;
	b=XVQ2WPt1kPI9zOTCNXjRxQEHduEapDots93VuLLNo02KFeyoEoivDvABAPqdEqb5//g3
	 AqX+2mTGDK53/j0DFMlaUdrBGBFggy6cT+QpnZB5jQ8xk3VZfDGzEMbG6UyIW5qSzUxaI
	 z+hHkPOmJVNQbZuhJBzbXClutLCdmEhWFBEkM+hPmwu5hlglY5TJTShVKeBaKlkzjmVdv
	 Ue7tNKSeTbGr4CTID6jfk5nN/uS2ytSdLriynsLWVb0P3SqJX5j+yzaV5Uh89cTt2Q/wB
	 FFU3AyWB3cIyRqQXsrfmfXQAd/O4hyLQdwqTb814VWFxoD3+v2fBjxUmoHWlA8CW2EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JuxcpBd3;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E640E606A32D
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 20:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E640E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JuxcpBd3
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so104444855e9.3
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 12:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796244165; x=1796848965; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JxWXUUPofOnwQrv//LTxTWDmOcXHROG3qppRmxaIe7o=;
        b=JuxcpBd3bprKVo8mNqVVc+ekpXoL6i4UOkRdYGT3DAIWof78OvYtcPpQ5WKWS5Qp4I
         TH64UxrPUkvdJSYGkyYeTxZjEslFJD7rAvxPhv2IuNIkORBCkKLXxS0aClwX+9KTcJNE
         pSGm5t+tmPhYns8qmLSSFqJYUNAIrCpYmg5ecmLVXD1r9Qjc9+mFrEbm9qIJumiYskvz
         WRYp/JrrerBhgFh1NQesVitBBjPlqLwSt7tPdrFVS3CEOOjlTPe7Yp8LNTgrkZS9tJem
         QBUTbikH3KgnKePjYCFwplEJKU2b1lmrhMZmYUn9wEjJJW8bOVU1na6J9dDhNIusbOdj
         M8Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244165; x=1796848965;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JxWXUUPofOnwQrv//LTxTWDmOcXHROG3qppRmxaIe7o=;
        b=xiVhkT5n2/5bDamuyzTPQXPvnC6HmccMtnyad6qlefRavpZzE51Kmdr7zsVEzrg54u
         oVyO4pjrusxNUji3tGUsj6owjgn6F6w0lHx9WxR1rYbpW95XEvZCecRocOMZ3xD6V7zO
         4XeyDdO2OBnyN2LNtQ3TkXiMEr3bZ3wyPNGD+WOPee7Z06c77eqsGFIXvIlp3jZbn5wF
         ADzw+76aF5+PXpjV3WdUvZIY8Ds+5ZrjWwb0YA9f5IYYfDQOLNuL7tawWB6ZVuVg38MD
         u2KwOSfg3+JgeHhDz71Za9eaMOQIS1fGnK5FInj4yxInOyDlpddvpAv67yeSGootHlOq
         JffQ==
X-Forwarded-Encrypted: i=1; AL+hErGonNeH6XKH5CnOQNBDKh36F0j0CF8ZwQTaX/rtGmCvlqpWsZ2YMBGKeEUt2FkfFTo0KSaCXpA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9o4gg8NriZfFT8J0dJZyzNkkAPTFoMljZJEZvlilz6B2czUIRl
	K0UlZthuJKQTnekvwqCR/4s8c5FRpyPUYosiJMReDgF6f9FTqG82V21P9m8hQgH3vg==
X-Gm-Gg: AZFdTZcoFnB7cPcXcIvuF3t22B2GKsm5bNHxlB49XX5XgKRY8bCLV14Fi5ySn57fb+L
	hTo/rVC5C574lVx6dA3GIS/WAt5QhCP01JLghzWY1OV0jAOyWZCqJgSC9dMqDnb7KDf75hIJTe2
	k+o42RIi7INR/pbJW4VpJTOtc9cZIhdcqIweLhv5qkoKuxfIUZcRuvM3JqlE8MfLlVM1yqHllKr
	QfadhEe5sPv2w/VOWigBzO2CEjfi8A6jnsuEyGtr/39dDHco5mM3YbaLynjtzBc/DYE+ZDqNVqy
	9yM6dacvYeMWIrwNJeWxF1VScW2FdsAiWp1sJe/NJGNxO8Oq0WyFZK2G+Qhz4k4ImND3fwO4PRG
	ceofy9+/YqO3iIpHEZxVvrwZoN3DPfEDEs6oDm/y80FA2RDGmKxdPMzDgzW0WDdbxQX2cHsPpBe
	ZG9aHuPo0MQB96vgn9gQybupH9b403VA60GDYBJalu43sU62HVu9fpTKeiBA5uKImijXy+pecz2
	no5NFm5ew0K3CjG1lFJY/1kQlbF1MV56hdRNpcv8ltbaTCDCGEbBxLF8DFzbp/e2Y8f83AjigXr
	ZTPslNYZ09EEuiYpN/q7mTpEj/KiWlZ6o6FgQu6Wxl/s7fHGOKRy1jdkX/jTEMnrj2peuNQ76qD
	WpxjGjdBvJZbPIP/z0UXK2ANTymi86qGx8IsvALq+vw==
X-Received: by 2002:a05:600c:5246:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bb887fe892mr862902315e9.7.1796244164847;
        Wed, 02 Dec 2026 12:42:44 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c50sm77836280f8f.37.2026.12.02.12.42.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:42:44 -0800 (PST)
Date: Wed, 2 Dec 2026 20:42:41 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>, Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] KVM: arm64: Honour the requested IPA size under
 pKVM
Message-ID: <axCCwQqUs0TEN7MS@google.com>
References: <20261105075606.367005-1-fuad.tabba@linux.dev>
 <20261105075606.367005-4-fuad.tabba@linux.dev>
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
In-Reply-To: <20261105075606.367005-4-fuad.tabba@linux.dev>

On Thu, Nov 05, 2026 at 07:56:06AM +0000, Fuad Tabba wrote:
> pKVM gives every VM the host's IPA limit, whatever size the VMM
> requested with KVM_VM_TYPE_ARM_IPA_SIZE, so the vgic_init selftest fails
> on any pKVM host whose limit exceeds 40 bits: the addresses it expects a
> 40-bit VM to reject are in range. EL2 also sizes the guest's stage 2
> from the host stage 2's VTCR, which on a 64K kernel built for 48-bit PAs
> on a 52-bit part is 48 bits where the limit is 52. KVM_RUN then returns
> -ERANGE on the guest's first access to a memslot above 2^48 that the
> host accepted.
> 
> Have EL2 take the IPA size from the VM's VTCR, the one the host sized
> the donated PGD from, and drop the host-side override, so the request
> is checked and honoured as on any other host. A VMM passing the default
> type then gets 40 bits, and -EINVAL on a host whose limit is below 40,
> as without pKVM. EL2 rejects a size below 32 bits or beyond the host's
> IPA limit, which kvm_hyp_init_symbols() copies to EL2 before the host
> drops its privileges.
> 
> Fixes: 60dfe093ec13 ("KVM: arm64: Instantiate guest stage-2 page-tables at EL2")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/include/asm/kvm_hyp.h |  1 +
>  arch/arm64/kvm/arm.c             |  1 +
>  arch/arm64/kvm/hyp/nvhe/pkvm.c   | 20 ++++++++++++++++----
>  arch/arm64/kvm/mmu.c             |  4 +---
>  4 files changed, 19 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_hyp.h b/arch/arm64/include/asm/kvm_hyp.h
> index b0e42be3d9eef..8cffdf614af46 100644
> --- a/arch/arm64/include/asm/kvm_hyp.h
> +++ b/arch/arm64/include/asm/kvm_hyp.h
> @@ -154,6 +154,7 @@ extern u64 kvm_nvhe_sym(id_aa64smfr0_el1_sys_val);
>  
>  extern unsigned long kvm_nvhe_sym(__icache_flags);
>  extern unsigned int kvm_nvhe_sym(kvm_arm_vmid_bits);
> +extern u32 kvm_nvhe_sym(kvm_ipa_limit);
>  extern enum mitigation_state kvm_nvhe_sym(spectre_v2_state);
>  extern enum mitigation_state kvm_nvhe_sym(spectre_v4_state);
>  extern enum mitigation_state kvm_nvhe_sym(spectre_bhb_state);
> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 157bf4b812020..81262193ffaca 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -2836,6 +2836,7 @@ static void kvm_hyp_init_symbols(void)
>  	kvm_nvhe_sym(id_aa64smfr0_el1_sys_val) = read_sanitised_ftr_reg(SYS_ID_AA64SMFR0_EL1);
>  	kvm_nvhe_sym(__icache_flags) = __icache_flags;
>  	kvm_nvhe_sym(kvm_arm_vmid_bits) = kvm_arm_vmid_bits;
> +	kvm_nvhe_sym(kvm_ipa_limit) = get_kvm_ipa_limit();
>  
>  	kvm_nvhe_sym(spectre_v2_state) = arm64_get_spectre_v2_state();
>  	kvm_nvhe_sym(spectre_v4_state) = arm64_get_spectre_v4_state();
> diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> index 820baf9ff74a2..0cbe15b15d08b 100644
> --- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
> +++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> @@ -30,6 +30,8 @@ unsigned long __icache_flags;
>  /* Used by kvm_get_vttbr(). */
>  unsigned int kvm_arm_vmid_bits;
>  
> +u32 kvm_ipa_limit;

Nit: I think we have __ro_after_init in the hypervisor.

> +
>  unsigned int kvm_host_sve_max_vl;
>  
>  /*
> @@ -505,7 +507,8 @@ static void unpin_host_vcpus(struct pkvm_hyp_vcpu *hyp_vcpus[],
>  }
>  
>  static void init_pkvm_hyp_vm(struct kvm *host_kvm, struct pkvm_hyp_vm *hyp_vm,
> -			     unsigned int nr_vcpus, pkvm_handle_t handle)
> +			     unsigned int nr_vcpus, pkvm_handle_t handle,
> +			     u64 vtcr)
>  {
>  	struct kvm_s2_mmu *mmu = &hyp_vm->kvm.arch.mmu;
>  	int idx = vm_handle_to_idx(handle);
> @@ -525,7 +528,7 @@ static void init_pkvm_hyp_vm(struct kvm *host_kvm, struct pkvm_hyp_vm *hyp_vm,
>  	/* VMID 0 is reserved for the host */
>  	atomic64_set(&mmu->vmid.id, idx + 1);
>  
> -	mmu->vtcr = host_mmu.arch.mmu.vtcr;
> +	mmu->vtcr = vtcr;
>  	mmu->arch = &hyp_vm->kvm.arch;
>  	mmu->pgt = &hyp_vm->pgt;
>  }
> @@ -908,6 +911,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  	unsigned int nr_vcpus;
>  	pkvm_handle_t handle;
>  	void *pgd = NULL;
> +	u32 phys_shift;
> +	u64 vtcr;
>  	int ret;
>  
>  	ret = hyp_pin_shared_mem(host_kvm, host_kvm + 1);
> @@ -926,8 +931,15 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  		goto err_unpin_kvm;
>  	}
>  
> +	phys_shift = VTCR_EL2_IPA(READ_ONCE(host_kvm->arch.mmu.vtcr));
> +	if (phys_shift < ARM64_MIN_PARANGE_BITS || phys_shift > kvm_ipa_limit) {
> +		ret = -EINVAL;
> +		goto err_unpin_kvm;
> +	}
> +
> +	vtcr = kvm_get_vtcr(id_aa64mmfr0_el1_sys_val, id_aa64mmfr1_el1_sys_val, phys_shift);
>  	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
> -	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
> +	pgd_size = kvm_pgtable_stage2_pgd_size(vtcr);
>  	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
>  		ret = -EINVAL;
>  		goto err_unpin_kvm;
> @@ -945,7 +957,7 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  	if (!pgd)
>  		goto err_free_hyp_vm;
>  
> -	init_pkvm_hyp_vm(host_kvm, hyp_vm, nr_vcpus, handle);
> +	init_pkvm_hyp_vm(host_kvm, hyp_vm, nr_vcpus, handle, vtcr);
>  
>  	ret = kvm_guest_prepare_stage2(hyp_vm, pgd);
>  	if (ret)
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db73..861d10983d0d0 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -972,9 +972,7 @@ static int kvm_init_ipa_range(struct kvm_s2_mmu *mmu, unsigned long type)
>  	u32 phys_shift;
>  
>  	phys_shift = KVM_VM_TYPE_ARM_IPA_SIZE(type);
> -	if (is_protected_kvm_enabled()) {
> -		phys_shift = kvm_ipa_limit;
> -	} else if (phys_shift) {
> +	if (phys_shift) {
>  		if (phys_shift > kvm_ipa_limit ||
>  		    phys_shift < ARM64_MIN_PARANGE_BITS)
>  			return -EINVAL;
> -- 
> 2.47.3
> 

Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

-- 
Vincent
