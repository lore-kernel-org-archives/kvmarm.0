Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593526;
	b=dgV3lHFAKBkrwWCNJa5p3dY+TJJ3DgsjaT2bn//ZYJ5JMGr0vxW9bDyWJ6K1Kut0Kqct
	 A/apdsxXp6V6OLljh5rHnwCnNDwVOPH959TxvWt25DaNYUwCV4gslFFknI5xR8RoLfJYK
	 DX1sXjGaBHWoJVLXoWtZ1+r5N/IHnXTgRtAO5wR194KxMTg9TyzKpzqM3Agt7ta239ejg
	 MCAIJEBW9Vk2XKuLRPksS/CiomKz3kEmrZ5594fva8i7t0g4fbA7Zs9lHwsb8uGx5EMky
	 aWh7VBvVr+VLAo11FhJYoWANLFW28jelPw1pqsMgunZPKoN13dUnsIMg2ol6hMTqalg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593526;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZdWL41/PtQj/DEhPh1PhuCD06he5uyYcZqorvv1XSLo=;
	b=fNatq7AsI7nTWrLWEpHdZopkQAjdlyhD9ew3/FOfpC+9P38X5Gim0QFpIUoytCWzXpRX
	 GPFqvAugHAm6qv3HQOV5+vMHWqyFfD1GrSijevlFKZOGYzCd/0cSje1yIktH+5xUGweYQ
	 20/1s0463C4TpIljrjprLYJKbMBhsOQwSJOhXzsiKDYo4cw80Wn/wjQCCyfslWPfSvLjl
	 2CnQW+6q2lafYTlsS2rXgVHzs3KByoZHQnmEpoCvJojTuAi3TErOzGkG6u6wf9g4vLI8T
	 eR1K20TtdEff9k+2rKx3wfNBdnYHIN/rubuOo+/H1V6y/O08KUeD/+BWal5H3zABCsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PxQ1nvnU;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5EE84606A331
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 11:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE84606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PxQ1nvnU
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0BD711476;
	Fri, 18 Dec 2026 03:32:03 -0800 (PST)
Received: from [10.57.32.195] (unknown [10.57.32.195])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6B64F3F632;
	Fri, 18 Dec 2026 03:32:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797593525; bh=R2kVugwtdc9ZQjhmbNWvTXC3d9uyy19M3qvEUvLbVqg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=PxQ1nvnUJ52JZUW22eNY7lpsN/7WsaHyd9zZ6X3/KVv3c01NGZlkVZlLkNZW8NP8C
	 BTzHbOAfxEqs8eulj8JLIUagR9UWHa5LH3o4F3Fr4omxadGclck7rRXrl0JbhbgsW+
	 BdQZNRaPEwGv7xRm0/R5vViPpJ3umvecq1mRK3wQ=
Message-ID: <035ca6ba-88b2-4e94-ade4-8b2e64dd6f77@arm.com>
Date: Fri, 18 Dec 2026 11:32:02 +0000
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
Subject: Re: [PATCH 04/11] KVM: arm64: PMU: Preserve EL2 bitmap state during
 migration
Content-Language: en-GB
To: Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev
Cc: Marc Zyngier <maz@kernel.org>, Joey Gouly <joey.gouly@arm.com>,
 Zenghui Yu <yuzenghui@huawei.com>, Wei-Lin Chang <weilin.chang@arm.com>,
 Steffen Eiden <seiden@linux.ibm.com>, Fuad Tabba <fuad.tabba@linux.dev>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
References: <20261218084411.1798759-1-oupton@kernel.org>
 <20261218084411.1798759-5-oupton@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261218084411.1798759-5-oupton@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 08:44, Oliver Upton wrote:
> From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> 
> KVM_GET_ONE_REG and KVM_SET_ONE_REG transfer raw vCPU state for
> migration. Masking PMU bitmap registers with counters accessible at the
> current EL drops EL2-reserved bits when the vCPU is stopped in EL1 or
> EL0.
> 
> Use the implemented counter mask for these userspace accesses so the
> complete bitmap state survives migration. Guest register accesses
> continue to use the accessible counter mask.
> 
> Fixes: 9a1c58cfefb0 ("KVM: arm64: nv: Adjust range of accessible PMCs according to HPMN")
> Closes: https://sashiko.dev/#/patchset/20260720-hybrid-v9-0-2b713ca1b5dc@rsg.ci.i.u-tokyo.ac.jp?part=5
> Signed-off-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> Signed-off-by: Oliver Upton <oupton@kernel.org>

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


> ---
>   arch/arm64/kvm/sys_regs.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index b215a998ea42..e8fa577961b5 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c
> @@ -1335,7 +1335,7 @@ static bool access_pmu_evtyper(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
>   
>   static int set_pmreg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r, u64 val)
>   {
> -	u64 mask = kvm_pmu_accessible_counter_mask(vcpu);
> +	u64 mask = kvm_pmu_implemented_counter_mask(vcpu);
>   
>   	__vcpu_assign_sys_reg(vcpu, r->reg, val & mask);
>   	kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
> @@ -1345,7 +1345,7 @@ static int set_pmreg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r, u64 va
>   
>   static int get_pmreg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r, u64 *val)
>   {
> -	u64 mask = kvm_pmu_accessible_counter_mask(vcpu);
> +	u64 mask = kvm_pmu_implemented_counter_mask(vcpu);
>   
>   	*val = __vcpu_sys_reg(vcpu, r->reg) & mask;
>   	return 0;

