Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291372;
	b=dZ0uoW959uNRJM3SWKLq/fRZSMXrN7iDmqBUAxC4UzJmWw9mIJ1+D+ra8Oen9lgI4ddi
	 vH+JDViu+9QG52wnTyY2Oc5cYcBCqMpGco+VTGOJoqeFFBHD+pQ4LfaEZ+MQk0wriYlnD
	 ffgk/ML+4QcuVelQrrooJzcemf8XeiayrXSbgG4THbarf09DeOzamZL9xj9qrd3DNNHzl
	 8QrDQrotaZ09fjn+U3IKEnG74h1+x0iCc89PCxB+A6AW+ci8iTnNx5pmqJ5jeaQjfbN7O
	 ojVeeFvSEcx1QHe63jsD6FpEhbicyYjiBLBLLrTs8PRSkT395YAJKUdLgiUuVhjGYxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291372;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Way86jP4lR4PqSUqTd6tFERn325RzJ0/3PLYAmESSkA=;
	b=W64N0OiJWVXzpwuq+WpGYy3SHZMJXSj38VokM2nvbNm4yiyDezYLutLxaltybTp/P4xS
	 8sKmud5e98sX1VdNTldoF369jusriQEXhbMDj1JB0L1UtAAypxvgji7XKW+I/i4cJUFNU
	 8hvd7atzlnXNy5ljprioHsMtlWAMD8TWjmGW8qGbsme+foNGJp2y0Jgw0lyUz5GpD3FTC
	 tBIl5IRvApgUI6lE2nW4VttgKSxYBcUd9W32LLljeFmQ3Gk7bhKVuelUYsHILZexk88j4
	 EXRYn24fA7ssUNjx9df5ZhLBTdnragIMsZpEIVd0K0Kl5DoBa3KfSEMWSb75s8rhpjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XrSbkuFw;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8AFA3606A33A;
	Thu,  3 Dec 2026 09:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AFA3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XrSbkuFw
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F1AF2152B;
	Thu,  3 Dec 2026 01:49:27 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 85DCA3F7D8;
	Thu,  3 Dec 2026 01:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796291370; bh=7CFrI1zyonbrDaLkPR0Pxm1nXSqmX2Ok3y4ICcWb1RI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=XrSbkuFwG1yb4Qgsb26491ye1v+dQSZKf6QzjX8t2Rvc/wgb4TaAk1nvshiHdahuE
	 blWNoUVvSwTNzoZBMmbHFYOiM+hfSyqLf981+hry+u4myyV1EEPeSzSG1unTMA7DBJ
	 nlsBMzGWwA+zzLTQuVnxuLOL8HxwqhH14wTrTda8=
Message-ID: <3bf953e1-04b7-4eba-81e8-5fe042a68e2e@arm.com>
Date: Thu, 3 Dec 2026 09:49:21 +0000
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
Subject: Re: [PATCH v5 07/11] KVM: arm64: CCA: Add Realm RTT mapping and
 invalidation helpers
To: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org,
 kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261130142534.219108-1-steven.price@arm.com>
 <20261130142534.219108-8-steven.price@arm.com>
 <sashiko-outbox-241438@kernel.org>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <sashiko-outbox-241438@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30/11/2026 14:53, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: arm64: cca: stale err_level and KVM_BUG_ON() on OOM in
