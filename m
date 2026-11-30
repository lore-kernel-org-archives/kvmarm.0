Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053280;
	b=AnitSs2Y9cfix+iSUiQbEwASzsYYPUfWt3hjlBlF7a34OCpAtb3g/24XA4QbtoPD5NTT
	 NnBltLoPgsHlIeklAbFYBZwoa8s9+QYCb0Xiac3sS9AvnXlEZg5NhPBZ6uNHuqFU9xFpK
	 wvDRNiIL8aP2d/ZFWBQBTRWYebTTKJ7pSpVoTS7j/BLHKFT7oshgv7ObJrLdY1YLbJ4et
	 aAbH2lFcrunJWCVsPe+ogqLqnwJ7h/8ubuY6aaEVfuq8x/u/VcL9Fw7k4vDmVq5dJP5Pi
	 qKIxBat7z6QbovGqEJlwfpd7URE1AfDBltAiJkigcm0UJaTwR1JQx+bV6/6RbWK5SMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053280;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+XygoXZvTCElu5fOjksYLlx1X5iuAHGiLpxEupkxd7s=;
	b=zSTKyWVaBAaPkCqYzo3ggTIVZ2okfnuraHLIS3cJrPwGsfkvG2jy15q040x0bBS0nAo0
	 67nX6TF2xyHSradpYAdTiBoJ5i7kF4NY9QmYcpF7BF75J8zN7pmdYBhSGRVqB1pvjqauG
	 bUNSbBse8b+s5R0ach6Amfjy68Q9uu0QQVZJ51FSnV8KG+FmzCtDQfLRQCSSTzy5T+1JC
	 GaCzPsQk50eNLiZzU/BTkZqqGD9hD5qX/RdqiDX58Rq35PHef2K6DO1SN2f+vSW7liEpo
	 xznZRBY575NCzrPFMstqdaKihhBfmVWzhuQaxho6xu6KikUm4yF8EXQmDbO7CyTCgyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fXBW7OLV;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1046C606A329;
	Mon, 30 Nov 2026 15:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1046C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fXBW7OLV
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8A05D1595;
	Mon, 30 Nov 2026 07:41:16 -0800 (PST)
Received: from [10.57.63.145] (unknown [10.57.63.145])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 84EF33F86F;
	Mon, 30 Nov 2026 07:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796053279; bh=cpm+dFgip6gRnCRtC/TRNyU6YMq5jJ9WU08QsPSQA9s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=fXBW7OLV/O2j0wMXo7l9DZsKkFmPI1NRUmh8FTeFJnJzEgFpRUYjdReQcx/vPEM+6
	 +CpR773SuFoHnIryvMvoSq1h/tmVGLgLso1ce+7NqF1zHkH8CcJaFy3HgoycsrHzMI
	 jozFOE11PF63eCld/A0fLiWlQxI8A+9TF3OsdHg0=
Message-ID: <3baa0985-6e66-4c3f-ac7c-fbc313a6a584@arm.com>
Date: Mon, 30 Nov 2026 15:41:10 +0000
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
Subject: Re: [PATCH v5 01/11] KVM: arm64: guest_memfd: Drop mmap requirement
 for memslots
To: kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, Fuad Tabba <tabba@google.com>,
 linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>, Ackerley Tng <ackerleytng@google.com>
References: <20261130142534.219108-1-steven.price@arm.com>
 <20261130142534.219108-2-steven.price@arm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261130142534.219108-2-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30/11/2026 14:25, Steven Price wrote:
> Arm64 rejects guest_memfd-backed memslots unless generic KVM marks
> them KVM_MEMSLOT_GMEM_ONLY. Without in-place conversion, that flag is
> set for mmap-capable guest_memfd files, reflecting the original arm64
> requirement for userspace-mappable backing.
> 
> Realm VMs also need to bind private-only guest_memfd files, which do
> not support mmap. Their fault path obtains PFNs directly from
> guest_memfd through kvm_gmem_get_pfn(), without a userspace mapping.
> Remove the memslot restriction so these files can be used by Realms.
> Userspace remains responsible for supplying backing for shared IPAs.
> 
> Suggested-by: Ackerley Tng <ackerleytng@google.com>
> Fixes: 32e200bd6e44 ("KVM: arm64: Enable support for guest_memfd backed memory")
> Signed-off-by: Steven Price <steven.price@arm.com>

Suzuki and I just had a chat, and I think I might have got the wrong end
of the stick with this patch. I think actually this patch can be dropped
altogether. It's not needed for CCA, and I'm now not convinced it's the
right change. But if other's disagree then please chime in!

Thanks,
Steve

> 
> ---
> Changes since v4:
> - Remove the arm64 memslot check that requires mmap-capable guest_memfd;
>   Realms can use private-only guest_memfd backing.
> ---
>  arch/arm64/kvm/mmu.c | 7 -------
>  1 file changed, 7 deletions(-)
> 
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db7..40e6159f4aed 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2838,13 +2838,6 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>  	if ((new->base_gfn + new->npages) > (kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT))
>  		return -EFAULT;
>  
> -	/*
> -	 * Only support guest_memfd backed memslots with mappable memory, since
> -	 * there aren't any CoCo VMs that support only private memory on arm64.
> -	 */
> -	if (kvm_slot_has_gmem(new) && !kvm_memslot_is_gmem_only(new))
> -		return -EINVAL;
> -
>  	/* guest_memfd is incompatible with MTE. */
>  	if (kvm_slot_has_gmem(new) && kvm_has_mte(kvm))
>  		return -EINVAL;

