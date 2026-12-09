Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830079;
	b=G1xuQvQcouVXzJBZpOnsmpJInP5a295DLY1WM7TE+Jj7PNv1jxq1+ICWc7XEEyMFmGb2
	 E9uO2I1QfJwpQvwizLJckgGB57S/CF+TFQQsK0qT5DpvPhjYZzqFXm6M58rv2HWDgZEs2
	 OVQHIGElN2cb2tJ6+r1Xz6PgBCIeOeMgpsV9CxvxbHkF8Hr5SzNnssK3uFpmDvibwlVni
	 oAmwdkszpuDAfDFVlZidno+PCpbO2Q3UKlEK1w4G8Rq9Mx1Ngd1lj7W1Mrasev2JF6y0s
	 VQen27h6kMy8LLCYLXkzqPRbXWWRdmTe0SDYC9mqDgj1iu16PA66WXvcuQtRm3ly0+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830079;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yeT5DmrRBHnHzcMUirJzyfnMFSqTb+CUNh9SMK18a/4=;
	b=EZsCtJXHn8WKO5LWTz0zfyxjdJe2E3J2T8sKBv9J7Xi8fN8RjW7KRW1nRaTnw4fBU49e
	 0xwmtdGeOFlsWDL7VPlJx+BYfC4BkT+tY5BtvWgaJzGt68hTHdttJ0V1Cyv0X84eQId/+
	 TvujwcecFNeleX2+cuSsXHtUpAWPDCzMDZZQQMBrwImi9kJ3IERzcoL27YsQBH8NIutCU
	 m8ZIL79DTFtWmD5fEOd5RaYxf7aA4ypFU/ABsYtOx7CsNOWHc7sfAXDBevlIB4MBSv5cr
	 Ok+ubsBML++hgPH3cKbue2qaBZ7yVu4kCXe8l4j6LLaeOWoF0qUMOrgtdDgkHlOH+Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AR5teQ5I;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98BB9606A684;
	Wed,  9 Dec 2026 15:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98BB9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AR5teQ5I
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 02DE2143D;
	Wed,  9 Dec 2026 07:27:55 -0800 (PST)
Received: from [10.57.33.5] (unknown [10.57.33.5])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 064AB3F632;
	Wed,  9 Dec 2026 07:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796830077; bh=ZpZ7sqt1tQRzdr5FkzL2p0fJKkA+sju1xZIaL+JGSjA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=AR5teQ5IoMfGpj0XuuXobqFcDhOhFiPOMZI7tTlWD38a7wBBiRDxs8KQzz+ydK8j3
	 P6ULzUfi18IbVxyAuBGEqHEr3f2zA5k+Qpu2C9U1C8Nm6Pnh6yssnYjI9s/hvTnhyc
	 /xh7DOQn9ZGWUXKGKkTZH9gl9Ct1CyBTROIf9fU0=
Message-ID: <bcec7c73-cd16-460a-96ec-240c3165f3af@arm.com>
Date: Wed, 9 Dec 2026 15:27:50 +0000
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
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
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
 Kohei Enju <enju.kohei@fujitsu.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-7-steven.price@arm.com>
 <20261207110358.00003dbf@oss.qualcomm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261207110358.00003dbf@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07/12/2026 19:03, Jonathan Cameron wrote:
