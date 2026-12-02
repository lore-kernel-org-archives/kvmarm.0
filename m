Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243196;
	b=IRKQmzeI84fKtLzOdg3jxRaFcYRtvGfG4Gh1Wsc5c/rTVAgwQGgnqRa1InufZo0TtDDF
	 W1RnSCAO8eyCYYrkUWAh8cEmLTu+bmkJ6oAWMmzavchJsVSyrZUUcc3Dcca3GfNtXwPfn
	 U1N8/kYYLt2PGhIkK3YyGVM+1vCoaWlDGpa3XYVq/7uF66nO2duItdzR9APC5f+xnwydS
	 V4b5nT3nYzfr0hUF61zcbEhij12ltn3XCfq8o4F6oNXoIE5o7brlUTRJNXReVcP2vPfdn
	 3MGUINFIuiY649Vrxnk7rDvJQT9wZ2AJ7hN7nFXbk/5HkwSuO3rm38x245tuu+HipYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A/28dTi8XFhp1lF0jJwUmA+ra+sNVFCaSWz6rq915nw=;
	b=imNeI1KfIdl9rWrdjw2UXg+LcfSSBmUy1jW4kj11Kc92DLszNN3D4M7O/nhlvft8F5mi
	 LXP46jlIRfw93iD/zi5P/Ajmf4jCXCTHHNCkB9/IYyXCF1yS+Oa7vEtQ0V1YlsufigEZf
	 FcyTLzq169nNcsvZ1ci5kw+x4QDzfvi/ItSiI3ZyHWTAx8+E424wtp7PwTSoR3x73tvVK
	 U/3HONBMj/lxiMKQ+xFLcps26UBjYYUITQYCCYRFtpc1ihLZ6AypX793AzWaq/PSscP9O
	 pa6vziZ+GVjp4qQnNtu+cG8l/aaiQDQw/lnmbtFmr9+ocW3OMNgDCelXm9MPnW8TrYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Naq0sZ11;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAC9606A33E
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 20:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAC9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Naq0sZ11
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1931338f8f.1
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 12:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796243194; x=1796847994; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A/28dTi8XFhp1lF0jJwUmA+ra+sNVFCaSWz6rq915nw=;
        b=Naq0sZ11N0YQ4hN7ef6qZ/YY7QF4K4BKGbB4f3XWeiGQVm1ozC8tHOTJcdlKRj+OMA
         ccKtjnqKTQNRd8wdHV9RNZUH0N1zkqqv0Mf8odoVzMJ+nX5WDCIJblTdqPc1f4J+wWy1
         VhAOewdpzQFRa/vrUzSLhFRoneifCgvrYR/BuQb/w4e8O99ZmznBXfZg2wqRGJaBPIze
         ahJRSEYlVcFr2uq5XuWjye3w9RIgv/cGFvuYW7cOAb0H3CxrB3tOuRcoEh1F9gEu5+Sb
         SG6v9GC47+6/rmkQXltTyWUQ0UeeExRvJM8GpI1PIWWlKu98tihnsLBP1ZdE3hH8qzVY
         P4jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243194; x=1796847994;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/28dTi8XFhp1lF0jJwUmA+ra+sNVFCaSWz6rq915nw=;
        b=GiIVYi6GAs0IY6GMHN5LeYoFMqSR9s6TXsr24FPLWxel3WeFvXHzZuRDtwLxz8wCSt
         c/vtE8oal2CO76S3ex1xWdCOoAGi2xYR780xTKxlZPcrlW94soREmeSbdqC5Z/AJpbHX
         u4ul8g7PLDfYgopmP6Vj3sS6EKZXJZGoYoH4RnLUTovGnfuvzQfuItwo3Q5mh01y08t1
         SM+c9xbOWxCk1kT7E8yLA818VOw2tykn7M2HfZUu8RAwKGsBd2bRgadatFLsgbD39xYW
         wbwvTUOUxgJBleAJOv/BjUxg+t6kjvwt5QzuABOvCOuqgLHdztJL8KzyTntd2ZTLIik+
         qWnA==
X-Forwarded-Encrypted: i=1; AL+hErHrgnuypyNJWHO+OPWLRbAf4eig3TslGK1JMVf6o+LPU6KSMEC+s6rAMPpRJelTtIM2tVbfvDI=@lists.linux.dev
X-Gm-Message-State: APuU4Z8tz4IBI2tt9gDNeu88akgU5E1bvOJf5bFPWu791mqMvfdUvkok
	2dZgHj5hQg27LHqpVb7ZRm8UvS8wmA0oSSG5/1+VOxdGY6prblXBFlQJVmCfa8utkA==
