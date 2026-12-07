Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634189;
	b=yIkl+gbIWyUBhXIujR2Qb5Vx7wU1y+G1LflQmfeoYUnWr/PHVITGU7ums3La4bJPNgQM
	 P7nTaeBKsm/ef+1k+t5wAxS5nZxp0LI4sw/p/OuP4Ix8X3vnB06Et3tMHon15nloljMmC
	 XhgCXU/kFR9Xdoj9UwU9G96a+aQ/jRTD1hIQ0bC/UgUdY1dSh2wkcy+EfHQEXYirQbv8O
	 zNBonn3ZPS7C3EkelVbCyKNOqNtoE6dos83JGmamqvYli+2htJy9uf4oLUJlDNWqbMJsz
	 q9g9I20rKis3aS5v9DDV/YIQadM8ZYC/x1+RdLcuXl0L3wiq0U9vF7Ft7AzEKQUJV5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2311ASTInq8bEFohzeDBad6zT5bjG93DKTVxygnHsyM=;
	b=HIN7WQl831zh2seTu3DEnZxRrCRpl8CUKRtQvLyMEn8ubYEe8WPOmqFUxw4+XH/oaip0
	 Pr1x6sJqVjxSqfrxOrTdfjwZ3CbpAB5//MMYzKi7LCE01Mgy1vvX4X9yBTFNZjNSGd0VS
	 BeLJ13ZcnL1UlFQaC7BJrPJQVqVfDZU7QODWgmVIdwne8Fzx4HqZ+GMFYyjUKMCHSrrV3
	 k/ZmIiq/rEmZiQMy2PaMi4ddXnL/0P7Y+3mfVkx+kRLMPio9W9PzMtwFMhggr49ZWkX7E
	 xQjFLajIEyPDAP1WfUX4H4P8d7QYq3pEYxjVxGl2s6wpJL1qe4mZwUFv9rU2Di5NPeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsNnUmfq;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB478606A31F
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 09:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB478606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MsNnUmfq
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so25273225e9.2
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796634187; x=1797238987; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2311ASTInq8bEFohzeDBad6zT5bjG93DKTVxygnHsyM=;
        b=MsNnUmfq+DlpLNqx7nLiRVt9YcV8SY43VYKD0r28ouAQz/x5wfCMObW27iiy7yL5zj
         83rdfcnY96RCmFqFcSk0A9Vw+4YzTfXobid2onXUPw8DsAq724zSiJBjVwcdEm907NV1
         Q41HoiaI5t+ZCtArTLJxUqf3Q/dNMz93iVLiX5dZwyVehMvVYTHuspUM8SKgbmxL0qL4
         mHt0yuTo/hog54cbjX5aLO3srg6ATBIQfRfwGzECBlxx7D7+fvl27EneBxpyAW+a84yb
         qEykkm0yT5KIfZIOyXVYR5xrW0QlEZxpLrPK4xUwfgHzsZ8PFyt2qbeLlXqeKiPIoHvP
         ztJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634187; x=1797238987;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2311ASTInq8bEFohzeDBad6zT5bjG93DKTVxygnHsyM=;
        b=wAmmv/x0SQY6n0U68AzpQiyi/VCeIP1gNngMBqMXC7DF/0YtOEXqY++U5M5c2iwDRc
         tsnmoXhDZXKDcvu94VEr1BpGH7HY1yfNa8HvRQh0IKcF9StUnN+qd5BsIrGwdTC6/1/w
         xH0vbbYo+RG8IjbFhzHfLornkpeiVCsUp6xknLfdyzXm6GAmwlIZ03AkfNPPO0wvLjWh
         v88v48kJVa4Ql+cR7uF3y9G/l5jgDfsE2QO/A4/ThPe1Yr/TQpZxjJ/yF7KfrB8ujPVN
         t71/B7zbW50vIgaiqSvraJAW2vXDW6qys5UDA36a47zajcLtMlDKwtpMcjK8XYNSE+dy
         +uZw==
X-Forwarded-Encrypted: i=1; AL+hErHv3Y0cNYYRu7MN3EV1qebZR5CB0HbWu1KZbuSzr+7bZ3f+I5s11mtNI/umV1+7XAYia+dP2x4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/oBS00zdXXbX3SlK1Zy08wunoFPoBTJcGgq5DBjjmCgn9KXyBa
	WDgCRbG4spgr1ZGbrUBrBoDdls2qXTB2azXIpYe0S2XLBX5bkCITOTQ6b32Ddw/+2A==
