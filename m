Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386372;
	b=IFRewaThkE4Gx/EFWhXMUoUk+fdvdJhADYqdp/86QDlSO825TDNpA1733U73QI5BZJNY
	 XsFLnpMix4oa/PkxeU+qtkIxJXaDpq6IowXbA9AENaGqEa0jF7Abjp+qtnwnnh+kzd7x3
	 LvJ5/Sv1Io8IRHFDKKYVeQnPV7BgHtDdJL/C3S7yuiRKxcsP0vF5OQlfF0GoZkBBAQlix
	 9Fm7TNoC+gKyPRmHbNQnEHzT6mh7zTp9St8wjh0pgm6SyKC3jYHg0bJOA0qVvBm4eNZQe
	 32UriWAsrhIJOGY/bovCYP1ol1BLgUraJ3SmARhzcQYLFGzFCU//BIgND4sL2XRnrxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P1EBnaA5NhSO0u6NzrwKENDv3FnJpW+lByGFteqV73k=;
	b=YB5pYp1hAmDBXaOFAog7fO9mNjXSSa8zxXU06m5YOAlpme6F/RLe08UYkDVO0MKNVqqz
	 NylLA+cjPdIF8AeUefHXgnV6PezOVqBTLyzkWzD5gppy5rEIKkeaMLBjGQlDBS45BotpZ
	 Ry8qDAg6d2J10xfSW1UKVflkiMGuxnzYhxGJukO0ez9qN6eVN7ie/zVhd5P+GLgPKmK40
	 O+i2GKSRFvNt3haCqMQjrv/zEvjDVaxP8CvmKijRkcCgdFsiHgAWFaGcWaFt5NKXIq6bt
	 ENK5VYuXowNYd/qW39Km9vDkfTF10Eu6QYYgcJhy35CUD9MpReWSolGHWIymxHUiNKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BezckODp;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4C6606A322
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 12:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB4C6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BezckODp
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYm5W2008791;
	Fri, 4 Dec 2026 12:12:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=P1EBnaA5NhSO0u6NzrwKENDv3FnJpW
	+lByGFteqV73k=; b=BezckODpzIZ0ZCNJmJJR9w2KxkcZu9HEgPV35oiQWfb4/y
	X7qxDtS4THHzr97H9UOFAhpq1P8/RBIOHUuEfFsLtNWkEnQE64wfGy0NN9p2t3zC
	iI3hPOZ2+aIF8HKDIVsOlhVM90xQH4fjtKdNPUmDXWSBsv2I32etYT38/W+cD/7W
	e4MDi71XBNsgdCouXlyLo/Hh07PykTaa2h3XIBVPsY3zrpm9utfadk7DJMtUqMiG
	5qg4tdxwUBrUKicNmJazr4XD0QXret86cA/79eFWE5hN6dPsssR++3s4IFEhbM0C
	AsWNTgEMe9lkwg7/ut1ZwW+YDN2TwPoZNJamjx0Q==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgesg65-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:12:03 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJMXa3436058;
	Fri, 4 Dec 2026 12:12:02 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa5te1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:12:02 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CBwsa40173862
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:11:58 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A2E6A20043;
	Fri,  4 Dec 2026 12:11:58 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A75C220040;
	Fri,  4 Dec 2026 12:11:57 +0000 (GMT)
Received: from osiris (unknown [9.111.44.9])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 12:11:57 +0000 (GMT)
Date: Fri, 4 Dec 2026 13:11:56 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
        Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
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
        linux-s390@vger.kernel.org
Subject: Re: [PATCH v4 14/25] s390: Query arm guest time
Message-ID: <20261204121156.18582Ef1-hca@linux.ibm.com>
References: <20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com>
 <20261127-sysreg-v4-14-a6318d18aab5@linux.ibm.com>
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
In-Reply-To: <20261127-sysreg-v4-14-a6318d18aab5@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX1QEYh0KCfbjE
 ccj2XMPBeZb4AdFr+G4Y1OrX6iI/BHCRldZjryJJJYzoJJfB45lNwWz8z9QFH2Wx/1+WqCqsGo+
 ycSAQvMAOFJxD9mU4ELK0huT7DCZVfsR+ku5sJySs/Dv8aLM+gtuQ2T531axN3W2TFApVM8pBrl
 8C7eW9pR50iclHEOZSzofzF/zDixnEtm8J3vwEYipnbzAlprxo8ys4QsoEAsGRHi1sPEwwPFeuk
 0aViiUDKE3oVHWOxZTkjZQnIEdvlNGf5EZigTbX/RjezCPyIvPxJRtbnrkJP1PUSChNzOmz7H2W
 zEJ7aOuJuwBQwGocQlOeDML3uVHuS+N9MfnF3rHX5nahkB3Ai2vFtlYSzpZgojTZA80El2LqxJP
 M4V8I0mkv/nyhOHvIw+2DDFTCbPFtBeZcEz+P5kdXw/B9YQW7qBc33Dblb5gTgqSFTsm5y1+oJf
 XEzSWzHshSyFGKDhtDQ==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12ae14 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=uWn9gPdacVcoj6TliSEA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: pm2bCkwxdxggKdLIgDynPsKuNF_0KZJD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX5yhxsSPXTi6N
 IhI8y1JZYdUTEfleyflxGOtSpYzy0ts1gG3uVT10jNFKV8oLHu2fzJNjNSpV1ZReeDnFPv/Pp0o
 qOkQya4kVI4jweJ65UTzovd4NMox7/o=
X-Proofpoint-ORIG-GUID: pm2bCkwxdxggKdLIgDynPsKuNF_0KZJD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040048

On Fri, Nov 27, 2026 at 03:22:17PM +0100, Steffen Eiden wrote:
> Add functions to convert between ARM guest time (LSB0) and s390 host
> time (MSB0) using new ptff function codes.
> 
> Co-developed-by: Nico Boehr <nrb@linux.ibm.com>
> Signed-off-by: Nico Boehr <nrb@linux.ibm.com>
> Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> ---
>  arch/s390/include/asm/timex.h | 53 +++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 53 insertions(+)

...

> +/*
> + * ptff_qagto() - Query Arm Guest Time Offset
> + *
> + * @physical_time: Arm guest physical time
> + *
> + * Converts the Arm guest physical time into the Arm guest time offset.
> + *
> + * The caller must ensure that this PTFF function is available,
> + * before calling this function. The condition code is discarded.
> + *
> + * Return: Arm guest time offset
> + */
> +static inline u64 ptff_qagto(u64 physical_time)

FWIW, the above looks like proper kernel-doc.

> +/*
> + * ptff_qagpt() - Query Arm Guest Physical Time

...

This too. It might make sense to convert to "/**" to make that
official when applying. Or leave it as it is.

In any case:

Acked-by: Heiko Carstens <hca@linux.ibm.com>
