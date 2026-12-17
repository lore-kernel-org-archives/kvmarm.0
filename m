Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502476;
	b=FUBvGDSwNoKnAtMMZFif2yp52Ug9JU6WYfYE/72JuuAaRi2dymGHf+G/i4IRUxp1A9X6
	 n//ZTQsR1/YJnPZ+7NJEoBb9kqFrWn5gwwpzZG3s/LYGjpGt63u/0iaZ1AkQ/Csi59Jd/
	 w3r2X0tC+iRmD243t+a6C3u5KuEgqiEJXMeVgChBB8V/AtWNkLAkzYGr4ce4Dfo6guCPi
	 dDTMxGPFpzKOyhU4tt7SfFowplIAsv71T1AXtcYcx4r/T5kYdlMKlQ9wsG+LdECSJ6EiT
	 E+YvRivWutt8qNJ3PlhafZobkVFm6cMZhVgDuFbEsXp3dQdHGKOpaCkl//WEMbR/Y7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502476;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TNVMvaAANZ5ERMjTPyiYIK0ayW12PbrLEfpQSGImjWU=;
	b=YIAuznZskpO0Pm/9Qk9J7sDnx9E+Lx4zAu9rDCTuxXcyOa8Hukb8FYeDaGFqKkTwUQtM
	 Na2rb3t57+9GfzEsjHaPMOyjDI1sLju2HRVAQVonfqj72lqVsnuo1FUtDytlcgB27XaLI
	 qu9tmUwEcMjFtrCmT4k/wg3zRHa+FTIHbqVARYdVxtUn3O0hWIuvWUVpJD/Xpv2nPUxMG
	 c66jYm0ozqeKpSAbf3ttRPU/HNgMKn3BhZFpoKxLgC6hsbi9ugM9ELzvuVDGjjkHbuFAP
	 EEsr8XkE0KHLAs9nUjbkJpiJM2tYoFqlIlvwddO+E7njXrAmxDXXM3uX6cg8jMCgu0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FYIvSOn+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69F51606A329;
	Thu, 17 Dec 2026 10:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F51606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FYIvSOn+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1841B1476;
	Thu, 17 Dec 2026 02:14:32 -0800 (PST)
Received: from [10.57.34.6] (unknown [10.57.34.6])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D60F83F628;
	Thu, 17 Dec 2026 02:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797502474; bh=kxdSACHVnjV+nEVhCX7FWOyMKPQ9hM4BN26wmzkSHyo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=FYIvSOn+ss0HsSclRFXq4cP/BIPLnablcQuNms9TFrTJYclwspR34/1SwKR4NpOBN
	 x8IsfHLHZL3URmqXEqoEpWJYnNQd7xmE70dBDjyFn4UJsPlBHTsogVWjqdoGCy8c6G
	 U3s+L00uMpL9DKG1097lU30h40msltSWpPbFsk1M=
Message-ID: <1dedbcd7-7bfe-48b7-90e4-1f1ebfd82dc8@arm.com>
Date: Thu, 17 Dec 2026 10:14:32 +0000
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
Subject: Re: [PATCH v8 05/12] KVM: arm64: CCA: Add basic infrastructure for
 creating a realm
Content-Language: en-GB
To: sashiko-reviews@lists.linux.dev, Steven Price <steven.price@arm.com>,
 kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-6-steven.price@arm.com>
 <sashiko-outbox-273479@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <sashiko-outbox-273479@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 16:30, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: CCA: kvm_rmm_ipa_limit() omits
>    RMI_FEATURE_REGISTER_0_LPA2 check
> --
> 
> commit 322fe6b1d9b3048e6843ae46490eff24494a8922
> Author: Steven Price <steven.price@arm.com>
> 
> KVM: arm64: CCA: Add basic infrastructure for creating a realm
> 
> This commit introduces skeleton functions for initializing and destroying a
> Realm VM, selects ARM_RMM_RMI in KVM Kconfig, and bounds Realm IPA sizes
> against both the KVM and RMM limits.
> 
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>> new file mode 100644
>> index 0000000000000..a75f4c2512c0c
>> --- /dev/null
>> +++ b/arch/arm64/kvm/rmi.c
>> @@ -0,0 +1,56 @@
> [ ... ]
>> +u32 kvm_rmm_ipa_limit(void)
>> +{
>> +	return u64_get_bits(rmi_feat_reg(0), RMI_FEATURE_REGISTER_0_S2SZ);
>> +}
> 
> [Severity: Low]
> Can RMM report RMI_FEATURE_REGISTER_0_S2SZ above 48 while
> RMI_FEATURE_REGISTER_0_LPA2 is clear?  This rests on an RMM specification
> detail that could not be confirmed from the kernel source, since
> arm64_init_rmi() reads RmiFeatureRegister0 before selecting the granule size.

We should trust the value returned by the RMM. The RMM must not
advertise the ipa limit it cannot honor with different configuration
from the host.

i.e., on an LPA only system (i.e., 52bit with 64K, but otherwise 48bit),
the RMM should, either:

  Advertise 52bit IPA, and advertise RMI GRanule support 4K=0, 16K=0 OR
  Advertise 48bit IPA if 4K, 16K are supported.

For reference, the tf-RMM uses 4K for stage1, so it will stick to 48bit.

Suzuki


> 
> If so, on a 4KB or 16KB host with CPU LPA2 support, get_kvm_ipa_limit() can
> return up to 52 while kvm_rmm_ipa_limit() returns the uncapped S2SZ value.
> Unlike kvm_set_ipa_limit(), it does not cap to 48 bits without LPA2, so
> kvm_init_ipa_range() would accept an IPA size above 48 that RMM cannot back.
> 

