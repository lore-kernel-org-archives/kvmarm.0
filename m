Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053262;
	b=3VdwLjuFNi0LEsfzziC99rjh3KxxOPSKzBTlpMveGBs82iDariHw/wOeQIhI33sabU1l
	 xK9hghBi3S328t0eS1FGROOiYEi3BDYSaZbcn2YOJIBirENhINx7NKcETMDI0zp4/1JEq
	 L36KNoNPSJqNGTstRHpyRRZ0mGjUimhMUl9XpXt9pQ5N1/YGDnObk96V8Y7WrYc5ZmCP7
	 4SjaHxmww1Os9KAiHOSvUSR/Ca1NSePFFaIwjCgh+rQiYUIGTkggsNGc9H70WfNdcbsp3
	 glf/hw5Y+vKM/wDQCCN3+JfumekO6WiSdI6V67Ox+6kcDvFaG1tPhUTMMyUwX/xdy3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053262;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ri4GWoNYeQ0vMkc+iOcRLmuu94DIZAFFMxmUf3DBX8k=;
	b=GHnKlYOrwgDpykVIlWKbXcE48LuDVh/tu5ZZraUsvH7+geSaETdvQ7KMGqE4kHqOtmNU
	 4AlrGvqquQeEFUiDf6WuAFhkfviSgLKsidPomfqDq2lQTofxtKxjoSWLn7cTYKVI9o8w9
	 9kxpw8fYMMMtftvZHUV4d75Jc1zwDikbNyuZJfdmTFa1ktba3aGQSiyTGDv8+N78SlPy8
	 LvWRYrCd6NG73mNaeMln8K2/janEZM51sPG6xqHD19rwdfqA6bGCPzCXJZn8wEjcwbt4C
	 DZbHTCg8QfzsRI9j74HmjSKSZDhf1o9G1KK+Wwf+pOahjsLs6tX6gRh60rCHS+ydz8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VqLg+oj5;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7D25606A320;
	Mon, 30 Nov 2026 15:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D25606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VqLg+oj5
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2AB121595;
	Mon, 30 Nov 2026 07:40:58 -0800 (PST)
Received: from [10.57.35.136] (unknown [10.57.35.136])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CC3313F86F;
	Mon, 30 Nov 2026 07:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796053261; bh=MUlhsBvW0FvccsONe3yo5FxFxsIucCLTsQFGpgzlnWk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VqLg+oj5jm07un5qv49B8ME2kPJehkuHsmxHXhv4XurqOaRWQlU/PWzaxAEDh2tZb
	 KyxEOrYaRteW7Bd6M16xLnIBoxJH9JwiZtgZ6LK+c/kihEARTBN1O32tHorB4sCTAI
	 ZmT/PIDhFdfEiHQ2J3fSVOs1z1ytDPG4IwE8oWSc=
Message-ID: <1570aaaa-87e4-4673-9cda-b2781c3b8d31@arm.com>
Date: Mon, 30 Nov 2026 15:40:55 +0000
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
 Kohei Enju <enju.kohei@fujitsu.com>, Ackerley Tng <ackerleytng@google.com>
References: <20261130142534.219108-1-steven.price@arm.com>
 <20261130142534.219108-2-steven.price@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261130142534.219108-2-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Steven

On 30/11/2026 14:25, Steven Price wrote:
> Arm64 rejects guest_memfd-backed memslots unless generic KVM marks
> them KVM_MEMSLOT_GMEM_ONLY. Without in-place conversion, that flag is
> set for mmap-capable guest_memfd files, reflecting the original arm64
> requirement for userspace-mappable backing.
> 
> Realm VMs also need to bind private-only guest_memfd files, which do
> not support mmap. Their fault path obtains PFNs directly from

We don't want to support private-only guest-memfd for Realms. When we
enable inplace conversion support, all guest-memfd slots become
implicitly GMEM_ONLY, implying if a VMM creates a guest-memfd slot
with a userspace address for shared pages, KVM ignores it and
VMM would be shooting on its foot.

This is true for all architectures with in-place conversion and in
our case CCA is simply turning the switch on. So, please drop this
patch.

Cheers
Suzuki


> guest_memfd through kvm_gmem_get_pfn(), without a userspace mapping.
> Remove the memslot restriction so these files can be used by Realms.
> Userspace remains responsible for supplying backing for shared IPAs.
> 
> Suggested-by: Ackerley Tng <ackerleytng@google.com>
> Fixes: 32e200bd6e44 ("KVM: arm64: Enable support for guest_memfd backed memory")
> Signed-off-by: Steven Price <steven.price@arm.com>
> 
> ---
> Changes since v4:
> - Remove the arm64 memslot check that requires mmap-capable guest_memfd;
>    Realms can use private-only guest_memfd backing.
> ---
>   arch/arm64/kvm/mmu.c | 7 -------
>   1 file changed, 7 deletions(-)
> 
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db7..40e6159f4aed 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2838,13 +2838,6 @@ int kvm_arch_prepare_memory_region(struct kvm *kvm,
>   	if ((new->base_gfn + new->npages) > (kvm_phys_size(&kvm->arch.mmu) >> PAGE_SHIFT))
>   		return -EFAULT;
>   
> -	/*
> -	 * Only support guest_memfd backed memslots with mappable memory, since
> -	 * there aren't any CoCo VMs that support only private memory on arm64.
> -	 */
> -	if (kvm_slot_has_gmem(new) && !kvm_memslot_is_gmem_only(new))
> -		return -EINVAL;
> -
>   	/* guest_memfd is incompatible with MTE. */
>   	if (kvm_slot_has_gmem(new) && kvm_has_mte(kvm))
>   		return -EINVAL;

