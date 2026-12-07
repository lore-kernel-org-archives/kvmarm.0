Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631646;
	b=J6lqy5gFlJ+CwpcrNy0Vqe3CkYfATNWYeppPuzbWESHjNvxFk9Je9/mEYOiqq37B4khl
	 YRqvwpgVvOPd9BnfeASB5heQAYI3nkfAMYtQ7G9AzJzbuJ1J9zGMDYE/vv9qDiJBJOw9g
	 AnGVFkJvU3Jcy6TP2N8gzoa2JtcKnGoXKMEmmgUCFrz6pL/aP1GH8kx/cg53liKlWUUQb
	 Lj5SdFTXScFshDabuhrLZURdQtISFqRwb2a/uQeBBzfPVj+6U3/BCMxe54yF48wyR1Dj0
	 zIiBX/ZpMKP5Vgn+qQAK1x/g6dJqtJ+vRUkjUAJb81yes3QTA3lJWxdqehuFbA2f4LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nh1FrhjOFz+ai1fk7hVT4xX1wTnI1QLfDk1WHVjdRz4=;
	b=MXbfQSgd8eCL+jES0G7g2lWwzmoQ5s+VIJCs/2t7RFs57YR5U4VRxZLuY44odCl6muRH
	 0EIDJppP1UrcP48AjMzLPir4zFhFPI56cE8OO3biPK5C2zHv3CWeqsvYEy1gZUx1d83o4
	 ENpzHwHECRVJwcDKivYbHAP/Ol53Dg0kshhXCjpz45ZE/fEw6qgW9YQGdY0fbQ8Y9kVzd
	 WZR1b5GiwaggiCcA3lP9sy58KRNzsp3qyJuQWC3YFwbYdNjrlmasWhdcTghz+HIONR1Kn
	 9IdbkCwnEMe8ubT4SzqmQZmwzDgeRAG3r/voRJ1qfXVaN2hUZ8saDSQJfjO9MGLqxVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DgsJVskz;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A83606A31D
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 08:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DgsJVskz
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770IcH1474629;
	Mon, 7 Dec 2026 08:20:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=nh1FrhjOFz+ai1fk7hVT4xX1wTnI1Q
	LfDk1WHVjdRz4=; b=DgsJVskz90r5T9zDFZmy6DAfXuzantVJr8h3tnYZ7CJtR4
	xtFrNbCVA4njSROQoHWrl2i9oncErgTmBOqIO2oYaZaj9oz4vAXPO0yh4WdFoh0B
	ob5hNZzvj+5vFvVgCrIQsZo5j4EV2U/1RNEpicSdCeEtep5FjffuK838V2/7sg3Q
	Bv7eYV0wngm/k3seFVVrnr4mLgAipCMNrLzHz9D6hher6axZu4gMTVXk2MOj31D0
	ha4tHnWorSag/sIyiubMBTkuAVLMSU82FVpElZLOWVnN3NFcIb5F3nYUr1Ww5dtk
	HentorRHuxyLNIg1e/QMr3cPNns1yapDE2R/am7Q==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c7ur5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:20:15 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nicV3226640;
	Mon, 7 Dec 2026 08:20:15 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh47kk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:20:15 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B78KDlB18088566
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 08:20:13 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B47DA5805A;
	Mon,  7 Dec 2026 08:20:13 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EEB8F5805C;
	Mon,  7 Dec 2026 08:20:06 +0000 (GMT)
Received: from osiris (unknown [9.68.29.29])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 08:20:06 +0000 (GMT)
Date: Mon, 7 Dec 2026 09:19:50 +0100
From: Steffen Eiden <seiden@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Andreas Grapentin <gra@linux.ibm.com>, Oliver Upton <oupton@kernel.org>,
        Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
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
        linux-s390@vger.kernel.org
