Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242605;
	b=UEBQtEySHff5RMte0gATLhZsU3xRdMsGqVMJRll1mT9fXVbrGH6yhvMUltn/22pVX7iV
	 Sv6pyHASD/yI2sJrXWeyVScU715m/nOZxy1FMirv2jrTlbj3EiLAgQQ98O6m776CWbrtk
	 mzT9dRigCEQQ2joTilUHOJNQgnL+ZHKUM7QiB5aRWgK/Wt9cYuNNcthnHpcCTJaCkU22A
	 hC6iF5nzp5IsZP+kC2jCW5ZRb8QTWxjoxQOxBjOfWnblH7lUO8llx5W/0cawpXgdgl/87
	 e1mepElYbbjapqpwjjuxn39Nhjd3fbWD/AyvaB0Koxy9Dc5Pvz1SfWYD9lxqeXMT4Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=hyaLhioGSBuv7s9pB9iat3LppU8lx8aYn/SBsMDpK48=;
	b=JemgMCXHPpKMfs5VB9AFdd0OkwEQB2c6kSCkPzMf0s8ns8CI8mJG4PEf2s1/tMGQ9ytO
	 FQiW6a+KjGRTIvUuzqiupTBPqPZ2WgcwdqqZjoOPc2HfYi4rdxc0G0B2rTYRW+xLjLkPp
	 BEZpySHWHH0JrYtbS00vGHQoiR2smTOiyzDAnMmYYvf1P1UUgwUwDxwsmqqneFDVpO1H5
	 gy3lsyFyumbQrSAbllGTeSOKuXK3CXBlJ+kXi1azu3R0vFladAmxVnaue6LGxDTlF2ulf
	 t5TCoz71halFalTIDg672Za3vRmJzlNHXQzvBPXM3CRPu2FrKxUanfiH6MzsUjObewQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WILEYTCm;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E45606A335
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 20:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E45606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WILEYTCm
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so141792905e9.0
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 12:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796242603; x=1796847403; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hyaLhioGSBuv7s9pB9iat3LppU8lx8aYn/SBsMDpK48=;
        b=WILEYTCmJuGDp3BUefI19fZk1ox/33N0Lbe+Bp7nDaDO3hIe0E0C9SpoR1zH+lJcqL
         /IAc8Jp3oTgaVO/4PIyKWDjdjIYvUnDqdm+xNVQBYpXj+LY+Dwet5fQX6mcLWD3vplWe
         Pb53GiPA3eBCs48mD0b9rXQYkIxpEbobhIXch55ZDsf/IJk75tDonoYk0zhAfwxF/zaC
         Z+m8QbAjoXZRsk82F7RK9wK66EZiJUkvt/bAeMBjcNgFVb/JGb4d6M9TqqDhgNT3CRwh
         M2hkqxKnZ6XVf6qOiXQuOEYCXX1mYP23Xijw9J9v7WQBKcB34Qm07iOPrc2vZ4RhVrRT
         W9jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242603; x=1796847403;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hyaLhioGSBuv7s9pB9iat3LppU8lx8aYn/SBsMDpK48=;
        b=Aws6lGljvN170u4F21oIvpRP2N+KHWXj7a5gbwJQuJ3x0H+WCek0jopX97yfG3hbCc
         G++UBqTh+70czklZhp2+aTu2IRkmdrerGSUKolizzxQcsZyzGWmfC4OO9DS+04iNYIOe
         Tb2qyrq2pcfP5C/9hdkpL82AqXgVVstBZ89EjmLanErEqR2eFAmLkiUdKD2JAFa/dVGz
         c+/Y55oBx+vn9u5K3S01Gvix9FM0HFd69svdHPh2yqyAuqqtbBsQDhnM3LCkUg+xOuTF
         J/hqIN6e2CLaX+e/Dgwds0lnMi3j9a0ow9v180QryQV4BHzWRtKXH6B5axPtHk7EYw7z
         H0nw==
X-Forwarded-Encrypted: i=1; AL+hErHAuwjo1caMFYl8f2Bv92BOB53FXnnDZ5nsp79oPMfF8wd/nL8YZH21CTFommGu9hoQ0v4sF6k=@lists.linux.dev
X-Gm-Message-State: APuU4Z9vPStJdSfWofv9cYbOA48veMQmYi6JZKovfHTmshjfVwbd9TbH
	gwfY5pnxd5iGB5KpPL15ejvPJun4gbkd/EK9l/wqzHRnBhDyAdbmBmTCAAscR7r98w==