X-Gm-Gg: AZFdTZc+NxSGXNpX9S0sdCoUj+qEJMv+qqFEWjup/9M3ya10Pi5XiyCgYwqf9FM/fDH
	UdeQSnG1MPdOI+wCXqAC5aDbk65SyadAcKfZAFBellm5zV0rfQi2OOoi32zNqCLnsDnSP0p7ZfW
	HAmkRo2EPNbsVIou0XoF9YxdHPWxeESuYEu5YHQeVOS2RK+0BOk+KHDipkCRlkPpSVkIJEJeoZf
	kjooZ/Fg5jq8VNtukMMBXTX/WHoEMbDkRcLMhipdWhEhWv0mv6bvc2OMxMBnBdBbxemd7dAq6dK
	d4UQX7pc4fXrDoRXsDiwSC1U+xPlHWpaxbT1h8viMmu9t9hKYimvTA3cKEV02Jk2lNqbVNI1E//
	KfdxSd7OSGBaE/0JSvAWU+yg9kgqAK5PtI97QIf7NX77VzUXa9KfIJFfyHGImCnx6d93TnlVVUd
	cscYj4uEs9Il+9lUC3WHIjyqgiBjTOiIhi3vAvtitL1RGaMN7yedU/nmAxm/ImVvlasf9RzcZbD
	AGiLMAn3eXyxKTPGvNjxIOjENFZXeEEXJ7TdldIoAa+yTGOBlOGFCpfb44ryfn2rykbzMsFkz3M
	IDFsuwAM4bQmVMhEnvQOHyLbTQOXdXWBUL+nJ1BQkM0nXaLDgo7VUEEaZ5SL4X3tP0ORgxBR5sc
	0PVfhYlamwcjBHwoHIPBj
X-Received: by 2002:a5d:5e8f:0:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4abb400bcb1mr84155054f8f.41.1796243193533;
        Wed, 02 Dec 2026 12:26:33 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cd29a369c1sm5256439f8f.57.2026.12.02.12.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:26:32 -0800 (PST)
Date: Wed, 2 Dec 2026 20:26:29 +0000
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
Subject: Re: [PATCH v2 2/3] KVM: arm64: Align the pKVM selftest VM's stage-2
 PGD
Message-ID: <axB-9fPGRG6W-XeZ@google.com>
References: <20261105075606.367005-1-fuad.tabba@linux.dev>
 <20261105075606.367005-3-fuad.tabba@linux.dev>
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
In-Reply-To: <20261105075606.367005-3-fuad.tabba@linux.dev>

On Thu, Nov 05, 2026 at 07:56:05AM +0000, Fuad Tabba wrote:
> With CONFIG_NVHE_EL2_DEBUG, pKVM init sets up a selftest VM whose PGD is
> the start of its 32-page block. That block is the first allocation out
> of the hyp reserve, which falls back to page alignment when its
> PMD-aligned allocation fails (512M on a 64K host).
> 
> A PGD of concatenated tables must be naturally aligned, or the VM's pool
> never coalesces it into a block hyp_alloc_pages() can return. So when
> the reserve isn't aligned to the PGD's size, the allocation in
> guest_s2_zalloc_pages_exact() fails and pKVM init panics. A 64K host
> with a 44-bit PA has a four-page PGD, and on a 1G QEMU VM the reserve
> landed at 0x7fae0000.
> 
> Take the aligned pages inside the block instead. The pages either side
> of it go to the memcache and the pool. The PGD is at most 16 pages, so
> it always fits.
> 
> Fixes: 48d5645072930 ("KVM: arm64: Extend pKVM selftest for np-guests")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/kvm/hyp/nvhe/pkvm.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> index 03e530e15b4a2..820baf9ff74a2 100644
> --- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
> +++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> @@ -847,10 +847,14 @@ struct pkvm_hyp_vcpu *init_selftest_vm(void *virt)
>  {
>  	struct hyp_page *p = hyp_virt_to_page(virt);
>  	unsigned long min_pages, seeded = 0;
> +	void *pgd;
>  	int i;
>  
>  	selftest_vm.kvm.arch.mmu.vtcr = host_mmu.arch.mmu.vtcr;
> -	WARN_ON(kvm_guest_prepare_stage2(&selftest_vm, virt));
> +
> +	/* A concatenated PGD must be naturally aligned for the pool to coalesce it. */
> +	pgd = PTR_ALIGN(virt, kvm_pgtable_stage2_pgd_size(selftest_vm.kvm.arch.mmu.vtcr));
> +	WARN_ON(kvm_guest_prepare_stage2(&selftest_vm, pgd));
>  
>  	/*
>  	 * Mirror pkvm_refill_memcache() for the share/donate pre-checks;
> -- 
> 2.47.3
> 

I believe the patch from the THPs series where I make this selftest an HVC and
allocate that memory with __get_free_pages() [1] fixes this issue.

If this one doesn't get backported, perhaps this isn't necessary?

[1] https://lore.kernel.org/all/20261130155710.2371874-6-vdonnefort@google.com/

-- 
Vincent
