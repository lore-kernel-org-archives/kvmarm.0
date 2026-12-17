Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504047;
	b=RxZBGpf/p3LDv0fJHM5PEcVnePzsW3U1gzcjsbnMC0DD/QzrHGrPdg1M1LHGjAm/s/fZ
	 9tBb8L8H5joOhBnuwCPuOi1uwsi0Z9qGHsnBLHEXVEOezoGttsRyo1v2LLvr99ujvcK/N
	 B/Jpkdj5vWJIdigLLxaMoLIkhtIFl4AeZWshe6BsbHVTRthxa8snymMWdz3n+xQSU6aJ/
	 qg6hLQb7cqwAriZG1YpZix1wPEt/XifCuiPDTrNIKT3t59grfNaHl23w2oSDFZYWCpk1c
	 Zt91Dk8PtVgTFvZKeg81iXZb8AHO9mcwFtd/T2ET1ysHcsO08b7+aMS6/qWwUlaYHUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504047;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WPIz7kzWfLZ5nqD7SUmO3zYbvBzjSxApkFG374kYmc8=;
	b=4CUsmNAiP0BEOP7aHykDtgoNMIyRWtyGBPVuJp9KmmLQkPIcHarHdsJgAiWRaBz92IO4
	 u1iAMMcHKlzAn9cdt4N45VjzUvf/KcaWFucX629+gZffKB2p8KfV/fxYtV9CGZiw5Eyll
	 h7s8Z6zHRXYHwibzhuY955A/cks6Zfo3UmohQHnbCt65cGPqV4WZfL+gx1EmWv0Op6fQk
	 AAHA5dhLGy9567I6GmUPkuLWtCVwoSl35GFpR7tQE1R7xHxCP/t8efNw99lhd8VIUl+pc
	 p1yeylFYcIJzh93uYuDnUrfyXarQJ/2F0WKAxltb5TQhMLSdywV4IXW4E5Gs1LtPmRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vv7zkf3W;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77E92606A329;
	Thu, 17 Dec 2026 10:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E92606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vv7zkf3W
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B51A31476;
	Thu, 17 Dec 2026 02:40:42 -0800 (PST)
Received: from [10.0.128.178] (e122027.cambridge.arm.com [10.0.128.178])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 50E693F628;
	Thu, 17 Dec 2026 02:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797504045; bh=KcOhe8NztrQlKy8OXrwghPs7A9PnRw8FUR+LY81/bgM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=vv7zkf3WvXnzZT7+3ZKp9Hu7GmR4XbrxUL+nRo1L5u3KuN6BjXpgc3nuZXxLxBqU4
	 n6xqIuoL80diLbLpbgDjbqG6BFAMhFM3GpBtXKUD0Gz7EJKn35J3nwmduUaJSKEJje
	 Qy6YBTMDxPE2UuMaDroLJkq+fTHllgWx8i5EtNww=
Message-ID: <145562fd-01d5-45c0-b616-86fd74cdb918@arm.com>
Date: Thu, 17 Dec 2026 10:40:42 +0000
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
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
 sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-6-steven.price@arm.com>
 <sashiko-outbox-273479@kernel.org>
 <1dedbcd7-7bfe-48b7-90e4-1f1ebfd82dc8@arm.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <1dedbcd7-7bfe-48b7-90e4-1f1ebfd82dc8@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 17/12/2026 10:14, Suzuki K Poulose wrote:
> On 16/12/2026 16:30, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] KVM: arm64: CCA: kvm_rmm_ipa_limit() omits
>>    RMI_FEATURE_REGISTER_0_LPA2 check
>> -- 
>>
>> commit 322fe6b1d9b3048e6843ae46490eff24494a8922
>> Author: Steven Price <steven.price@arm.com>
>>
>> KVM: arm64: CCA: Add basic infrastructure for creating a realm
>>
>> This commit introduces skeleton functions for initializing and
>> destroying a
>> Realm VM, selects ARM_RMM_RMI in KVM Kconfig, and bounds Realm IPA sizes
>> against both the KVM and RMM limits.
>>
>>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>>> new file mode 100644
>>> index 0000000000000..a75f4c2512c0c
>>> --- /dev/null
>>> +++ b/arch/arm64/kvm/rmi.c
>>> @@ -0,0 +1,56 @@
>> [ ... ]
>>> +u32 kvm_rmm_ipa_limit(void)
>>> +{
>>> +    return u64_get_bits(rmi_feat_reg(0), RMI_FEATURE_REGISTER_0_S2SZ);
>>> +}
>>
>> [Severity: Low]
>> Can RMM report RMI_FEATURE_REGISTER_0_S2SZ above 48 while
>> RMI_FEATURE_REGISTER_0_LPA2 is clear?  This rests on an RMM specification
>> detail that could not be confirmed from the kernel source, since
>> arm64_init_rmi() reads RmiFeatureRegister0 before selecting the
>> granule size.
> 
> We should trust the value returned by the RMM. The RMM must not
> advertise the ipa limit it cannot honor with different configuration
> from the host.

Agreed.

> i.e., on an LPA only system (i.e., 52bit with 64K, but otherwise 48bit),
> the RMM should, either:
> 
>  Advertise 52bit IPA, and advertise RMI GRanule support 4K=0, 16K=0 OR
>  Advertise 48bit IPA if 4K, 16K are supported.
> 
> For reference, the tf-RMM uses 4K for stage1, so it will stick to 48bit.
> 
> Suzuki
> 
> 
>>
>> If so, on a 4KB or 16KB host with CPU LPA2 support,
>> get_kvm_ipa_limit() can
>> return up to 52 while kvm_rmm_ipa_limit() returns the uncapped S2SZ
>> value.
>> Unlike kvm_set_ipa_limit(), it does not cap to 48 bits without LPA2, so
>> kvm_init_ipa_range() would accept an IPA size above 48 that RMM cannot
>> back.

Sashiko is also wrong here if you look at the full branch.
rmm_check_features() ensures that if the host supports LPA2 then the RMM
must support it (otherwise we don't enable realm support). If LPA2 is
disabled then kvm_init_ipa_range() will limit the reported IPA size to
that of the host (i.e. the non-LPA2 size).

Thanks,
Steve

