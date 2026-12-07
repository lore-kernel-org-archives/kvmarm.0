Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649624;
	b=Ks2/CKNAS8pL7uRDBPkKUMBenBCMfn8A/VAMJZEV8WPN8QnRue9jVdYDOt14Jo6vmZfo
	 nzHtB/lzfxHymJsCJdU15XpIPLUu3X2TVVdxGgl3rBLBk5VoDftKZjRa2W2o0unBSw4fL
	 nyMIawkOEkhcBw5Wiy9a1FTmM9g8xr0Vp35Q0z3jGgEjsGrEScOlWtHkp+dvAOt1HQpAU
	 6kUETv62aIcY8lrBTJbfyrw9llWXEwok3rKOWlTXW87V3g4e7aBLtxKXfdoMOwMuVSOMc
	 8wsjenDdpqiHFdVWrU3V+woJ/hNf8YAb/sMWZFtt/FnI3AwU5zR4/yKZjlU+zQhe9LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NwASGB7N549eAGuqqD0kRQgQleQitVv19cjX8hJgrfQ=;
	b=DAeasu9HCkqUCa5388KU1XouRh+fvAjAE7qvCiTG1uCz5YytjPAMq79Lq7L+NDQfrdMu
	 D+ahY2O4/AQFw2AAQLZzMtJPh4F+oXMT/qdWqmDany7tIsKPn16Q5h7+aTY/iI+Gqb+1A
	 uKwToXI5kOdo6c1eU5ZRjjBrOhHWK55iyICwUTQ3FUtJErdrRBfpsFPZ1GAQynYUBUMGp
	 VDkUjvRTzd/P6l1T4EDMkFQLNKXs95w+Q5roxz2kjM2mr9bhUZpNsEgWfe4Lk7/ifgM4k
	 bRgk97Y1+8UAH5dGI6/0yskwEoAQ/BMdYbMuNoCJYYWIs6saB0jL5WphWu5O+OluUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=N86Wb2WX;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0ED7606A31D
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 13:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0ED7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=N86Wb2WX
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUHsh266184;
	Mon, 7 Dec 2026 13:19:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=NwASGB
	7N549eAGuqqD0kRQgQleQitVv19cjX8hJgrfQ=; b=N86Wb2WXqMro1A8ULyiDma
	5sBjxbfGoUxzwWPb4Jxs3xKDXA5lz5gP2u/D/mk+5GSTWUGXAahJSlGKN5xHcIqQ
	U0Ksem5ygnAaeyJbi1sB7LPN0sARVKzU12jIV7QzQC2zz0KjbThD3vBVHOF6J6o5
	aHMnt5MC3EArbql7OBXeLHTOB7HWeYmBfHrHu2EPST03neGF4Yro6C82nV/daxnl
	vs/YcR98+hc1rlbMsXj7Sr5XsCKQt5ivo0AftAT13s+JPZVmIngRGpl6TT19iGWn
	HxtCT+4Zt8q2RR19vdFMEJyKguc7j4sjmiT2OoVmD0PrxbU4CYMWKR3sN1sFIniA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qgujn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:19:52 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYF6b2395949;
	Mon, 7 Dec 2026 13:19:51 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxmxf5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:19:51 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7DJoEb23069184
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 13:19:50 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6ABCE58062;
	Mon,  7 Dec 2026 13:19:50 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 807F358052;
	Mon,  7 Dec 2026 13:19:46 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 13:19:46 +0000 (GMT)
Message-ID: <5da02bd9-dd69-4b98-97ec-0237c4b5072a@linux.ibm.com>
Date: Mon, 7 Dec 2026 14:19:45 +0100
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
Subject: Re: [PATCH v4 3/9] KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1
 when resetting a vcpu