Subject: Re: [PATCH 01/12] arm64: Prepare for sharing with s390
Message-ID: <20261207081950.20120-A-seiden@linux.ibm.com>
References: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
 <20261202-smccc-v1-1-48340e2737b6@linux.ibm.com>
 <86y0a5wb3y.wl-maz@kernel.org>
 <axKh9IVloSuL1wbT@li-d8547bcc-2d90-11b2-a85c-a70f2a37009a.ibm.com>
 <87fqwbo9ts.wl-maz@kernel.org>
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
In-Reply-To: <87fqwbo9ts.wl-maz@kernel.org>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b166c3f cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=rzcNwT3tN437m0zsEBUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: YDyQl3JnSNBHoz821UINxTeD-zvvUo8y
X-Proofpoint-GUID: YDyQl3JnSNBHoz821UINxTeD-zvvUo8y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX5bmRvb5S3E/K
 FJqehcK7FKYo/p9mA+8tpWsrRwROQfX0o/04LVAdUAUb9/qOWsPAJwU7ZPTqHsyc1whZEAWJk/f
 FXQzbukCOVxybVviB/Zrpojm1ElrSFo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX2wx6wYU5ZrXl
 F5TKIL/ZT0CokDnPgzXXjt08jR9xjBnJab/eCP6kRExdO/UU6HRKnp4q0gMAJYX2WHj9vVHy40a
 bIzsulXtxD/2NBQaEEFlom4lLex+7zSbO3zS+kB8HgU2YlpOJDTQSjqzPImuOIryXNcL9bELb2S
 OpT8ZfcCm9F4ulCXthC5s/AkpQXSo5iwY/Ko2Q7/5OghxAyhPKV6WjjEI02adtwjQuRNQR0aEr6
 4wzQRwU0yDUsq+8UlfwWPs5swUtixaTuDpPhDgBc5kL/491MKp4g9BeVi0yORZ3j2WNy76E5sFY
 9Q7JLn9jpIXfPqjjoNAlnMooLpMF7YeU3H1ZevYCAJDGIpFV7AVVxHnr+e+sOsLUZdAgM8OrUuS
 zfd/GNKZG5DtJB9xfKYhke0YtJiPtr4IY5jxbdPXOhWY8CzXL4b34qiO8zU17Y6iVPpbJ2TAkhO
 6QyjudLbK+lHkYtZbpQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On Sat, Dec 05, 2026 at 06:34:39PM +0000, Marc Zyngier wrote:
> On Fri, 04 Dec 2026 11:27:55 +0000,
> Andreas Grapentin <gra@linux.ibm.com> wrote:
> > 
> > On Dec 04 26, Marc Zyngier wrote:
> > > On Wed, 02 Dec 2026 14:11:39 +0000,
> > > Steffen Eiden <seiden@linux.ibm.com> wrote:
> > > > 
> > > > Add s390 guards for arm headers which reside in include/kvm. This allows
> > > > s390 to use headers placed in its arch include/arm64/ .
> > > 
> > > As I said in my reply to another patch, this isn't an acceptable
> > > outcome. If you are taking the full include file, you take it all,
> > > without s390 stuff in it.
> > > 
> > > > diff --git a/include/kvm/arm_hypercalls.h b/include/kvm/arm_hypercalls.h
> > > > index 2df152207ccd..5ce4c2d43f9a 100644
> > > > --- a/include/kvm/arm_hypercalls.h
> > > > +++ b/include/kvm/arm_hypercalls.h
> > > > @@ -4,7 +4,10 @@
> > > >  #ifndef __KVM_ARM_HYPERCALLS_H
> > > >  #define __KVM_ARM_HYPERCALLS_H>
> > > >
> > > > +/* s390 provides its own header view */
> > > > +#ifndef __s390__
> > > >  #include <asm/kvm_emulate.h>
> > > > +#endif // !__s390__
> > > >
> > > >  int kvm_smccc_call_handler(struct kvm_vcpu *vcpu);
> > >  
> > > The real question really is: why can't this directly target your own
> > > version of kvm_emulate.h? My hunch is that the problem is in the
> > > generated path:
> > > 
> > > $ find . -name kvm_emulate.h | grep arm64
> > > ./arch/s390/include/arm64/kvm_emulate.h
> > > ./arch/arm64/include/asm/kvm_emulate.h
> > > 
> > > Shouldn't the s390 path be arch/s390/include/arm64/asm/kvm_emulate.h
> > > so that <asm/kvm_emulate.h> reaches the correct file?
> > 
> > We tried this initially, but there were examples where a header with the
> > path ./arch/s390/include/asm/foo.h already exists, which would shadow
> > the generated header during compile time.
> > 
> > We tried to solve this with a bunch of unholy trickery in the include
> > paths, but in the end we settled for rewriting all the asm/ includes to
> > arm64/ during processing of the shared headers to separate the
> > namespaces cleanly.
> > 
> > The fallout of this decision is that actually verbatim shared headers
> > now disagree in their view of the include path.
> 
> There seem to be a pretty simple solution to this conundrum, in the
> form of a symbolic link. See the hack below, which allows me to build
> the kvms390/sea branch without any __s390__ horror.
>

