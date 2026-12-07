Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632029;
	b=VBfy9fDDDYyIirvtlE99wUB4ue4uzSnFGJThpHKMD5IxTtkOjcOeczTNRq4sKPfv/MtF
	 IpnXcf9NyCPHZKh7pvrPZna2zFXnlsPU6S0svjg5602XIUT1YVC/qiwrhkUbXhivLpde+
	 KMJOGD3qKZ2p9kLCBIlVmaSkB4HqcmfhaN4GxG543rtW94CNFhLU1X4K0PW5w4DOcknw2
	 HxTT7R/E9hVELW2FYSdxO7eZnn1iBWPbgekHU/1kIucSORrRoYPPHY3wVUtJZzLiNKIkI
	 6bsH7iZPcqNKPHckB//yt1ev8uBN7LQiq4Mmo/fPZJVBPOKMdrqgfzvX454S/AIatHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sLDFk8k8Sbgg9NycIEi1u+QK84vyjKMAnIS0VJDVv0k=;
	b=EsryLKpybbcskoJ0rhi7eOra4H/6DV5AgTfEyyFdM/DO5wrqXedY7OU++sY4JELn3lOi
	 vTokwjeZTXNY57mSq31f3vN1C8S/B13qU3HiITXQNHWH/IU8X92dYmEnHkFVX0qMFguyc
	 AZCi5fqdYNWYZ/lRoLrdNFVlOi1zeVZFZpwStS57510M6/W91b33euyGFbvRK7LkwbsTq
	 vIUbNqmBqk52OSc9jDdyHMVNKfPxWvCBmruYpCBdk8KXhCAoIytisBCi/N/zesRzjW4fa
	 mfzQeTUS8ZtS63leiflXnkPTL907ArcG6t+PEmhrCMb9bMVrcis0oSH11mfGVfIekfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qaMPVOoo;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BF9606A31D
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 08:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qaMPVOoo
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770HuK1501077;
	Mon, 7 Dec 2026 08:26:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=sLDFk8k8Sbgg9NycIEi1u+QK84vyjK
	MAnIS0VJDVv0k=; b=qaMPVOooz/xsv1M1zFmFDR2OcZ/cCuAchdotsg8UmVtxj7
	2n+FcBcsDOkqvkie1famMGhUCti+WwE56kykxrYHxTTFNlP/5RzHSh2+MTFIk4tV
	AcG0anXpUDjG+vgOv94jxjdw6CCAh5MpMaUfPvNrH90a4jCq1ltrDA2TRe/gJw/d
	9HkdX7ymP2WfYTS93ONeWQSIOnTsh+bqOUwYY//hpjsdRzsYUGREBUyVrSovhOKm
	DhLo35FlPD+zEWohsQwGArlniUEwDBn4S+0s/eoaGf/pFplgi7jQNn39Or/0xcN6
	GjU2BQy7zjyt0bePnH8pOfhLUMWLlnz3CrW7yCDQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3qsm9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:26:49 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nRMD2150037;
	Mon, 7 Dec 2026 08:26:48 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxm259-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:26:48 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B78QlBv21955130
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 08:26:48 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C797358071;
	Mon,  7 Dec 2026 08:26:47 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3AE5E5805A;
	Mon,  7 Dec 2026 08:26:41 +0000 (GMT)
Received: from osiris (unknown [9.68.29.29])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 08:26:40 +0000 (GMT)
Date: Mon, 7 Dec 2026 09:25:27 +0100
From: Steffen Eiden <seiden@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Oliver Upton <oupton@kernel.org>,
        Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Marcelo Tosatti <mtosatti@redhat.com>,
        Rusty Russell <rusty@rustcorp.com.au>,
        James Morse <james.morse@arm.com>, Eric Auger <eric.auger@redhat.com>,
        Sebastian Ott <sebott@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
        Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>,
        Karthik Bhargavan <karthik@pereq.eu>,
        =?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
        linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 3/9] KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1
 when resetting a vcpu
Message-ID: <20261207082527.20120-B-seiden@linux.ibm.com>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
 <20261204-double_exception_v4-v4-3-523921511673@pereq.eu>
 <86mrqiwryq.wl-maz@kernel.org>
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
In-Reply-To: <86mrqiwryq.wl-maz@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX5Js+Ky4oMtso
 ahpJj+MoFJuyM+DKtgLI+NtN1e/aD2/NY7AINZwU6ldYEp/qeZKa1LV2JSBZoltiGNg1ZpoWChc
 IbHgQ/LtGndGwim9oyf1R5qIm2Lg4+4JCdeICBok+6c6jguLMIaAKcmyok+53LgsHqzO3p/WCnp
 irOgoGHv4QKvFMXtCoKCtEOb1ylyly+XQKdDiB+7HS2sFMEBmOO5DLzn0hbN2XXTVSyezIlC46t
 7hWcv6PsPHkczj28ww4Vic1qCb2AvM5ylKPySh3SPTczjL/2wLCnPpjVryHbyO2CMm7RWqe3uM6
 NavfH92FhYbVAriN0naYIO9lQ2u8izw9zApsa9vRYXhl8IMYNfpLLkj6Bfx15CHyYAu5QIx5+tO
 wvSQ8bcBFR1zx3jtm4ZCzTzRMYTOoXDUgRM6o/uS8d0B4Nh//01WGbjm/0HpkJF5Sb74cN1Ybs/
 5QupRcguU6ozU8KhfXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX9KUrkxLHgXTL
 cK1nuWc7UnZTZbRGKPVmqOMPBxfC1FM8yCXJWGW4bkLztVVWFhdvf1wmhpPVY1eQe9HYnEuFaOe
 qvxM4KJOVx6lapLBRI9gOU84GTcr/gI=
