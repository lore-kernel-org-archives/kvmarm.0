Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365476;
	b=NSum704yyI2Fgsmq/O2zTeJ7zricwR3lYkDD6tk1Gs1H23EQwGgkJVBGkPCpJ0LcY8Pt
	 6UGJR3uec0qm6pHIDUctDEIOy2vLSplk2xlZ4he8fvoPSLPFyMR+VapTrC0/kwGjp2H+L
	 NFXsoY+fGENZirIOFQmZhzaejW3Mnr1mKXCRwjY6VGsHtIn3cVqzY4Pscp+G+EWacMQGy
	 HW38fcYx9RosVY3b7uumiLnTDeNb33emSQtVt6ypokrq8FrBYZwCFI93MqBp8JztkiJZO
	 eG1hKt+LNaFvsnmtbHjQ4hBiEDI3XhNVtXU0tILbZRVzpwgJvaqaIqz/OUlw2OQW0QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rAQa5MLR9z2QNjrIeg8jeheyZPZhKa6rMq5HHhNFKLk=;
	b=bUUSpZGWkxn0BDfDczJ2sBSsDlq+Y/zn4Kv9qDCsNIZQh9GJgcUSNx2/wJLysh4auObH
	 +dD80z6goWJjdQYRXD3twStnvWTMpp1NkEazoyFMu2cyuTbDju3P7QO23KwuVZ2yDV8p0
	 tA8I1sMhA7FmjHJvoBS+jUyc4WFMKlq6ninQP41oBbqmSRGGFR9wZjJ3q9E6R3WO7nQZQ
	 0929cWxMC3cwXv996vrOZBKfEoyz2cA49XeEE/+l+/hH6kOAQUOyWDLMRQDCCSFbqY/QK
	 FsS2o90oIkdPyfrqrbwTgw0+oYOLie+BaWXx3TUh86eV1H4LQV6QUpSq1SXo2NKjnhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WHdyyxoC;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72298606A322
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 06:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72298606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WHdyyxoC
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Z4UJ1246866;
	Fri, 4 Dec 2026 06:24:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=rAQa5MLR9z2QNjrIeg8jeheyZPZhKa
	6rMq5HHhNFKLk=; b=WHdyyxoCGQ9hlBaMeLNNyt+fc+TklQyKB85eAHK8rHILxa
	MLw/jzlelyhdq+9AkQELl87E10sdyny2DZkA8Cl1iAGetu8e16iiLsEnXswZMtkr
	h0xYwb5usJX0e2bd5v/P5lriI56PoexNevD65Eru0oJNjKxh1SKPCho6k0skFjtg
	pG8jF90nvkikfdvKaq23Z6m/eOSrRsBsqRS3eGh3uyLa/hEAGQuW+p+pI9+Ae31L
	E7GwUu4h+Bi4WSUZWqYIwulPWHcaNz9Uc35jG0NrQbeA7Xck99qTjFKI7BmVD8L/
	tQP7l68AeSf2ANrzzL5MBycQ46q1CXh8I3QkMfnQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghg48m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 06:24:11 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B43IWrP2589264;
	Fri, 4 Dec 2026 06:24:10 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jbngggg1h-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 06:24:10 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com [10.20.54.100])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B46O2ie13107600
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 06:24:02 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 15BD62004F;
	Fri,  4 Dec 2026 06:24:02 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 203D52004D;
	Fri,  4 Dec 2026 06:24:01 +0000 (GMT)
Received: from osiris (unknown [9.87.139.90])
	by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 06:24:01 +0000 (GMT)
Date: Fri, 4 Dec 2026 07:23:59 +0100
From: Steffen Eiden <seiden@linux.ibm.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
        Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Friedrich Welter <fritz@linux.ibm.com>,
        Gautam Gala <ggala@linux.ibm.com>,
        Hariharan Mari <hari55@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Nico Boehr <nrb@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, Paolo Bonzini <pbonzini@redhat.com>,
        linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org,
        Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
        Jens Remus <jremus@linux.ibm.com>
