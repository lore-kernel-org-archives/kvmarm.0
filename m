Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505917;
	b=O8diH8Lssj8aj3XPKjc2qBv2cv/D2aCPYTkF6tLfFrFohGT9tYid1D6AOT22SzM3005f
	 zg/5o4QEbDvuZiLDtGcJEgpC3EZisDxOtv/RefE6IvkcXnJvz4Ab+KbyssnnZfiowV/0C
	 ibsqXGCrumm8zLqUwsi2La2NwFLVcKpMb75PAMpi8o1taDSyH57Nc0TLe9OKs4w8JjthC
	 58ku1+UL0i7FcJ/giqfUR5wfq8iM1Pzc0gmpkdAU9bCkENrW3cWLrCunozqHPTWn/HJtA
	 z2LCpnml8xwDVy+PPiixnl+tKSbG2KhP8zfdtrWb+VTxnmgudTajTillMLzKmUHVUXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505917;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uy36XY212D4llzTyBXs27xOIu+3tC0d6QxwpF8H9pXI=;
	b=zh6DWsnEIlcBv3CrN9vRQS0GgVula2I0CCq029IXGBKpZjyxXRiqDvtMpmjfhKXTNG9/
	 1yzwpxip4mHs5c+TW4RoIT6CPMMc7DR84CYWi1vPi1kO1tI0BsyQcNsxhMssagqJ4s5uF
	 oRMMt+W9ILwnEGMOK5iNlGeS4hOvMlRGIVtpliLkAw9k0rSe87BVhKRTxdLgdHVO9rkjF
	 F2wfaRD8PFqNQQ7ha18NqrZlsuTOnHo69SOogqbEIgeWY/OUS4mqRnKVg34oq4VwihpF/
	 t5vTC70thaqhW1JgYIzcdFWquFfqS9pLO43u2k/z3Vxib/Hz6W2FavTqYkQHfioo3mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="e5Ybvep/";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0E84606A31D;
	Thu, 17 Dec 2026 11:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e5Ybvep/
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8AAFD1476;
	Thu, 17 Dec 2026 03:11:53 -0800 (PST)
Received: from [10.57.34.6] (unknown [10.57.34.6])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A3A023F86F;
	Thu, 17 Dec 2026 03:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797505916; bh=bLWpXWU88BC2FaT3Zj3sN9t1AFAmzjnAPJ0Ydc2A/TY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=e5Ybvep/BRGDAnqvcYGtRW2w4qm/QIUMqsDtYAD4aNPh0QWF6gpet24gl3820iynB
	 +nSSOKDtMKVWtmIYwVRwsW1CVqbMb4aLJPmu3mlpi8IvhVrg/kTwfKN/k2xI5m7iKg
	 f/lFcg0XJrZDBJINXCvAixfCQR6dy2tKJehUTmNI=
Message-ID: <b5105b8e-b122-4764-9695-1948bfdf36ef@arm.com>
Date: Thu, 17 Dec 2026 11:11:51 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 07/12] KVM: arm64: CCA: Destroy RTTs
Content-Language: en-GB
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
 kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei
 <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>,
 Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-8-steven.price@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261216161749.161009-8-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Steven

On 16/12/2026 16:17, Steven Price wrote:
> The RMM owns the stage 2 page tables for a realm, and KVM must request
> that the RMM creates/destroys entries as necessary. The physical pages
> to store the page tables are delegated to the realm as required, and can
> be undelegated when no longer used.
> 
> Creating new RTTs is the easy part, destroying them is a little more
> tricky. The result of realm_rtt_destroy() can be used to effectively
> walk the tree and destroy the entries (undelegating pages that were
> given to the realm).
> 
> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. During
> stage-2 teardown, mark a NEW or ACTIVE Realm DYING and unmap the protected
> IPA half. Also unmap it when failed activation has already marked the
> Realm DEAD. After the RECs have been destroyed, use REALM_TERMINATE to
> move the Realm to ZOMBIE, then destroy non-root RTTs before destroying
> the RD. Unprotected entries are not live and need no explicit unmap.
> On successful teardown, undelegate the root RTTs only after the RD has
> gone away. If teardown fails, retain references to root RTT pages that
> may still be delegated while releasing host bookkeeping.

The patch looks good to me overall. Since we have to repost this in the
next cycle, one minor nit below.


> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 

...

> +
>   void kvm_uninit_stage2_mmu(struct kvm *kvm)
>   {
> -	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +	if (kvm_realm_is_created(kvm))
> +		kvm_realm_uninit_stage2(&kvm->arch.mmu);
> +	else
> +		kvm_free_stage2_pgd(&kvm->arch.mmu);


^^^ Could we free the stage2 pgd for Realm in a single place, in 
kvm_destroy_realm() ? See below.

	if (kvm_vm_is_realm(kvm))
		kvm_realm_uninit_stage2(&kvm->arch.mmu);
	else
		kvm_free_stage2_pgd(&kvm->arch.mmu);


>   	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
>   }
>   

...

> @@ -351,26 +484,58 @@ void kvm_destroy_realm(struct kvm *kvm)
>   {
>   	struct realm *realm = &kvm->arch.realm;
>   	size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
> +	phys_addr_t pgd_phys;
> +	phys_addr_t phys;
> +
> +	/*
> +	 * Serialize final Realm destruction with Realm creation and stage-2 unmapping,

minor nit: s/stage-2 unmapping/stage-2 tear down/ ?

This could be confused with stage2 unmapping triggered by other things 
(e.g., conversions)


> +	 * which also access Realm state under config_lock.
> +	 */
> +	mutex_lock(&kvm->arch.config_lock);
>   
>   	if (!kvm_realm_is_created(kvm))
>   		goto out_free_sro;

goto out_free_pgd;

...

> +out_free_pgd:
> +	/* Release host bookkeeping and any unreferenced root RTT pages. */
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
>   out_free_sro:
>   	kfree(realm->sro);
>   	realm->sro = NULL;
> +	mutex_unlock(&kvm->arch.config_lock);
>   }
>   
>   int kvm_init_realm(struct kvm *kvm)

With that

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

