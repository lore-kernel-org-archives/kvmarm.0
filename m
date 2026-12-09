Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832814;
	b=g12XsQBqFUxoVh4VxvPDOM4SDSLAkxiBV4wAaQ++mSR7pbP626NZByj1ZZe5WwzeXS/l
	 z0v35Yuxh/NqqY6ZixfgcS+Sdfv0FU7OnKa7ZS60lOyFZkme7XghSs8zRuQHcr8gaaNCl
	 anhNI4injjOua02glI9uYArzoqbVSHuwTEMZ+GQ9ySHSpCXDgkCxZSr6yoELHOAx7EV++
	 Z4cIytwHLpdk0QJU4J01ygmte2w1zhxgPi4oC4Aq4k1h/hoPQVBv2ZR8KCCWYP++O/Bf5
	 Oxj6Pf1xe41A3jiqSDGtV6pKITxe3+sLcDyKU5qoThsGBfQo3PiuRFCDuC8PP5geQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832814;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/AWcvrqFq7iRCQEETklw4t7jci/xPqo8oLbrvV1TLyw=;
	b=Q9w/z47+9exbfi8IoWBzMxAm/tLlnPpOIWr4jMVlUfLnXB1cPemfg0v+Qnokq/pMg/46
	 QEhaIugTihTAcOsMoihM2qxNwjk7/+ep6fXhbpCwKJ3Zz1cI1B5CIqlSuq+ln1DNyB9NX
	 9XcCjVk1w65kZ6e0Teqg3VH55cHCA5zcVwId8GZ/klgQb4ktKLM1/AEWD7VG1PkZGMgFP
	 bBd9xC/hhUzNK+Z7Jr535mKPPEjxEIuZxBDBTDw4XsWhDGnwon5UxODo5bFmx0GFC46rp
	 RhadM2KhrmN3eraxaL706bpLpOMA6mZSWLnO3g0CdIL3Tw/PydDqlIQj2x+m1tg0DFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WYcy8eNq;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58386606A32D;
	Wed,  9 Dec 2026 16:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58386606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WYcy8eNq
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6A88A143D;
	Wed,  9 Dec 2026 08:13:29 -0800 (PST)
Received: from [10.57.33.5] (unknown [10.57.33.5])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 111A83F7B4;
	Wed,  9 Dec 2026 08:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796832812; bh=Xnzf96zI0Gv5QsCbt/lW5Aoh11doYhkkyEqOnGPEZkQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WYcy8eNq46YKbJqHVj1RAWZ1RzWSpd6RliPcw5SJv5Yedz+ujat/DXwQyo2iApvjZ
	 y3pn65PZhCeb6+xtpQljUKmcDNrYPausHzN0wIggw6BXtvE/85WmThhVO65c3AStOe
	 RGtA4+K6mr4AobrzF9j2dalIVnq61qZ/awrQkTEg=
Message-ID: <cecd1058-4e7c-4d73-a21a-67822460eb6e@arm.com>
Date: Wed, 9 Dec 2026 16:13:20 +0000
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
Subject: Re: [PATCH v6 00/11] KVM: arm64: CCA: Prepare Realm memory management
To: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>,
 kvm@vger.kernel.org, kvmarm@lists.linux.dev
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
 Kohei Enju <enju.kohei@fujitsu.com>, lokanadha.r@oss.qualcomm.com
References: <20261204115725.45272-1-steven.price@arm.com>
 <5b839140-8a56-409d-a418-1cc03656d2a6@oss.qualcomm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <5b839140-8a56-409d-a418-1cc03656d2a6@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 08/12/2026 10:58, Abhishek Kumar Gupta wrote:
> Hi Steven,
> 
> On 04-12-2026 17:27, Steven Price wrote:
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
> [snip]
> 
> We tested the v6 integration branch [1] on our internal virtual platform
> and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].
> 
> We also ran the kvm-unit-tests [4] against the integration branch. All
> applicable tests passed, except Realm PMUv3, which remains unsupported
> due to a known RMM limitation. This is expected.
> 
> 
> [1] https://gitlab.arm.com/linux-arm/linux-cca
>     branch: cca-host-mm/v6/integration
> [2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
>     tag:cca-kvm-v20
> [3] https://lore.kernel.org/all/20261109223110.1619504-1-
> mathieu.poirier@linaro.org/
> [4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
>     branch: cca/v4
> 
> For this series, feel free to add:
> Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>

Thank you very much for the testing!

Steve
