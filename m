Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045853;
	b=4BWu7kEXjEjLtdJALPMHRwzWjlEgt6koOiKYU/aAo3xFUhy1zLGO9DpkObn3GY10PUiv
	 8HxlGqfn5st5V0kLOYMj6gIHm5y5W0y8MB/j4C/bKBdphweNQJJkdvzRJ5VQnI2g8ERpp
	 cySl/0/oNHhZdmMN2b7+a79nmGw+Uwprz6zfA+jTwahb+wIA6X0lweVRit619aksxa41w
	 00xs25zcNRvnYNQy9oWGI3m6+UEQirZaRXAue403HxaFD2cH3P3cr9ibj9uEXX+x7EXTC
	 efeiERAhPxIGyiYq2SEOq5sSNno+0KYBRKS53FkW0svg1ICDGr9NGnyCx7SzfwKfpNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xMSgv20iyGsPNWGnSYabuIyEUyZC0zLyTPulrDEPK5I=;
	b=2busnRkdke/EAdaUQxR3oX35FZcTljSj+Ef1M9x9asEUC6062jiWPABSmIK8zz0Xi4NG
	 tiOcygDVirSScWQ8tDN0BDjYeIyplCMqXndZu9rvSbcGGscsq7eoYz77xCB0kXz8Wg1to
	 GSB6ZarE3dwdFom777Bv3Pxkh4Op7y83pWtnYyvGALqVw0TcdLJvGXKiLgUSRIgQ5JGP9
	 JxQzsHNUizuHViHNjcUJAHeoy02Nzj+NBXiupjyCrPtSQfjdjRKTaYs32MyBnuQXk/0Q3
	 Aj+saL7FJ4iEZCSlXjmen5THrZVOwZBOxkp+0UOstl7t7JerQ9yd8WB56D//hM3i49A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HvVVr9d+;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC89D606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 13:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC89D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HvVVr9d+
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUDYmKS2018973;
	Mon, 30 Nov 2026 13:36:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=xMSgv20iyGsPNWGnSYabuIyEUyZC0z
	LyTPulrDEPK5I=; b=HvVVr9d+zZEpWmpN+ua/Mb0wxZZ7oMa/zn2YWRaerp1wVm
	eZqUPp8+FsnW6gdlpQulqGNxvzMEms7iQGFcOLoKc85KlLaAT+o3oSZ8+9Z8uz6c
	CanMosJkZ5ymweSQMTukppyyw0UU5G2kOhsldKA4PZeKNNv2KfYfPidnbhw2uuow
	6t0BmzaoaI9Zi3N+WujsWJ3iYdrAF7W3Rp61Hpi4vuu17ydkShBLRn3HfNgslapU
	mY60LJOXXsyj6qBdVHwGu7kEm01hCrfHr71V0zLrOe0Aj6GW+fOcrLvf/prtmi1u
	bjwfesFXrblVeppAjIqqaS8lJq7auJzZf9RP/uxQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchfq5d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 13:36:56 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUDJXUh3530555;
	Mon, 30 Nov 2026 13:36:55 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nvd5ac-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 13:36:55 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUDareC45154596
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 13:36:53 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 489BF2004B;
	Mon, 30 Nov 2026 13:36:53 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8683A20040;
	Mon, 30 Nov 2026 13:36:52 +0000 (GMT)
Received: from osiris (unknown [9.111.45.38])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 30 Nov 2026 13:36:52 +0000 (GMT)
Date: Mon, 30 Nov 2026 14:36:51 +0100
From: Steffen Eiden <seiden@linux.ibm.com>
To: Dan Carpenter <dan@pereq.eu>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
        Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Rusty Russell <rusty@rustcorp.com.au>,
        Marcelo Tosatti <mtosatti@redhat.com>,
        James Morse <james.morse@arm.com>, Sebastian Ott <sebott@redhat.com>,
        Eric Auger <eric.auger@redhat.com>,
        Paolo Bonzini <pbonzini@redhat.com>,
        Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>,
        Karthik Bhargavan <karthik@pereq.eu>,
        =?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
        linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 3/9] KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1
 when resetting a vcpu