Subject: Re: (subset) [PATCH v4 00/25] KVM: s390: arm64: System Registers
Message-ID: <20261204062359.159657-A-seiden@linux.ibm.com>
References: <20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com>
 <179633874508.2758552.6348810893886804231.b4-ty@kernel.org>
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
In-Reply-To: <179633874508.2758552.6348810893886804231.b4-ty@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: uyNVYI6C7GAY6FgL6S9kJHC3naDaNCSp
X-Proofpoint-GUID: uyNVYI6C7GAY6FgL6S9kJHC3naDaNCSp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyNCBTYWx0ZWRfX1R8u6KvByvOZ
 ldgq4eX5dGrN+hwbl7Ojj+63TjQvmd2d7+rlCONXRtm/oHRhkchDNO0Po0RXuPubi6FLZcYpIvU
 dDOE5drmAqI0vIx2jtTHtiXhw9YwzMF1YjNOKnC+otJPzZwq3cuqhiU0SzEgcG85INaxZXtiHzi
 wKHbjcAiQZxINW6nR3iqo1+8MiOtE4TBrLwVop+lEN5IDBcq6c4ZjTWBHkNRxsdO6t2KFFrszfE
 Ox9jEqOJhJEz5Qxrji7GNzKCSQoFcV2f5Shk+PRwTS6EBL4od/vBzR4vBxscdIzqV9lI3jgJFVY
 zOWsNhe/wuhsobMLEK4rAusi/GoeAxyMaJmn2ACbenJAmXNt5l5dHYVcS+QZiUIxG7AwOgjN+tK
 iTSUsn3Q8fE9WKpQAFwb9TOnW35P5ViWbpA1pcpyF5XCoObS20xiW6HGVK5++V2raNwxkibxWeg
 GjVQgu5GKzKpoeOkSmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyNCBTYWx0ZWRfX0xmi0+Zq5/C4
 wstiZGzhLc/RfLHPNvzVcJcxE2C/CgYU4VeJM4a7mizkOpqi5d/Vfp3RXFl/+z9dRJno95g7rJz
 X8H9w9ADKQgqIZ/XCGlqgwFqsiqye1E=
X-Authority-Analysis: v=2.4 cv=Uc7E26SN c=1 sm=1 tr=0 ts=6b125c8b cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=PS25ATMmJli0tdyJ33oA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 phishscore=0 malwarescore=0 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040024

On Thu, Dec 03, 2026 at 03:05:53PM -0800, Oliver Upton wrote:
> On Fri, 27 Nov 2026 15:22:03 +0100, Steffen Eiden wrote:
> > Add system register handling for KVM/arm64 on s390. Share KVM/arm64
> > code, introduce ARM guest management functions for s390 hosts, and
> > implement host system register & exception handling.
> > 
> > This is the second series on the way to arm64 guests on s390. The first
> > series laid the KVM foundation (basic module, vCPU run, simple page
> > faults) and is included in v7.4. This series builds the system register
> > layer on top and closes the biggest of the remaining gaps towards a
> > functional guest support.
> > 
> > [...]
> 
> Next time around, can you please base your patches an rc tag? That's
> usually how we handle patches in the kvmarm tree.

Sorry. Won't happen again.

> 
> Christian, I've pushed a topic branch out for everything going
> through kvmarm for you to take into s390. Let me know if you need
> anything else from my end.
> 
> git://git.kernel.org/pub/scm/linux/kernel/git/oupton/linux.git kvm-arm64/sysregs-s390
> 
> Applied to next, thanks!

Thank you!

	Steffen

> 
> [01/25] KVM: arm64: Route VM ID register accesses through helpers
>         https://git.kernel.org/kvmarm/kvmarm/c/41787ce90104
> [02/25] KVM: arm64: Refactor idreg caching into dedicated structure
>         https://git.kernel.org/kvmarm/kvmarm/c/47c2f45631cc
> [03/25] KVM: arm64: Extract number of sys_reg_desc into a constant
>         https://git.kernel.org/kvmarm/kvmarm/c/b82cf2ec0c50
> [04/25] arm64: sysreg: Convert OSLSR to automatic register generation
>         https://git.kernel.org/kvmarm/kvmarm/c/4441f11a5ae9
> [05/25] arm64: vdso: Define ARM64_S390_COMMON=1 for all vdso builds
>         https://git.kernel.org/kvmarm/kvmarm/c/49a53572b2c5
> [06/25] arm64: Prepare headers for sysreg sharing with s390
>         https://git.kernel.org/kvmarm/kvmarm/c/40e9057890e3
> [07/25] arm64: Share system register related headers and functions with s390
>         https://git.kernel.org/kvmarm/kvmarm/c/c84b5a5230eb
> [08/25] KVM: s390: arm64: Prepare for sharing arm64 SVE and ftr-reg code
>         https://git.kernel.org/kvmarm/kvmarm/c/f93928782085
> [09/25] KVM: arm64: Prepare sys_regs.c for sharing with s390
>         https://git.kernel.org/kvmarm/kvmarm/c/a6593a50c287
> [10/25] KVM: arm64: Share system register code with s390
>         https://git.kernel.org/kvmarm/kvmarm/c/150b1095045a
> 
> --
> Best,
> Oliver
