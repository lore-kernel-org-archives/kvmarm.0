Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586963;
	b=JoZWeAZMdb05y5aK2pgEF3mC3h8EbwqJjtv7sYhPLinDzSinwS1ynSm2vm5oaXGbksPM
	 BLY5tPbGyOii9+JBnhy7o/J2gYyf8yC5hPN+pxlN1YRDcpwIF601hyuZ/9/m+b/1Tz1I3
	 QT+/orKqKC0nUEqfw9+NpW4eKfL8btSw8wLPAcOXiNGcd0MExWSM1is9/Hgdpy8UExmn2
	 E2XvzZalyt/HsmXJdAI/YUgqLmvmAJJctOKPuYi1qmTBi6nTnx5Sx2MROyGHTR2RXgnfE
	 yPFKfYn5DxJR1nVPv6W2DnjDndZ3wdkFv4lmWC+o3r8wE6JIoDq9B9Z4CBxrFu3jVDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586963;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6CW5kV1Ou8yGTMRI/RhFCdu7bKHuUhyH6XVGHUW8UJ8=;
	b=sH8aUJmkdXH79P70fhiDhQhPI8L2HR3I2BDcC+IDGijK9TsveQzcJvkwC8pghX6chPcm
	 aRY1QLacWgbunoifGSJkkknKF4mKwB4JOrGQLAuh9FRvnPwisAopHfRaHyHJwF41dbd2H
	 G1etI6jMpa3bw50F0P330OXye+io+BgrBfzhBwDrQy+9d99r73LoBJ1VGUSuS0H4mom5h
	 JSHp7Gv5yMdEayiHc0xjOquBChczTrc3RQ9aAtAPNxuDm+iqGf2QjA0KmnpCPv+Vgfd1j
	 e7BzofOd3FV0nipyiUANXoj/r0468zZ8zIIq0JrRfaf87fQvzrKi5GOwJlIBog47QIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TutTIhu7;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33FE3606A32D
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 09:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FE3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TutTIhu7
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D877E143D;
	Fri, 18 Dec 2026 01:42:39 -0800 (PST)
Received: from [10.57.32.195] (unknown [10.57.32.195])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 21FE03F632;
	Fri, 18 Dec 2026 01:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797586962; bh=JGuFKjErKZMaCtudgwyyZP18W7YY9Bt/W+ILzPELalY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=TutTIhu7milIEF6rAgzqYdFstKCr/PqF78ry9bkF9E09QKPBcQ3mQ6UQyNCKYKVtc
	 GZ8XbdInsHBL75qnLLHCPjLoRxfHsLq6ORNWPOvD1LfwnYgqW9aywrOO+fHdco9Clu
	 D6TxSrlY2OI7N95VAqSxb47OdFENWg50kwVmZIvc=
Message-ID: <e44d2969-e0f7-417c-9508-34d7143011d1@arm.com>
Date: Fri, 18 Dec 2026 09:42:39 +0000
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
Subject: Re: [PATCH 01/11] KVM: arm64: Freeze counter count after first run
Content-Language: en-GB
To: Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev
Cc: Marc Zyngier <maz@kernel.org>, Joey Gouly <joey.gouly@arm.com>,
 Zenghui Yu <yuzenghui@huawei.com>, Wei-Lin Chang <weilin.chang@arm.com>,
 Steffen Eiden <seiden@linux.ibm.com>, Fuad Tabba <fuad.tabba@linux.dev>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
References: <20261218084411.1798759-1-oupton@kernel.org>
 <20261218084411.1798759-2-oupton@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261218084411.1798759-2-oupton@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 08:44, Oliver Upton wrote:
> From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> 
> PMU configuration is VM-scoped, but SET_NR_COUNTERS can be issued
> through any vCPU. Checking only whether that vCPU's PMU has been
> initialized allows userspace to change the counter count through an idle
> sibling after another vCPU has run.
> 
> Reject the attribute once any vCPU has run. This keeps the VM-wide
> implemented counter mask and the PMCR_EL0.N value stable after guest
> execution begins.
> 
> Fixes: b7628c797376 ("KVM: arm64: Allow userspace to limit the number of PMU counters for EL2 VMs")
> Signed-off-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
> Signed-off-by: Oliver Upton <oupton@kernel.org>


> ---
>   arch/arm64/kvm/pmu-emul.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
> index 388a6244e7b2..98cf3f72f60c 100644
> --- a/arch/arm64/kvm/pmu-emul.c
> +++ b/arch/arm64/kvm/pmu-emul.c
> @@ -1133,6 +1133,9 @@ static int kvm_arm_pmu_v3_set_nr_counters(struct kvm_vcpu *vcpu, unsigned int n)
>   {
>   	struct kvm *kvm = vcpu->kvm;
>   
> +	if (kvm_vm_has_ran_once(kvm))
> +		return -EBUSY;
> +
>   	if (!kvm->arch.arm_pmu)
>   		return -EINVAL;

Should we reorder the conditions ? A VM without PMU should observe 
-EINVAL first ?

Otherwise

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>