X-Proofpoint-GUID: wWlRDNwELJcBX6njD1NL-MHLpNwuMBM_
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b166dca cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=9T-HPDOZAAAA:8
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=wM18ePvb0p9YPsoSFzIA:9 a=CjuIK1q_8ugA:10
 a=PONNgiUjRR_v8ZwuZ4b9:22
X-Proofpoint-ORIG-GUID: mJlelRVPogjMAfqnUZVh6RQw8hVqBEDQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On Sun, Dec 06, 2026 at 11:47:57AM +0000, Marc Zyngier wrote:
> On Fri, 04 Dec 2026 08:48:07 +0000,
> Dan Carpenter <dan@pereq.eu> wrote:
> > 
> > Resetting a vcpu keeps the old values of SP_EL1, ELR_EL1 and SPSR_EL1.
> > Commit e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
> > changed the reset to only clear the general purpose registers, SP, PC
> > and PSTATE, and later commits moved these three registers to the system
> > register array without a reset value.  Commit 85d703746154 ("KVM: arm64:
> > Fully zero the vcpu state on reset") fixed the FP registers and the
> > 32-bit SPSRs the same commit missed, but not these three.
> > 
> > The impact is that the guest that boots next can read the previous
> > kernel's stack pointer and exception return address.  KVM_GET_ONE_REG
> > also returns the old values to userspace, and a rebooted VM doesn't
> > start in the same state as a new one.
> > 
> > Zero them in kvm_reset_vcpu_core(), which pkvm_reset_vcpu() also uses
> > when a protected vcpu is turned on with PSCI CPU_ON.
> > 
> > Fixes: e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
> > Fixes: 9d4ec80be2eb ("KVM: arm64: Handle PSCI calls for protected VMs at EL2")
> > Cc: stable@vger.kernel.org
> > Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
> > Signed-off-by: Dan Carpenter <dan@pereq.eu>
> > ---
> > v4: Drop the "NULL on s390" comment (Steffen Eiden)
> > v3: Suzuki K Poulose pointed out this should be done in
> >     kvm_reset_vcpu_core() instead of kvm_reset_vcpu().
> > v2: new patch
> > ---
> >  arch/arm64/include/asm/kvm_emulate.h | 7 +++++++
> >  1 file changed, 7 insertions(+)
> > 
> > diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
> > index 2d7c82cfb8a4..b66689818515 100644
> > --- a/arch/arm64/include/asm/kvm_emulate.h
> > +++ b/arch/arm64/include/asm/kvm_emulate.h
> > @@ -777,6 +777,8 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
> >  /* Reset a vcpu's core registers. */
> >  static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
> >  {
> > +	u64 *elr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);
> > +	u64 *spsr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
> >  	u32 pstate;
> >  
> >  	if (vcpu_el1_is_32bit(vcpu))
> > @@ -790,6 +792,11 @@ static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
> >  	memset(vcpu_gp_regs(vcpu), 0, sizeof(vcpu_gp_regs(vcpu)));
> >  	*vcpu_pc(vcpu) = 0;
> >  	*vcpu_sp_el0(vcpu) = 0;
> > +	*vcpu_sp_el1(vcpu) = 0;
> > +	if (elr_el1)
> > +		*elr_el1 = 0;
> > +	if (spsr_el1)
> > +		*spsr_el1 = 0;
> 
> I don't think we should be concerned with checking for NULL at all.
> ELR_EL1 and SPSR_EL1 must exist, always, and if that is an issue for
> S390, that's where it needs to be fixed.
> 
> I'll drop that when applying the fixes.

It will break executing s390 on 7.4 but not on 7.5, but not break
building. Those two registers are introduced on s390 side with the
sysreg series coming with 7.5.

But TBH there will be no sane person running only the basic support
anyways. I can try to come up with a hack for 7.4 but I am not sure if
that is worth it if we overwrite this hack with the sysreg series for
7.5 anyways.

	Steffen

> 
> Thanks,
> 
> 	M.
> 
> -- 
> Without deviation from the norm, progress is not possible.
