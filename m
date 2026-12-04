Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383257;
	b=0cTDmNAsuBuvP9BCjuvw62A947RSs0lN1CkdYychRkI+j4iWFyxE9NF/14rCn/bD2erK
	 HIejQaHuXH4d1Or71zeohykaan0/Cugivjcl9dRDIcmKOFVMg7+bQfxEdAaw03mqAYgT6
	 DJ/Y2Dths9r1JfmD8XloX3LrP5xxLAIkALyJPWbBvxPwkbUIIO65WAlDqCDS7WbK7Rjzs
	 wIybUK2kXX4c7xmoCGSEpUiVQnvuDLd8QWiqsyJciN516X00vOII3oV7jh6SO+GDDD9+L
	 zXVssZ2R17AyVVN92aZeCbACLtmI8ohrIANw9OYS5KKmf4Ub/5iWiWZxsfZNgN6n8yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=c8oAURR92OLNeT0zHFYfziPHMtRKindWwZuBd6OZ8io=;
	b=GAMChQCNhszcPDY4pqtp+62W1Rh72gg2SzpgHeJc5R6juv/fdMzBWlRhZNM435uS/jGX
	 z4hMfQc1x+6/m+q4jLZp0fHC/sRM+fypb5XlIBZbZVhezEcU/Yww8sUPIRPor8gYfDi5C
	 S/SS6tp6QsW6o9MD2AzAwCTtVtJSP1hR73N4VB6sWuhR2OEPdY9MI93vtc634HaUEQN6R
	 koU3Tj6oF/UMavV3G7CE/SNc8xxe7eTqRFBDVHn4J7cNtYPD6cJ8vYbCNKOuk6fO0w1R1
	 dmVS5TaoLVFeBx2h0CMFz6ULu9J2vYMbpbdAWp0FZguWf9sV+2avp9kAbtgsfpVIG6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tcgBjSZg;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B87606A32C
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 11:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B87606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tcgBjSZg
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Yx4Q1275860;
	Fri, 4 Dec 2026 11:20:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=c8oAUR
	R92OLNeT0zHFYfziPHMtRKindWwZuBd6OZ8io=; b=tcgBjSZgquLrlXUUYcpJLv
	CFBmVOpez7cTmIdk62tHHC0d2ShasKqMWFRi3HzVZlk7InuA6os8etjldlnvZpY1
	ob5iEamyzxwUCqVGUO9n83YsaHlahWjFDEsIYBzdc9tr8hz+tuEtZNKyTvfSWYTH
	CwrXvbYA7pSXjHUTz8Wlc8c5Yism8I3/nvqNrDFKxH15fp380mkXBfgLUafKvPVB
	vBQ4wgoJFwxNWFqypLVSoMfXkrbqooUsooEVlsL3w6X1xy6b72ekT7zsj7+xAkvw
	a73wkwqwRG8rEPkQqefEA1OfKJNVYKTCKhctqjtg3Q+SURE2xRRWa00IKIiC/erw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgg16mb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:20:36 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJJi41936692;
	Fri, 4 Dec 2026 11:20:35 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1n2wd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:20:35 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4BKQ9547448474
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 11:20:26 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C714D2004B;
	Fri,  4 Dec 2026 11:20:26 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 38F3E20040;
	Fri,  4 Dec 2026 11:20:26 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 11:20:26 +0000 (GMT)
Message-ID: <3b865c31-1659-4d88-9d01-4de049b15643@linux.ibm.com>
Date: Fri, 4 Dec 2026 12:20:25 +0100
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
Subject: Re: (subset) [PATCH v4 00/25] KVM: s390: arm64: System Registers
To: Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>,
        Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Janosch Frank
 <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Friedrich Welter <fritz@linux.ibm.com>,
        Gautam Gala <ggala@linux.ibm.com>,
        Hariharan Mari <hari55@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Nico Boehr <nrb@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, Paolo Bonzini <pbonzini@redhat.com>,
        Steffen Eiden <seiden@linux.ibm.com>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org,
        Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
        Jens Remus <jremus@linux.ibm.com>