> On Fri,  4 Dec 2026 11:57:13 +0000
> Steven Price <steven.price@arm.com> wrote:
> 
>> The RMM owns the stage 2 page tables for a realm, and KVM must request
>> that the RMM creates/destroys entries as necessary. The physical pages
>> to store the page tables are delegated to the realm as required, and can
>> be undelegated when no longer used.
>>
>> Creating new RTTs is the easy part, destroying them is a little more
>> tricky. The result of realm_rtt_destroy() can be used to effectively
>> walk the tree and destroy the entries (undelegating pages that were
>> given to the realm).
>>
>> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. Unmap
>> the protected IPA half, then use REALM_TERMINATE to move the Realm to
>> ZOMBIE. Destroy non-root RTTs before destroying the RD. Unprotected
>> entries are not live and need no explicit unmap. Undelegate the root
>> RTTs only after the RD has gone away.
>>
>> Signed-off-by: Steven Price <steven.price@arm.com>
>>
> 
> One of the corner cases below took more reasoning out than I think
> it needs to.  Maybe for that unaligned last chunk an early exit
> would be better than iterating off the end and relying on the final
> call being a noop.
> 
> More than possible I'm missing something though!
> 
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>> index ee16f5364b9a..f176ea9184d7 100644
>> --- a/arch/arm64/kvm/rmi.c
>> +++ b/arch/arm64/kvm/rmi.c
> 
>> +
>>  static int realm_create_rtt_levels(struct realm *realm,
>>  				   unsigned long ipa,
>>  				   int level,
>> @@ -143,6 +167,125 @@ static int realm_create_rtt_levels(struct realm *realm,
>>  	return ret;
>>  }
>>  
>> +static int realm_destroy_rtt_level(struct realm *realm, int level,
>> +				   unsigned long start, unsigned long end)
>> +{
>> +	ssize_t map_size;
>> +	unsigned long addr, next_addr;
>> +
>> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
>> +		return -EINVAL;
>> +
>> +	map_size = kvm_granule_size(level - 1);
>> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
>> +		return -EINVAL;
>> +
>> +	for (addr = start; addr < end; addr = next_addr) {
> 
> As previous up to you but you could do
> 
> 	for (unsigned long addr = start;

Ack.

>> +		phys_addr_t rtt_granule;
>> +		long ret;
>> +		unsigned long align_addr = ALIGN(addr, map_size);
>> +
>> +		next_addr = ALIGN(addr + 1, map_size);
>> +
>> +		if (next_addr > end || align_addr != addr) {
>> +			/*
>> +			 * The target range is smaller than what this level
>> +			 * covers, recurse deeper.
>> +			 */
>> +			ret = realm_destroy_rtt_level(realm,
>> +						      level + 1,
>> +						      addr,
>> +						      min(next_addr, end));
>> +			if (ret)
>> +				return ret;
>> +			continue;
> 
> I'm a little confused by this path. If next_addr > end is the reason we entered
> here we destroy the next level, then when we continue here we set
> addr = next_addr and there for come here again but this time addr is past end
> as well which seems odd. Maybe if this is that end (rather than the start of
> the loop where align_addr != addr applies) a break is appropriate?
> 
> I assume is functionally fine as is because that extra realm_destroy_rtt_level()
> call will just be a noop.

If next_addr > end then "continue" will process the 'for' iteration
expression (addr = next_addr) and then test (addr < end) which will be
false, so 'continue' is effectively the same as 'break'.

So there's no extra realm_destroy_rtt_level() call. But this is perhaps
not especially obvious - so I can put in an explicit:

	if (next_addr >= end)
		break;

>> +		}
>> +
>> +		ret = realm_rtt_destroy(realm, addr, level,
>> +					&rtt_granule, &next_addr);
>> +		if (ret < 0)
>> +			return ret;
>> +
>> +		switch (RMI_RESULT_STATUS(ret)) {
>> +		case RMI_SUCCESS:
>> +			free_rtt(rtt_granule);
>> +			break;
>> +		case RMI_ERROR_RTT:
>> +			if (next_addr > addr) {
>> +				/* Missing RTT, skip */
>> +				break;
>> +			}
>> +			/*
>> +			 * We destroy the RTT range for the full IPA
> 
> wrap to 80 chars.

Ack

>> +			 * space, after everything is unmapped. Also we
>> +			 * descend down only if we cannot destroy a
>> +			 * top level RTT. Thus RMM must be able to walk
>> +			 * to the requested level. e.g., a block mapping
>> +			 * exists at L1 or L2.
>> +			 */
>> +			if (WARN_ON(RMI_RESULT_DATA_LEVEL(ret) != level))
>> +				return -EBUSY;
>> +			if (WARN_ON(level == KVM_PGTABLE_LAST_LEVEL))
>> +				return -EBUSY;
>> +
>> +			/*
>> +			 * The table has active entries in it, recurse deeper
>> +			 * and destroy the RTTs.
>> +			 */
>> +			next_addr = ALIGN(addr + 1, map_size);
>> +			ret = realm_destroy_rtt_level(realm,
>> +						      level + 1,
>> +						      addr,
>> +						      next_addr);
> 
> wrap to 80 chars.

Ack

>> +			if (ret)
>> +				return ret;
>> +			/*
>> +			 * Now that the child RTTs are destroyed,
>> +			 * retry at this level.
>> +			 */
>> +			next_addr = addr;
>> +			break;
>> +		default:
>> +			WARN_ON(1);
>> +			return -ENXIO;
>> +		}
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +static int realm_destroy_rtts(struct kvm *kvm)
>> +{
>> +	struct realm *realm = &kvm->arch.realm;
>> +	unsigned int ia_bits = realm->ia_bits;
>> +
>> +	lockdep_assert_held(&kvm->arch.config_lock);
>> +	if (WARN_ON_ONCE(!realm->stage2_unmapped))
>> +		return -EINVAL;
>> +
>> +	/* Root RTTs remain until after the RD has been destroyed. */
>> +	return realm_destroy_rtt_level(realm, realm->start_level + 1,
>> +				       0, 1UL << ia_bits);
> 
> You've used BIT() for this elsewhere. Why a bare shift for this one?

I think I must have missed it when switching over to BIT() a few
revisions ago - thanks for spotting.

Thanks,
Steve


