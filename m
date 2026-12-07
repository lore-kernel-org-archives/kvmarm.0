Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661152;
	b=bUwNBe2wIxABHoRHSu+GY0X/CBEs4mPD1zg/ioehjupTrkiBY5ojRJfuO76QeKP36+LP
	 Ec8KsqvDufEnOdepNVXjBl4P6NGXdNsSk86jT07EWuePgMuFE6ff2cjgT68TZf6B20MFV
	 AdAL1CG+UtJjMzOUMC2vJrytAXndjf7+rBO9+zLfK9fcZUYNmXLhPvAq/++TSO6PxKy5B
	 0jGIcjrRrQNOJOxwRowurY3qOE7mPSpUQd3d3yVbDx1eDdPQZ+ZzktLG7oUo0yJquNFQ4
	 0ZRmCiWNkv8S1fsGSKRcbFHy/sX+FPP8+yrPUpEFWB4jGtB+3o2JB8M/BmtrKbnfuiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661152;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bm+NI4rSI5KfDu3B35Bt2Ha9pZbSYjJIRsI3hp7Pncc=;
	b=Z4yvvmM/V+vPQdVhTrPZv06NXG6WJT2krgYTNf5iboDw5oMV0D7E9jQrfaRDpoA9FKR3
	 4oWk9LkRvTl0VfjlyO/MYGqiANf1Wv+DExMY1w9oSs2E//m4zcTN4j7nkZBz7/+rNYyMZ
	 1R2c+J4PLrB7AXoiOLARBhbEW7ugpMlBJyBXYKoYWj0TFxvaIQkS4XADgRuNU41tJE5Kn
	 1bjHt6jpyUgNvc9YrM1WmTJcN6PopK8oYq1Dr1Feae1Rxh37P8l3l1F9kjK8PhbqOEady
	 Lnr8MUZbQYUzbHRB5LEGHgexmYXlqDpn6dCIcWdDBV/nN0RL5gu1Uvb/TIkNCjwd8/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=txxZUVgK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59954606A31D;
	Mon,  7 Dec 2026 16:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59954606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=txxZUVgK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DE8001476;
	Mon,  7 Dec 2026 08:32:27 -0800 (PST)
Received: from [10.57.32.129] (unknown [10.57.32.129])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DFA283F632;
	Mon,  7 Dec 2026 08:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796661150; bh=1si1LIiqNM+WHZ/6KZGCpYMW58vrIjOQkmS1Y0r1haM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=txxZUVgK2Kcbi16uFXG2JYVqmCb4cot6Qf8OVKQ3itqfTkVi4fkTSyc+XHpieX1n/
	 eIaz08N+FPraW6nBBnIFehEb/6xL0Wm5B1VPxBJIyYRi9TMxHU6+P5JCui3KUoy4cA
	 zwVgA+e+x7U4zvrr7W2U4h3JsaFnlB8A1OVwWA6c=
Message-ID: <7fa7b843-9914-462d-8fdb-04c1784f12f6@arm.com>
Date: Mon, 7 Dec 2026 16:32:28 +0000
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
Subject: Re: [PATCH v6 04/11] KVM: arm64: CCA: Add basic infrastructure for
 creating a realm
To: sashiko-reviews@lists.linux.dev, kvm@vger.kernel.org,
 kvmarm@lists.linux.dev
Cc: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-5-steven.price@arm.com>
 <sashiko-outbox-249773@kernel.org>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <sashiko-outbox-249773@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 04/12/2026 12:15, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: missing GFP_KERNEL_ACCOUNT for realm->sro in
>   kvm_init_realm()
> --
> 
> commit c9247832a90b04b03d28464012e13d88047af6a2
> Author: Steven Price <steven.price@arm.com>
> 
> KVM: arm64: CCA: Add basic infrastructure for creating a realm
> 
> This commit adds skeleton realm creation and teardown helpers along with
> RMM IPA limit checking during stage-2 MMU initialization.
> 
>> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
>> new file mode 100644
>> index 0000000000000..6a8bff1d8d467
>> --- /dev/null
>> +++ b/arch/arm64/kvm/rmi.c
> 
> [ ... ]
> 
>> +int kvm_init_realm(struct kvm *kvm)
>> +{
>> +	struct realm *realm = &kvm->arch.realm;
>> +
>> +	realm->ia_bits = VTCR_EL2_IPA(kvm->arch.mmu.vtcr);
>> +	realm->start_level = 4 - VTCR_EL2_LVLS(kvm->arch.mmu.vtcr);
>> +	realm->sro = kmalloc_obj(*realm->sro);
>> +	if (!realm->sro)
>> +		return -ENOMEM;
> 
> [Severity: Low]
> Should realm->sro be allocated with GFP_KERNEL_ACCOUNT?
> 
> kmalloc_obj(*realm->sro) defaults to GFP_KERNEL, so each Realm VM's
> struct rmi_sro_state (over 2 KiB, backed by a 4 KiB slab object) bypasses
> the memcg accounting used by sibling per-VM allocations on the
> kvm_arch_init_vm() path, such as supported_cpus and pgt.
> 

Sashiko has a point - this isn't the only allocation like this, but I
think it's worth switching these to GFP_KERNEL_ACCOUNT.

Steve