Yes I thought about symlinking as well but on a per file base but this
gerneral approach should also work. At least it is better than poisinig
arm code with __s390__. I agree with that. If-defing at this position is
more like a hack.

I'll evaluate this approach and add your patch to the series if
feasible.

> Or is there another set of nasty stuff lurking somewhere else?
>

I did not smell anything nasty yet.

> Thanks,
> 
> 	M.
> 
> From cf64943fbd34b626d748b1fd101dbaf872bd1bb9 Mon Sep 17 00:00:00 2001
> From: Marc Zyngier <maz@kernel.org>
> Date: Sat, 5 Dec 2026 18:12:31 +0000
> Subject: [PATCH] KVM: s390: arm64: Allow asm/foo.h directives in inherited
>  arm64 code
> 
> Make sure that:
> 
> - arch/arm64/include/arm64 is in include path for code inherited
>   from arm64
> 
> - asm/foo.h can be located in arch/arm64/include/arm64 by having
>   an "asm" symlink pointing to that same directory
> 
> This ensures that any foo.h include file that has is present in
> arch/arm64/include/arm64 can be reached using <asm/foo.h>, and
> avoids other unsavoury methods.
> 

This has one side effect: All files in <..>/arm64/ can be reached
directly. IMO tolerable, but requires vigilance when adding includes to
use the arm64/header.h path.



> Signed-off-by: Marc Zyngier <maz@kernel.org>
> ---
>  arch/s390/include/arm64/asm  | 1 +
>  arch/s390/kvm/arm64/Makefile | 1 +
>  2 files changed, 2 insertions(+)
>  create mode 120000 arch/s390/include/arm64/asm
> 
> diff --git a/arch/s390/include/arm64/asm b/arch/s390/include/arm64/asm
> new file mode 120000
> index 0000000000000..945c9b46d684f
> --- /dev/null
> +++ b/arch/s390/include/arm64/asm
> @@ -0,0 +1 @@
> +.
> \ No newline at end of file
> diff --git a/arch/s390/kvm/arm64/Makefile b/arch/s390/kvm/arm64/Makefile
> index e22037a7c498f..bfe3605d7cec3 100644
> --- a/arch/s390/kvm/arm64/Makefile
> +++ b/arch/s390/kvm/arm64/Makefile
> @@ -7,6 +7,7 @@ include $(srctree)/virt/kvm/Makefile.kvm
>  include $(srctree)/arch/$(SRCARCH)/kvm/gmap/Makefile
>  include $(src)/Makefile.gen
>  
> +ccflags-y += -I$(srctree)/arch/$(SRCARCH)/include/arm64
>  ccflags-y += -I $(src) -I $(objtree)/$(obj) -I$(srctree)/arch/$(SRCARCH)/kvm/gmap -DKVM_S390_ARM64
>  
>  kvm-arm64-local := \
> -- 
> 2.47.3
> 
> 
> -- 
> Jazz isn't dead. It just smells funny.

Thank you.

	Steffen
