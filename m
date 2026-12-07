Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648684;
	b=qgWEFbrZFKJzU2iA5KIdfwScIK95Odv/uIUuylHj9ZZmlcRlDBPuec9EP6XtdL00UC+H
	 7EPWMELb16Lj9Gg7Jikt6eS98Ch+h2R0wCcsg5GmQNzR9rQ65wx5wI/erGzunag5AT1eO
	 k8gapUBjYb4tSJJo8eR9D/1Jfu5ODo1LYweW7ZB3FrC0ecK6IRjdpZbwfkwxg9Ul8u9UZ
	 8iEuzEySAgLirKMEjhBqo1YMu2Che1tUmI19qYPaY/a4tsqNuEwdb7YyqNtCsjpLmTQqE
	 XXEqU4urNjvfR1J0tkb4idzlHCYLublD0hr+Vhhi7DVchpdRcnocE2JrqzmuBUE08ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hxy1LCXRWRQcK0BsckNN9IDvSl196DvIqMs3VGtmASU=;
	b=VXdZ4yv0v8TJWfoWArnVv+AfkespYVessngHB1ar2IU4C7wNU8PhwPeURP6mMAmfWB7w
	 hINRrx9h7ImB5O0jhd1ZndQ5KJzg2M4cgoE5zYQbvEKF485HLe0ZgQIkW79VxxOc8TSMh
	 aSOifg1mK3xXlDoAqdW6nTLkVH3sJp9c+0IYkGbdP4t6RP8pkhfSw05YQj5FhyZWbHQrk
	 3RG7AAvJPDVk0JyBCXnVrcxFDHjqxYB4kpdLhqruKzg1Ngdi7U9Dle7fyFlcvz9O6zpMH
	 pR1jYKytcapVmjrgxi4uGEkMQSxKMj5hgLIDg5lJk6wAwHPKwteIJUjKNL/JHaN0bPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CyOlQDdo;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E3B606A31D
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 13:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CyOlQDdo
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUXm31924811;
	Mon, 7 Dec 2026 13:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=hxy1LCXRWRQcK0BsckNN9IDvSl196D
	vIqMs3VGtmASU=; b=CyOlQDdo0DQqkwuA0n8nS0S7H1NKHrjOy00PGJNh32x5kH
	/DX8B/jt5b95onrjMR+ZhoMuLN2UQMMrwtv3sYauvqMM7l9cjRAj4cCmioIksjrn
	LLM6a3DtT9taoxRHyvPvQyWsNosDDSHOLjq/Uuqwa7xyxXyAQLoJFlp91PzzYWqY
	qSLiSQgm36AZywWmtbp086FZcC/DTfikE1dRUAzbspa6nVGbZHu8J7SHJpixCeKI
	G2T44i2A+lr72RGwlqbVWrjJ5aXQlfrRmU6yNNS+6cy04O+0Gq19jNUHHAVpKXxj
	q6d0x3BLX61b5KYyIYXCjoxZOxgK5KV8+vwg5jHA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3rqt8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:04:12 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYEj51641648;
	Mon, 7 Dec 2026 13:04:11 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavn7st-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:04:11 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7D491T26935924
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 13:04:10 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C12AB58062;
	Mon,  7 Dec 2026 13:04:09 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6B02C5805A;
	Mon,  7 Dec 2026 13:04:09 +0000 (GMT)
Received: from localhost (unknown [9.87.144.182])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 13:04:09 +0000 (GMT)
Date: Mon, 7 Dec 2026 14:04:08 +0100
From: Andreas Grapentin <gra@linux.ibm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>, Dan Carpenter <dan@pereq.eu>,
        Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
        Joey Gouly <joey.gouly@arm.com>,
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
        =?utf-8?Q?Cl=C3=A9ment?= Blaudeau <clement@cryspen.com>,
        linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 3/9] KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1
 when resetting a vcpu