Message-ID: <20261130133651.20600-A-seiden@linux.ibm.com>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
 <20261130-double_exception_v3-v3-3-864856664b26@pereq.eu>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-double_exception_v3-v3-3-864856664b26@pereq.eu>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX80MUzUowDjHe
 LZ71+CEEcemlR9I3y/VjqHQpAIM1YGAdZncDArmQPWya2qpaXbTFaWJtcug05mAcYQCDv4QIYxh
 3BiFS9nz5/U31h0KnkAlRQMpkdtXPzXnO4Xk+RUHMg9mqEnbETww5x0lBMuS6Qp7Wpfv0Lvqs+b
 V1S606Gkjg+AMw0PrWY8QoPZZ5J0krYvujoNBJd98F4l6aSf6t7+rKar+s9Gz+zbolP1bNXq4XA
 rwKa0xIrDY2F+budK5yJARcWZk08+rW7m77S8wCndxzhCGlGNiqVw5HYnoeu0ZoxElqb48yZHjQ
 ZKDeaTZVJoJUZ4WI+stNwEAkxjYaYOCBWlFPNmqkWcTb20cKtmI7ic5n3BlfwJs96YWIMOo2CTs
 T50kfXmofWyJsWumhhCtCje3O7Wvn6p2M3y0tUbp7g+KF72h4v69S7D0AsKnLHA8f+PzdBCIBmz
 rVy3sqLDg+ECtetbbbg==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0d7bf8 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=9T-HPDOZAAAA:8 a=VnNF1IyMAAAA:8 a=Y_BKMlB-fZUQ_cezbhMA:9 a=CjuIK1q_8ugA:10
 a=PONNgiUjRR_v8ZwuZ4b9:22
X-Proofpoint-ORIG-GUID: zFp-XZuYBSfCNuuNdSlYbtMfeLuGdjZD
X-Proofpoint-GUID: Z3zduYZApmYDD_96lR0stCW29YHQgZaz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1NCBTYWx0ZWRfX7oOkvGhNl6NW
 +kyqX5nJGgpJzBP7yGOXJT0xZGPJ3GaU0ioJfG4dYZtcZQ1npvzcvum6olLuPlA54RBOX1fjpvU
 zL45cTF8GhFAYGE9AcSYL07HLdE74ns=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1011
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300054

On Mon, Nov 30, 2026 at 11:48:15AM +0300, Dan Carpenter wrote:
> Resetting a vcpu keeps the old values of SP_EL1, ELR_EL1 and SPSR_EL1.
> Commit e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
> changed the reset to only clear the general purpose registers, SP, PC
> and PSTATE, and later commits moved these three registers to the system
> register array without a reset value.  Commit 85d703746154 ("KVM: arm64:
> Fully zero the vcpu state on reset") fixed the FP registers and the
> 32-bit SPSRs the same commit missed, but not these three.
> 
> The impact is that the guest that boots next can read the previous
> kernel's stack pointer and exception return address.  KVM_GET_ONE_REG
> also returns the old values to userspace, and a rebooted VM doesn't
> start in the same state as a new one.
> 
> Zero them in kvm_reset_vcpu_core(), which pkvm_reset_vcpu() also uses
> when a protected vcpu is turned on with PSCI CPU_ON.
> 
> Fixes: e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
> Fixes: 9d4ec80be2eb ("KVM: arm64: Handle PSCI calls for protected VMs at EL2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dan Carpenter <dan@pereq.eu>

Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
> ---
> v3: Suzuki K Poulose pointed out this should be done in
>     kvm_reset_vcpu_core() instead of kvm_reset_vcpu().
> v2: new patch
> ---
>  arch/arm64/include/asm/kvm_emulate.h | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
> index 2d7c82cfb8a4..a40f434b64f0 100644
> --- a/arch/arm64/include/asm/kvm_emulate.h
> +++ b/arch/arm64/include/asm/kvm_emulate.h
> @@ -777,6 +777,9 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
>  /* Reset a vcpu's core registers. */
>  static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
>  {
> +	/* NULL on s390 */

You can drop this comment. This will be wrong in the near future.

> +	u64 *elr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);
> +	u64 *spsr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
>  	u32 pstate;
>  
>  	if (vcpu_el1_is_32bit(vcpu))
> @@ -790,6 +793,11 @@ static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
>  	memset(vcpu_gp_regs(vcpu), 0, sizeof(vcpu_gp_regs(vcpu)));
>  	*vcpu_pc(vcpu) = 0;
>  	*vcpu_sp_el0(vcpu) = 0;
> +	*vcpu_sp_el1(vcpu) = 0;
> +	if (elr_el1)
> +		*elr_el1 = 0;
> +	if (spsr_el1)
> +		*spsr_el1 = 0;
>  	kvm_reset_fpsimd(vcpu);
>  	vcpu->arch.ctxt.spsr_abt = 0;
>  	vcpu->arch.ctxt.spsr_und = 0;
> 
> -- 
> 2.53.0
>
	Steffen

