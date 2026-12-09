Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832777;
	b=JNeYhQwvI6BMgxKsqWVzkNI6vFD7q0XgJMsxVf5UBs7wxoocpkjArjjXvXcjZzjdBrO9
	 DqC1fM2OLGwEe0ZZ3WyCrXnrdl/gAH4W1m85OQ0iOFhUskaXkM/hj2/8QynpYOAZ8Pifb
	 yHDNOd6tAdp4jEWkD+gh73aTMi8M+CufM0ctBHJgQ1kMlhJ6TDLxVxA5bAYYZM6W2rB/v
	 XpXdE9rhqewTffDtdjuNo+nT8HaJa/cvDteMZ/bAZW+z1O/fcLgmruL9ZMvVesrU9JBUi
	 bjGNUiHZl4sykV0Tli+UaouVpDAsbb1v4g90XrX6zCcF18jdqITNEnLJIrL1YmMI/dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832777;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Qp302++oaMPKvg4g4PiSHx20GDXy9EwM9kwWpxO07Vo=;
	b=DL22n9dVHmunGuWUf3xajkIHEs3XW9iPHirgJvnWedQyjHi1YbSt7RsY+f8qrVgHWgR2
	 0yZkMM56AvuCmHbLybuaTvairOxfyRpBiGxEzUfTZI3yzWSxpiFfW6wo7LIncDf2c0iIL
	 Cifbftj/Ha0pQNqOvk1NszOxuPP32MrcFKJNzXbtOti7d37VxMZ3AtTJt3lXXJY3Pxqvi
	 B7SQXzOV35Iks7/v2BiLEkGmG/u1O0EEo9fH313brZBB2qVRa4n9C0w7TnqZIaeJRpcp5
	 +/j5JTaXhnRnYYWkkog9nMe68adHV3IM8yXUYZ8j9nN9Zs/JQP4sAr3UTd/icjWtj+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Yshy33ik;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1ABA0606A32F;
	Wed,  9 Dec 2026 16:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ABA0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Yshy33ik
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B27D2143D;
	Wed,  9 Dec 2026 08:12:52 -0800 (PST)
Received: from [10.57.33.5] (unknown [10.57.33.5])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 102A43F7B4;
	Wed,  9 Dec 2026 08:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796832775; bh=TyvjfsTqpJn+qPLir/HZBiJ2mHRieY7QM7LMlmUVa7w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Yshy33ikWnT7TZPab7brZKVpM0IJVtFVHQSsADPMjs1c43tDNiLpfFpdheLhnVgc9
	 mHHePo6uzbHlDZJP5qm+75v9yLC+4Yy0WnDYwURGBi41Z093NegjQC8f/tTM6e/PP/
	 H86sZ8LZxDq9pvNE6hfgAu7MAX7TArF1CKQpFvzY=
Message-ID: <190cfcf8-7f53-4e2f-96e7-0ab07d2e4d47@arm.com>
Date: Wed, 9 Dec 2026 16:12:47 +0000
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
Subject: Re: [PATCH v6 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, WeiLin.Chang@arm.com
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Suzuki K Poulose <suzuki.poulose@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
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
 Vishal Annapurve <vannapurve@google.com>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>, abhishek.gupta@oss.qualcomm.com,
 Venkata Rao Kakani <venkata.kakani@oss.qualcomm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-12-steven.price@arm.com>
 <20261207115251.00007d88@oss.qualcomm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261207115251.00007d88@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07/12/2026 19:52, Jonathan Cameron wrote:
> On Fri,  4 Dec 2026 11:57:18 +0000
> Steven Price <steven.price@arm.com> wrote:
> 
>> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>>
>> Register the Realm stage-2 MMU operations now that the RMM mapping
>> and unmapping helpers are available. Route unmapping through the
>> RMM, and use the Realm-specific fault handler for Realm memory faults.
>>
>> The RMM handles TLB invalidation when stage-2 mappings change, so
>> the host has no separate TLB flush to perform. Realm stage-2 does
>> not support access flags, including for shared IPAs.
>>
>> Realm teardown destroys non-root RTTs through RMI, so the Realm
>> stage-2 destruction callback frees only the root RTT pages.
>>
>> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
>> Signed-off-by: Steven Price <steven.price@arm.com>
>>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
> 
> Anyhow, I'd been meaning to find time to look at this set for a while
> but am glad to say it looks to be in a pretty good state.

Thanks for the review - you've made some good points in terms of style.

> Hopefully others agree and next cycle we can all move on to the next one
> patch set.
> 
> I checked with my colleagues earlier who confirmed we've been testing several
> versions of this series. Hopefully they should confirm with an appropriate
> tested-by tag. You can take this as an informal 'looks good' to us in
> the meantime!

Great - always good to know that the series is getting some testing.

Thanks,
Steve