X-Gm-Gg: AZFdTZd48R8mt1w/Qg4SMWzy6LY9IH+a6BbYmnKF3ImbOC0RTaOrLOHL9lb878KvVX0
	y997Isof0qMIE4WDkkpk//trnLYjasvb8WjVF/L+s9Fd+PVTWBggXvfdaDeC47M+0V4xaJVVjJf
	NsVwN0uxijKxUrNd/a5neE/dmh92mf6bEY/dcJpQLYe5gCMqturm9wCRmGIiHSssDV4AuZyRdl2
	/cZuv2o5qyPNBYi1fJChJdyN5S+Fsbajz5694PdFz7UYYAgFAbHJaiypXecZyd2cRgeOrNUAcJb
	NAxwN1Ygo63kjAKzG52Wvy+lSj0zdqXqJzr8dtntOC7xtK7Ct6HgwTIaQT+QkiEsOF7iNqjbD08
	yScGzuIaT2UoIxW10zzfiPHJxHJImcTlbKbLAV3XEIfnChbDZCPfJQBwoQqZSFC5IaqENo++7+8
	9g/ZVm9lm1EvfyN+T684v9m30dVuG7Ct+uBTsPRXOIIDs8oasXx4MjY5HmTlpxporsBUVTTJuGc
	YOGhFanA6je627wvRzSIFBfGC/DGWrDSL2dF36LgXMND+FNV/WTMFeN0VJ/un5P2LaMB+Ssa8i7
	lJ1yNSAo+tPoeWiRLDF7n0nmeYC7uVEKUTZFEwtttzX65bSD9vrTAK5R+ikB8Hx++HRO98cmVoo
	wKIWt6wAzIwV3uFqSYIbd
X-Received: by 2002:a05:600c:37ca:b0:4bb:ddef:1587 with SMTP id 5b1f17b1804b1-4bbddef15a2mr19030375e9.6.1796242602280;
        Wed, 02 Dec 2026 12:16:42 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm91018916f8f.14.2026.12.02.12.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:16:41 -0800 (PST)
Date: Wed, 2 Dec 2026 20:16:38 +0000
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
Subject: Re: [PATCH v2 1/3] KVM: arm64: Check PGD alignment when creating a
 pVM
Message-ID: <axB8ptdWt6bzPQ7t@google.com>
References: <20261105075606.367005-1-fuad.tabba@linux.dev>
 <20261105075606.367005-2-fuad.tabba@linux.dev>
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
In-Reply-To: <20261105075606.367005-2-fuad.tabba@linux.dev>

On Thu, Nov 05, 2026 at 07:56:04AM +0000, Fuad Tabba wrote:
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
> [Fuad: Returned -EINVAL and moved the check ahead of hyp_alloc(), with
>  the other input checks in __pkvm_init_vm(). Cast pgd_hva for its __kern
>  type, updated the comment, and pointed Fixes: at the commit that
>  initialises the guest's pool from the PGD.]
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/kvm/hyp/nvhe/mem_protect.c | 2 +-
>  arch/arm64/kvm/hyp/nvhe/pkvm.c        | 8 ++++++--
>  2 files changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
> index d4c332a918035..5b624b1ab32e8 100644
> --- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
> +++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
> @@ -186,7 +186,7 @@ static void *guest_s2_zalloc_pages_exact(size_t size)
>  {
>  	void *addr = hyp_alloc_pages(&current_vm->pool, get_order(size));
>  
> -	WARN_ON(size != (PAGE_SIZE << get_order(size)));
> +	WARN_ON(!addr || size != (PAGE_SIZE << get_order(size)));

Instead of adding to the WARN_ON, perhaps we could

if (!addr)
    return NULL;

>  	hyp_split_page(hyp_virt_to_page(addr));
>  
>  	return addr;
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

With this, map_donated_memory_noclear() is really just calling
__pkvm_host_donate_hyp(). Could we remove it?

Also, I wonder if it isn't better to first have

pgd = kern_hyp_va(pgd_hva);
if (!IS_ALIGNED(pgd....))

to avoid casting a __kern annotated variable?

>  
>  	hyp_vm = hyp_alloc(vm_size);
>  	if (!hyp_vm) {
> -- 
> 2.47.3
> 

-- 
Vincent
