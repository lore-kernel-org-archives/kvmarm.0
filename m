Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723142;
	b=TjGJxwGn6g6M6za4t5lW57WJLq0rAG3bMu9KnNLDrMn4HZNhCtDWjRRxG+LgzFPZ9lZm
	 ZrMQeQ5K7vllMXR0nrhodwCZrIFj95Norr1SbFEohzDIWnLJ4twBd/gWsXWBP9KGGYhEN
	 jIvBNGl/ZEo4/Gwcg3q7YEo7IuTpymQHFaaUZVGmoq69OzQPTwwB4YtXNHraQmAURk9Zn
	 jJ/X/JnPiE/mZlcAb1xHsuzuQSt8UbRs7C/45BrVQP5DpsUYsuUda9oz0126Y1TAS+RZS
	 2lMIIei/Es8OjynAI4MmH0XDzpL6qCpz+3i4PNGfweiMKC8NhYGPa6dXBLzojrN5KAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723142;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1SYnW8/EATDifpiNT6B7GUJwexFeK1FlDeW/vG71ybU=;
	b=mkycpmnVkD3g2qEjygYA7MRf4QfaMA/gkqrAe7LmTOUGWY+/04gQ9iAeGHhLdYaiP155
	 sgAdGD0B+4di3F5SgSSet+pAfUjpF7YhELYZ9Cr8K/xTPSz2HrtrhpUXZd7IPEwMrNX43
	 ftNmcZnx6bYVBq6JeEwQyqdNt6cSWxIn7UJzK7oOdQpVCo2P9YHw/uSenlaoy9vrV71xv
	 QidVaWtHwjza/ThSgY/ITPg3XqtcS0YQaXxioP8/ifL76sRwwna3CD1J8jEwzQt1KSFNv
	 xFsfCiF+aUv8WDG4taPk3G5bESz0KyAV85COGGpKyOquVDx4xXv62XgIhzRGPbb4plQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e+xvisTz;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD6F4606A32D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 09:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD6F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e+xvisTz
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1F6AD1476;
	Tue,  8 Dec 2026 01:45:38 -0800 (PST)
Received: from [10.57.33.222] (unknown [10.57.33.222])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D78303F632;
	Tue,  8 Dec 2026 01:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796723140; bh=AYzcNdBTwXqw357gSSsrdwv0y8H4mki/21j67aca96U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=e+xvisTzwk4ZAUzGXCbsgp+Ko73bJKZg5CzPGfKa6a+0cvAIkX88G/MC8psEeWhyR
	 KLwQysXji508OOJNb408jQ1XCNJRO05zVW+omBhbkvUW10IN0DLRreOt58ZDLc9m1w
	 4Bn9tU19nlMG13whAwBK7jBZ7D5lkW+37amgCfpw=
Message-ID: <a941f486-f3cd-41a8-8d0d-fd532fe5ca5e@arm.com>
Date: Tue, 8 Dec 2026 09:45:37 +0000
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
Subject: Re: [PATCH v2 2/4] KVM: arm64: Remove AArch32 from the host's view of
 protected VMs
Content-Language: en-GB
To: Fuad Tabba <fuad.tabba@linux.dev>, Marc Zyngier <maz@kernel.org>,
 Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>,
 Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Vincent Donnefort <vdonnefort@google.com>, Fuad Tabba <tabba@google.com>,
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
 <20261208084618.2006915-3-fuad.tabba@linux.dev>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261208084618.2006915-3-fuad.tabba@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 08/12/2026 08:46, Fuad Tabba wrote:
> pKVM doesn't support AArch32 in protected guests, and EL2 computes the
> ID registers that a protected guest reads. The host's copy of the VM's
> ID_AA64PFR0_EL1 still advertises AArch32 at every exception level
> where the CPU has it. The VMM reads that copy, and the host reads the
> VM's features from it, so the host treats AArch32 as allowed for the
> VM.
> 
> For a protected VM, limit the EL0 to EL3 fields of the host's copy to
> AArch64 only. A write of AArch32 to those fields from userspace now
> fails with -EINVAL.
> 
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

> ---
>   arch/arm64/kvm/sys_regs.c | 11 +++++++++++
>   1 file changed, 11 insertions(+)
> 
> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index c7d91138a6d49..c0dcc91f98239 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c
> @@ -2162,6 +2162,17 @@ static u64 sanitise_id_aa64pfr0_el1(const struct kvm_vcpu *vcpu, u64 val)
>   
>   	val &= ~ID_AA64PFR0_EL1_RME_MASK;
>   
> +	/*
> +	 * EL2 runs a protected guest in AArch64 only, and the host reads
> +	 * this register to check if a VM has AArch32.
> +	 */
> +	if (vcpu_is_protected(vcpu)) {
> +		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL0, IMP);
> +		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL1, IMP);
> +		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL2, IMP);
> +		val = ID_REG_LIMIT_FIELD_ENUM(val, ID_AA64PFR0_EL1, EL3, IMP);


ID_AA64PFR0_EL1_ELx_IMP => 1 => Implemented, AArch64 only. So, this 
matches what we want to do:

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


> +	}
> +
>   	return val;
>   }
>   

