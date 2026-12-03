Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291370;
	b=36t3vxCuY7tFo3f0RQSVRhEQZQ97ZBBTS3W6wkuOqjDtjJxfDtVpS2JyKjdmFXmmbKj+
	 Ovu/zvFh2+3rDn3Pmp+Bh8D0rh+rolblnZSMmHcCgxZiGjkhHpTcxmWFwTfDGNHzwJ0Oz
	 /qqWN6fmB+L/OiTPugJTIk6na2D+Oj1kQcQBXW+pQlhab00wxiCtzobcF3C4TwYwXXBRT
	 flE/uUIXehf7VnF9ji0ADV9hI6qzHHM/a2LaN+bORwgkhW7Z7uLia3s2g1tuntbzX2F87
	 gF+oBaoP8Q6YyMRi1QkdPvpABU5PB2ivrFifO836dXR9GsLFKZUyGxnxYqkUNtK0yRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291370;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zYy3rSV+KJxrh5rPrsg4hBedEYN4htVuFpm6DVwmvss=;
	b=ZOUBSJ2Dg6Cw40iWUdCyEMnX7VYc0EAczZXYTQpBkNRFZdO6Xd07p6mgPLkdK8wOnIXV
	 +VEpZiiKiSDpGG13XI5Kt60hgMUonE8dh0dkeFPoaMmuR0pPPiqxbokv9UJkztF0xe199
	 33CltvtJPq7XpZuBP9ukN5Q0O9YnxhPgolWJSfe1+qk4s6qJV7P1Sacq3PYZD6orpiXhB
	 oyMOoYLH+UMtLP2CYbNcpET9BCv1B/jYC42EYHmfMDuoBVUMvzwEdNOjumwY+scK6/IGI
	 O9wG5E5dkpO3z6VFalX23YjzdB6GMzWtYPKkYq+a72F7kklkuMuk6fqUqfkSFwMqaVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XWrUD07N;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D8D7606A32D;
	Thu,  3 Dec 2026 09:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D8D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XWrUD07N
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5A0C21516;
	Thu,  3 Dec 2026 01:49:26 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D19F83F7D8;
	Thu,  3 Dec 2026 01:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796291369; bh=+bUy5swivJxY4t2IRUbjE8jXg2u6Maop3gMOIfvC44E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=XWrUD07NEJ4YgJkHFvG3YV+KZQEvMWqJXcl9OHGRdWCxxg2hJtouKiBoAdquzeAZR
	 cVfWNDP1UNLN1Pff5i7Bi6xlKN5VJ8Tvfoz7lCirIkfsyuMc68AnTY/BzwI2Gfsn6R
	 B9fqdlQaAtSU/JT6FGoZudqF+dlX4zkjtXt/CiBE=
Message-ID: <a1662f0b-0b64-4d0d-9c2a-ede86d246be6@arm.com>
Date: Thu, 3 Dec 2026 09:49:19 +0000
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
Subject: Re: [PATCH v5 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
To: Fuad Tabba <tabba@google.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
 Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
 Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
 Oliver Upton <oliver.upton@linux.dev>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
 Alexandru Elisei <alexandru.elisei@arm.com>,
 Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev,
 Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
 Gavin Shan <gshan@redhat.com>, Shanker Donthineni <sdonthineni@nvidia.com>,
 Alper Gun <alpergun@google.com>, "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>,
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>
References: <20261130142534.219108-1-steven.price@arm.com>
 <20261130142534.219108-11-steven.price@arm.com>
 <CA+EHjTyCzJigqUuQ2HQ1DEPjFKS1AW3JgRrxXP+u+DHfxueTrg@mail.gmail.com>
Content-Language: en-GB
From: Steven Price <steven.price@arm.com>
In-Reply-To: <CA+EHjTyCzJigqUuQ2HQ1DEPjFKS1AW3JgRrxXP+u+DHfxueTrg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 01/12/2026 19:55, Fuad Tabba wrote:
> Hi Steven,
> 
> On Mon, 30 Nov 2026 14:25:31 +0000, Steven Price <steven.price@arm.com> wrote:
> [...]
>> diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
> [...]
>>  static inline void kvm_fault_lock(struct kvm *kvm)
>>  {
>> -        if (is_protected_kvm_enabled())
>> +        if (kvm_vm_hyp_is_distrusting(kvm))
> 
> Could you move the conversions from is_protected_kvm_enabled() to
> kvm_vm_hyp_is_distrusting() into their own patch, with the ptdump one
> from patch 11? That would make it easier to see that they don't change
> anything for pKVM VMs.

Good idea, yes that looks much nicer.

Thanks,
Steve

