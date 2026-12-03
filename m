Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289872;
	b=rE9JWiFsXMUGemoVeSuPdwz2lUJLjYc6F4WNRCjq+gOYwWSVCSuBCehPTlshSjITKZyM
	 f4kEbHnJv6NxI5+uTN1KpQGB+rygqsFiez18+f23svCnfbZSQhgy3CsziShkT5iyzrl5U
	 LqPwS+06JD8eXvvTbG0gM7ogQBiEXOXSz3Jac4+/AdpifAQCBdmErG92Lz7V58RNN0hPb
	 hB3X8BWznMreRg6Wt8mDxXaA7+J3U8FwUOhPnq0vFdBQCSjqAnY5L78sneSnXdp+UcXPo
	 Er2dod2Ow/1metoR4usr9lMIcs1g7OKosDdeeA4KcQpPtDXpSfe5XzuJaRAZBJ24dOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289872;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KFWjxDQvLyGcYgiE5mQdQgKWG3HqTZy8mO/CbAnZQfc=;
	b=qQZJgec5mjTAer+3xJ6x9HVVcB0SyD84kg70+4CYRUTj+TAdaGB5fDcrLlj41ECTaPAe
	 oGBWZuk8qnvuncf4FVHxU/reobE6n6MybxYSi4wEiIkWCessSpyenALE55zVtGc5r5EO0
	 rWL8LtqhtowQURCmhfUzkf6blxEm2k7I7vo+BhgSsKHlIE9nZEACEwCw8baUk9bLMrrqM
	 ksD0W5DHPy0/AeeKXCePzmimAV2HeGMIoiIiAG8XJ7K51ii8oon1NqCz8AoE8aJ0RObP3
	 976XtFj7tWu+ydEllXkV5nKrFhbi2oQi+SD7Jnn3434oVOmxhsqEZZMV53noZQkHjpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lK46zaho;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 605FE606A322;
	Thu,  3 Dec 2026 09:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605FE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lK46zaho
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4D77B1516;
	Thu,  3 Dec 2026 01:24:27 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 910AD3F7D8;
	Thu,  3 Dec 2026 01:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796289870; bh=Rc/FwDt4eRZx+5f4aR/vcMVgyfDlmaJ5X7bvd1juEvc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=lK46zahogXSxXKWMBXLmg1QYjA1A3/3kBaP+LzzyfoLZHr+S2KrStG0F7Zc1gZU6h
	 CYXcxsDWknRnaSvi04JSlKYkFbe51V8QtaDWDw/Iy39WHZaxDpzCzyrjI96ArymcMg
	 Idgx1Woy98ppjUa8DDqqwHA65PISk+VB3pGxyhWo=
Message-ID: <89d7e4e1-cf29-456a-af25-c78484bb15e4@arm.com>
Date: Thu, 3 Dec 2026 09:24:20 +0000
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
Subject: Re: [PATCH v5 00/11] KVM: arm64: CCA: Prepare Realm memory management
To: Kohei Enju <enju.kohei@fujitsu.com>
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
 Lorenzo Pieralisi <lpieralisi@kernel.org>
References: <20261130142534.219108-1-steven.price@arm.com>
 <aw-gmEGDyoOgs5ek@FCCLS0092175.localdomain>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <aw-gmEGDyoOgs5ek@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 02/12/2026 04:45, Kohei Enju wrote:
> On 11/30 14:25, Steven Price wrote:
>> This series adds the memory management plumbing for CCA, building on the
>> basic RMM support [1]. Thanks to everyone who reviewed and tested the
>> earlier versions.
>>
>> The patches introduce internal Realm VM state, prepare Realm stage-2
>> setup and teardown, and provide RTT mapping and invalidation helpers.
>> Realm memslots are restricted to the lower half of the IPA space because
>> the protected and shared halves alias each other. The final patch
>> connects the helpers to KVM's stage-2 MMU operations.
>>
>> This is the memory management portion of the larger Realm host series.
>> Realm descriptor creation, REC entry and exit, activation, and the new
>> uAPI follow in the integration stack. This series alone does not enable
>> Realm creation.
>>
>> The integration branch [2] includes Realm creation, REC entry and exit,
>> and the remaining host support on top of this series. The MM branch [3]
>> contains just this series.
> 
> Hi Steve,
> 
> I've tested the v5 integration branch on our real hardware, and I
> haven't seen any issues so far.
> 
> For the series:
> Tested-by: Kohei Enju <enju.kohei@fujitsu.com>

Thanks!

> I'd also like to review the series if time permits, but unfortunately
> I've only had enough bandwidth for testing so far :D

No worries - having someone test this on real hardware is very valuable.

Thanks,
Steve