To: Andreas Grapentin <gra@linux.ibm.com>,
        Steffen Eiden <seiden@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>, Dan Carpenter <dan@pereq.eu>,
        Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
        Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Marcelo Tosatti <mtosatti@redhat.com>,
        Rusty Russell <rusty@rustcorp.com.au>,
        James Morse <james.morse@arm.com>, Eric Auger <eric.auger@redhat.com>,
        Sebastian Ott <sebott@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
        Sean Christopherson
 <seanjc@google.com>,
        Shuah Khan <shuah@kernel.org>, Karthik Bhargavan <karthik@pereq.eu>,
        =?UTF-8?Q?Cl=C3=A9ment_Blaudeau?=
 <clement@cryspen.com>,
        linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-kselftest@vger.kernel.org, stable@vger.kernel.org
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
 <20261204-double_exception_v4-v4-3-523921511673@pereq.eu>
 <86mrqiwryq.wl-maz@kernel.org> <20261207082527.20120-B-seiden@linux.ibm.com>
 <axaswi9Xw0Z4cQ9T@li-d8547bcc-2d90-11b2-a85c-a70f2a37009a.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <axaswi9Xw0Z4cQ9T@li-d8547bcc-2d90-11b2-a85c-a70f2a37009a.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: X4uN3QI1Xf7q7sYvfcBt5pxWB8lUXDHF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX3DaTnw1YswbD
 zkuvqGN91kgMdqDpSOpkQPYBmPQJpaaNfePVy+dUbOaymeq/kf7NlP3Yck3lRY790n4DDpM1XwN
 hk/BUhywzFfcMh6MWpM/eCFP38+o2MWd/srvE9VIMTRokXrJvnsIl1iGbFETLADc/zBiKz5CtAh
 2DpJBDOM52WQLA1mFHI0Wbm6g2Ditim+Ehw3f0G1UtoNyMTa0pRBrxRXaYr8rRXu02JePDTkLoH
 2uFz17V1f/v4BV4Mo078MxaYFNNQQcAKAkv5XouxoI8fQ8k8xxoo8wA+IxCh6itEfxtpukZNJ/r
 qsK0o+ew+/gqPAnACIgJ6rHZMCQhM6bR0UkCB9/o4OnyIR0fLQOAcQN+M+5JeFCNHMhrPukcY2H
 UPfFbYV2rzMKXQ9ftJphSPf9GDgAYN8WvF2M4xTKLJcCosxAiGx3WvHB0tOYpT0eQ3TwkQLvRUC
 kuNnOe+DO7XsSZy1nAg==
X-Proofpoint-ORIG-GUID: 3ocFg_OqbWRyWRtaWK8EQtICZmnYZiYR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX3XM0N513oQTo
 ePMH+ZcFgrWa7hhTBKoCxp31ulBT/WVrpBkfPN95h86zoG0eS8aINntlTyt8bb3LvX+6YxH1TkL
 Tj8BeUq7bzWE6KUuyQZZEi0tIF8B7t0=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b16b278 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=9T-HPDOZAAAA:8
 a=y1GDkxjrC-iazfuBWpcA:9 a=QEXdDO2ut3YA:10 a=PONNgiUjRR_v8ZwuZ4b9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1011 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070041



Am 07.12.26 um 14:04 schrieb Andreas Grapentin:
> On Dec 07 26, Steffen Eiden wrote:
>> On Sun, Dec 06, 2026 at 11:47:57AM +0000, Marc Zyngier wrote:
>>> On Fri, 04 Dec 2026 08:48:07 +0000,
>>> Dan Carpenter <dan@pereq.eu> wrote:
>>>> diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
>>>> index 2d7c82cfb8a4..b66689818515 100644
>>>> --- a/arch/arm64/include/asm/kvm_emulate.h
>>>> +++ b/arch/arm64/include/asm/kvm_emulate.h
>>>> @@ -777,6 +777,8 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
>>>>   /* Reset a vcpu's core registers. */
>>>>   static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
>>>>   {
>>>> +	u64 *elr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);
>>>> +	u64 *spsr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
>>>>   	u32 pstate;
>>>>   
>>>>   	if (vcpu_el1_is_32bit(vcpu))
>>>> @@ -790,6 +792,11 @@ static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
>>>>   	memset(vcpu_gp_regs(vcpu), 0, sizeof(vcpu_gp_regs(vcpu)));
>>>>   	*vcpu_pc(vcpu) = 0;
>>>>   	*vcpu_sp_el0(vcpu) = 0;
>>>> +	*vcpu_sp_el1(vcpu) = 0;
>>>> +	if (elr_el1)
>>>> +		*elr_el1 = 0;
>>>> +	if (spsr_el1)
>>>> +		*spsr_el1 = 0;
>>>
>>> I don't think we should be concerned with checking for NULL at all.
>>> ELR_EL1 and SPSR_EL1 must exist, always, and if that is an issue for
>>> S390, that's where it needs to be fixed.
>>>
>>> I'll drop that when applying the fixes.
>>
>> It will break executing s390 on 7.4 but not on 7.5, but not break
>> building. Those two registers are introduced on s390 side with the
>> sysreg series coming with 7.5.
>>
>> But TBH there will be no sane person running only the basic support
>> anyways. I can try to come up with a hack for 7.4 but I am not sure if
>> that is worth it if we overwrite this hack with the sysreg series for
>> 7.5 anyways.
> 
> I don't think it's sane for __ctxt_sys_reg to return NULL on s390. I'll
> send a patch to address this on the s390 side.

Yes, let try hard to make s390 behave well. (and yes things will become better the
more we merge).


> Thanks for catching this!

Thank you.
