Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634241;
	b=dkf3mfryv+waAKLNcRtIpE823ucihneajACQFnbXFTK9CMEv6haW3DaxUpKzKuIVZwYX
	 fuRvuk0+vB1pC1rzLzd5L2Idrt03BLJoluUQuf9Zh9ri6KU7zCArkgWvSQ1zfTtoJp8HJ
	 eWT6x4BwlHdEhcdX13zqRuk4436GCgukbY9CrCXHf9bJFTo7lNPfXmzRXZteKLZnCG5LD
	 N5t7Ewyjo5wFxXoZDw1VyHOofGaE5aiRhXMAIOQSr8OQy5r9XO+Rys0NIjpWS6iP5FBmk
	 x4gtFw+LpX2QvCJ8+150aPAeocEp8EZYTOwIgfVuLn9QADAUNYu2H3j20ysAqFmDe/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=nZFSKX9FgFTiqDdUkE6K4n/hp4vtYRmLJVzrUPuo07w=;
	b=vEC7QEWSxFo6cLpu37S1D5P7diCDRIn2hClGCB+BvlmAhbpCosoVx+8P0/pgz5sZ75VI
	 MZ/riu8gQm7FwPUFO4EsK331ZphqAV7vH7Bc752zx+Yk2AdBWyL5nlsHWbtIFtXxyxGZT
	 UHBve+d57JnkmdbKKCrRVTtIktsChdcVecKrKncnOtJppBCe/V62MB2lIPetVK8+AGR7Z
	 NEV6ae1B1e7EKlCbF3ga/KON9gJeTtsf+rxkPghQueXaMYj9AVE0UlapJ9eij3nvyT0p/
	 j38/AJu4fc7e9QDmMBMR4y/GnV5qALQL4W9ntPGQjOu9aAaEcNowW0uNc022WKFyitg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=alHSs5aC;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD36D606A321
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 09:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD36D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=alHSs5aC
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2063847f8f.3
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 01:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796634239; x=1797239039; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nZFSKX9FgFTiqDdUkE6K4n/hp4vtYRmLJVzrUPuo07w=;
        b=alHSs5aCzmT7Mmy6SshFAJEOuqZRMJGhdq1EqHUhlbr+VGSj1kAR+6q5yh5Qr8KfZo
         IOkRt8JlwoRr6gFLFHFvGpzpju8UsGI9JdxmLLiI6EZSQFxAGtUGMAQoJcfFkB+s/wS4
         Z+6S8HgnLjglEECtboewFvZaW6o8LZgjuocD1ExjCxh+q4WVV0MaqGELQXxxyglhCZ1d
         52iVcLWA0zDja+6Cglp3LPBYh2//pd2JDCWbIMxR5NosjHA42qEXWcrOmbv2+RHoJyeO
         CfEwq+wqznaFzdebJjM5dHGWGCNpp+Y8wCjW241ILALWMNZvZoXOHi5bdTY1O1bDl2Ls
         RY0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634239; x=1797239039;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nZFSKX9FgFTiqDdUkE6K4n/hp4vtYRmLJVzrUPuo07w=;
        b=efB8+NnCQ+Y5K+QjDJu//4CE9fh5gDoUh4zkzbmPAaW2vqZ1Cug0slryz82O8hXiFk
         R1LlissytwDj2ofcjeblXWAxP1lWqm+0sG3y+AOQd5cuU6awlaBZaAZxlQLWTRYxISzg
         Ro8as1AqZ+f4/dqGVv3f0Q7AALSgtLcPmq/RjpB8wH1Hnn0JhHM7kC049Ci79V2KtS6f
         HV2sNKd2bosHuY322dCLvtE1X9HUcW0YJ67lzMwteVAO5fjSd3UvQ1orn1NAZvNTLUaM
         YwXlRWuvyqwMVrCAYSqZM40Pd6fNfPVQQiA4rrpqRxkpZzuaVmun4Ppw/ewkqbS3J2ff
         /W1g==
X-Forwarded-Encrypted: i=1; AL+hErErNbf4EdMHQTvhFl9v7fqznciJCvmj6ED7OjL+MTNw0pTisIrLSsZEC9ZOsvcISC3g4wwyvU4=@lists.linux.dev
X-Gm-Message-State: AB4q+uH7epZYoadr7Za8Cx2Zhu1Hn9inx55nNWpKQ8h2gSoQD3Gflk2R
	phZg59fgrlLffGLf1VTBfPTj8Y5n3Bfr4eYMB3ASmzF4VrYOOde3SHpVhiIXJ7GDdA==
