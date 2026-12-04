Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376271;
	b=qpkVLQSASE6eqBLhnVul0m/aTdJ2GmrU79ycflmLjrFnhmUspRbZcOlEMFm/ZRdr4dZn
	 2ka4F8JKFmvjCME22F/zt8Cf4/kpvpT6Gww7dn0RZ1HpxRjwWWbC5aPFyO+VIhnJyCe+J
	 AIvbc+RPy59jFPN1+8cQw4+BB4BeVe+6HUxMu7R+2KAnaqzMb3JOg7Qlxh3Juq5Ar7VRm
	 JE+zbcfOwECv5+2dhHGyyrhNYlr25AyIoIqoLNqnKWFjNadFEtCjC6Zt901qvJnahlwHn
	 6GpS0P2dq2P2gu4I+0iq96XjTqIj4E2IobChxDdD2DhGW+/eIai63Yhc6KwJMeVev+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oe5129/WFKywKVJrAWgSeKwY9y05K6B1M7k1P+F5tFs=;
	b=oPa66wIzrTVkpJHMMU7nGmu/r6kw3zpv08Vn6AWILkRhp957WxrjYDUL085pS9fgd5HT
	 /uYlwqorB8S//0uIpK+Id+2AyRuzOdyJf+aGqY1SUMWrx/wpaYICbEVl20pd6eGnfpE5a
	 HaSZTzR+TPOWcqbg4p/+Dd4XfJlF9FLgNJUlyCNOJ2TPhzJXL7ltnkHLPDiFBOgRdZwSd
	 7gHFLJRhl0nvXrlNDbgFCZ8jTTfPoi8d4FVog9jgLYUG8/r39tmFX4BgkfEym3DhKMkU3
	 sRVVIum6/SRJ7L7BMleo0bVcR3m4ytUkazrbmRxHbjA6gBsuQSnEYoXeR/Ebeu6/Mug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sMudIifR;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D747E606A322
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 09:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D747E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=sMudIifR
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45YxHU1281463;
	Fri, 4 Dec 2026 09:24:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=oe5129/WFKywKVJrAWgSeKwY9y05K6
	B1M7k1P+F5tFs=; b=sMudIifRQljvRiHh7YnQvqwutHtQyA3mFa5Zc0toQmGW/5
	F4mCbgc79PauFNmHbcx+cScFaXk1yFDOEVwDFVgxy+iG8CYv/oxUHXA4ekzq5yt1
	KMkqFo9L1qqzEtJ+nE5YZO6i20E4NeAInLAu2H3klUNYAHZ087pmdBNDC3gXHPvU
	8N6LvdhBvDsEFDw8hfcA26bYaMLM70D33tUMEnsMUBcWsZJVn4+j50kyraQsdWoN
	4BbLE5CWY7hsSv8kTkLfKcR3t/GoQij/TmMo7szFJpiBcdlnP1pMc+g1D2LLdt+R
	goGuGyPKw8KuNU+wlkoBfRjXOfWhap5HBUcJgyZA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgerqj2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:24:09 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B46OuAH1249736;
	Fri, 4 Dec 2026 09:24:08 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1mk3r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 09:24:08 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B49O6Kc49086810
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 09:24:06 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6F9CE20043;
	Fri,  4 Dec 2026 09:24:06 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A6F7020040;
	Fri,  4 Dec 2026 09:24:05 +0000 (GMT)
Received: from osiris (unknown [9.87.139.90])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 09:24:05 +0000 (GMT)
Date: Fri, 4 Dec 2026 10:24:04 +0100
From: Steffen Eiden <seiden@linux.ibm.com>
To: Dan Carpenter <dan@pereq.eu>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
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
Subject: Re: [PATCH v4 2/9] KVM: arm64: Drop an incomplete MMIO access when
 resetting a vcpu
Message-ID: <20261204092404.159657-C-seiden@linux.ibm.com>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
 <20261204-double_exception_v4-v4-2-523921511673@pereq.eu>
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
In-Reply-To: <20261204-double_exception_v4-v4-2-523921511673@pereq.eu>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNiBTYWx0ZWRfX1i4mTWiyXRBt
 B7FspPX7FbiLvev+/QYFz5wAgfCefTC4eImFlToaMQex/cGrobfB2IAt8hK2R2jPzfps+bmKRBv
 8mqFtmITbbVnKvCI7ivXVy+XvhwX/DytTU896mFmhXoqs+aW25NFTJ5699ro6RfStkgkY8o077C
 ZknWFWvrK6SYRd7I07JdIWG7EJ+8PRo1Btrxcr0YJUXvXU4tbnI/GneF9ojYDE+0mWL1dqm2DzW
 CatZ27EuBxtx7wsx1qjzAlMNljNolV5oXDSzZ6xWmuZGkJ+6WK8m2GnHm1+m7gGzwPsk6G59nep
 kOn5+aGC5N0+FipUumyoF1aFJsLsP/ueZCCfAA0oiuTdRNANvw/Dztf/wsIXwl9F41Qp88EbIxH
 5T5UtNb+v2dSMC3sD6XzHjtCP52P1dXUTqgtntva0yGX9jYyDRji5Pz0G3wGNhBCUiQj7RSD3fN
 G+oVRk/ieAxttHUzIjQ==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b1286b9 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=9T-HPDOZAAAA:8 a=VnNF1IyMAAAA:8 a=RuaHH4ram7Em_mJBMukA:9 a=CjuIK1q_8ugA:10
 a=zZCYzV9kfG8A:10 a=PONNgiUjRR_v8ZwuZ4b9:22
X-Proofpoint-GUID: rpzCgF75G5cA0IOjJzBqqjoNEoHvPNzn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNiBTYWx0ZWRfX43lryH4QaVuw
 enyVb264TQhvWeKCiDhihOV9SE9v9J48XsO/T4kIcT64/1Q7nPRa66u6Q06lF4eminw1D8oBYIW
 MEhWQfp1ch2GfIdv7iLzb5uuCozfc10=
X-Proofpoint-ORIG-GUID: lMvjkwTR2xxCe1wCTvmIgjDxa6IJfLHn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040036

On Fri, Dec 04, 2026 at 11:48:06AM +0300, Dan Carpenter wrote:
> When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
> completes it.  So for a read, the next run increments the PC counter
> and copies data from userspace to the destination vcpu register.
> 
> A reset should cancel the MMIO read/write access.  Otherwise the next
> run will copy memory from userspace to the vcpu and increment the PC
> which skips the first instruction.
> 
> Clear vcpu->mmio_needed in kvm_reset_vcpu().
> 
> Fixes: 45e96ea6b369 ("KVM: ARM: Handle I/O aborts")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dan Carpenter <dan@pereq.eu>

Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
 