X-Gm-Gg: AZFdTZcEEziB2JQAFoNXa3wbuBX3MemAJ0z6zbjzn7t6B44VR0UADE1Aq2DTNlS929Y
	ajTO9eISjSQVn8ngwN4oZT3PcAMAtRkj1I5MPJ6g2lGyMOrUOuvHzKIkFcwiNXsUtwh3+DrOGeI
	II3oShglhkWoHffFE4F2IB9xFQ+lcHp+79MN0seoY1lGaiF3A2dutjz57xEYcdybziqPXgFrl2Z
	9ku9lcM4y+R2/QpKvnZ285Tp1BmXrOa1HI9EUuJzC7csCirvdktZoDeXE4aV8ZKf2iClWKi0Tnz
	W+KXq0YfzzDPovH+gvjThXAAEtU3v+BmcHaCz0ckq2+JIPJB76WvTzB9VHMKwqfl9SZGMvJH7+I
	CjzOMj8pejXEv1Zqwdee5eRW9Is7vGYkkj00cr/C+ohtoSEJXrc9jAvfo3sCaMFj3kgjDLeeHzi
	NAnQvU3DBrX0Pxa6277GcflcfLsvK91kWH/toBtHt0xLtpSlPQlTnywKbA8zbL8/2XLkoi8kSqU
	nL0s85rVQN+bJJo1O49Wnji1THz2Ar8e8A3mDHbZEs9K0dJs/5PeLNUdA7a7q32Yp13fG3FdEYp
	gAkmXFMYfZycgHSy4MGyz3UlkwdW6/yKSiTe4JWRc1fBsyVMxJ56A/PS2avoSy1+SFehnP+Alih
	pj8GC+tpHbrRkhgXRxNkp
X-Received: by 2002:a05:600c:8b48:b0:4a2:a3b:7aa8 with SMTP id 5b1f17b1804b1-4bbeb6eefb8mr215061195e9.3.1796634186690;
        Mon, 07 Dec 2026 01:03:06 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17cd773sm127982035e9.3.2026.12.07.01.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:03:05 -0800 (PST)
Date: Mon, 7 Dec 2026 09:03:01 +0000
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
Subject: Re: [PATCH v3 1/3] KVM: arm64: Check PGD alignment when creating a
 pVM
Message-ID: <axZ2Rf8pk9ghwNpM@google.com>
References: <20261207085456.3756860-1-fuad.tabba@linux.dev>
 <20261207085456.3756860-2-fuad.tabba@linux.dev>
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
In-Reply-To: <20261207085456.3756860-2-fuad.tabba@linux.dev>

On Mon, Dec 07, 2026 at 08:54:54AM +0000, Fuad Tabba wrote:
> From: Quentin Perret <qperret@google.com>
> 
> Martijn reported a hypervisor crash when providing pKVM with an
> undersized PGD allocation. Indeed, although the size of the PGD
> allocation at EL2 is not under host control, a smaller host-side
> allocation can lead to providing pKVM with a misaligned PGD, which will
> cause the guest stage-2 init to fail in a bad way. Specifically,
> guest_s2_zalloc_pages_exact() expects a successful allocation from
> hyp_alloc_pages(), which can only happen if the pool has been pre-filled
> with a physically aligned high-order page.
> 
> In order to guarantee allocation success in this path, check the
> host-provided PGD alignment early on.
> 
> Fixes: 60dfe093ec13 ("KVM: arm64: Instantiate guest stage-2 page-tables at EL2")
> Reported-by: Martijn Bogaard <martijnbogaard@google.com>
> Signed-off-by: Quentin Perret <qperret@google.com>
> [fuad: Returned -EINVAL, with the check ahead of hyp_alloc(). Cast
>  pgd_hva, updated the comment and the Fixes: target. Made
>  guest_s2_zalloc_pages_exact() return NULL on a failed allocation.]
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/kvm/hyp/nvhe/mem_protect.c | 3 +++
>  arch/arm64/kvm/hyp/nvhe/pkvm.c        | 8 ++++++--
>  2 files changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
> index d4c332a918035..bdcd0083b9d3c 100644
> --- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
> +++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
> @@ -186,6 +186,9 @@ static void *guest_s2_zalloc_pages_exact(size_t size)
>  {
>  	void *addr = hyp_alloc_pages(&current_vm->pool, get_order(size));
>  
> +	if (!addr)
> +		return NULL;
> +
>  	WARN_ON(size != (PAGE_SIZE << get_order(size)));
>  	hyp_split_page(hyp_virt_to_page(addr));
>  
> diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> index fc0475f0877d1..03e530e15b4a2 100644
> --- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
> +++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> @@ -892,8 +892,8 @@ void teardown_selftest_vm(void)
>   *
>   * host_kvm: A pointer to the host's struct kvm.
>   * pgd_hva: The host va of the area being donated for the stage-2 PGD for
> - *	    the VM. Must be page aligned. Its size is implied by the VM's
> - *	    VTCR.
> + *	    the VM. Must be aligned to its size, which is implied by the
> + *	    VM's VTCR.
>   *
>   * Return 0 success, negative error code on failure.
>   */
> @@ -924,6 +924,10 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  
>  	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
>  	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
> +	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
> +		ret = -EINVAL;
> +		goto err_unpin_kvm;
> +	}
>  
>  	hyp_vm = hyp_alloc(vm_size);
>  	if (!hyp_vm) {
> -- 
> 2.47.3
> 

Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

-- 
Vincent
