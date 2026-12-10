Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937637;
	b=GX8AEHW6h6ItuUJg/bSZyYDyB+PlWd5E0id8XAyjSXEcMADRQNgmvEquy7MaTRKxrvxE
	 UlBBao3f9+jvCHJYsk4RYOTuK4/y0P+b6+DEN676VP4CfkVv0QzPYi8QlbyVi58zrgzVn
	 gqo9HAFFkLOcvJraUQ9oVhHdS1uineE7GqmWgpKIe0N1RTvRa9aEWxUIx/eZsOzWSQ6fe
	 sH/BRc29q/sWTOGWGDmrVX3vnCxxGrjHYpKKj99LQT2Qcvpi3dPoqM4jsMoEchuEp/U24
	 MLLodaS7ivv8FJ+hr9lEBXU4VIvrWTbiPVcQtSD4G9G3U7LYWswafuTO168vMAsoILQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937637;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BbEHXQtZH3pOCrwlFG8vST5T/ZO957XDzsMoDKxkmxA=;
	b=z9g0yq5BA61l23riYkGDHxJIAXmYilKHRJCRqyURB8xpuaWg0FPHh2EmCW9LT+24ctcR
	 f6gN/emJr/Yiqo9qb0TFLQg/08/rU50JrA5SRD/uHenxoG27Gc6tLJVmvgU69EoVTqiIh
	 /1/yCulp2iAykBw8a8r5jyeAT1xM8S5N0goy0lzn9rPzS1GBh+e3tCI5PkrPeHbPpl1dS
	 o7aL5K+O84LoLsqrJJyWhXOhtfsFS6fVj7EdS3VNAwvr5uqDUxY8wcFP70wCEKqp3Pwsf
	 6qFsAGG54Izv2xY81M9ZJaGagLVanBWFP99yMQ10MAgDxm5ZK6LOmYKHcKekXWzkP+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VGfzpo9F;
	arc=none smtp.remote-ip=91.218.175.199
