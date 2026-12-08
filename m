Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741753;
	b=ds3X2pWDlGfDJ9hnKxqDX/3e0mtWr764oiHFBpvsVsllePLP04Mh/hAQlhgSeOlAvC3s
	 69zkLmnjpP5bqSP7TnMTS+ngVcysbMe26Qo1Oj4IDj+kw2tydDriUlu1CPqkEiU+PI5vy
	 l1sBinlRYVsHHOR/E59oYcurBVPU2mu28ykPebvTk9IYaVFG44DcS2kueGySo/Q51Qwdj
	 ERl03Iv9S1xXga8mv7jmzn5W/mLjSASFkM2XArSfOeD9NS3adT6NRMRFAK8vwgYhpgGgy
	 Ndudo4oUd8w4pWVzyCBB7dEDk7PinNcbAbEDdmNukRdpl0VqSiv1WTaEgrfXh/tDwHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741753;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U8aYzGvtr7VjnATznqH9sHA8Uhy28Apqjbvwp4iwOjI=;
	b=z/+9Gw/5nmSq8vbiad6USLQ/+3rYtBfCPeErM0XkJLY3GpVJtsVtzR4de87vqTQe5wqG
	 SlyvtPeXkeSvcB1htR1TKyQ2fxMMJuAdGu3DqRg1EqRCwrjFv7yLi2/NhzjE+VlgHJncP
	 tbwSX9xiQeued6DfPR4vOoSTma4M7zDZapybHWeqJRHUQmTM1L7F34Cc3sGlA/sgcbdDB
	 foOP0hXsucbBWsBkBigqe5lUD2DVB1Anz0eY67uh3/269mlW8KW4Gk5t7cRRngJnjsYbw
	 MHUxbvSVyZAJNcOSmKWw9n2p99nIDOqp98MPVMCcOCbcKs+qs1xni711a5j60Q7kySg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Axg342fH;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BF2606A336
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 14:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9BF2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Axg342fH
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUFvU996656;
	Tue, 8 Dec 2026 14:55:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=U8aYzGvtr7VjnATznqH9sHA8Uhy28A
	pqjbvwp4iwOjI=; b=Axg342fHeJQiFw7VaGyT82MNUx0gChWfLy2hRhNJlzL4r/
	hfKuWAn8EfqAsa6HmrHSc7KsLEe9Rcegqjwt6Cwhb3SEsWatve6rFIOpCiyc/QxA
	LzQc+eXNH/PNXV1mFhq3vUFTGcsXSbyD3C0tpnEAePbmXMIIP4XkpGrV8vj0l0Dw
	bMIs4qoHg8FpgUBvSnLF6jMtyA0zCp9qyZ835Hxrz2bDd91Fi4GsbuAX1FXxpbIw
	wTjOW+9LoBgMS6kRNYfd9jaGH8ORe+T6jMIQ9cidViwXLV5Ka8bF/gaUtwyMXyZj
	C5LN/KV9LLhxdctO7zWRBSstILoU8SmHwavkdGag==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca436pne-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:55:14 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnRFP1512429;
	Tue, 8 Dec 2026 14:55:13 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee2817k2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:55:13 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8EtC7F3736204
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 14:55:12 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8931D5805F;
	Tue,  8 Dec 2026 14:55:12 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 98B9C5805C;
	Tue,  8 Dec 2026 14:55:06 +0000 (GMT)
Received: from osiris (unknown [9.68.29.29])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 14:55:06 +0000 (GMT)
Date: Tue, 8 Dec 2026 15:54:53 +0100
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
Message-ID: <20261208145453.298949-A-seiden@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MCBTYWx0ZWRfX6wXVYoyYD2Zu
 2rY1nUNGTo6nlvgqqJ7Io6fCNCXYKw0eQ/r0OlW8/SkpzcNYBOKsrjut0+Kip9nsoNRd5dlIFjb
 ZyEsGG3KkHIklEtNQJ+I5GQMy8xvHapVGH4g1NP3pUr7wNPHbIZBP7k5Eezo5e+L1Ng4Bc4Ow0Z
 T7+bjT0cJ/qgRWYQ1nJpBQe0OlzFUK5d6kFaIgYu/QnXwOE25ePJmipICbUddF5ZSIBgrtE3Sxg
 ndzGQWBTDJ5lTTO3NUxn6hcwottvY2n0iwHNBkMmvQ69G9e+k+vqDnDfUSEFrTFU9yc5uEfXL9N
 Y74V7EQfRlA27IwVifeHE+Y+Ywp6A9EGguXqZvgH9vD2fnw+UnAeXthjApGaxiX+vUswm5gZAPv
 Pf6F1ywUvGTRXgt1P2EcTKO6t7nGbNRhHlSi9996D9WLMahnjFTToCiZfG9L6pPTMwL0l3U4oHZ
 GW7Y5cqDHUuh4JPmG9w==
X-Proofpoint-GUID: Z8sdqLkGECtW40m0gSTvlVV5tuaEsHX4
X-Proofpoint-ORIG-GUID: uNnZpdR5mZ1bWaQYmBMp1zwuC7iDkGeG
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b181a52 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=9T-HPDOZAAAA:8 a=wM18ePvb0p9YPsoSFzIA:9 a=CjuIK1q_8ugA:10
 a=PONNgiUjRR_v8ZwuZ4b9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MCBTYWx0ZWRfXzcmU1D7vNICP
 74IhwiwmufmsB3OcgCNqgb1mpDRpkar7zrueWDH88ZP14CXIpw1eybb0VRKMD1vq+z9RSOEvlrr
 KNpmwXQCmyKzimXRCPiLwEm6S/Q0E58=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080050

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
>

If you apply these fixes for 7.4 please be so kind, also pick
https://lore.kernel.org/all/20261207-ctxt_fix-v1-1-4d72aad0c127@linux.ibm.com
which is the mitigation on the s390 side for the unconditional
dereference.

If this fix is queued for 7.5 no mitigation for s390 is required and we
can ignore Andreas' fix-up as the sysreg series adds the proper
implementation for __ctxt_sys_reg anyways.

Thank you.

	Steffen.