References: <20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com>
 <179633874508.2758552.6348810893886804231.b4-ty@kernel.org>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <179633874508.2758552.6348810893886804231.b4-ty@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: VKqmQ6FLcH-KWvWSMLamNQXwqR7vDmwG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXzhyOO/m1nKGX
 a5HIL+5vtx6LeH2Xu38wq/Xgosj8Xt6witMjDfj3jD1vU5nSSI+EJemw39slmRPbl1MEPAT/esy
 AsyZK5vvv5AmAUIVZpVGfmOfGaV/LVs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX/ELnmbRU9dFt
 0t44l6U/MCqFGKkZzUR3VzzwwLXgCBklGBuqyVP6JeL8IY6mDbSxndMPSC6W+853TRSvW8LUvx0
 T2hMVELzOYs9SQcfEFbCPfiIzFyDWvuSnwgCCxyFU4gH19QYdX9hChKsnfpQXiRXQtuOBl36ooD
 xMKY4l6j24NruyrisOl+bJWBGqZ34L2zwT485KtOuQyhHo2QL+4vHLJ29Zr+c/zxUR3lYFxZlg9
 wFiUkc8eYRl+MtNnyLUl+bFfwCirsGaL7lKqGrxyJtA/eGIcoTz4ywobujgnsYUkCL1Ds8UPDpL
 TAwSB+8nabqXiYzv0Zkktz8+PK17XejkJw2/IBDlkNMBbS5L6cNbutuJnDiDDoH92cC0QEkWfJ5
 uRuOimrJOYm0dpuqAnsWvAJ2hZwVP4n9Uo4nTPKICbcTC9g1lOith5P3Honwgd4WVCRRL9Rhrwb
 g0Rat8UGrZsywAu8TLA==
X-Authority-Analysis: v=2.4 cv=PaJqFShd c=1 sm=1 tr=0 ts=6b12a204 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=mCFHImWRfcHgqQ9J_wkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: VKqmQ6FLcH-KWvWSMLamNQXwqR7vDmwG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

Am 04.12.26 um 00:05 schrieb Oliver Upton:
> On Fri, 27 Nov 2026 15:22:03 +0100, Steffen Eiden wrote:
>> Add system register handling for KVM/arm64 on s390. Share KVM/arm64
>> code, introduce ARM guest management functions for s390 hosts, and
>> implement host system register & exception handling.
>>
>> This is the second series on the way to arm64 guests on s390. The first
>> series laid the KVM foundation (basic module, vCPU run, simple page
>> faults) and is included in v7.4. This series builds the system register
>> layer on top and closes the biggest of the remaining gaps towards a
>> functional guest support.
>>
>> [...]
> 
> Next time around, can you please base your patches an rc tag? That's
> usually how we handle patches in the kvmarm tree.
> 
> Christian, I've pushed a topic branch out for everything going
> through kvmarm for you to take into s390. Let me know if you need
> anything else from my end.

No that is perfect, thank you.

> 
> git://git.kernel.org/pub/scm/linux/kernel/git/oupton/linux.git kvm-arm64/sysregs-s390

will merge into kvms390/next as soon as the question below is settled.

> 
> Applied to next, thanks!
> 
> [01/25] KVM: arm64: Route VM ID register accesses through helpers
>          https://git.kernel.org/kvmarm/kvmarm/c/41787ce90104
> [02/25] KVM: arm64: Refactor idreg caching into dedicated structure
>          https://git.kernel.org/kvmarm/kvmarm/c/47c2f45631cc
> [03/25] KVM: arm64: Extract number of sys_reg_desc into a constant
>          https://git.kernel.org/kvmarm/kvmarm/c/b82cf2ec0c50
> [04/25] arm64: sysreg: Convert OSLSR to automatic register generation
>          https://git.kernel.org/kvmarm/kvmarm/c/4441f11a5ae9
> [05/25] arm64: vdso: Define ARM64_S390_COMMON=1 for all vdso builds
>          https://git.kernel.org/kvmarm/kvmarm/c/49a53572b2c5
> [06/25] arm64: Prepare headers for sysreg sharing with s390
>          https://git.kernel.org/kvmarm/kvmarm/c/40e9057890e3

Regarding Marc's comment. Are you going to respin or just provide an on top
fix?

> [07/25] arm64: Share system register related headers and functions with s390
>          https://git.kernel.org/kvmarm/kvmarm/c/c84b5a5230eb
> [08/25] KVM: s390: arm64: Prepare for sharing arm64 SVE and ftr-reg code
>          https://git.kernel.org/kvmarm/kvmarm/c/f93928782085
> [09/25] KVM: arm64: Prepare sys_regs.c for sharing with s390
>          https://git.kernel.org/kvmarm/kvmarm/c/a6593a50c287
> [10/25] KVM: arm64: Share system register code with s390
>          https://git.kernel.org/kvmarm/kvmarm/c/150b1095045a
> 