Received: from mta0.migadu.com (out-199.mta0.migadu.com [91.218.175.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F37F606A31A
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 21:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F37F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VGfzpo9F
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=xOM4Idol1nB+jBkfrFo5vhuP1DIqs5G7H9maX7z5B5o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796937634; v=1; x=1797542434;
 b=VGfzpo9Fkpu5QaM/aTLKb2rwkJxaaM6ygj2yPwAnqo0vGJ/Q0HUGJX6w0VF/HNH/+ze6MdEu
 Qtb6wkqma6Uqg3l9sq5LaXgIUIi6sF41lolCJ1UND8Uxz2Q9UNJbE4uQ/R/7RNgkdS478lqCuQq
 +ycGbXluEQIhpAB3uMOubzIU=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id af7960096c63dbdb;
	Thu, 10 Dec 2026 21:20:30 +0000
X-Mizu-Trace-ID: af7960096c63dbdb
X-Migadu-Flow: FLOW_OUT
Message-ID: <6ba79796-74a7-482a-bb1f-b1bf5cdf62ed@linux.dev>
Date: Thu, 10 Dec 2026 13:20:24 -0800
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
Subject: Re: [PATCH] KVM: arm64: Skip deferred TLB invalidation for empty
 unmaps
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
 Steffen Eiden <seiden@linux.ibm.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Raghavendra Rao Ananta <rananta@google.com>,
 Shaoqin Huang <shahuang@redhat.com>, linux-arm-kernel@lists.infradead.org,
 kvmarm@lists.linux.dev, Atish Patra <atishp@meta.com>
References: <20261210-kvm-arm64-s2-empty-unmap-tlbi-v1-1-5bc8ec92fd4e@meta.com>
 <axqInVyv9uf2RYjh@arm.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <axqInVyv9uf2RYjh@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/10/26 3:10 AM, Catalin Marinas wrote:
> Hi Atish,
>
> On Thu, Dec 10, 2026 at 12:42:59AM -0800, Atish Patra wrote:
>> From: Atish Patra <atishp@meta.com>
>>
>> Since commit 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions
>> for unmap"), kvm_pgtable_stage2_unmap() on CPUs with FEAT_TLBIRANGE and
>> stage-2 FWB defers the invalidation to one range TLBI after the walk.
>> But it gets issued even if the walk did not find a valid PTE.
>> Before that commit and CPUs without the above features doesn't issue
>> a TLBI if PTE is not cleared.
>>
>> This is costly in the usecase where guest memory was never touched and
>> has no stage-2 mapping. As unmapping still pays a broadcast TLBI and DSB.
>> For example, a VMM that discards ballooned pages hits this for every page
>> the guest has not used.
>>
>> Only issue the range TLBI if the walk found a valid PTE.
>>
>> Here are some test results On NVIDIA Grace with this patch on
>> top of 7.4-rc5+(kvmarm/next). The VMs are configured with a 6GB initial
>> inflated virtio-balloon and init_on_alloc was set to zero.
>>
>>                   kvmarm/next   patched
>>    wall time       494/517 ms    345 ms
>>    VMM CPU time   1.26/1.28 s    0.76 s
>>    range TLBIs          98304        68
> I have a similar patch measuring a VM snapshot restore performance. This
> reduced the restore-to-vsock-response time by about 19% (Graviton 5).
> With heavier workloads the improvement was closer to 3%, depending on
> how much CoW the VM triggered. In our case, fault-around installed host
> PTEs in the VMM before the guest had corresponding stage-2 mappings.
> Later CoW triggered KVM unmaps that often found no stage-2 leaf to
> remove.
Thanks for testing this on Graviton and for the snapshot-restore numbers.
> In our scenario (short-lived VMs), we expect most of the savings to come
> early, around restore, when CoW triggers many of these empty stage-2
> unmaps. As the VM runs longer, those savings account for a smaller
> fraction of the total elapsed time.
Interesting. Thanks for sharing the usecase.
>> Fixes: 7657ea920c54 ("KVM: arm64: Use TLBI range-based instructions for unmap")
> Fixes I guess it's fine, maybe even cc stable if we can show some
> numbers for the regression introduced by the commit above.

Regarding regression, I ran another experiment by just forcing 
stage2_unmap_defer_tlb_flush
false always with the below diff. The commit 7657ea920c54 introduced 
this check.


--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -911,7 +911,8 @@ static bool stage2_unmap_defer_tlb_flush(struct 
kvm_pgtable *pgt)
          * system supporting FWB as the optimization is entirely
          * pointless when the unmap walker needs to perform CMOs.
          */
-       return system_supports_tlb_range() && 
cpus_have_final_cap(ARM64_HAS_STAGE2_FWB);
+       /* TEST ONLY: exercise the per-leaf invalidation path on Grace. */
+       return false;
  }

Here are the results (Added one more synthetic test with forcing 
MADV_DONTNEED immediately)

                kvmarm/next    no deferral    patched
   MADV_DONTNEED, never-mapped page                   1.57/1.76 us   
  0.40 us        0.41 us
   6 GiB balloon inflate       410/453 ms     307 ms        273 ms
   VMM CPU time for the inflate  1.03/1.05 s      0.60 s          0.59 s
   range TLBIs for the inflate       98304              0                
    0


I'll add Cc: stable and include the new regression data in v2.

>> Signed-off-by: Atish Patra <atishp@meta.com>
>> ---
>>   arch/arm64/kvm/hyp/pgtable.c | 22 +++++++++++++++++-----
>>   1 file changed, 17 insertions(+), 5 deletions(-)
>>
>> diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
>> index 3ae165789ba85..45bb3247312c4 100644
>> --- a/arch/arm64/kvm/hyp/pgtable.c
>> +++ b/arch/arm64/kvm/hyp/pgtable.c
>> @@ -914,11 +914,17 @@ static bool stage2_unmap_defer_tlb_flush(struct kvm_pgtable *pgt)
>>   	return system_supports_tlb_range() && cpus_have_final_cap(ARM64_HAS_STAGE2_FWB);
>>   }
>>   
>> +struct stage2_unmap_data {
>> +	struct kvm_pgtable	*pgt;
>> +	bool			flush_required;
>> +};
>> +
>>   static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
>>   				struct kvm_s2_mmu *mmu,
>>   				struct kvm_pgtable_mm_ops *mm_ops)
>>   {
>> -	struct kvm_pgtable *pgt = ctx->arg;
>> +	struct stage2_unmap_data *data = ctx->arg;
>> +	struct kvm_pgtable *pgt = data->pgt;
>>   
>>   	/*
>>   	 * Clear the existing PTE, and perform break-before-make if it was
>> @@ -931,7 +937,9 @@ static void stage2_unmap_put_pte(const struct kvm_pgtable_visit_ctx *ctx,
>>   		if (kvm_pte_table(ctx->old, ctx->level)) {
>>   			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
>>   				     TLBI_TTL_UNKNOWN);
>> -		} else if (!stage2_unmap_defer_tlb_flush(pgt)) {
>> +		} else if (stage2_unmap_defer_tlb_flush(pgt)) {
>> +			data->flush_required = true;
>> +		} else {
>>   			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, mmu, ctx->addr,
>>   				     ctx->level);
>>   		}
>> @@ -1178,7 +1186,8 @@ int kvm_pgtable_stage2_annotate(struct kvm_pgtable *pgt, u64 addr, u64 size,
>>   static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
>>   			       enum kvm_pgtable_walk_flags visit)
>>   {
>> -	struct kvm_pgtable *pgt = ctx->arg;
>> +	struct stage2_unmap_data *data = ctx->arg;
>> +	struct kvm_pgtable *pgt = data->pgt;
>>   	struct kvm_s2_mmu *mmu = pgt->mmu;
>>   	struct kvm_pgtable_mm_ops *mm_ops = ctx->mm_ops;
>>   	kvm_pte_t *childp = NULL;
>> @@ -1221,14 +1230,17 @@ static int stage2_unmap_walker(const struct kvm_pgtable_visit_ctx *ctx,
>>   int kvm_pgtable_stage2_unmap(struct kvm_pgtable *pgt, u64 addr, u64 size)
>>   {
>>   	int ret;
>> +	struct stage2_unmap_data data = {
>> +		.pgt = pgt,
>> +	};
>>   	struct kvm_pgtable_walker walker = {
>>   		.cb	= stage2_unmap_walker,
>> -		.arg	= pgt,
>> +		.arg	= &data,
>>   		.flags	= KVM_PGTABLE_WALK_LEAF | KVM_PGTABLE_WALK_TABLE_POST,
>>   	};
>>   
>>   	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
>> -	if (stage2_unmap_defer_tlb_flush(pgt))
>> +	if (data.flush_required)
>>   		/* Perform the deferred TLB invalidations */
>>   		kvm_tlb_flush_vmid_range(pgt->mmu, addr, size);
> The patch looks good to me. It skips the deferred range TLBI when the
> walk removed no valid leaf mappings.
>
> Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