>   private unmap
> --
> 
> commit ecf125967f6f8c4f0a2799914ef908db3d675dea
> Author: Steven Price <steven.price@arm.com>
> 
> KVM: arm64: CCA: Add Realm RTT mapping and invalidation helpers
> 
> This commit adds RMI Realm Translation Table (RTT) creation and shared/private
> range unmap helpers for CCA Realm stage-2 memory operations.
> 
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>> index 140c7f9ab2c20..4690df0a5d29a 100644
>> --- a/arch/arm64/kvm/rmi.c
>> +++ b/arch/arm64/kvm/rmi.c
> 
> [ ... ]
> 
>> @@ -166,6 +286,198 @@ void kvm_realm_unmap_stage2_all(struct kvm *kvm)
>>  	realm->stage2_unmapped = true;
>>  }
>>  
>> +static bool realm_unmap_cache_topup(struct kvm *kvm,
>> +				    struct kvm_mmu_memory_cache *mc, int needed)
>> +{
>> +	int ret;
>> +
>> +	if (kvm_mmu_memory_cache_nr_free_objects(mc) >= needed)
>> +		return false;
>> +
>> +	lockdep_assert_held_write(&kvm->mmu_lock);
>> +	write_unlock(&kvm->mmu_lock);
>> +	ret = __kvm_mmu_topup_memory_cache(mc, KVM_PGTABLE_LAST_LEVEL, needed);
>> +	write_lock(&kvm->mmu_lock);
>> +
>> +	return !ret;
>> +}
>> +
>> +static void realm_unmap_shared_range(struct kvm *kvm,
>> +				     unsigned long start,
>> +				     unsigned long end,
>> +				     bool may_block,
>> +				     struct kvm_mmu_memory_cache *mc)
>> +{
> 
> [ ... ]
> 
>> +			ret = realm_create_rtt_levels(realm, addr, err_level,
>> +						      level, mc);
>> +			if (!ret) {
>> +				/* Retry with the RTT levels in place. */
>> +				next_addr = addr;
>> +				break;
>> +			}
>> +			WARN_ON(ret != -ENOMEM);
>> +
>> +			/* Splitting failed; unmap the entire existing block. */
>> +			next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
>> +			end = max(end, next_addr + kvm_granule_size(err_level));
>> +			break;
>> +		}
>> +		default:
>> +			WARN_ON(1);
>> +			return;
>> +		}
>> +
>> +		if (may_block)
>> +			cond_resched_rwlock_write(&kvm->mmu_lock);
>> +	}
>> +}
>> +
>> +static void realm_unmap_private_range(struct kvm *kvm,
>> +				      unsigned long start,
>> +				      unsigned long end,
>> +				      bool may_block,
>> +				      struct kvm_mmu_memory_cache *mc)
>> +{
> 
> [ ... ]
> 
>> +		case RMI_ERROR_RTT: {
>> +			int err_level = RMI_RESULT_DATA_LEVEL(ret);
>> +			int level = find_map_level(realm, addr, end);
>> +
>> +			if (WARN_ON(err_level < realm->start_level ||
>> +				    err_level > KVM_PGTABLE_LAST_LEVEL))
>> +				return;
>> +
>> +			if (err_level >= level) {
>> +				/* Nothing present, so skip this RTT entry. */
>> +				next_addr = ALIGN(addr + 1,
>> +						  kvm_granule_size(err_level));
>> +				break;
>> +			}
>> +
>> +			if (may_block && realm_unmap_cache_topup(kvm, mc,
>> +								 level - err_level)) {
>> +				next_addr = addr;
>> +				break;
>> +			}
>> +
>> +			ret = realm_create_rtt_levels(realm, addr, err_level,
>> +						      level, mc);
>> +			if (!ret) {
>> +				next_addr = addr;
>> +				break;
>> +			}
>> +
>> +			/* A failed split cannot leave the backing pages mapped. */
>> +			KVM_BUG_ON(1, kvm);
>> +			next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
>> +			end = max(end, next_addr + kvm_granule_size(err_level));
>> +			break;
> 
> [Severity: Medium]
> Does an allocation failure during an RTT split in realm_unmap_private_range()
> cause a stale err_level to be used and trigger a host kernel warning via
> KVM_BUG_ON(1, kvm)?
> 
> When realm_unmap_cache_topup() needs to allocate objects, it drops and
> re-acquires kvm->mmu_lock around __kvm_mmu_topup_memory_cache(), which uses
> GFP_KERNEL_ACCOUNT.  If that allocation fails (for example under a memory
> cgroup limit), realm_unmap_cache_topup() returns false even though
> kvm->mmu_lock was released, so realm_unmap_private_range() proceeds directly
> to realm_create_rtt_levels() with the pre-unlock err_level instead of
> retrying rmi_rtt_data_unmap().
> 
> If realm_create_rtt_levels() then fails with -ENOMEM, KVM_BUG_ON(1, kvm)
> emits a host WARN_ON_ONCE() splat on a __GFP_ACCOUNT allocation failure
> instead of warning only when ret != -ENOMEM and marking the VM dead with
> kvm_vm_dead(kvm).
> 
> Also, if realm_create_rtt_levels() creates an intermediate RTT level before
> failing at a deeper level during a multi-level split, the fallback in both
> realm_unmap_private_range() and realm_unmap_shared_range() widens next_addr
> and end using kvm_granule_size(err_level) rather than the granule size of
> the last level reached.
> 

I can see Sashiko is going to keep complaining about this...

While I don't agree this is actually a problem, I don't really like the 
return value from realm_unmap_cache_topup(). So I propose the following 
diff (on top of this patch) which adds a "lock_dropped" output flag and 
retries the walk in that case. This also adds a "try_topup" flag so we 
don't get stuck in an infinite loop if the memory isn't available.

----8<-----
diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
index 1345e35ea206..fc55bc25b762 100644
--- a/arch/arm64/kvm/rmi.c
+++ b/arch/arm64/kvm/rmi.c
@@ -331,20 +331,23 @@ void kvm_realm_unmap_stage2_all(struct kvm *kvm)
 	realm->stage2_unmapped = true;
 }
 
-static bool realm_unmap_cache_topup(struct kvm *kvm,
-				    struct kvm_mmu_memory_cache *mc, int needed)
+static int realm_unmap_cache_topup(struct kvm *kvm,
+				   struct kvm_mmu_memory_cache *mc,
+				   unsigned int needed, bool *lock_dropped)
 {
 	int ret;
 
+	*lock_dropped = false;
 	if (kvm_mmu_memory_cache_nr_free_objects(mc) >= needed)
-		return false;
+		return 0;
 
 	lockdep_assert_held_write(&kvm->mmu_lock);
 	write_unlock(&kvm->mmu_lock);
 	ret = __kvm_mmu_topup_memory_cache(mc, KVM_PGTABLE_LAST_LEVEL, needed);
 	write_lock(&kvm->mmu_lock);
 
-	return !ret;
+	*lock_dropped = true;
+	return ret;
 }
 
 static void realm_unmap_shared_range(struct kvm *kvm,
@@ -542,6 +545,7 @@ static void realm_unmap_private_range(struct kvm *kvm,
 	struct realm *realm = &kvm->arch.realm;
 	unsigned long rd = realm->rd_phys;
 	unsigned long next_addr, addr;
+	bool try_topup = may_block;
 	long ret;
 
 	for (addr = start; addr < end; addr = next_addr) {
@@ -575,10 +579,18 @@ static void realm_unmap_private_range(struct kvm *kvm,
 				break;
 			}
 
-			if (may_block && realm_unmap_cache_topup(kvm, mc,
-								 level - err_level)) {
-				next_addr = addr;
-				break;
+			if (try_topup) {
+				bool lock_dropped;
+
+				if (realm_unmap_cache_topup(kvm, mc,
+							    level - err_level,
+							    &lock_dropped))
+					try_topup = false;
+				if (lock_dropped) {
+					/* Retry the RTT walk with mmu_lock held. */
+					next_addr = addr;
+					break;
+				}
 			}
 
 			ret = realm_create_rtt_levels(realm, addr, err_level,