X-Gm-Gg: AZFdTZcaud5qtZS2JOc/gdV8HzcYGsZF2WZDAP+vNTMT3sLojDGCx9vj8gbrqhflnE+
	S+Z81LzwSd+0sEg61gdEsKxcNkMyN4CwGiVG9dvxJQ1ZQizfUm5VcFHe+lH+Go5GuRGDPtz26X3
	1bU0I5tpw/yENK4mOFbJywmEgqGLEcvgyUTs1FPSbYTb+Jegrmxp10G18WW6UYOO5SDJ2segAgG
	vy3p84PHVegF6/EfEy2FMRzb8ncA8Dfcp0p8OiO5ZZX8bHSN/bh1dK3bGVc122ZCKqYWDpiBjip
	5z1nssr/kEHjkz86x8DsVzCfuKyuDvtQzyPi40Ot1jduYSiqqzmDqRGSj+eNAXkrwdeSjq9wsIf
	SEqNmECszJCNGr7OPBgKYtT/1Bg2HQXOskv0lFW4PQLwuwkLz+I3orYVjmjX1cYrQ4JbN6x4I8P
	T+4RYB/cGZ82+Tip4/Owj5aM4R0IGMbQRyCNFW99/IdByFwWE8JUwqRE8+YubufKC8l3KPv8g0t
	IXIaDQXdpruys2Nqnlpyr2tBc8Qc0JnNh8++ltRa39u6v5wzlCN9ZRyWtzXtW/b9FsFPu+1IQPA
	7WgP9ZYpdBNBDGEiTTZrUD4A+IWOICdQDll2ZnhTcOvLaXgMOOYJ1b14GanOHNHPrYMje/ybO0T
	JT6M8aBKfiU03vseZlksh
X-Received: by 2002:a05:6000:2c13:b0:4a6:4687:233e with SMTP id ffacd0b85a97d-4d1e2b0796emr19665542f8f.7.1796634238232;
        Mon, 07 Dec 2026 01:03:58 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm23663585f8f.37.2026.12.07.01.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:03:57 -0800 (PST)
Date: Mon, 7 Dec 2026 09:03:54 +0000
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
Subject: Re: [PATCH v3 2/3] KVM: arm64: Remove map_donated_memory_noclear()
Message-ID: <axZ2enDs2RK0VXVy@google.com>
References: <20261207085456.3756860-1-fuad.tabba@linux.dev>
 <20261207085456.3756860-3-fuad.tabba@linux.dev>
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
In-Reply-To: <20261207085456.3756860-3-fuad.tabba@linux.dev>

On Mon, Dec 07, 2026 at 08:54:55AM +0000, Fuad Tabba wrote:
> map_donated_memory_noclear() translates and donates the PGD for
> __pkvm_init_vm(), its only caller. Its page-alignment test is covered
> by the PGD alignment check that runs before it.
> 
> Remove it. Translate pgd_hva first, so that the alignment check tests
> the translated pointer rather than cast a __kern one, and donate the
> PGD from __pkvm_init_vm() itself. A failed donation now returns the
> error from __pkvm_host_donate_hyp() rather than -ENOMEM.
> 
> Suggested-by: Vincent Donnefort <vdonnefort@google.com>
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/kvm/hyp/nvhe/pkvm.c | 25 +++++--------------------
>  1 file changed, 5 insertions(+), 20 deletions(-)
> 
> diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> index 03e530e15b4a2..4d2b9b4c678a4 100644
> --- a/arch/arm64/kvm/hyp/nvhe/pkvm.c
> +++ b/arch/arm64/kvm/hyp/nvhe/pkvm.c
> @@ -748,20 +748,6 @@ static size_t pkvm_get_hyp_vm_size(unsigned int nr_vcpus)
>  		size_mul(sizeof(struct pkvm_hyp_vcpu *), nr_vcpus));
>  }
>  
> -static void *map_donated_memory_noclear(void __kern *host_va, size_t size)
> -{
> -	void *va = kern_hyp_va_host(host_va);
> -
> -	if (!PAGE_ALIGNED(va))
> -		return NULL;
> -
> -	if (__pkvm_host_donate_hyp(hyp_virt_to_pfn(va),
> -				   PAGE_ALIGN(size) >> PAGE_SHIFT))
> -		return NULL;
> -
> -	return va;
> -}
> -
>  static void __unmap_donated_memory(void *va, size_t size)
>  {
>  	kvm_flush_dcache_to_poc(va, size);
> @@ -903,7 +889,7 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  	size_t vm_size, pgd_size;
>  	unsigned int nr_vcpus;
>  	pkvm_handle_t handle;
> -	void *pgd = NULL;
> +	void *pgd;
>  	int ret;
>  
>  	ret = hyp_pin_shared_mem(host_kvm, host_kvm + 1);
> @@ -924,7 +910,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  
>  	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
>  	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
> -	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
> +	pgd = kern_hyp_va_host(pgd_hva);
> +	if (!IS_ALIGNED((unsigned long)pgd, pgd_size)) {
>  		ret = -EINVAL;
>  		goto err_unpin_kvm;
>  	}
> @@ -935,10 +922,8 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
>  		goto err_unpin_kvm;
>  	}
>  
> -	ret = -ENOMEM;
> -
> -	pgd = map_donated_memory_noclear(pgd_hva, pgd_size);
> -	if (!pgd)
> +	ret = __pkvm_host_donate_hyp(hyp_virt_to_pfn(pgd), pgd_size >> PAGE_SHIFT);
> +	if (ret)
>  		goto err_free_hyp_vm;
>  
>  	init_pkvm_hyp_vm(host_kvm, hyp_vm, nr_vcpus, handle);
> -- 
> 2.47.3
> 

Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

-- 
Vincent
