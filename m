Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291351;
	b=PoO5OO86ZU+VSbDHVwgXZYUXQ1aJl7pUfA2TL2HcEG6lfyP0wsGE93/JAn3Cj0qZjY8n
	 TOF1yNK8lucCDxvb8RAfKj8CV4JvRLCWMGVwrezzjkoBRfuHAAoVwXDAaULPzuCV9YE2C
	 hfH2X3oLC+yo6gkE3N4LqZsLCODE7QtZL/MnLAnlXep5jI7Y/2iLLQuvLjXEeqgH96Ny9
	 KUya8OV48XGCf7/e9LbXcMs0No6M9Nak0wvAvcjWgWcw0C32lWifBOJY9g0QUor2sR3gO
	 bdbU/yk/ScJAW+ym/XNfOONSTdQGgyLpEm5Dd6Z86yCHGJ9Lmvp1ipnBlscOEvnSljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291351;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gbpo4qlEcBob5WP42bH6hbkmRCzWCvzfh8xeT3k8AFk=;
	b=BExFp+A6+rTwYDKH+SWtHGlSQoZUQEV6kJ7TqlwIDL4KGugk2BdHhkNVB9vc4sK9Rxpc
	 wFLkYFge1QjVqmXc5pXE1YleviCSYbCyX0UOgH0z1a+4E02d99fdQ6oei3ysTCgBAtorN
	 EBPOhnuknsZDAIz//6oYcEqRBaXIVRIcqSX779eNpEDBR0yjviApSUrRpvVMiPHjgYpVu
	 TCJFsLGaB90m7GbHCf3fTGdvSN67awFqfQPiovPjMJapIDH1R44CMmzM/Rgm2MjwH/PNK
	 GnDKm3qQs0p9akaOf+u4N1AajUwHaomlP2p052hR6PShSz9VCQqDbtDg5oP6di3X0Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PsvZsIgx;
	arc=none smtp.remote-ip=91.218.175.34
Received: from mta0.migadu.com (out-34.mta0.migadu.com [91.218.175.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A0F606A32D
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 09:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A0F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PsvZsIgx
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=vrYV5DQ7tsnw0vLtPcYxuHuhbGVkTJVRvuNwC6nVEG4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796291348; v=1; x=1796896148;
 b=PsvZsIgxF5iJKZwXessxqNJlAZMv+snZoTCIpf0Uk2N8xCjLTW6baJsGk3VY1K1jajK0sJC1
 DuA+0CoP6M5kN3BYjJM28GbbIRaJ/63G+POJk0f15n8WXDBx0QUPXwmIfVyRoIP8QOk/QKJQsOo
 tIj0UFotbCSU9ucIEWPNMMbo=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id fd58b580e0409e48;
	Thu, 03 Dec 2026 09:49:08 +0000
X-Mizu-Trace-ID: fd58b580e0409e48
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] KVM: arm64: Check PGD alignment when creating a pVM
Date: Thu,  3 Dec 2026 09:49:05 +0000
Message-ID: <20261203094907.3727339-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axB8ptdWt6bzPQ7t@google.com>
References: <20261105075606.367005-1-fuad.tabba@linux.dev> <20261105075606.367005-2-fuad.tabba@linux.dev> <axB8ptdWt6bzPQ7t@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Vincent,

On Wed, 02 Dec 2026 20:16:38 +0000, Vincent Donnefort <vdonnefort@google.com> wrote:
[...]
> > diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
[...]
> > @@ -186,7 +186,7 @@ static void *guest_s2_zalloc_pages_exact(size_t size)
> >  {
> >  	void *addr = hyp_alloc_pages(&current_vm->pool, get_order(size));
> >
> > -	WARN_ON(size != (PAGE_SIZE << get_order(size)));
> > +	WARN_ON(!addr || size != (PAGE_SIZE << get_order(size)));
>
> Instead of adding to the WARN_ON, perhaps we could
>
> if (!addr)
>     return NULL;

Will do.

[...]
> > diff --git a/arch/arm64/kvm/hyp/nvhe/pkvm.c b/arch/arm64/kvm/hyp/nvhe/pkvm.c
[...]
> > @@ -924,6 +924,10 @@ int __pkvm_init_vm(struct kvm *host_kvm, void __kern *pgd_hva)
> >
> >  	vm_size = pkvm_get_hyp_vm_size(nr_vcpus);
> >  	pgd_size = kvm_pgtable_stage2_pgd_size(host_mmu.arch.mmu.vtcr);
> > +	if (!IS_ALIGNED((unsigned long)pgd_hva, pgd_size)) {
> > +		ret = -EINVAL;
> > +		goto err_unpin_kvm;
> > +	}
>
> With this, map_donated_memory_noclear() is really just calling
> __pkvm_host_donate_hyp(). Could we remove it?
>
> Also, I wonder if it isn't better to first have
>
> pgd = kern_hyp_va(pgd_hva);
> if (!IS_ALIGNED(pgd....))
>
> to avoid casting a __kern annotated variable?

Sure, I'll add a patch after this one in v3 that removes the helper and
checks the translated pointer, to keep the fix small.

Cheers,
/fuad
