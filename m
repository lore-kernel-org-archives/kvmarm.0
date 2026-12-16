Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458871;
	b=1SLs+VESr/NrTHwv5xrV2AL0iwOJ7J9uSsXdDp/6VY14IXpZ+LGFs3cNZblPPMUA8d1B
	 4ECZBusFtgGGcFlPgmN3ZDQdw8tvFr1fyQjo+9bqKK9BMCQaXWv8DW0gLwEMNXpA4R0rw
	 E/d5YHlAWbB/4ojNTwurCLAti68TrB3JzFAbWk0dyaSha5BbkecgLT3pwV8OLC/zo+uLS
	 RP+kc2W1oMoNyJoLHJAf/ethxmYX8IoskPa1Bqvq9n8/Bgl+eoxdhLnQ5TwzwWJil3e33
	 vOL00pr82ct9C7m9cQOHNzCxFA7g6V4XN+Qc64lZJqkUEm8eIky6pCvV37dj/vj97fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458871;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UNbgyYFNdj5jgPTrgEv5iHldVPxHCTbQVR2DdNiyOiw=;
	b=bZbibaJXQARe0pnSJNFZ97ZqwP4le3es4wADH9JRD4zDDEF9tehAdJ+yS+dh3BYxcU/s
	 U9pU1/ImeGPDsyYmS8D0wP460A5nEcx3A0PBPHR6iX8NxcyQM9NTGFr+GnHVSDUdXNzaS
	 VCKbPvTvjd3G26uV0GveUKARWiwP5RtxQrwkTplfNW2/AEQPPy65VWYYHf2insjclpBIb
	 WcldGCD+G/OeSG+ON4rymLhKJcyR2EmDyRrWwe6TBOLPTMoVyFJX766TuLNORX5I6jMQu
	 rktzKbFsNIwE0RT4nktt9jUn1DW2RDdmCm8bxpl9i+CsRRyVi+rqhyjz8lp7orzFTbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QBX5Bd+b;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85B7E606A32D;
	Wed, 16 Dec 2026 22:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B7E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QBX5Bd+b
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 029301476;
	Wed, 16 Dec 2026 14:07:47 -0800 (PST)
Received: from [10.57.34.6] (unknown [10.57.34.6])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 482943F628;
	Wed, 16 Dec 2026 14:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797458869; bh=YXb5dN8JU6aBKPt2CBCwJWX2esJ7IRPUYkmPGlLI/ZQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=QBX5Bd+bvJFCmhlqH88v4+yjoWorFw03zNZoxSVikKOkZmjl14pYbyc8KxNxFEPXj
	 EAEUS5lwpy1DJxAYu4xGB7h0qxZCMQYXxwHER+rETUC9PpqlE/IcNvyW15sUhmGSwq
	 Rr7j43n6296N6R9mSJ4iNrgnNLoQio9Fr0Awry6c=
Message-ID: <8a8db10c-38e5-4b0b-9f73-7546b7d08fd7@arm.com>
Date: Wed, 16 Dec 2026 22:07:44 +0000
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
Subject: Re: [PATCH v8 01/12] KVM: arm64: Reject stage-2 access flag faults
 for protected VMs
Content-Language: en-GB
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
 kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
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
 Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Kohei Enju <enju.kohei@fujitsu.com>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-2-steven.price@arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261216161749.161009-2-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 16:17, Steven Price wrote:
> Protected VMs do not use stage-2 access flags. Reject an unexpected
> access flag fault before calling handle_access_fault(), which cannot
> make the mapping young for pKVM and would otherwise report the fault as
> handled.
> 
> This applies to both pKVM and CCA realms, so establish the common
> behavior before introducing realm stage-2 MMU operations.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


> ---
> New patch for v8
> ---
>   arch/arm64/kvm/mmu.c | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db7..0607ee9dc5d2 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2562,6 +2562,11 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>   	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>   
>   	if (esr_fsc_is_access_flag_fault(esr)) {
> +		/* Protected VMs have no stage-2 access flags. */
> +		if (WARN_ON_ONCE(kvm_vm_is_protected(kvm))) {
> +			ret = -EFAULT;
> +			goto out_unlock;
> +		}
>   		handle_access_fault(vcpu, fault_ipa);
>   		ret = 1;
>   		goto out_unlock;