Message-ID: <axaswi9Xw0Z4cQ9T@li-d8547bcc-2d90-11b2-a85c-a70f2a37009a.ibm.com>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
 <20261204-double_exception_v4-v4-3-523921511673@pereq.eu>
 <86mrqiwryq.wl-maz@kernel.org>
 <20261207082527.20120-B-seiden@linux.ibm.com>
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
In-Reply-To: <20261207082527.20120-B-seiden@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfXxyuGKZgBHAdF
 U2BsYEP7sekU+WYbpPl18QK+dichItC7O5vDLeK1KWOq/dKxetXBd0EUGjDooHbmrYeOlKLOGcC
 MffT72vudo8HNI66DffQfKAUZg5lflQsRklDY0yLY8pF1GDSpmQb7oFtqjYUZHMcmA/bfKoO9us
 9/fFpp5yuTMuQ+qyYTB/FkDp4P7o9pL1l2Gk3JZUR4XdcJtrb3KlVT96YB7KgXmKEjag01YILTw
 5cG4fum3RonvPnJzd4PN5AteAFHkyNKgA7DDdLnSqoY4WjaB5fNAeCYSztGoqLflWxeigJS8Nmm
 uWjloViE6Erz+2bmdnz5MUMom+RmdD0Uo7VJk6ay4KHdI4qLJLg5ttIuxMOe7m0m0zx9ZrZCZSx
 ZNTN/l7fmr7LN7yV3AIUHZCZkP6AC9PwctCMCbu7rv2RW31L6NqQfTBAvTsGtNwfbM+n8zcnqe8
 xBrZ7RU4bXh1V3Ezj6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX0TkWKSyzWqbK
 n38GJiv266aIbnAHh1mVMuJ7ThTu1sDm6KcXYtYmEHQYd2F0fEFLVm4BELARkEgn6lZ5ZXhscco
 Kjo2t6w2UV1WZS9UYQsZlNaT/V9Ym4w=
X-Proofpoint-GUID: 5Wz-VWe1E-oRuabf-AV1go4RJlCDQvEe
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b16aecd cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=9T-HPDOZAAAA:8
 a=dRpd_SawSYLWvjt4VeEA:9 a=CjuIK1q_8ugA:10 a=PONNgiUjRR_v8ZwuZ4b9:22
X-Proofpoint-ORIG-GUID: m6A7EoFySJyYur4qxnl4bN6Djly_oeJI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070041

On Dec 07 26, Steffen Eiden wrote:
> On Sun, Dec 06, 2026 at 11:47:57AM +0000, Marc Zyngier wrote:
> > On Fri, 04 Dec 2026 08:48:07 +0000,
> > Dan Carpenter <dan@pereq.eu> wrote:
> > > diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
> > > index 2d7c82cfb8a4..b66689818515 100644
> > > --- a/arch/arm64/include/asm/kvm_emulate.h
> > > +++ b/arch/arm64/include/asm/kvm_emulate.h
> > > @@ -777,6 +777,8 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
> > >  /* Reset a vcpu's core registers. */
> > >  static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
> > >  {
> > > +	u64 *elr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);
> > > +	u64 *spsr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
> > >  	u32 pstate;
> > >  
> > >  	if (vcpu_el1_is_32bit(vcpu))
> > > @@ -790,6 +792,11 @@ static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
> > >  	memset(vcpu_gp_regs(vcpu), 0, sizeof(vcpu_gp_regs(vcpu)));
> > >  	*vcpu_pc(vcpu) = 0;
> > >  	*vcpu_sp_el0(vcpu) = 0;
> > > +	*vcpu_sp_el1(vcpu) = 0;
> > > +	if (elr_el1)
> > > +		*elr_el1 = 0;
> > > +	if (spsr_el1)
> > > +		*spsr_el1 = 0;
> > 
> > I don't think we should be concerned with checking for NULL at all.
> > ELR_EL1 and SPSR_EL1 must exist, always, and if that is an issue for
> > S390, that's where it needs to be fixed.
> > 
> > I'll drop that when applying the fixes.
> 
> It will break executing s390 on 7.4 but not on 7.5, but not break
> building. Those two registers are introduced on s390 side with the
> sysreg series coming with 7.5.
> 
> But TBH there will be no sane person running only the basic support
> anyways. I can try to come up with a hack for 7.4 but I am not sure if
> that is worth it if we overwrite this hack with the sysreg series for
> 7.5 anyways.

I don't think it's sane for __ctxt_sys_reg to return NULL on s390. I'll
send a patch to address this on the s390 side.

Thanks for catching this!

Best,
-A

